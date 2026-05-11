---
name: ui-ux
description: UI/UX design skill for Web / Desktop / Mobile following Apple iOS Human Interface Guidelines. Must run the user-interview phase (in Vietnamese, plain language) before any coding.
type: skill
platform: web | desktop | mobile (iOS-style)
version: 1.1.0
last_updated: 2026-05-11
---

# UI/UX Skill — iOS Human Interface Guidelines Style

> **Goal:** Before generating any UI code, the assistant **MUST** complete the user-interview in Phase 1 (questions are written in plain Vietnamese — no jargon). The final design follows Apple iOS HIG: clarity, deference, depth.
>
> **Golden rule:** Do not write a single line of UI code until Phase 1 questions are answered and the brief is confirmed.

---

## Phase 0 — When to activate

Activate when the user asks for anything related to the **visual layer**:
- "Thiết kế giao diện cho ..."
- "Làm web / app / desktop / điện thoại cho ..."
- "Tạo trang / màn hình / form ..."
- "Vẽ giao diện ..." / "design UI cho ..."

If the request is purely backend/logic, use `backend-api.md` instead.

---

## Phase 1 — Ask the user (mandatory, **in plain Vietnamese**)

Ask questions in plain everyday Vietnamese. Avoid jargon like "stack", "framework", "responsive", "i18n", "design system". Speak as if to a friend who does not code. You may group 2-3 related questions per turn, but **never skip and never assume**.

### 1.1. Bối cảnh & mục tiêu

- **Câu 1.** Bạn muốn làm cái gì vậy? (Một trang web để mọi người truy cập? Một ứng dụng cài trên máy tính? Một ứng dụng dùng trên điện thoại?)
- **Câu 2.** Ai sẽ là người dùng chính? Họ khoảng bao nhiêu tuổi và thường dùng điện thoại / máy tính có giỏi không?
- **Câu 3.** Mục đích chính của cái này là gì? (Bán hàng? Giới thiệu công ty? Cho người ta đặt lịch? Quản lý nội bộ? Chơi cho vui?)
- **Câu 4.** Bạn đã có logo, màu sắc thương hiệu, hay font chữ riêng chưa? Nếu có thì gửi cho mình. Nếu chưa thì mình dùng kiểu mặc định của Apple cho đẹp và an toàn — bạn đồng ý không?

### 1.2. Nội dung & màn hình

- **Câu 5.** Bạn hình dung sẽ có những trang / màn hình nào? (Ví dụ: trang chủ, danh sách sản phẩm, trang chi tiết, liên hệ, đăng nhập ...). Nếu chưa rõ thì mô tả flow: người dùng vào sẽ thấy gì đầu tiên, rồi bấm gì, rồi đi đâu tiếp?
- **Câu 6.** Có cần chế độ nền tối (giao diện màu đen, nhẹ mắt vào ban đêm) không?
- **Câu 7.** Người dùng sẽ chủ yếu xem trên điện thoại, máy tính, hay cả hai? Cái nào quan trọng hơn?
- **Câu 8.** Có cần nhiều ngôn ngữ không? (Chỉ tiếng Việt, hay có cả tiếng Anh / ngôn ngữ khác?)

### 1.3. Cảm xúc & phong cách

- **Câu 9.** Bạn muốn cảm giác chung khi nhìn vào nó như thế nào? Chọn 1-2 từ: chuyên nghiệp / sang trọng / vui tươi / đơn giản / hiện đại / ấm cúng / mạnh mẽ.
- **Câu 10.** Có trang web / app nào mà bạn thích nhìn và muốn na ná vậy không? Gửi link để mình xem.

### 1.4. Ràng buộc thực tế

- **Câu 11.** Bạn có deadline cụ thể không? Khi nào cần ra mắt?
- **Câu 12.** Ngân sách khoảng bao nhiêu (để mình chọn giải pháp phù hợp, ví dụ dùng tool miễn phí hay trả phí)?
- **Câu 13.** Sau khi xong, bạn có người tự cập nhật nội dung không, hay cần ai đó duy trì?

> ✅ After getting answers, summarize the **Design Brief** in 3-5 lines (in Vietnamese for the user) and ask for confirmation before moving to Phase 2.

