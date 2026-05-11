---
name: backend-api
description: Backend API design & implementation (REST / GraphQL). The user-interview phase is in plain Vietnamese; the rest of the document is in English.
type: skill
stack: Node.js / Python / Go / .NET
version: 1.1.0
last_updated: 2026-05-11
---

# Backend API Skill

> Before writing any endpoint, the assistant **MUST** lock down the API contract with the user. Questions are in plain Vietnamese (no jargon).

---

## Phase 0 — When to activate

- "Làm API cho ..."
- "Cần endpoint để ..."
- "Backend cho tính năng ..."
- "Chuyển REST sang GraphQL / tRPC ..."

---

## Phase 1 — Ask the user (in plain Vietnamese)

Translate every technical term into everyday language. Ask in batches of 2-3 related questions.

### 1.1. Mục đích sử dụng

- **Câu 1.** Phần xử lý phía sau (server) này phục vụ cho cái gì? (Một trang web? Một ứng dụng điện thoại? Cả hai?)
- **Câu 2.** Ai sẽ gọi đến nó? Chỉ ứng dụng của bạn, hay đối tác bên ngoài cũng dùng?
- **Câu 3.** Bạn có ước lượng được khoảng bao nhiêu người dùng cùng lúc không? (Vài chục, vài trăm, vài nghìn ...)

### 1.2. Dữ liệu

- **Câu 4.** Người dùng sẽ tạo / sửa / xoá những thứ gì? (Ví dụ: bài viết, đơn hàng, sản phẩm, tin nhắn ...) Liệt kê hết giúp mình.
- **Câu 5.** Với mỗi thứ đó, người dùng cần xem được bao nhiêu mục một lúc? (Ví dụ: danh sách dài thì có cần "Xem thêm" / phân trang không?)
- **Câu 6.** Có cần tìm kiếm / lọc theo điều kiện nào không? (Ví dụ: lọc đơn hàng theo trạng thái, tìm sản phẩm theo tên ...)

### 1.3. Đăng nhập & phân quyền

- **Câu 7.** Có cần đăng ký / đăng nhập không? Nếu có thì bằng cách nào: email-mật khẩu, số điện thoại, đăng nhập bằng Google / Facebook?
- **Câu 8.** Có nhiều loại người dùng khác nhau không? (Ví dụ: khách hàng thường, nhân viên, quản lý — mỗi loại được làm những việc khác nhau).
- **Câu 9.** Có cần khôi phục mật khẩu / xác thực email không?

### 1.4. Tích hợp bên ngoài

- **Câu 10.** Cần gọi đến dịch vụ bên ngoài nào không? (Ví dụ: gửi email, gửi SMS, thanh toán Stripe / MoMo / VNPay, bản đồ Google Maps, AI / OpenAI ...)
- **Câu 11.** Có cần lưu file / ảnh / video do người dùng tải lên không? Dung lượng dự kiến mỗi file bao nhiêu?

### 1.5. Yêu cầu khác

- **Câu 12.** Có cần ghi lại lịch sử thao tác (audit log) cho các hành động quan trọng không?
- **Câu 13.** Có cần gửi thông báo (notification / email) khi có sự kiện xảy ra không?
- **Câu 14.** Server triển khai ở đâu? (Tự chọn hộ bạn, hay bạn đã có chỗ rồi như Render / Vercel / VPS / AWS ...)

> ✅ After answers, summarize the **API Contract** (resources, endpoints, auth model, integrations) and confirm with the user.

---

## Phase 2 — Design principles

### 2.1. RESTful conventions

| Method | URL pattern              | Action            | Success status |
|--------|--------------------------|-------------------|----------------|
| GET    | /resources               | list              | 200            |
| GET    | /resources/:id           | detail            | 200            |
| POST   | /resources               | create            | 201            |
| PATCH  | /resources/:id           | partial update    | 200            |
| PUT    | /resources/:id           | full replace      | 200            |
| DELETE | /resources/:id           | delete            | 204            |

- Plural, kebab-case nouns (`/order-items`, never `/OrderItems`)
- Nest only one level deep (`/users/:id/orders`)
- Query params for filter/sort/pagination (`?status=active&sort=-createdAt&limit=20&cursor=xyz`)

### 2.2. Response envelope
```json
// Success
{ "data": { ... }, "meta": { "page": 1, "total": 100 } }

// Error
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Email is invalid",
    "details": [{ "field": "email", "issue": "format" }]
  }
}
```

### 2.3. Status code discipline
- 200 OK / 201 Created / 204 No Content
- 400 validation error
- 401 missing or invalid auth
- 403 authenticated but not allowed
- 404 not found
- 409 conflict (duplicate, version conflict)
- 422 business-rule violation
- 429 rate-limited
- 500 actual server bug

### 2.4. Security defaults
- Validate input at the boundary (zod / joi / pydantic). Trust nothing from the client.
- Sanitize output (especially HTML-bearing fields).
- CORS allowlist, never `*`.
- Security headers via Helmet (CSP, HSTS, X-Frame-Options).
- Rate-limit per IP + per user.
- Parameterized SQL queries — never string concatenation.
- Secrets only in env vars. Never hardcode, never log, never commit.
- Passwords with bcrypt/argon2, cost ≥ 12.
- JWT: short-lived access (15m) + refresh token rotation.

### 2.5. Observability defaults
- Structured logs (JSON) with `requestId`, `userId`, `route`, `latencyMs`, `status`.
- Health check endpoint `/healthz` (liveness) and `/readyz` (readiness).
- Capture errors with stack trace + context (Sentry or equivalent).
- Trace heavy endpoints with OpenTelemetry where useful.

---

## Phase 3 — Output format

1. **API contract** (markdown table or OpenAPI spec)
2. **DB schema / migration** (SQL or Prisma schema)
3. **Route handlers** split as routes → controllers → services → repositories
4. **Validation schema** (zod / pydantic)
5. **Test file** (happy path + 1-2 edge cases)
6. **Example curl request** for each endpoint

---

## Phase 4 — Anti-patterns

- ❌ 200 OK with `{ error: ... }` payload — use the correct status code
- ❌ Verbs in URLs (`/getUser`, `/createOrder`)
- ❌ Stack traces leaked to production responses
- ❌ N+1 queries without eager loading
- ❌ Returning every DB column (including password hash, internal flags)
- ❌ No pagination — endpoint returns 100k rows
- ❌ No request/correlation ID in logs
- ❌ Synchronous heavy work in request thread (move to background job)
