---
name: maintenance
description: Post-launch operations — monitoring, backups, dependency updates, on-call, customer support, performance regression. The "boring" work that keeps a product alive.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# Maintenance Skill

> Shipping v1 is 20% of the work. The other 80% is the next two years. This skill prevents the slow rot that kills products quietly.

---

## Phase 0 — When to activate

- Right before launch (set up the systems).
- Quarterly check-ins after launch.
- When the team grows beyond 1 person.
- After any incident — adjust the system that let it through.

---

## Phase 1 — Ask the user (in plain Vietnamese)

### 1.1. Vận hành sau ra mắt

- **Câu 1.** Ai sẽ là người chính chịu trách nhiệm hệ thống sau khi ra mắt? (Bạn / lập trình viên thuê ngoài / một đội)
- **Câu 2.** Khi có sự cố lúc nửa đêm, ai là người được gọi đầu tiên?
- **Câu 3.** Bạn chấp nhận hệ thống "down" tối đa bao lâu mỗi tháng? (Vài phút / vài giờ / vài ngày)
- **Câu 4.** Có sự kiện cao điểm nào theo mùa không? (Black Friday, Tết, sự kiện marketing) → cần chuẩn bị riêng

### 1.2. Hỗ trợ người dùng

- **Câu 5.** Khi người dùng gặp lỗi hoặc có thắc mắc, họ liên hệ với bạn qua đâu? (Email / chat trong app / Zalo / Facebook / số điện thoại)
- **Câu 6.** Mức độ phản hồi mong muốn? (Trong vài phút / vài giờ / 1 ngày)
- **Câu 7.** Có cần FAQ / trung tâm hỗ trợ tự phục vụ không?
- **Câu 8.** Ai trả lời thắc mắc? (Bạn tự / có người chuyên / dùng bot)

### 1.3. Cải tiến

- **Câu 9.** Bạn có dự định cập nhật tính năng mới định kỳ không? Mức độ thường xuyên?
- **Câu 10.** Có thu thập phản hồi người dùng định kỳ không? Qua hình thức nào?

---

## Phase 2 — Monitoring & alerting

### 2.1. The four golden signals
Track these for every service:

| Signal      | What it tells you                    | Alert threshold      |
|-------------|--------------------------------------|----------------------|
| **Latency** | How fast requests complete           | p95 > 2s for 5 min   |
| **Traffic** | How much demand you have             | < 50% of baseline OR > 200% |
| **Errors**  | How often things fail                | > 1% errors / 5 min  |
| **Saturation** | How "full" your system is         | CPU > 80%, disk > 80%, queue > 1000 |

### 2.2. Alert channels by severity

| Severity        | Channel                              | Response time |
|-----------------|--------------------------------------|---------------|
| 🔴 Page (critical) | Phone call + SMS via PagerDuty    | 5 min         |
| 🟠 High         | Slack/Discord + push notification    | 30 min        |
| 🟡 Low          | Daily email digest                   | Next day      |

> Rule: every alert must be actionable. If a human sees the alert and has no clear next step, the alert is broken. Either fix the alert or fix the runbook.

### 2.3. Status page
- Public if you have any B2B customer.
- Auto-update from monitoring.
- Free: **BetterStack Uptime**, **Instatus**, **statuspage.io free tier**.

### 2.4. Synthetic monitoring
Run scripted user journeys every 5 minutes from outside your infrastructure:
- Home page loads in < 2s
- Login flow completes
- Checkout flow completes

Tools: **Checkly**, **UptimeRobot**, **BetterStack**.

### 2.5. Real user monitoring (RUM)
Track real-user performance, not just synthetic:
- Vercel Analytics
- Sentry Performance
- DataDog RUM

---

## Phase 3 — Backups

### 3.1. The 3-2-1 rule
- **3** copies of data
- **2** different media (e.g. managed DB + object storage)
- **1** offsite (e.g. different cloud region)

### 3.2. Database backups
- Managed providers (Neon, Supabase, RDS) take snapshots automatically. Confirm the retention period.
- Add daily logical dumps (`pg_dump`) to object storage for long-term retention.
- For high-value data: continuous WAL archiving (point-in-time recovery).

### 3.3. File / object storage backups
- Enable versioning on the bucket.
- Replicate to a second region (R2: opt-in; S3: bucket replication).
- Lifecycle policy: keep daily for 30 days, weekly for 6 months, monthly for 5 years.

### 3.4. Test the restore
**A backup you have never restored is not a backup.**
- Quarterly: spin up a fresh environment, restore latest backup, verify data integrity.
- Document the restore procedure in a runbook.

### 3.5. Retention
- User data: keep per privacy policy (typically 1-3 years after account deletion).
- Financial records: 10 years (VN tax law).
- Logs: 30-90 days (longer is expensive and rarely useful).

---

## Phase 4 — Dependency hygiene

### 4.1. Update cadence

| Type                  | Cadence            | Tool                              |
|-----------------------|--------------------|------------------------------------|
| Security patches      | ASAP (within days) | Dependabot, Snyk, npm audit       |
| Minor / patch updates | Weekly             | Renovate Bot                       |
| Major upgrades        | Quarterly (planned)| Read release notes, test thoroughly |