---

## Phase 2 — Apply iOS Human Interface Guidelines

After the brief is confirmed, design according to HIG principles.

### 2.1. Three core principles

1. **Clarity** — Legible text at every size. Precise icons. Subtle decoration. Functionality is obvious.
2. **Deference** — UI helps users understand and interact with content; it never competes with content.
3. **Depth** — Distinct visual layers and realistic motion convey hierarchy and bring life.

### 2.2. Design tokens

#### Color system (Light)
```
--system-background:        #FFFFFF
--secondary-background:     #F2F2F7
--tertiary-background:      #FFFFFF
--label-primary:            #000000
--label-secondary:          rgba(60,60,67,0.60)
--label-tertiary:           rgba(60,60,67,0.30)
--separator:                rgba(60,60,67,0.29)
--system-blue:              #007AFF   /* primary action */
--system-green:             #34C759   /* success */
--system-red:               #FF3B30   /* destructive */
--system-orange:            #FF9500   /* warning */
--system-yellow:            #FFCC00
--system-pink:              #FF2D55
--system-purple:            #AF52DE
--system-teal:              #5AC8FA
--system-indigo:            #5856D6
```

#### Color system (Dark)
```
--system-background:        #000000
--secondary-background:     #1C1C1E
--tertiary-background:      #2C2C2E
--label-primary:            #FFFFFF
--label-secondary:          rgba(235,235,245,0.60)
--label-tertiary:           rgba(235,235,245,0.30)
--separator:                rgba(84,84,88,0.65)
--system-blue:              #0A84FF
--system-green:             #30D158
--system-red:               #FF453A
```

#### Typography (SF Pro / system font)
```
font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "SF Pro Display",
             "Helvetica Neue", Helvetica, Arial, sans-serif;
```

| Style         | Size | Weight   | Line Height | Letter Spacing |
|---------------|------|----------|-------------|----------------|
| Large Title   | 34   | 700 Bold | 41          | 0.37           |
| Title 1       | 28   | 700 Bold | 34          | 0.36           |
| Title 2       | 22   | 700 Bold | 28          | 0.35           |
| Title 3       | 20   | 600 Semi | 25          | 0.38           |
| Headline      | 17   | 600 Semi | 22          | -0.41          |
| Body          | 17   | 400 Reg  | 22          | -0.41          |
| Callout       | 16   | 400 Reg  | 21          | -0.32          |
| Subhead       | 15   | 400 Reg  | 20          | -0.24          |
| Footnote      | 13   | 400 Reg  | 18          | -0.08          |
| Caption 1     | 12   | 400 Reg  | 16          | 0              |
| Caption 2     | 11   | 400 Reg  | 13          | 0.07           |

#### Spacing (multiples of 4)
```
--space-1: 4    --space-2: 8    --space-3: 12   --space-4: 16
--space-5: 20   --space-6: 24   --space-8: 32   --space-10: 40
--space-12: 48  --space-16: 64
```

#### Corner radius
```
--radius-sm: 6      /* chips, badges */
--radius-md: 10     /* buttons, inputs */
--radius-lg: 14     /* cards (iOS 17+) */
--radius-xl: 20     /* modals, sheets */
--radius-full: 9999 /* pill */
```

#### Shadow / elevation
```
--shadow-sm: 0 1px 2px  rgba(0,0,0,0.04);
--shadow-md: 0 4px 12px rgba(0,0,0,0.08);
--shadow-lg: 0 12px 32px rgba(0,0,0,0.12);
```

#### Motion
```
--ease-standard:   cubic-bezier(0.4, 0.0, 0.2, 1);
--ease-decelerate: cubic-bezier(0.0, 0.0, 0.2, 1);
--ease-accelerate: cubic-bezier(0.4, 0.0, 1, 1);
--duration-fast:   200ms;
--duration-normal: 300ms;
--duration-slow:   500ms;
```

### 2.3. Component library

#### Navigation bar
- Height: 44 (compact) / 96 (large title)
- Background: blur (`backdrop-filter: blur(20px) saturate(180%)`)
- Title centered (compact) or left-aligned large
- Action buttons: text-only in `--system-blue`, no border

