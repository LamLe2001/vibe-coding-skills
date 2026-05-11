---
name: i18n-content
description: Internationalization, content management, copywriting workflow. Covers multi-language sites, CMS choice, Vietnamese-specific concerns.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# i18n & Content Skill

> Content is what users actually read. Code without copy is a skeleton. This skill handles translations, the CMS, and the tone.

---

## Phase 0 — When to activate

- "Hỗ trợ tiếng Việt + tiếng Anh"
- "Cho phép quản trị viên đăng bài / sửa nội dung"
- "Phần text trong app — ai viết, ai sửa?"

---

## Phase 1 — Ask the user (in plain Vietnamese)

### 1.1. Ngôn ngữ

- **Câu 1.** Sản phẩm hỗ trợ những ngôn ngữ nào? (Liệt kê theo thứ tự ưu tiên)
- **Câu 2.** Ngôn ngữ mặc định khi người dùng vào lần đầu là gì?
- **Câu 3.** Có cần tự động chọn ngôn ngữ theo trình duyệt người dùng không?
- **Câu 4.** Ai sẽ dịch nội dung sang ngôn ngữ khác? (Bạn tự dịch / thuê dịch / dùng Google Translate tạm / dùng AI)

### 1.2. Quản lý nội dung

- **Câu 5.** Phần nội dung nào thay đổi thường xuyên? (Ví dụ: bài blog, sản phẩm, banner trang chủ, FAQ ...)
- **Câu 6.** Ai sẽ cập nhật nội dung? Họ có biết kỹ thuật không?
- **Câu 7.** Họ muốn cập nhật như thế nào? (Sửa trong file → đẩy code lại / vào một trang quản trị riêng để sửa / sửa trên Google Sheet / sửa trong Notion / sửa trong Wordpress ...)
- **Câu 8.** Có cần lịch sử chỉnh sửa, duyệt nội dung trước khi đăng, hoặc xếp lịch đăng không?
- **Câu 9.** Có nội dung do người dùng tạo ra không? (Bình luận, đánh giá, bài viết) → có cần kiểm duyệt không?

### 1.3. Văn phong

- **Câu 10.** Bạn muốn cách xưng hô với người dùng như thế nào? (Mình - bạn / chúng tôi - quý khách / chúng ta - các bạn / khác)
- **Câu 11.** Tông giọng ra sao? (Trang trọng / thân thiện / vui nhộn / chuyên nghiệp khô khan)
- **Câu 12.** Có những từ / cụm từ nào BẮT BUỘC dùng hoặc TRÁNH dùng không? (Brand guideline về ngôn ngữ)

---

## Phase 2 — i18n implementation

### 2.1. Library choice

| Stack          | Library                                      |
|----------------|----------------------------------------------|
| Next.js        | `next-intl` (preferred) or `next-i18next`    |
| React (SPA)    | `react-i18next` or `lingui`                  |
| Vue            | `vue-i18n`                                   |
| SwiftUI        | Built-in `Localizable.strings` + `String(localized:)` |
| Flutter        | `intl` + ARB files + `flutter_localizations` |

### 2.2. File structure (Next.js + next-intl)
```
messages/
  vi.json
  en.json
  ja.json
```
```json
// messages/vi.json
{
  "home": {
    "hero": {
      "title": "Chào mừng đến với cửa hàng của chúng tôi",
      "cta": "Mua ngay"
    }
  },
  "auth": {
    "login": {
      "title": "Đăng nhập",
      "submit": "Đăng nhập",
      "forgotPassword": "Quên mật khẩu?"
    }
  }
}
```

### 2.3. Key naming convention
- **Hierarchical** by feature: `auth.login.submit`
- **Never use the English copy as the key** (`"Submit": "Submit"`) — when the English changes, you cannot update the others.
- **Stable keys** — content can change, key should not.

### 2.4. Pluralization & gender
Use ICU MessageFormat — supported by next-intl, react-intl, FormatJS:
```
"{count, plural, =0 {Chưa có sản phẩm} one {1 sản phẩm} other {# sản phẩm}}"
```

For Vietnamese, plurals are simple (no plural form) but other languages need it (en has 2, ar has 6).

### 2.5. Right-to-left (Arabic, Hebrew)
- Only if supporting RTL: use `dir="rtl"` on `<html>`.
- Tailwind: `rtl:` variants. Or `logical properties` (`padding-inline-start` not `padding-left`).

### 2.6. Date / number / currency formatting
- Always use `Intl.DateTimeFormat`, `Intl.NumberFormat`, `Intl.RelativeTimeFormat`.
- Vietnamese locale: `vi-VN`. Currency: `VND` (no decimals).
```ts
new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(1500000);
// → "1.500.000 ₫"
```

