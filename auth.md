---
name: auth
description: Authentication & authorization. Covers email/password, OAuth (Google/Facebook), OTP, sessions, JWT, RBAC, password reset, email verification.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# Auth Skill

> Authentication is one of the most common sources of security vulnerabilities. Slow down, ask the right questions, follow proven patterns. Never roll a custom crypto scheme.

---

## Phase 0 — When to activate

- "Cần đăng nhập / đăng ký"
- "Thêm chức năng đăng nhập bằng Google"
- "Phân quyền cho người dùng"
- "Quên mật khẩu / đặt lại mật khẩu"
- "Xác thực 2 lớp / OTP"

---

## Phase 1 — Ask the user (in plain Vietnamese)

### 1.1. Hình thức đăng nhập

- **Câu 1.** Bạn muốn người dùng đăng nhập bằng cách nào? (Có thể chọn nhiều)
  - (A) Email + mật khẩu
  - (B) Số điện thoại + mã OTP (SMS / Zalo)
  - (C) Đăng nhập bằng Google
  - (D) Đăng nhập bằng Facebook
  - (E) Đăng nhập bằng Apple (bắt buộc nếu có app iOS)
  - (F) Magic link (gửi 1 link qua email, bấm vào là vào)
- **Câu 2.** Có cần xác thực email sau khi đăng ký không? (Bấm vào link trong mail để kích hoạt tài khoản)
- **Câu 3.** Có cần xác thực 2 lớp (2FA) không? (Mỗi lần đăng nhập phải nhập thêm 1 mã từ điện thoại)

### 1.2. Phân quyền

- **Câu 4.** Có mấy loại người dùng khác nhau? (Ví dụ: khách hàng, nhân viên, quản trị viên — mỗi loại làm được những việc khác nhau)
- **Câu 5.** Mỗi loại được làm những gì và KHÔNG được làm gì? Liệt kê cụ thể (ví dụ: "quản trị viên xoá được bài, khách hàng chỉ xoá bài của chính mình")

### 1.3. Vận hành

- **Câu 6.** Người dùng giữ trạng thái đăng nhập trong bao lâu? (1 ngày / 1 tuần / 1 tháng / mãi mãi cho đến khi đăng xuất)
- **Câu 7.** Có cho phép đăng nhập trên nhiều thiết bị cùng lúc không? Hay đăng nhập máy mới sẽ tự đăng xuất máy cũ?
- **Câu 8.** Khi nào thì tự bắt đăng nhập lại? (Sau X phút không tương tác / khi đổi mật khẩu / không bao giờ)

> ✅ Summarize auth model + permission matrix and ask for confirmation.

---

## Phase 2 — Design principles

### 2.1. Choose the right provider tier

| User base size  | Recommended approach                                          |
|-----------------|---------------------------------------------------------------|
| < 1k users      | Roll your own with battle-tested libs (NextAuth, Lucia, Clerk free) |
| 1k - 100k       | Managed: **Clerk** / **Auth0** / **Supabase Auth** / **Firebase Auth** |
| > 100k          | Managed + custom — Clerk Pro / Auth0 / WorkOS for enterprise SSO |

> For Vietnamese projects with SMS OTP, prefer providers that integrate with **eSMS, Speedsms, Twilio Vietnam**, or use **Firebase Phone Auth**.

### 2.2. Password rules
- Minimum 8 characters. Encourage 12+.
- Do not enforce complex symbol rules — they hurt UX and security (NIST SP 800-63B).
- Compare against a **breached-password list** (e.g. HaveIBeenPwned API) at sign-up time.
- Hash with **bcrypt** (cost ≥ 12) or **argon2id**.
- Never store, log, or email the password.

### 2.3. Session strategy

| Strategy            | Pros                                          | Cons                                  | Use when                          |
|---------------------|-----------------------------------------------|---------------------------------------|-----------------------------------|
| **Session cookie**  | Easy revoke, secure-by-default                | Requires session store (DB / Redis)   | Default for web apps              |
| **JWT (stateless)** | No DB lookup per request                      | Hard to revoke, replay risk           | Microservice / mobile API         |
| **JWT + Refresh**   | Short access (15m) + rotated refresh (7d)     | More moving parts                     | Mobile apps, native desktop       |

Cookie defaults: `HttpOnly`, `Secure`, `SameSite=Lax`, `Path=/`.

