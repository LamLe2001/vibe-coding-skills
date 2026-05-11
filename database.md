---
name: database
description: Database schema design, migrations, and query optimization. User-interview phase is in plain Vietnamese; the rest of the document is in English.
type: skill
stack: PostgreSQL / MySQL / SQLite / MongoDB
version: 1.1.0
last_updated: 2026-05-11
---

# Database Skill

> Before creating any table, writing any migration, or adding any index, the assistant **MUST** ask the user about the data model and constraints. Questions are written in plain Vietnamese.

---

## Phase 0 — When to activate

- "Thiết kế cơ sở dữ liệu cho ..."
- "Cần lưu trữ dữ liệu ..."
- "Truy vấn này chậm, tối ưu giúp ..."
- "Thêm bảng / cột cho ..."

---

## Phase 1 — Ask the user (in plain Vietnamese)

### 1.1. Loại dữ liệu

- **Câu 1.** Bạn cần lưu những thông tin gì? Liệt kê hết các loại, ví dụ: thông tin khách hàng (tên, số điện thoại, địa chỉ), đơn hàng (sản phẩm, số lượng, ngày đặt), bài viết, v.v.
- **Câu 2.** Mỗi loại thông tin trên có những thuộc tính gì? (Ví dụ "khách hàng" có: họ tên, email, số điện thoại, ngày sinh, ảnh đại diện ...)
- **Câu 3.** Các loại đó liên kết với nhau như thế nào? (Ví dụ: 1 khách hàng có nhiều đơn hàng; 1 đơn hàng có nhiều sản phẩm)

### 1.2. Quy mô

- **Câu 4.** Bạn ước lượng sẽ có bao nhiêu bản ghi cho từng loại? (Ví dụ: 1.000 khách hàng / 100.000 đơn hàng — chỉ ước chừng cũng được)
- **Câu 5.** Dữ liệu nào sẽ được tra cứu / xem nhiều nhất? (Để mình ưu tiên tốc độ cho phần đó)

### 1.3. Quy tắc nghiệp vụ

- **Câu 6.** Khi xoá một mục, bạn muốn xoá hẳn hay chỉ ẩn đi (vẫn giữ trong hệ thống để xem lại sau)?
- **Câu 7.** Có cần ghi lại "ai tạo, ai sửa, sửa lúc nào" cho mỗi mục không?
- **Câu 8.** Nếu hệ thống có nhiều khách hàng / nhiều công ty cùng dùng chung, dữ liệu của họ có cần tách biệt hoàn toàn không?
- **Câu 9.** Có thông tin nào nhạy cảm cần mã hoá hoặc bảo mật cao không? (Ví dụ: căn cước, mật khẩu, thông tin thẻ ngân hàng)

### 1.4. Hạ tầng

- **Câu 10.** Bạn đã chọn loại cơ sở dữ liệu nào chưa, hay để mình tư vấn? (Mặc định mình đề xuất PostgreSQL — vừa miễn phí, vừa mạnh, hỗ trợ tốt nhất)
- **Câu 11.** Có cần sao lưu định kỳ không? Mức độ quan trọng của dữ liệu — mất 1 ngày dữ liệu thì có chấp nhận được không?

> ✅ After answers, draw the **ERD** (Mermaid or plain text), explain in Vietnamese, then ask the user to confirm before generating migrations.

---

## Phase 2 — Design principles

### 2.1. Naming convention
- Tables: `snake_case`, plural (`users`, `order_items`)
- Columns: `snake_case` (`created_at`, `user_id`)
- Primary key: always `id` (BIGSERIAL or UUID), never `userId`
- Foreign key: `<singular>_id` (`user_id` → `users.id`)
- Index: `idx_<table>_<columns>` (`idx_users_email`)
- Unique constraint: `uq_<table>_<columns>`

### 2.2. ID strategy
| Strategy             | Use when                                             |
|----------------------|------------------------------------------------------|
| BIGSERIAL / auto-inc | Internal-only IDs, not exposed in URLs               |
| UUID v4              | Public-facing IDs, distributed systems, multi-DB merge |
| UUID v7 / ULID       | Need time-sortable IDs with UUID benefits            |
| nanoid               | Short, URL-friendly public IDs                       |

### 2.3. Common patterns

#### Timestamps
```sql
created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
-- Add a trigger to auto-update updated_at on UPDATE
```

#### Soft delete
```sql
deleted_at TIMESTAMPTZ NULL
-- All normal queries: WHERE deleted_at IS NULL
-- Partial index: CREATE INDEX ... WHERE deleted_at IS NULL
```

#### Money
- Never use FLOAT/DOUBLE — precision loss is guaranteed.
- Use `NUMERIC(19, 4)` or store integer cents.

#### Enum
- Postgres: `CREATE TYPE status AS ENUM (...)` or `VARCHAR + CHECK` (more flexible).
- Prefer CHECK constraint in migrations because altering ENUM types is painful.

### 2.4. Indexing rules
- Foreign keys **always** need an index (Postgres does not create them automatically).
- Columns used in `WHERE`, `ORDER BY`, or `JOIN` are index candidates.
- Composite index: place the more selective column first.
- Do not over-index — writes slow down, disk usage balloons.
- Always run `EXPLAIN ANALYZE` before optimizing — do not guess.

### 2.5. Migration discipline
- Every migration is **idempotent** and **reversible** (has `down`).
- Migrations must run safely on databases that already contain data.
- For production, prefer zero-downtime patterns:
  1. Add the new column as nullable.
  2. Backfill data.
  3. Add the NOT NULL constraint.
  4. In a later release, drop the old column.
- Do not seed business data inside migrations (only static lookup tables).

---

## Phase 3 — Output format

1. **ERD** (Mermaid diagram)
2. **Migration SQL** or Prisma/Drizzle schema
3. **Index plan** with rationale for each index
4. **Seed data** in a separate file (not in the migration)
5. **Example CRUD queries** for the main entities

---

## Phase 4 — Anti-patterns

- ❌ Storing structured data as opaque JSON blobs — destroys queryability
- ❌ Plain-text passwords, or weak hashes (MD5, SHA1)
- ❌ Foreign keys without indexes
- ❌ `SELECT *` in production code
- ❌ N+1 queries — always JOIN or eager-load
- ❌ Irreversible migrations
- ❌ Defaulting every text column to `VARCHAR(255)` instead of choosing real sizes
- ❌ Storing binary files in the database — use object storage (R2, S3)
- ❌ `TIMESTAMP` without time zone — always `TIMESTAMPTZ`
