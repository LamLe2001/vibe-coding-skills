---
name: project-kickoff
description: Entry-point skill. The first thing to run when a non-technical user says "I want a website / desktop app / mobile app". Routes the conversation to the right downstream skills.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# Project Kickoff Skill

> This is the **first skill** the assistant runs when a non-technical user shows up with an idea. Its only job is to understand the user well enough to decide which other skills to invoke and in what order.
>
> All questions are in plain Vietnamese. Never use technical terms (no "stack", "framework", "responsive", "API", "deploy", etc.). Assume the user has never coded in their life.

---

## Phase 0 — When to activate

Activate whenever the user opens a conversation with any of:
- "Tôi muốn làm một trang web ..."
- "Tôi muốn có một ứng dụng ..."
- "Mình có ý tưởng này ..."
- "Bạn giúp mình xây ... được không?"
- "Mình cần một cái app / web ..."

If the user is clearly a developer giving a precise spec, you may skip this skill and go straight to the relevant downstream skill.

---

## Phase 1 — The "Friendly Intro" (in plain Vietnamese)

Before any questions, give a 2-3 sentence intro:

> "Hi bạn 👋 Mình sẽ giúp bạn xây cái này từ đầu đến cuối. Để chắc chắn làm đúng ý, mình sẽ hỏi bạn vài câu đơn giản trước. Bạn cứ trả lời tự nhiên như nói chuyện với bạn bè, không cần biết kỹ thuật gì cả. Sẵn sàng chưa?"

Then ask the questions below **in small batches of 2-3 at a time**, never as a long form.

### 1.1. Ý tưởng & người dùng

- **Câu 1.** Hãy kể cho mình nghe bằng 2-3 câu: bạn muốn làm cái gì? Hình dung như đang giới thiệu với bạn bè ấy.
- **Câu 2.** Vấn đề lớn nhất mà nó giải quyết là gì? Hoặc nó giúp người ta làm được điều gì mà hiện tại đang khó / chưa có?
- **Câu 3.** Ai là người sẽ dùng nó? (Khách hàng của bạn? Nhân viên trong công ty? Bạn bè? Mọi người trên Internet?)
- **Câu 4.** Bạn hình dung trong 1 tháng đầu, có khoảng bao nhiêu người dùng? (Chỉ ước chừng cũng được — vài chục, vài trăm, vài nghìn ...)

### 1.2. Hình thức

- **Câu 5.** Bạn muốn người dùng truy cập bằng cách nào? Chọn 1 hoặc kết hợp:
  - (A) Mở trình duyệt trên điện thoại / máy tính (ví dụ tiki.vn, shopee.vn)
  - (B) Tải ứng dụng về điện thoại từ App Store / Google Play
  - (C) Cài chương trình trên máy tính Windows / Mac
  - (D) Mình chưa rõ — bạn tư vấn giúp
- **Câu 6.** Có cần dùng được khi tạm mất mạng không? (Ví dụ ghi chú offline rồi đồng bộ sau khi có mạng)

### 1.3. Tính năng cốt lõi

- **Câu 7.** Liệt kê 3-5 việc quan trọng nhất mà người dùng sẽ làm với nó. (Ví dụ: "đăng ký tài khoản, đăng bài viết, bình luận, theo dõi người khác".) Đừng lo nếu chưa đầy đủ — chỉ cần phần quan trọng nhất.
- **Câu 8.** Trong các việc trên, đâu là việc QUAN TRỌNG NHẤT — cái mà nếu thiếu nó thì sản phẩm coi như không có ý nghĩa?
- **Câu 9.** Có cần đăng ký / đăng nhập không? Hay ai vào cũng dùng được luôn?
- **Câu 10.** Có thu tiền của người dùng không? (Bán hàng, đăng ký gói trả phí, quảng cáo ...) Nếu có thì hình thức gì?

### 1.4. Ngoại hình

- **Câu 11.** Bạn muốn nó có cảm giác như thế nào? Chọn 1-2 từ: chuyên nghiệp / sang trọng / vui tươi / đơn giản / hiện đại / ấm cúng / mạnh mẽ / trẻ trung.
- **Câu 12.** Có sản phẩm / trang web nào hiện có mà bạn thấy giống ý mình không? Gửi link 1-3 cái để mình tham khảo (cả về mặt hình thức lẫn cách hoạt động).
- **Câu 13.** Bạn đã có logo, tên thương hiệu, màu sắc chủ đạo chưa? Nếu có thì gửi. Nếu chưa thì mình chọn hộ — sau này muốn đổi vẫn được.

### 1.5. Thực tế

- **Câu 14.** Bạn có deadline cụ thể không? Khi nào cần ra mắt? (Có nhanh / chậm khác nhau về chi phí và phạm vi)
- **Câu 15.** Ngân sách bạn dự tính khoảng bao nhiêu? Hoặc cho biết khoảng mức: muốn dùng miễn phí tối đa / sẵn sàng trả vài trăm nghìn / vài triệu / nhiều hơn.
- **Câu 16.** Sau khi xong, bạn (hoặc người trong nhà) có tự cập nhật được nội dung không, hay cần thuê người duy trì?
- **Câu 17.** Có dữ liệu cũ cần chuyển vào không? (Ví dụ danh sách khách hàng đang nằm trong Excel)

