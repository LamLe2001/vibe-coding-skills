---
name: deployment
description: Put the product on the Internet. Covers hosting choices, domain, SSL, CI/CD, environments, secrets, and rollback strategy.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# Deployment Skill

> Shipping is a feature. A product that works on localhost is worth zero. This skill makes deployment boring, repeatable, and safe.

---

## Phase 0 — When to activate

- "Đưa lên Internet để mọi người dùng"
- "Mua tên miền và cài đặt"
- "Deploy lên Vercel / Render / AWS"
- "Tự động deploy mỗi khi push code"

---

## Phase 1 — Ask the user (in plain Vietnamese)

### 1.1. Tên miền & thương hiệu

- **Câu 1.** Bạn đã có tên miền chưa (kiểu `tencuaban.com`)? Nếu chưa, đã có ý tưởng tên chưa?
- **Câu 2.** Bạn muốn dùng dịch vụ nào để đăng ký tên miền? (Nếu chưa biết, mình đề xuất **Cloudflare Registrar** — rẻ nhất, có DNS miễn phí kèm theo)
- **Câu 3.** Có cần cấu hình email theo tên miền không? (Ví dụ `lien-he@tencuaban.com`) — nếu có thì dùng Google Workspace / Zoho Mail / Resend.

### 1.2. Hosting & ngân sách

- **Câu 4.** Bạn muốn:
  - (A) **Hoàn toàn miễn phí** ban đầu, sau này lớn thì nâng cấp — chấp nhận một số giới hạn
  - (B) **Trả phí nhẹ** (~5-20 USD/tháng) đổi lấy ổn định và linh hoạt
  - (C) **Trả phí cao** (50+ USD/tháng) — cần hạ tầng mạnh, độ tin cậy cao
- **Câu 5.** Người dùng chủ yếu ở đâu? (Việt Nam / Đông Nam Á / châu Á / toàn cầu) — để chọn server gần
- **Câu 6.** Có cần chạy trên hạ tầng riêng không? (Ví dụ vì lý do bảo mật / quy định của công ty)

### 1.3. Vận hành

- **Câu 7.** Khi bạn (hoặc lập trình viên) sửa code, bạn muốn:
  - (A) Mỗi lần push lên Git là tự động deploy luôn → nhanh nhưng phải chắc tay
  - (B) Có bước duyệt bằng tay trước khi đẩy lên môi trường thật → an toàn hơn
- **Câu 8.** Có cần môi trường thử nghiệm riêng (staging) trước khi đẩy ra môi trường thật (production) không?
- **Câu 9.** Khi xảy ra sự cố, bạn muốn nhận thông báo qua đâu? (Email / Telegram / Slack / Discord)
- **Câu 10.** Có cần sao lưu định kỳ không? Tần suất bao nhiêu? (Hàng giờ / ngày / tuần)

---

## Phase 2 — Hosting matrix

### 2.1. Frontend / Full-stack web

| Platform        | Pricing                  | Best for                            |
|-----------------|--------------------------|-------------------------------------|
| **Vercel**      | Free → $20/seat          | Next.js, marketing sites, SaaS frontends |
| **Cloudflare Pages** | Free generous       | Static sites + Workers              |
| **Netlify**     | Free → $19/user          | Static + serverless                 |
| **Render**      | Free (sleep) → $7+       | Full-stack with persistent server   |
| **Railway**     | $5 credit → usage        | Backend + DB in one place           |
| **Fly.io**      | Pay-as-you-go            | Edge deployment, global apps        |
| **AWS Amplify** | Pay-as-you-go            | AWS ecosystem buy-in                |

### 2.2. Backend / API

| Platform        | Pricing                  | Best for                            |
|-----------------|--------------------------|-------------------------------------|
| **Render**      | Free (sleep) → $7+       | Node, Python, Go containers         |
| **Railway**     | $5 credit → usage        | Quick prototyping with DB attached  |
| **Fly.io**      | Pay-as-you-go            | Geographically close to users       |
| **Hetzner Cloud** | €4+/month               | Cheap VPS, full control             |
| **DigitalOcean** | $4+/month               | VPS, managed Postgres add-on        |
| **AWS / GCP / Azure** | usage-based         | Enterprise, advanced services       |

### 2.3. Database

| Service              | Pricing                  | Notes                          |
|----------------------|--------------------------|--------------------------------|
| **Neon** (Postgres)  | Free → $19+              | Serverless, branching          |
| **Supabase**         | Free → $25+              | Postgres + auth + storage      |
| **Turso** (SQLite)   | Free → $29+              | Edge-replicated SQLite         |
| **PlanetScale**      | $39+ (no free tier anymore) | MySQL with branching          |
| **Upstash** (Redis)  | Free → usage             | Serverless Redis               |
| **MongoDB Atlas**    | Free → $9+               | Document DB                    |

### 2.4. Object storage (files, images)

| Service                | Pricing                   | Notes                         |
|------------------------|---------------------------|-------------------------------|
| **Cloudflare R2**      | Free 10GB egress free     | S3-compatible, cheapest egress |
| **AWS S3**             | Pay-as-you-go             | Industry standard             |
| **Backblaze B2**       | Very cheap                | Backups, archives             |
| **Supabase Storage**   | Free 1GB                  | Bundled with Supabase project |

### 2.5. Recommended starter stacks

