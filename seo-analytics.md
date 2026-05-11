---
name: seo-analytics
description: Search engine optimization and product analytics. Get indexed by Google, measure user behaviour, track conversions, respect privacy.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# SEO & Analytics Skill

> If users cannot find you, nothing else matters. If you cannot measure what they do, you cannot improve. Both happen at the same boundary: the rendered HTML and the events fired from it.

---

## Phase 0 — When to activate

- Public-facing web product where users discover via Google.
- Need to know which features are used, which are not.
- Marketing campaign measurement.
- Track conversion (signup, purchase).

Skip for: internal admin tools, login-gated apps with no public surface.

---

## Phase 1 — Ask the user (in plain Vietnamese)

### 1.1. SEO

- **Câu 1.** Bạn muốn người dùng tìm thấy trang qua Google khi gõ những từ khoá nào? (Liệt kê 5-10 từ)
- **Câu 2.** Đối thủ chính của bạn là ai? Gửi link 2-3 trang web của họ
- **Câu 3.** Bạn có nội dung blog / bài viết hướng dẫn không? Sẽ đăng định kỳ chứ?
- **Câu 4.** Đối tượng tìm kiếm chủ yếu ở đâu? (Việt Nam / quốc tế)

### 1.2. Đo lường

- **Câu 5.** Bạn muốn theo dõi những con số gì? Chọn các cái quan trọng:
  - (A) Có bao nhiêu người vào trang mỗi ngày
  - (B) Họ vào từ đâu (Google / Facebook / tìm trực tiếp)
  - (C) Họ xem những trang nào, ở lại bao lâu
  - (D) Có bao nhiêu người đăng ký / mua hàng / điền form
  - (E) Tính năng nào trong app được dùng nhiều / ít
  - (F) Người dùng "bỏ cuộc" ở bước nào
- **Câu 6.** Có chiến dịch quảng cáo nào (Google Ads / Facebook Ads) không? Cần đo hiệu quả không?
- **Câu 7.** Có cần báo cáo định kỳ (hàng tuần / tháng) cho ai không?

### 1.3. Quyền riêng tư

- **Câu 8.** Khách hàng của bạn ở châu Âu / California / Việt Nam? (Mỗi nơi có luật khác nhau về tracking)
- **Câu 9.** Bạn có muốn dùng công cụ tôn trọng quyền riêng tư hơn (không cần banner cookie phiền phức) không?

---

## Phase 2 — SEO essentials

### 2.1. Technical SEO checklist

- [ ] **HTML semantic** — `<h1>` duy nhất / trang, hierarchy `<h2>`, `<h3>` đúng thứ tự
- [ ] **`<title>`** mỗi trang: 50-60 ký tự, bao gồm keyword chính
- [ ] **`<meta name="description">`** 140-160 ký tự, có CTA
- [ ] **Canonical URL** trên mỗi trang để tránh duplicate content
- [ ] **Open Graph** + **Twitter Card** cho preview khi share mạng xã hội
- [ ] **JSON-LD structured data**:
  - `Organization` ở trang chủ
  - `Product` cho trang sản phẩm
  - `Article` cho blog
  - `BreadcrumbList` cho navigation
  - `FAQPage` cho trang FAQ
  - `LocalBusiness` cho doanh nghiệp địa phương
- [ ] **`sitemap.xml`** tự sinh, submit lên Google Search Console
- [ ] **`robots.txt`** đúng (allow `/`, disallow `/admin`, `/api`)
- [ ] **HTTPS** + redirect HTTP → HTTPS
- [ ] **Mobile-friendly** (responsive, viewport meta)
- [ ] **Core Web Vitals** đạt tốt:
  - LCP < 2.5s
  - INP < 200ms
  - CLS < 0.1
- [ ] **`hreflang`** tags nếu có multi-language
- [ ] **Image alt text** — descriptive, not "image1.jpg"
- [ ] **Internal linking** — every page reachable in ≤ 3 clicks from home
- [ ] **404 page** custom với link về home + search

### 2.2. Next.js SEO pattern
```tsx
// app/products/[slug]/page.tsx
import type { Metadata } from 'next';

export async function generateMetadata({ params }): Promise<Metadata> {
  const product = await getProduct(params.slug);
  return {
    title: `${product.name} | Brand`,
    description: product.shortDescription,
    alternates: { canonical: `/products/${product.slug}` },
    openGraph: {
      title: product.name,
      description: product.shortDescription,
      images: [product.image],
      type: 'website',
    },
  };
}
```

### 2.3. Vietnam-specific SEO
- Submit to **Google Search Console** AND **Cốc Cốc Webmaster Tools**.
- Cốc Cốc has ~5-10% market share in VN — worth the 10-minute setup.
- For local businesses: **Google Business Profile** is huge. Fill it completely.
- Backlinks from Vietnamese forums (TinhTe, Voz, OTOFun for relevant niches) > random global links.

### 2.4. Content SEO
- One page = one primary keyword (long-tail is easier than head).
- Answer the user's question in the first 100 words.
- Use H2/H3 to break up content — both Google and humans skim.
- Internal links to related content — keeps users on site, distributes authority.
- Update old posts — fresh content ranks better than abandoned content.

