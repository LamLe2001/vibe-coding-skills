---
name: payment
description: Payment integration — international (Stripe, PayPal) and Vietnamese (VNPay, MoMo, ZaloPay, VietQR). Covers subscriptions, one-time charges, refunds, and PCI compliance.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# Payment Skill

> Money is non-fungible: a bug here means real losses or angry customers. Use **proven SDKs only**, never touch raw card data, always verify with webhooks.

---

## Phase 0 — When to activate

- "Cho phép thanh toán / mua hàng"
- "Đăng ký gói trả phí hàng tháng"
- "Tích hợp VNPay / MoMo / Stripe"
- "Hoàn tiền cho khách"

---

## Phase 1 — Ask the user (in plain Vietnamese)

### 1.1. Mô hình thanh toán

- **Câu 1.** Bạn thu tiền theo hình thức nào? (Có thể chọn nhiều)
  - (A) Mua 1 lần (như mua 1 sản phẩm)
  - (B) Gói trả phí định kỳ (hàng tháng / hàng năm — kiểu Netflix, Spotify)
  - (C) Nạp tiền vào ví trong app rồi tiêu dần
  - (D) Trả theo lượng sử dụng (vd: tính phí mỗi 1.000 lượt gọi API)
- **Câu 2.** Giá trung bình 1 giao dịch khoảng bao nhiêu? (Mấy chục nghìn / mấy trăm nghìn / vài triệu — quan trọng để chọn cổng phù hợp)

### 1.2. Khách hàng

- **Câu 3.** Khách hàng chủ yếu ở đâu? (Việt Nam / Đông Nam Á / toàn cầu)
- **Câu 4.** Họ thường trả bằng cách nào? (Có thể chọn nhiều)
  - (A) Thẻ ATM nội địa
  - (B) Thẻ Visa / Mastercard
  - (C) Chuyển khoản ngân hàng (Internet Banking)
  - (D) Ví điện tử MoMo
  - (E) Ví điện tử ZaloPay
  - (F) Ví điện tử ShopeePay
  - (G) QR Code (VietQR)
  - (H) Tiền mặt khi nhận hàng (COD)
- **Câu 5.** Có cần xuất hoá đơn điện tử (VAT) không?

### 1.3. Quy trình sau thanh toán

- **Câu 6.** Sau khi khách trả tiền thành công, hệ thống cần làm gì? (Gửi email xác nhận / kích hoạt gói / cộng số dư / thông báo cho người bán ...)
- **Câu 7.** Có cho phép hoàn tiền không? Trong điều kiện nào?
- **Câu 8.** Nếu giao dịch lỗi giữa chừng (vd mất mạng), xử lý ra sao? (Tự huỷ / giữ lại để khách thử lại / chờ admin xử lý thủ công)

### 1.4. Pháp lý

- **Câu 9.** Bạn đã đăng ký doanh nghiệp / hộ kinh doanh để nhận tiền chưa? (Cần để mở tài khoản với cổng thanh toán)
- **Câu 10.** Có sẵn tài khoản ngân hàng doanh nghiệp để nhận tiền chưa?

> ✅ Summarize the payment model + recommended gateway and confirm.

---

## Phase 2 — Choose the right gateway

### 2.1. International

| Gateway   | Coverage           | Fee                    | Best for                        |
|-----------|--------------------|-----------------------|----------------------------------|
| Stripe    | 47+ countries      | ~2.9% + $0.30         | SaaS, subscriptions, US/EU       |
| PayPal    | Global             | ~3.5% + fixed         | International e-commerce         |
| Paddle    | Global, MoR        | ~5%                    | SaaS — Paddle handles VAT/MoR    |
| Lemon Squeezy | Global, MoR    | 5% + $0.50            | Indie SaaS, easy setup           |

> **MoR (Merchant of Record)** — Paddle/Lemon Squeezy collect VAT/sales-tax on your behalf. Worth the extra 2% for small teams selling internationally.

### 2.2. Vietnam

| Gateway   | Methods                                   | Fee (typical)      | Best for                          |
|-----------|-------------------------------------------|-------------------|------------------------------------|
| **VNPay** | ATM, Visa, QR, ví, banking                | 1.0% - 2.5%        | E-commerce, large transactions     |
| **MoMo**  | Ví MoMo, ATM, Visa, QR                    | 1.5% - 2.0%        | C2C, micro-payments, young user    |
| **ZaloPay** | Ví ZaloPay, ATM, Visa                   | 1.5% - 2.5%        | Apps that already use Zalo         |
| **OnePay** | Visa, Master, ATM, QR                    | ~1.8%              | Aggregator, simple integration     |
| **PayOS** | VietQR + bank transfer + ví              | 0.8% - 1.5%        | Modern SaaS, low fee, fast onboarding |
| **Casso / SePay** | Bank transfer detection (no gateway) | Free / cheap | Manual transfer + auto-confirm   |

> For most VN SaaS, recommend **PayOS** or **VNPay**. For C2C / micro / consumer app, recommend **MoMo + ZaloPay**.