**Free tier (under 1k users):**
- Frontend: Vercel
- Backend: Render free / Vercel functions
- DB: Neon free
- Storage: Cloudflare R2 free
- Email: Resend free (3k/month)
- DNS + domain: Cloudflare Registrar

**Paid starter (~$25/month for 10k users):**
- Frontend: Vercel Pro ($20)
- Backend: Render Starter ($7)
- DB: Neon Launch ($19)
- Storage: R2 (~$1)
- Email: Resend Pro ($20)

---

## Phase 3 — Environment topology

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│ development  │ →   │   staging    │ →   │  production  │
│  (localhost) │     │ (test users) │     │  (real users)│
└──────────────┘     └──────────────┘     └──────────────┘
                          │                       │
                          ▼                       ▼
                    staging DB             production DB
```

Rules:
- Each environment has its own DB. **Never** share DB between staging and prod.
- Secrets stored per environment (Vercel/Render env vars).
- Migrations run automatically on deploy.
- Production deploys gated: must pass CI + manual approval (for paid tiers).

---

## Phase 4 — CI/CD pipeline

`.github/workflows/deploy.yml` (example for Vercel + Render):

```yaml
name: deploy
on:
  push:
    branches: [main]
jobs:
  test:
    uses: ./.github/workflows/test.yml

  deploy-frontend:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: amondnet/vercel-action@v25
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.VERCEL_ORG_ID }}
          vercel-project-id: ${{ secrets.VERCEL_PROJECT_ID }}
          vercel-args: '--prod'

  deploy-backend:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - run: |
          curl -X POST "https://api.render.com/deploy/srv-${{ secrets.RENDER_SERVICE_ID }}?key=${{ secrets.RENDER_DEPLOY_KEY }}"
```

Branch strategy:
- `main` → auto deploy to production
- `staging` → auto deploy to staging
- Feature branches → preview deployments (Vercel does this automatically)

---

## Phase 5 — DNS & SSL

### Standard records (Cloudflare DNS)
```
A      @           → <hosting IP>             proxied
CNAME  www         → @                        proxied
CNAME  api         → backend-service.com      proxied
MX     @           → email-provider           dns-only
TXT    @           → "v=spf1 ..."             SPF email auth
TXT    _dmarc      → "v=DMARC1; p=quarantine" DMARC
```

### SSL
- Automatic via Cloudflare or hosting provider (Vercel, Render auto-issue Let's Encrypt).
- Force HTTPS: redirect HTTP → HTTPS at the edge.
- HSTS header: `Strict-Transport-Security: max-age=31536000; includeSubDomains`.

---

## Phase 6 — Secrets management

- **Never** commit `.env` files.
- Use hosting platform's env var UI (Vercel/Render/Railway).
- Rotate secrets quarterly, and immediately after any leak.
- Group by environment — `DATABASE_URL` for prod differs from staging.
- Sensitive: `1Password` / `Doppler` / `Infisical` for team sharing.

`.env.example` is committed; `.env` is `.gitignore`'d.

---

## Phase 7 — Deploy day checklist

Before pressing the button on production:

- [ ] All CI checks green
- [ ] Manual QA checklist (from `testing.md` Phase 8) passed
- [ ] Database migration tested on staging with prod-like data volume
- [ ] Rollback plan documented (one-liner: how to revert if it breaks)
- [ ] Monitoring alerts active (Sentry, UptimeRobot, BetterStack)
- [ ] Domain DNS TTL lowered to 5 min 24h before launch (allows fast cutover)
- [ ] Customer-support communications drafted (status page, FAQ)
- [ ] Stakeholders notified of deploy window

---

## Phase 8 — Rollback strategy

Define the rollback **before** deploying:

| Issue                       | Rollback                                         |
|-----------------------------|--------------------------------------------------|
| Frontend bug                | Vercel: "Promote previous deployment" — 30 sec   |
| Backend bug                 | Re-deploy previous Git tag — 2-3 min             |
| Migration broke prod DB     | Restore from backup → re-apply only safe migrations |
| Third-party outage          | Feature flag off → fallback path                 |

> Migrations are the highest-risk deploy step. Use the expand-contract pattern (see `database.md` Phase 2.5).

---

## Phase 9 — Monitoring stack

| Concern               | Free option                | Paid                     |
|-----------------------|----------------------------|--------------------------|
| Error tracking        | Sentry free (5k events/mo) | Sentry Team ($26)        |
| Uptime monitoring     | UptimeRobot free           | BetterStack Uptime ($23) |
| Logs                  | Hosting provider built-in  | Axiom / Logtail / Datadog |
| Performance / RUM     | Vercel Analytics free      | Vercel Pro / Datadog     |
| Status page           | BetterStack free tier      | Statuspage ($29)         |

Set alerts on:
- Error rate > 1% / 5 min
- p95 latency > 2s
- 5xx responses sustained
- Background job queue > 1000 pending
- Disk / DB > 80% full

---

## Phase 10 — Anti-patterns

- ❌ `git push --force` to `main` to "fix" prod
- ❌ Editing files directly on the production server (SSH-cowboy)
- ❌ "It works on my machine" — fix the env parity instead
- ❌ Manual DB changes on production through GUI tools
- ❌ Skipping migrations review before deploy
- ❌ Deploying on Friday afternoon, going home for the weekend
- ❌ No monitoring → only learn about outages from angry users
- ❌ Backups never tested for restore
- ❌ Single point of failure: one server, no replica, no backup
- ❌ Storing secrets in source code or in a public Notion page