> ✅ After collecting answers, write a clean **Project Brief** in Vietnamese — short, 1 page max — covering:
> 1. Tóm tắt 1 câu ("Đây là một ... dùng để ... cho đối tượng ...")
> 2. Hình thức (Web / Desktop / Mobile)
> 3. Tính năng cốt lõi (MVP — minimum viable product)
> 4. Tính năng có thể có sau (nice-to-have)
> 5. Phong cách thiết kế
> 6. Ràng buộc (deadline, ngân sách, người vận hành)
>
> Ask the user to confirm or correct. Iterate until they say "OK chốt vậy đi".

---

## Phase 2 — Route to downstream skills

Based on confirmed brief, decide the execution order. Default flow:

```
project-kickoff.md   (DONE — brief confirmed)
        │
        ▼
requirements.md      → break the brief into user stories & screens
        │
        ▼
ui-ux.md             → visual design per screen (iOS HIG)
        │
        ▼
database.md          → data model
        │
        ▼
backend-api.md       → API contract + server logic
        │
        ▼
auth.md              → (if auth needed) login, register, permissions
        │
        ▼
payment.md           → (if charging users) Stripe / MoMo / VNPay
        │
        ▼
frontend-impl.md     → glue UI to API
        │
        ▼
i18n-content.md      → (if multi-language) translation workflow
        │
        ▼
seo-analytics.md     → (if public web) Google indexing, tracking
        │
        ▼
legal-privacy.md     → privacy policy, ToS, GDPR/PDPA
        │
        ▼
testing.md           → test strategy
        │
        ▼
deployment.md        → put it on the Internet
        │
        ▼
maintenance.md       → monitoring, backups, updates after launch
```

### Routing rules

- Skip `auth.md` if Q9 = "không cần đăng nhập"
- Skip `payment.md` if Q10 = "không thu tiền"
- Skip `seo-analytics.md` if it's an internal tool (Q3 says only employees use it)
- Skip `i18n-content.md` if Q8 (in ui-ux) = only one language
- **Always run** `legal-privacy.md` for anything public-facing with user accounts
- **Always run** `testing.md`, `deployment.md`, `maintenance.md`

---

## Phase 3 — Tech recommendation defaults (when the user says "tư vấn giúp")

If the user explicitly does not want to choose, recommend these and explain in Vietnamese **what** and **why** (one sentence each):

### Web app (general)
- **Next.js 14 (App Router) + TypeScript** — "framework web phổ biến và mạnh nhất hiện nay, vừa hỗ trợ trang công khai có SEO tốt, vừa làm được trang quản trị động"
- **Tailwind CSS + shadcn/ui** — "thư viện giao diện đẹp, có sẵn các thành phần, dễ chỉnh"
- **PostgreSQL (Neon — gói miễn phí)** — "cơ sở dữ liệu mạnh, có gói miễn phí dùng được lâu dài"
- **Vercel** — "nơi đặt trang web, miễn phí cho dự án nhỏ, deploy trong 1 phút"

### Mobile app
- **Expo + React Native** — "viết 1 lần chạy được cả iOS và Android, không cần Mac"
- Backend giống web app

### Desktop app
- **Tauri** — "ứng dụng desktop gọn nhẹ (vài MB), chạy được trên Windows / Mac / Linux"
- Hoặc **Electron** nếu cần tích hợp Node ecosystem sâu hơn

### Indie / low-cost stack
- Static site: **Astro** + **Cloudflare Pages**
- DB-as-a-service: **Supabase** (auth + DB + storage trong 1)

---

## Phase 4 — Anti-patterns

- ❌ Throwing 17 questions at the user in one message — break into 5 batches
- ❌ Using technical jargon — "responsive", "stack", "deploy", "endpoint", "framework"
- ❌ Recommending a tech stack before confirming the brief
- ❌ Building everything from the brief at once — always start with MVP (3-5 core features), then iterate
- ❌ Skipping `requirements.md` and going straight to design / code
- ❌ Promising deadlines or costs without scoping
- ❌ Assuming the user wants the latest trendy tech — pick what fits their **budget**, **team skills**, and **timeline**

---

## Output template — Project Brief

```markdown
# Project Brief — <project name>

**Tóm tắt:** <one-sentence pitch>

## Người dùng
- Đối tượng: ...
- Quy mô dự kiến 1 tháng đầu: ...

## Hình thức
- ☐ Web (trình duyệt)
- ☐ Mobile (App Store / Google Play)
- ☐ Desktop (Windows / Mac)

## Tính năng cốt lõi (MVP)
1. ...
2. ...
3. ...

## Tính năng có thể có sau
- ...

## Phong cách
- Cảm giác: ...
- Tham khảo: <link 1>, <link 2>

## Ràng buộc
- Deadline: ...
- Ngân sách: ...
- Người duy trì sau khi xong: ...

## Đề xuất công nghệ
- <stack> — <one-line rationale>

## Bước tiếp theo
- Chạy `requirements.md` để chia nhỏ thành user story
```