### 2.3. Crypto / Stablecoin (optional)
- **Coinbase Commerce**, **NOWPayments** — for global users in unbanked regions.
- Beware regulatory uncertainty in Vietnam.

---

## Phase 3 — Architecture pattern

### 3.1. Never touch raw card data
- Use **redirect** or **hosted checkout** (gateway shows the form).
- If you must embed (Stripe Elements, VNPay iframe), card data must never reach your server.
- This drops PCI-DSS scope from "your problem" to "almost nothing".

### 3.2. Order state machine
```
[pending]
   │ user clicks "Pay"
   ▼
[awaiting_payment]   ← create gateway transaction
   │
   ├── webhook: success ──► [paid] ──► fulfill order
   │
   ├── webhook: failed  ──► [failed]
   │
   └── 15 min no webhook ──► [expired]

[paid] ──► [refund_requested] ──► [refunded]
```

### 3.3. Webhook discipline (mandatory)
- **Never trust** redirect/return URL — user can fake it.
- The single source of truth is the **gateway webhook** delivered server-to-server.
- Verify webhook signature (HMAC) against gateway secret.
- Endpoint must be **idempotent** — gateway may retry on timeout. Use the gateway's event ID as a dedupe key.
- Respond 2xx within 5 seconds; do heavy work (email, fulfilment) in a background job.

```ts
// Pseudocode
app.post('/webhook/vnpay', async (req, res) => {
  if (!verifyVNPaySignature(req.body)) return res.status(400).end();

  const eventId = req.body.vnp_TransactionNo;
  if (await wasProcessed(eventId)) return res.status(200).end(); // idempotent

  await markProcessed(eventId);
  res.status(200).end();              // ACK fast

  await jobQueue.enqueue('fulfill', { orderId: req.body.vnp_TxnRef });
});
```

### 3.4. Money in code
- Store as **integer cents** (or VND đồng — already integer).
- Currency code (`VND`, `USD`) on every monetary column.
- Never multiply/divide by floats. Use BigInt or decimal libs.
- Display formatting only at the UI edge (`vi-VN` locale: `1.500.000 ₫`).

### 3.5. Subscription specifics
- Use the gateway's native subscription primitive (Stripe Subscriptions, VNPay tokenization, MoMo recurring).
- Handle dunning: failed renewal → retry schedule → grace period → cancel.
- Send "card expiring" email 7 days before expiry.
- Provide a customer portal: change card, view invoices, cancel.

### 3.6. Refund flow
- Always refund via gateway API (do not "manual refund" by bank transfer — accounting becomes a mess).
- Partial refunds: track per-line-item.
- After refund, **fire an event** to revoke access / claw back digital goods.

---

## Phase 4 — DB schema (minimum)

```sql
CREATE TABLE orders (
  id             UUID PRIMARY KEY,
  user_id        UUID REFERENCES users(id),
  amount         BIGINT NOT NULL,           -- in smallest unit (VND đồng or cents)
  currency       CHAR(3) NOT NULL DEFAULT 'VND',
  status         TEXT NOT NULL,             -- pending | awaiting_payment | paid | failed | expired | refunded
  gateway        TEXT NOT NULL,             -- vnpay | momo | stripe ...
  gateway_ref    TEXT,                      -- transaction ID at gateway
  metadata       JSONB,
  created_at     TIMESTAMPTZ DEFAULT now(),
  paid_at        TIMESTAMPTZ,
  refunded_at    TIMESTAMPTZ
);

CREATE TABLE payment_events (
  id             UUID PRIMARY KEY,
  order_id       UUID REFERENCES orders(id),
  event_id       TEXT UNIQUE NOT NULL,      -- gateway event ID — dedupe key
  event_type     TEXT NOT NULL,
  raw_payload    JSONB NOT NULL,
  received_at    TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status) WHERE status IN ('pending', 'awaiting_payment');
```

---

## Phase 5 — Test plan (mandatory before launch)

- [ ] Happy path: pay → webhook → order paid → email sent
- [ ] User closes browser mid-payment → status stays `awaiting_payment` → expires after 15 min
- [ ] Webhook arrives twice (gateway retry) → only fulfilled once
- [ ] Webhook arrives out of order (paid then pending) → ignore stale events
- [ ] Network drop during payment → reconciliation job catches it next run
- [ ] Refund full → order `refunded` + access revoked
- [ ] Refund partial → balance reflected
- [ ] Subscription renewal failure → retry → cancel after dunning
- [ ] Test mode and production mode keys are clearly separated
- [ ] Test webhook with replayed payload from past — must succeed (idempotent)

---

## Phase 6 — Anti-patterns

- ❌ Trusting the redirect URL ("?status=success") as proof of payment
- ❌ Storing card numbers (CVV is criminal)
- ❌ Float math for currency
- ❌ No webhook signature verification
- ❌ Non-idempotent webhook → duplicate fulfilment
- ❌ Synchronous fulfilment in the webhook handler (timeout → gateway retries → duplicate)
- ❌ Hardcoded amounts in client — manipulable. Server must recompute the price.
- ❌ Test keys in production code path
- ❌ No reconciliation job — webhooks do get dropped
- ❌ Customer support has no way to look up a transaction by gateway ref