### 4.2. Lockfile discipline
- Always commit lockfile (`package-lock.json`, `pnpm-lock.yaml`, `uv.lock`).
- `npm ci` (not `npm install`) in CI to enforce.

### 4.3. Watch list
Subscribe to security advisories for:
- Your framework (Next.js / FastAPI / Spring) — RSS or mailing list
- Your runtime (Node.js LTS, Python release schedule, JDK)
- Critical libraries (auth lib, payment SDK)

### 4.4. EOL planning
Track end-of-life dates for everything in production:
- Node.js LTS — 30 months
- Postgres major — 5 years
- Ubuntu LTS — 5 years
- Framework majors — varies

Plan upgrades 6 months before EOL.

---

## Phase 5 — Incident response

### 5.1. The incident lifecycle
```
DETECT → ACKNOWLEDGE → INVESTIGATE → MITIGATE → RESOLVE → POSTMORTEM
```

### 5.2. Roles during incident
- **Incident commander** — decides, communicates externally. One person, no debate.
- **Investigator** — looks at logs, code, traces.
- **Communicator** — updates status page, customer support.

For a 1-person team, you wear all three hats. Have a written runbook so you don't have to think.

### 5.3. Postmortem (always blameless)
Within 5 business days after any incident:
- **Timeline** — what happened, minute by minute
- **Impact** — who was affected, for how long, in what way
- **Root cause** — the chain of contributing factors (5 whys)
- **What went well** — keep doing this
- **What went poorly** — fix the system, not the person
- **Action items** — specific, owned, dated

Store in a public-ish repo so the team learns and new hires can read history.

### 5.4. Runbook template
For each common alert, one page covering:
- What it means
- What the user is experiencing
- First check (what to look at)
- Quick mitigation
- Full fix path
- Who to escalate to

---

## Phase 6 — Customer support

### 6.1. Channels

| Stage         | Channel                                      | Tool                       |
|---------------|----------------------------------------------|----------------------------|
| Tiny (< 100)  | Personal email, founder answers              | Gmail + canned responses   |
| Small (< 10k) | Shared inbox + ticket tracking               | Plain, Front, Helpscout    |
| Growing       | Multi-channel + knowledge base               | Intercom, Crisp, Zendesk   |

### 6.2. Self-serve documentation
The best support is no support needed:
- Searchable FAQ
- Step-by-step guides with screenshots
- Tools: **Notion** (free start), **Help Scout Docs**, **GitBook**, **Mintlify**

### 6.3. In-app help
- "?" tooltips on complex fields
- Contextual onboarding tours
- Intercom-style chat widget for high-touch products

### 6.4. Feedback loop
- Categorize tickets — themes show product gaps
- Weekly summary to product team
- Power users → user advisory board

---

## Phase 7 — Cost monitoring

### 7.1. Set budget alerts
Every cloud account: set monthly budget + 50/80/100% alerts.

### 7.2. Cost-per-user
Track: monthly infra cost ÷ monthly active users. Watch the trend.

Typical for a Next.js + Postgres SaaS:
- < 100 users: ~$0/user (free tiers)
- 1k users: ~$0.05/user
- 100k users: ~$0.01-0.03/user

If your cost-per-user is rising, dig in.

### 7.3. Common cost leaks
- Forgotten staging environment running 24/7
- DB instance too large for actual load
- Backups never expiring (object storage growth)
- Cron job left running after deprecation
- Sentry / monitoring eating quota due to error spam

---

## Phase 8 — Performance regression watch

- Weekly Lighthouse run on critical pages (CI job).
- Alert if LCP / INP regresses by > 20%.
- Bundle size budget per route — fail CI if exceeded.

```yaml
# bundlewatch config
files:
  - path: ".next/static/chunks/main-*.js"
    maxSize: "200kB"
  - path: ".next/static/chunks/pages/index-*.js"
    maxSize: "150kB"
```

---

## Phase 9 — Quarterly checklist

Every quarter, half a day, run through:

- [ ] Restore latest backup to test environment — does it work?
- [ ] Review error logs — top 10 errors, fix or downgrade severity
- [ ] Review dependency updates — apply majors
- [ ] Review unused features (analytics) — sunset or document
- [ ] Review cloud bill — anything weird?
- [ ] Review on-call rotation — fair distribution?
- [ ] Update FAQs based on support themes
- [ ] Review privacy policy if data practices changed
- [ ] Renew SSL certs (auto-renewing — confirm it actually renewed)
- [ ] Renew domain — confirm auto-renew is on
- [ ] Review user feedback — top requests
- [ ] Postmortems closed action items — done?

---

## Phase 10 — Anti-patterns

- ❌ "Set and forget" — no monitoring, no alerts, no backups tested
- ❌ Alerts that nobody reads — alert fatigue is real
- ❌ Postponing dependency updates until the major version forced upgrade
- ❌ Blaming individuals in postmortems instead of fixing the system
- ❌ No runbooks — everyone reinvents the fix during an incident
- ❌ Backups stored in the same cloud account as production (one credential leak = everything gone)
- ❌ Customer support backlog growing — users churn silently
- ❌ Logs kept forever — expensive and rarely useful past 90 days
- ❌ Heroic on-call burning out the only person who knows the system
- ❌ Skipping the postmortem because "we already know what happened"
