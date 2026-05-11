---
name: legal-privacy
description: Privacy policy, Terms of Service, data protection (GDPR, CCPA, Vietnam ND 13). Required reading before any public launch with user accounts.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# Legal & Privacy Skill

> The cheapest way to learn legal compliance is the day before launch. The most expensive is the day after a fine. This skill front-loads the required docs and the engineering controls.

---

## Phase 0 — When to activate

- About to launch publicly with user accounts.
- Collecting personal data of any kind (email, name, phone, address, location).
- Integrating payments.
- Accepting users from EU / UK / California.

Skip if: purely internal tool used by employees under an existing privacy regime.

---

## Phase 1 — Ask the user (in plain Vietnamese)

### 1.1. Đơn vị vận hành

- **Câu 1.** Sản phẩm này thuộc về ai về mặt pháp lý? (Cá nhân bạn / hộ kinh doanh / công ty TNHH / công ty cổ phần)
- **Câu 2.** Đăng ký ở đâu? (Việt Nam / Singapore / Mỹ / khác)
- **Câu 3.** Có địa chỉ liên hệ chính thức không? (Email + số điện thoại + địa chỉ ghi trên giấy phép)

### 1.2. Dữ liệu

- **Câu 4.** Bạn thu thập những thông tin gì của người dùng? (Họ tên, email, số điện thoại, ngày sinh, địa chỉ, ảnh, vị trí GPS, lịch sử mua hàng, v.v.)
- **Câu 5.** Lý do thu thập là gì? (Để cung cấp dịch vụ / để gửi quảng cáo / để phân tích hành vi / khác)
- **Câu 6.** Có chia sẻ dữ liệu cho bên thứ ba không? (Đối tác, nhà cung cấp, đại lý ...)
- **Câu 7.** Có thu thập dữ liệu của trẻ em dưới 16 tuổi không?
- **Câu 8.** Có dữ liệu nhạy cảm không? (Sức khoẻ, tài chính, sinh trắc học, tôn giáo, chính trị ...)

### 1.3. Người dùng

- **Câu 9.** Người dùng chủ yếu ở đâu? (Chỉ Việt Nam / châu Á / có cả châu Âu / Mỹ)
- **Câu 10.** Có người dùng dưới 18 tuổi không?

### 1.4. Cam kết

- **Câu 11.** Bạn có chính sách hoàn tiền cụ thể không? (Trong bao lâu, điều kiện gì)
- **Câu 12.** Bạn cam kết uptime / chất lượng dịch vụ ở mức nào? (Đặc biệt nếu là dịch vụ B2B)

---

## Phase 2 — Required documents

### 2.1. Privacy Policy (Chính sách bảo mật)

Mandatory if you collect ANY personal data. Must explicitly cover:

1. **Identity of the data controller** — pháp nhân thu thập, địa chỉ, liên hệ
2. **What data is collected** — danh sách cụ thể (email, name, IP, cookies ...)
3. **Why** — purposes (provide service / marketing / analytics / legal compliance)
4. **Legal basis** — consent / contract / legitimate interest / legal obligation (GDPR Art. 6)
5. **Who you share with** — providers (Stripe, AWS, Google Analytics ...)
6. **International transfers** — countries data goes to
7. **Retention period** — how long you keep each category
8. **User rights** — access, rectify, delete, portability, object, withdraw consent
9. **How to exercise rights** — email, form, response time
10. **Children's data** — under-16 policy
11. **Cookies** — types, opt-out
12. **Contact for complaints** — DPO if applicable + supervisory authority

### 2.2. Terms of Service (Điều khoản sử dụng)

Mandatory for any product with accounts. Should cover:

1. **Acceptance** — by using = agreeing
2. **Description of service** — what you provide
3. **Account responsibilities** — security of password, accuracy of info
4. **Acceptable use** — what's forbidden (spam, illegal content, abuse)
5. **Intellectual property** — your IP, user content licensing
6. **Payment terms** — for paid services, billing, refund policy
7. **Termination** — when / how either side can end
8. **Disclaimers & warranties** — "as-is" language
9. **Limitation of liability** — usually capped at fees paid in last 12 months
10. **Governing law & jurisdiction** — usually Vietnam court for VN-registered companies
11. **Dispute resolution** — mediation first, then court
12. **Changes to terms** — how you notify
13. **Contact** — email, address

### 2.3. Cookie Policy (often merged into Privacy Policy)
- Types of cookies (essential, analytics, marketing)
- Each cookie's name, purpose, duration, third-party
- How to opt out (browser settings + your banner)

### 2.4. Refund / Return Policy
For any paid product. Must cover:
- Time window (14 days minimum in EU for digital goods)
- Conditions (used vs unused, defective vs change-of-mind)
- Process
- Timeline for refund (typically 7-14 business days)

### 2.5. Imprint / About page (legally required in some jurisdictions)
- Company legal name
- Registration number
- Address
- VAT/Tax number
- Contact email + phone

---

## Phase 3 — Applicable laws

### 3.1. Vietnam — Nghị định 13/2023/NĐ-CP (Effective July 2023)
Vietnam's first comprehensive personal data protection law. Key points:
- Consent required for collection in most cases (must be **specific, unambiguous, by clear affirmative action**)
- Notification obligation for cross-border transfer (`Hồ sơ đánh giá tác động`)
- Data subject rights: access, correction, deletion, restriction, objection
- Reporting data breaches to MPS within 72 hours
- Children under 7: parental consent required; 7-15: parental + child consent