### 2.7. URL strategy
- `/vi/...` and `/en/...` prefix — SEO-friendly, recommended.
- Domain `vi.app.com` vs `en.app.com` — for fully independent regional sites.
- Cookie-based language → only if SEO is irrelevant.

### 2.8. Vietnamese-specific concerns
- **Diacritics**: ensure database uses UTF-8 (Postgres: `UTF8` encoding by default; MySQL: `utf8mb4`, never plain `utf8`).
- **Sorting**: Vietnamese sort order differs (`a < ă < â < b`). Use `localeCompare('vi')`.
- **Search**: full-text search must handle diacritic-insensitive matching (`đảo` matches `dao`).
  - Postgres: `unaccent` extension + `pg_trgm`.
- **Phone numbers**: Vietnamese format `+84` or `0xxxxxxxxx`. Use `libphonenumber` for validation.
- **Names**: order is `Họ Tên đệm Tên` (Family-Middle-Given) for display. Store as 3 separate fields for sorting and salutation.

---

## Phase 3 — CMS choices

### 3.1. By user technical level

| User level                    | Recommendation                              |
|-------------------------------|---------------------------------------------|
| Non-technical, low budget     | **WordPress** (managed: WP Engine / Kinsta) or **Webflow** |
| Non-technical, modern         | **Sanity** / **Storyblok** / **Contentful** (headless) |
| Slight technical comfort      | **Strapi** (self-hosted, open source)       |
| Developer-friendly            | **Markdown files in Git** + MDX + Next.js   |
| Spreadsheet-loving            | **Google Sheets** as CMS via API            |

### 3.2. Headless CMS for marketing + blog
- **Sanity** — best DX, generous free tier (3 users, unlimited content).
- **Storyblok** — visual editor, good for marketing teams.
- **Contentful** — enterprise, expensive.
- **Payload CMS** — self-hosted, code-first, free.
- **Directus** — self-hosted, DB-first.

### 3.3. Avoid mixing
Do not store marketing copy in the same DB as your transactional data. Headless CMS for marketing/blog; Postgres for product data.

---

## Phase 4 — Translation workflow

### 4.1. With professional translators
1. Developer adds new keys with **Vietnamese values only**.
2. Export keys missing translation → send to translator (XLIFF or CSV).
3. Translator returns translations.
4. Import back → review → commit.
5. Tools: **Crowdin**, **Lokalise**, **Phrase** — translation management systems with workflow.

### 4.2. With AI fallback
- New keys → run through `gpt-4o-mini` or Claude with brand glossary.
- Mark AI translations as `needs-review`.
- Human reviews before launch.

### 4.3. Glossary
Maintain a **bilingual glossary** of brand-specific terms — names, taglines, product features. Translators and AI both follow it.

```
Product name:      "Lemon Squeezy"  (do not translate)
Brand tagline:     "Make it easy"   →  "Đơn giản hoá mọi thứ"
"Subscribe":       →  "Đăng ký nhận tin"  (NOT "Thuê bao")
"Account":         →  "Tài khoản"
"Subscription":    →  "Gói dịch vụ" (NOT "Sự thuê bao")
```

---

## Phase 5 — Copywriting checklist (Vietnamese)

- [ ] Xưng hô nhất quán trong toàn app
- [ ] Không dùng tiếng Anh khi tiếng Việt có từ tương đương phổ thông (`email` được, `subscription` thì dùng `gói`)
- [ ] Câu thông báo lỗi không đổ lỗi cho người dùng — "Có lỗi, thử lại nhé" thay vì "Bạn nhập sai"
- [ ] Câu lệnh action ngắn gọn: "Lưu" thay vì "Lưu thông tin"
- [ ] Empty state có lời gợi mở: "Chưa có gì ở đây — thử thêm sản phẩm đầu tiên"
- [ ] Loading state: "Đang tải ..." chứ không bỏ trống
- [ ] Nút huỷ luôn bên trái, nút xác nhận luôn bên phải (Apple HIG)
- [ ] Số đếm: dùng dấu chấm phân tách hàng nghìn (`1.000.000` không `1,000,000`)
- [ ] Ngày tháng: `dd/MM/yyyy` (không `MM/dd/yyyy`)

---

## Phase 6 — Anti-patterns

- ❌ Hardcoding strings in components: `<button>Đăng nhập</button>`
- ❌ Using English copy as the translation key
- ❌ Translating one screen, forgetting another → ngôn ngữ lẫn lộn
- ❌ Date / number formatted with `toString()` instead of `Intl`
- ❌ Storing translations in DB when they belong in version control (or vice versa)
- ❌ Auto Google-Translate the whole site without human review — produces nonsense in any non-trivial copy
- ❌ Mixing tone: "Quý khách" in one paragraph, "Bạn" in the next
- ❌ Vietnamese without proper UTF-8 encoding → "Chào b?n"
- ❌ Diacritic-sensitive search → user types `dao` and gets nothing