### 2.5. Performance is SEO
- Google Core Web Vitals are ranking signals.
- Specific wins:
  - Next/Image for automatic optimization
  - `font-display: swap`, preload critical fonts
  - Critical CSS inline, defer non-critical
  - No render-blocking JS (`async` / `defer`)
  - Lazy-load below-the-fold images and iframes
  - Cache headers: `s-maxage` for static, `stale-while-revalidate` for dynamic

---

## Phase 3 — Analytics choices

### 3.1. By privacy stance

| Tool                | Privacy           | Cookie banner | Notes                                   |
|---------------------|-------------------|---------------|-----------------------------------------|
| **Google Analytics 4** | Most invasive  | Required (EU) | Free, deep integration with Ads          |
| **Plausible**       | Privacy-first     | Not required  | $9+/mo, simple, GDPR-compliant default   |
| **Umami**           | Privacy-first     | Not required  | Self-host free, simple                  |
| **PostHog**         | Configurable      | Depends       | Free 1M events/mo, product analytics powerhouse |
| **Fathom**          | Privacy-first     | Not required  | $15+/mo                                  |
| **Vercel Analytics** | Privacy-first   | Not required  | Built-in for Vercel hosts                |
| **Mixpanel** / **Amplitude** | Invasive  | Required      | Best for product analytics              |

> For most VN consumer sites: **PostHog (free tier)** covers both product analytics and feature flags.
> For privacy-first marketing sites: **Plausible** or **Umami**.

### 3.2. Event taxonomy

Define event names **before** coding. Stick to a convention:

```
<object>_<action>
  user_signed_up
  product_viewed
  cart_added
  checkout_started
  payment_succeeded
  search_performed
```

Properties:
```ts
analytics.track('product_viewed', {
  productId: '123',
  productName: 'Áo thun',
  price: 250000,
  currency: 'VND',
  category: 'Áo nam',
});
```

Critical events to track (most products):
- `signed_up` — with method (email/google/facebook)
- `logged_in`
- Domain-specific success event (`purchase_completed`, `lesson_finished`, etc.)
- `feature_used` — which feature
- Error events (`error_shown`)

### 3.3. Funnel analysis

Map the user's path to value:
```
Landing → Sign-up form view → Sign-up submit → Email verify → First action
   100        80                  60               40            25
```
Each step where the funnel narrows is where you find ROI.

### 3.4. Tag manager
- Use **Google Tag Manager** only if marketing team needs to add pixels without dev help.
- Otherwise, embed tracking via code — simpler, faster.

---

## Phase 4 — Conversion tracking

### 4.1. For ads
- **Google Ads conversion tag** — fire on purchase.
- **Facebook Pixel** — `PageView` + `Purchase` + `InitiateCheckout`.
- **Server-side tracking** (Facebook CAPI, GA4 Measurement Protocol) — bypasses ad blockers, more reliable.

### 4.2. Attribution
- Last-click is default; consider data-driven attribution if budget warrants.
- UTM parameters on every campaign URL: `?utm_source=facebook&utm_medium=cpc&utm_campaign=launch`

### 4.3. Conversion rate optimization
- A/B test critical pages (landing, signup, checkout).
- Tools: **PostHog feature flags + experiments**, **Vercel Edge Config**, **GrowthBook** (open source).
- Sample size matters — don't conclude from 100 visitors.

---

## Phase 5 — Privacy & cookies

### 5.1. Laws to consider

| Region        | Law              | Triggers banner?                       |
|---------------|------------------|----------------------------------------|
| EU            | GDPR + ePrivacy  | Yes for any non-essential cookies     |
| UK            | UK GDPR + PECR   | Yes                                   |
| California    | CCPA / CPRA      | "Do Not Sell" link required           |
| Brazil        | LGPD             | Yes                                   |
| Vietnam       | Nghị định 13/2023 | Required to inform; obtain consent for some processing |

### 5.2. Cookie banner discipline
- If you use only Plausible/Umami → no banner needed (no personal data).
- If you use GA4 / Facebook Pixel → consent banner required for EU users.
- "Accept all" and "Reject all" must be equally prominent (GDPR enforcement).
- Use **Cookiebot**, **Klaro**, **CookieYes**, or build minimal yourself.

### 5.3. Data subject rights
- Users can request: access, export, deletion, correction.
- Build self-serve buttons in account settings.
- 30-day SLA for response.

---

## Phase 6 — Dashboards & reporting

### 6.1. Core dashboard (per business)
- Daily Active Users (DAU) / Weekly / Monthly
- New users per day, by source
- Conversion rate (signup, purchase) — current vs last week
- Top traffic sources
- Top pages
- Errors per day
- Page load time p75

### 6.2. Email digest
Weekly auto-email to stakeholders with the 5 numbers above.

---

## Phase 7 — Anti-patterns

- ❌ Installing GA4 + Mixpanel + PostHog + Plausible all at once — pick 1-2
- ❌ Tracking PII in event properties (`email`, `phone`) — use stable hashed user ID
- ❌ "Click on button" events with no context — useless
- ❌ Cookie banner that blocks the entire page until clicked
- ❌ "Accept all" prominent + "Reject" hidden behind 3 clicks (illegal under GDPR)
- ❌ Title tags duplicated across pages
- ❌ Meta description auto-generated from page content (do it manually)
- ❌ Sitemap not submitted to Search Console
- ❌ Ignoring Core Web Vitals — Google will rank you lower
- ❌ Tracking everything but never looking at the data