### 3.2. EU — GDPR (General Data Protection Regulation)
Applies to any EU resident's data, regardless of where you're based.
- Consent must be opt-in (pre-ticked boxes are illegal)
- 72-hour breach notification
- Data Protection Officer (DPO) required for large-scale or special-category processing
- Fines up to €20M or 4% of global revenue

### 3.3. California — CCPA / CPRA
- "Do Not Sell My Personal Information" link required if you sell data
- Right to know, delete, opt out
- Applies if you have CA residents AND meet thresholds (revenue $25M+ or 100k+ consumers)

### 3.4. App Store / Play Store privacy requirements
- **Apple Privacy Manifest** (mandatory since iOS 17) — `PrivacyInfo.xcprivacy` declaring data types and tracking
- **Google Play Data Safety form** — declares collection, sharing, retention
- Both must match your privacy policy exactly

---

## Phase 4 — Engineering controls

### 4.1. Consent

- Track consent state per user: `consent_marketing`, `consent_analytics`, `consent_at`
- Granular: separate toggles per purpose
- Revocable: account settings page
- Logged: keep a record (timestamp + IP) of when consent was given

### 4.2. Data minimization
- Only collect what you actually need today.
- "We might want it later" is not a legal basis.
- Anonymize / pseudonymize where possible.

### 4.3. Encryption
- **In transit:** HTTPS everywhere, TLS 1.2+.
- **At rest:** DB encryption (managed providers do this automatically).
- **Sensitive fields:** application-level encryption (e.g. ID numbers, health data).

### 4.4. Access control
- Principle of least privilege.
- Production DB access logged.
- Admin actions audited.
- 2FA for all admin accounts.

### 4.5. Data subject rights workflow

| Right        | Implementation                                          |
|--------------|---------------------------------------------------------|
| Access       | Self-serve "Export my data" button → JSON download      |
| Rectification| User can edit profile fields                            |
| Deletion     | "Delete my account" → hard delete or 30-day grace period |
| Portability  | Same as access — machine-readable format                |
| Objection    | Unsubscribe link in every marketing email               |

### 4.6. Deletion strategy
- Hard delete after grace period — do not "soft delete and pretend".
- Cascade: posts, files, sessions, comments — all gone.
- Anonymize what cannot be deleted (e.g. for accounting records, replace `user_id` with NULL on order rows but keep order amount).

### 4.7. Breach response plan
Written and rehearsed:
1. **Detect** — alerting on anomalies (failed logins spike, unusual export volumes)
2. **Contain** — isolate the compromised system
3. **Assess** — what data, whose, how much
4. **Notify** — DPA within 72h (GDPR), affected users without delay (high risk)
5. **Document** — keep an incident log even if no notification needed
6. **Fix root cause**

---

## Phase 5 — Templates (starting points, customize before use)

### 5.1. Tools to generate baseline docs
- **Termly** — privacy policy + terms generator (free + paid)
- **iubenda** — particularly strong for GDPR
- **GetTerms** — simple, cheap
- **OpenAI/Claude with a known-good template** — fine for first draft, then have a lawyer review

> **DO NOT** copy a privacy policy from a competitor. It almost certainly does not match your data practices and will create liability.

### 5.2. Lawyer review
For any business handling money, health data, or operating across borders, get a Vietnamese lawyer to review the final docs. Cost: typically 5-15 million VND for both ToS and Privacy. Worth it.

---

## Phase 6 — Vendor / processor agreements

For every third-party service that touches user data, you need:
- **DPA (Data Processing Agreement)** — most providers offer a click-through one (Stripe, AWS, Google ...)
- **SCC (Standard Contractual Clauses)** if data leaves the EU
- A list of all subprocessors disclosed in your privacy policy

Common processors to list: Stripe, Vercel/Render, AWS/Cloudflare, SendGrid/Resend, Sentry, GA4, your analytics tool.

---

## Phase 7 — Pre-launch checklist

- [ ] Privacy policy written, dated, reviewed
- [ ] Terms of service written, dated, reviewed
- [ ] Refund policy (if charging)
- [ ] Cookie banner (if non-essential cookies + EU traffic)
- [ ] Consent toggles in user settings
- [ ] "Export my data" feature works
- [ ] "Delete my account" feature works
- [ ] Unsubscribe link in every transactional / marketing email
- [ ] Admin actions audit log
- [ ] DPA signed with each processor
- [ ] Data breach response plan documented
- [ ] Apple Privacy Manifest filled (iOS)
- [ ] Play Store Data Safety form filled (Android)
- [ ] Contact form / email for legal questions visible
- [ ] DPO appointed if required

---

## Phase 8 — Anti-patterns

- ❌ Copy-pasting a US privacy policy when serving EU users (wrong legal basis terminology)
- ❌ Bundled consent ("by signing up you agree to receive marketing") — illegal under GDPR
- ❌ Long terms in tiny print with auto-tick — courts will void them
- ❌ Collecting passport / national ID without legal need
- ❌ Logging passwords or full credit cards (even by accident in error logs)
- ❌ Marketing email with no unsubscribe link
- ❌ "We may update this policy at any time" without notification
- ❌ Storing data indefinitely "just in case"
- ❌ Privacy policy on the website that does not match the Play Store / App Store declaration
- ❌ Treating legal as a one-time launch task — laws and your data practices both change