### 2.4. Token rotation
- Access token: 15 minutes
- Refresh token: 7-30 days, **single-use** (rotated on each refresh)
- Detect refresh token reuse → revoke entire family

### 2.5. Email verification flow
1. User signs up → row in DB with `email_verified_at = NULL`
2. Generate token (signed, expires in 24h, single-use)
3. Send email with link `https://app.com/verify?token=...`
4. Click link → set `email_verified_at = now()`, invalidate token
5. Unverified users have limited functionality (depends on product)

### 2.6. Password reset flow
1. User submits email → respond with success regardless (to prevent email enumeration)
2. If email exists, generate token (signed, expires in 1h, single-use)
3. Send email with link `https://app.com/reset?token=...`
4. Click link → form to set new password
5. Submit → update password hash, **invalidate all sessions** for that user, send "password changed" notification email
6. Rate-limit reset requests: 3 / hour / email

### 2.7. RBAC (Role-Based Access Control)
Simple model — works for 90% of cases:

```
users        roles            permissions
─────        ─────            ───────────
id           id               id
email   →    name (admin,     name (post.create,
             editor, user)         post.delete, ...)

user_roles (user_id, role_id)
role_permissions (role_id, permission_id)
```

For more complex scenarios use **ABAC** (Attribute-Based) or **ReBAC** (Relationship-Based, e.g. SpiceDB).

### 2.8. Authorization checks
- **Authentication** answers "who are you?"
- **Authorization** answers "are you allowed to touch THIS resource?"
- Always check both. Common bug: checking only "is logged in" without checking ownership.

```ts
// ❌ wrong
if (req.user) return Post.delete(req.params.id);

// ✅ correct
const post = await Post.findById(req.params.id);
if (!post) return 404;
if (post.authorId !== req.user.id && !req.user.hasRole('admin')) return 403;
return Post.delete(post.id);
```

### 2.9. OAuth (Google / Facebook / Apple)
- Use a battle-tested lib: **NextAuth / Auth.js**, **Lucia**, **Passport**, **Firebase Auth**.
- Always validate the `state` parameter to prevent CSRF.
- Link OAuth account by **verified email**, not by name.
- Apple Sign-In is **mandatory** for iOS apps that offer any other social login (App Store rule).

---

## Phase 3 — Output format

1. **Auth flow diagram** (sign up → verify email → log in → access protected route)
2. **Permission matrix** (role × resource × action)
3. **DB schema** (users, roles, permissions, sessions, password_resets, email_verifications)
4. **API endpoints**:
   - `POST /auth/register`
   - `POST /auth/login`
   - `POST /auth/logout`
   - `POST /auth/refresh`
   - `POST /auth/forgot-password`
   - `POST /auth/reset-password`
   - `GET /auth/verify-email?token=`
   - `GET /auth/me`
5. **Middleware** for `requireAuth` and `requirePermission`
6. **Email templates** in Vietnamese (welcome, verify, reset, password-changed)

---

## Phase 4 — Security checklist

- [ ] Password hashed with bcrypt cost ≥ 12 or argon2id
- [ ] Login throttled: 5 failed attempts → 15-min lockout per IP+email
- [ ] Generic error message — "Email hoặc mật khẩu không đúng" (never reveal which one)
- [ ] Reset / verify tokens are single-use and time-limited
- [ ] All auth endpoints use HTTPS only
- [ ] Cookies: HttpOnly + Secure + SameSite=Lax
- [ ] Session bound to user agent + IP fingerprint where reasonable
- [ ] Logout invalidates server-side session (not just clears cookie)
- [ ] Password change → invalidates all other sessions
- [ ] Audit log: login, logout, password change, email change, role change
- [ ] Account recovery does not weaken security (no "what's your mother's name")

---

## Phase 5 — Anti-patterns

- ❌ Storing password in plain text or with reversible encryption
- ❌ Returning detailed error: "Mật khẩu sai" vs "Email không tồn tại"
- ❌ Verifying email by simply checking a boolean flag the client can set
- ❌ Long-lived JWT with no refresh and no revocation list
- ❌ `JWT` stored in `localStorage` for sensitive apps (XSS → token theft)
- ❌ "Remember me" stored as a permanent token with no rotation
- ❌ Sending password via email after registration
- ❌ Custom crypto / signature schemes
- ❌ Role check via comment ("// TODO: check admin")
- ❌ Skipping rate-limit on login / reset — credential-stuffing bait
