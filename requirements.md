---
name: requirements
description: Break a confirmed Project Brief into concrete user stories, screen list, and acceptance criteria. Runs right after project-kickoff.md.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# Requirements Skill

> Turn a fuzzy brief into a precise, testable list of stories so designers and developers know exactly what to build.

---

## Phase 0 — When to activate

- After `project-kickoff.md` produced a confirmed Project Brief.
- When the user says "thêm tính năng X" mid-project.
- When the team is unclear what "done" looks like.

---

## Phase 1 — Ask the user (in plain Vietnamese)

For each MVP feature in the brief, walk the user through a "day in the life" of the user persona.

- **Câu 1.** Hãy hình dung một người dùng điển hình. Họ mở trang / app này lần đầu tiên — họ thấy gì?
- **Câu 2.** Bước tiếp theo họ làm gì? Họ phải đăng ký, đăng nhập, hay vào dùng được luôn?
- **Câu 3.** Mục tiêu cuối cùng của họ là gì trong lần truy cập đó? (Ví dụ: mua được sản phẩm / đặt được lịch / xem được thông tin / liên hệ thành công)
- **Câu 4.** Trên đường đi tới mục tiêu đó, họ có thể gặp khó khăn gì? (Ví dụ: quên mật khẩu, hết hàng, mạng yếu, không biết chọn gì)
- **Câu 5.** Có những việc gì người dùng phải làm thường xuyên (mỗi ngày / mỗi tuần)? Cần làm nhanh nhất có thể.
- **Câu 6.** Có việc gì người dùng chỉ làm 1 lần (như cài đặt ban đầu)? Có thể chậm hơn một chút nhưng phải đầy đủ.

> Repeat per persona if the system has multiple user types (e.g. khách hàng + quản trị viên).

---

## Phase 2 — User story format

Each story follows the standard form, with explicit **acceptance criteria** in Vietnamese (so the user can verify) and tagged English ID (for the dev team):

```
## US-001 — Đăng ký tài khoản mới

**Là** một khách truy cập chưa có tài khoản,
**Tôi muốn** đăng ký nhanh bằng email,
**Để** lưu được giỏ hàng và xem lại đơn đã đặt.

### Tiêu chí hoàn thành (Acceptance Criteria)

- [ ] Có ô nhập email và mật khẩu trên trang đăng ký
- [ ] Email không hợp lệ → hiện thông báo lỗi đỏ ngay bên dưới ô
- [ ] Mật khẩu < 8 ký tự → không cho bấm nút Đăng ký
- [ ] Email đã tồn tại → hiện thông báo "Email này đã được dùng, bạn có muốn đăng nhập không?"
- [ ] Đăng ký thành công → tự động đăng nhập và chuyển về trang chủ
- [ ] Đăng ký thành công → nhận được email chào mừng trong vòng 1 phút

### Ưu tiên
🔴 P0 — Bắt buộc cho MVP

### Liên quan
- Phụ thuộc: chưa có
- Mở khoá: US-002 (đăng nhập), US-005 (quên mật khẩu)
```

### Priority labels

| Label | Meaning                                              |
|-------|------------------------------------------------------|
| 🔴 P0 | MVP — must ship in v1. Without it, the product fails. |
| 🟠 P1 | Should ship soon after launch                        |
| 🟡 P2 | Nice to have, schedule later                         |
| ⚪ P3 | Idea parking lot                                     |

---

## Phase 3 — Output deliverables

After interviewing, produce three artifacts:

### 3.1. Screen list
A flat list of every screen + 1-line purpose.

```
| Screen ID | Tên màn hình       | Mục đích                                  |
|-----------|--------------------|-------------------------------------------|
| SC-001    | Trang chủ           | Giới thiệu sản phẩm + CTA chính            |
| SC-002    | Đăng ký             | Tạo tài khoản mới                          |
| SC-003    | Đăng nhập           | Đăng nhập, link sang Quên mật khẩu         |
| SC-004    | Quên mật khẩu       | Nhập email để nhận link đặt lại            |
| SC-005    | Danh sách sản phẩm  | Xem + lọc + tìm kiếm sản phẩm              |
| SC-006    | Chi tiết sản phẩm   | Xem thông tin + thêm vào giỏ               |
| SC-007    | Giỏ hàng            | Xem giỏ + sửa số lượng                     |
| SC-008    | Thanh toán          | Nhập địa chỉ + chọn phương thức trả        |
| SC-009    | Đơn hàng của tôi    | Lịch sử đơn + trạng thái                   |
| SC-010    | Hồ sơ cá nhân       | Sửa thông tin, đổi mật khẩu                |
```

### 3.2. User story backlog
All stories grouped by epic:

```
EPIC 1 — Tài khoản
  US-001 đăng ký
  US-002 đăng nhập
  US-003 đăng xuất
  US-004 đổi mật khẩu
  US-005 quên mật khẩu

EPIC 2 — Mua hàng
  US-010 tìm kiếm sản phẩm
  US-011 thêm vào giỏ
  ...
```

### 3.3. State map (per screen)
For each screen, list its possible states:

```
SC-005 (Danh sách sản phẩm) — possible states
  • Loading        — khi đang tải lần đầu (skeleton)
  • Empty          — không có sản phẩm nào ("Chưa có sản phẩm")
  • No-result      — có lọc nhưng không khớp ("Không tìm thấy sản phẩm phù hợp")
  • Error          — lỗi mạng / server ("Có lỗi xảy ra, thử lại")
  • Success        — danh sách thường
  • Pagination     — đang tải trang tiếp theo
```

> Designers and devs must handle every state, not just "Success".

---

## Phase 4 — Definition of Done (project-level)

A feature is "done" when ALL of the following are true:

- [ ] All acceptance criteria pass
- [ ] All UI states handled (loading / empty / error / success)
- [ ] Works on smallest target device (e.g. iPhone SE, 375px wide)
- [ ] Works on largest target device (e.g. 1920px desktop)
- [ ] Accessible by keyboard
- [ ] No console errors on happy path
- [ ] Tests pass (unit + the relevant integration)
- [ ] Reviewed via `code-review.md`
- [ ] Vietnamese copy proofread (no typo)
- [ ] Loading time on 4G < 3 seconds for the screen's critical path

---

## Phase 5 — Anti-patterns

- ❌ Writing stories without acceptance criteria — "done" becomes negotiable
- ❌ One story covering 5 screens — split it
- ❌ Acceptance criteria phrased as implementation ("dùng useState để ...") — criteria describe **observable behaviour**
- ❌ Skipping the state map — bugs come from unhandled states
- ❌ Letting MVP scope creep — anything new defaults to P1 or P2
- ❌ Writing stories in English when the user is Vietnamese — they can't verify