#### Tab bar (bottom)
- Height: 49 + safe area
- Max 5 tabs
- Icon 25×25, label 10 caption
- Active: `--system-blue`

#### Buttons
- **Filled (primary):** bg `--system-blue`, white text, radius 10, height 50, weight 600
- **Tinted:** bg `rgba(0,122,255,0.15)`, text `--system-blue`
- **Plain:** text only, `--system-blue`
- **Destructive:** uses `--system-red`
- **Minimum touch target: 44×44** (strict HIG rule)

#### Lists / cells
- Background: `--secondary-background`
- Heights: 44 default, 60 subtitle, 88 detail
- Chevron `›` for navigation cells
- Separator inset-left 16 (60 when leading icon/avatar)

#### Inputs
- Height 44, padding 12×16
- Background `--tertiary-background`
- Border 1px `--separator` (rest), `--system-blue` (focus)
- Radius 10
- Label: caption 1 above, `--label-secondary`

#### Modal / sheet
- Rounded top 20, drag indicator 36×5 top-center
- Detents: medium (50%), large (90%)
- Overlay: `rgba(0,0,0,0.4)`

#### Cards
- Background `--tertiary-background`
- Radius 14, padding 16, shadow `--shadow-md`
- Title: Headline 17/600. Body: 17/400.

### 2.4. Adaptation across platforms

| Platform                  | Adjustment |
|---------------------------|-----------|
| **Web**                   | Keep tokens. Container max-width 1200. Tab bar becomes top nav. Touch target may shrink to 36 on desktop but stays 44 on mobile breakpoint. |
| **Desktop (Electron/Tauri)** | Custom title bar in macOS style (traffic lights left). Sidebar left, content right. Font scale +1 because viewing distance is greater. |
| **Android**               | Use Cupertino widgets (Flutter) for consistency, or map tokens to Material 3 equivalents. |

---

## Phase 3 — Output format

When generating code, deliver in this order:

1. **Design Brief recap** (final confirmation)
2. **Wireframe** (ASCII or simple text) for one key screen
3. **Design tokens** as CSS variables / Tailwind config / SwiftUI theme
4. **Component code** (split clearly per file)
5. **Usage example** (composing components into a screen)
6. **Accessibility notes**

---

## Phase 4 — Accessibility checklist (mandatory)

- [ ] Text contrast ≥ 4.5:1, UI component contrast ≥ 3:1 (WCAG AA)
- [ ] Touch targets ≥ 44×44 on mobile
- [ ] Dynamic Type supported (use rem/em, not fixed px for text)
- [ ] Every image/icon has `alt` / `aria-label`
- [ ] Focus state is visible (2px `--system-blue` ring, offset 2px)
- [ ] Keyboard navigation works (sensible Tab order)
- [ ] `prefers-reduced-motion` disables animation
- [ ] Dark mode tested

---

## Phase 5 — Anti-patterns to avoid

- ❌ Multiple competing accent colors (HIG prefers one)
- ❌ Heavy borders and shadows (HIG prefers subtle)
- ❌ Custom display font when not required by brand
- ❌ Tab bar with more than 5 items
- ❌ Buttons shorter than 44px
- ❌ Full-screen modal with no obvious exit
- ❌ Text on an image without overlay / gradient — kills contrast
- ❌ Infinite spinner with no skeleton or progress
- ❌ "Something went wrong" — always state the reason and the next action

---

## Phase 6 — Workflow

```
USER REQUEST
   │
   ▼
Phase 1: 13 Vietnamese plain-language questions
   │
   ▼
Design Brief  ──►  user confirms ──►  Phase 2 (HIG tokens + components)
                                          │
                                          ▼
                                     Phase 3 (code output)
                                          │
                                          ▼
                                     Phase 4 (a11y audit)
                                          │
                                          ▼
                                     Deliver + iterate
```

---

## References

- Apple Human Interface Guidelines — https://developer.apple.com/design/human-interface-guidelines
- SF Symbols — https://developer.apple.com/sf-symbols/
- WCAG 2.2 — https://www.w3.org/TR/WCAG22/

> **Final note:** This skill is a blueprint. Each project may override tokens (brand color, custom typography). Always confirm overrides with the user before applying defaults.
