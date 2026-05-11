# Vibe Coding Skills

A complete skill library for building real software products with non-technical users. Every skill follows the same shape: **ask first in plain Vietnamese, then code in English.**

## Philosophy

> **Ask enough → lock the brief → only then code.**

The whole point is to **stop assuming**. A non-technical user has an idea. We ask plain questions. We agree on what we are building. Only then do we touch the keyboard.

Every skill has the same 5 phases:

| Phase | Purpose                                                                  |
|-------|--------------------------------------------------------------------------|
| 0     | When to activate (triggers)                                              |
| 1     | **Ask the user — in plain Vietnamese, no jargon** (mandatory, never skip) |
| 2     | Principles & patterns                                                    |
| 3     | Output format                                                            |
| 4+    | Checklists, anti-patterns, references                                    |

## How to read this library

The skills are sorted by **when** you use them, not alphabetically.

### 🟢 Discovery (start here, every project)

| File | What it does | Required? |
|------|--------------|-----------|
| [project-kickoff.md](./project-kickoff.md) | First conversation with a non-technical user. Captures the idea, audience, scope, budget, deadline. Produces a 1-page Project Brief. | ✅ Always |
| [requirements.md](./requirements.md) | Turns the brief into user stories + screen list + state map + acceptance criteria. | ✅ Always |

### 🎨 Design

| File | What it does | Required? |
|------|--------------|-----------|
| [ui-ux.md](./ui-ux.md) | Visual design for Web / Desktop / Mobile, following Apple iOS Human Interface Guidelines. Includes tokens, components, accessibility. | ✅ Always |

### ⚙️ Engineering

| File | What it does | Required? |
|------|--------------|-----------|
| [database.md](./database.md) | Schema design, migrations, indexing, query optimization. | ✅ Almost always |
| [backend-api.md](./backend-api.md) | REST / GraphQL API design and security. | ✅ If has server |
| [auth.md](./auth.md) | Login, register, OAuth, OTP, RBAC, 2FA, password reset. | If user accounts |
| [payment.md](./payment.md) | Stripe, PayPal, VNPay, MoMo, ZaloPay, subscriptions, refunds. | If charging users |
| [frontend-impl.md](./frontend-impl.md) | Implement React / Next.js / Vue / SwiftUI / Flutter glue between UI and API. | ✅ If has UI |
| [i18n-content.md](./i18n-content.md) | Multi-language, CMS choice, copywriting, Vietnamese-specific concerns. | If multi-language or frequent content updates |

### 🚀 Launch

| File | What it does | Required? |
|------|--------------|-----------|
| [testing.md](./testing.md) | Test pyramid, tooling per language, CI, manual QA checklist. | ✅ Always |
| [seo-analytics.md](./seo-analytics.md) | Google indexing, structured data, GA4 / PostHog / Plausible, conversion tracking. | If public-facing web |
| [legal-privacy.md](./legal-privacy.md) | Privacy policy, ToS, GDPR / CCPA / Vietnam ND 13/2023, App Store privacy manifests. | ✅ If public + user data |
| [deployment.md](./deployment.md) | Hosting matrix, domain, SSL, CI/CD, environments, secrets, rollback. | ✅ Always |

### 🛠 Ongoing

| File | What it does | Required? |
|------|--------------|-----------|
| [maintenance.md](./maintenance.md) | Monitoring, backups, dependency updates, incident response, customer support, cost watch. | ✅ Always |
| [code-review.md](./code-review.md) | Systematic code review with severity labels. | When reviewing |

## End-to-end workflow

```
project-kickoff.md     ← 1-page brief: what, who, why, budget
        │
        ▼
requirements.md        ← user stories + screen list + state map
        │
        ▼
ui-ux.md               ← design tokens + components (iOS HIG)
        │
        ▼
database.md            ← ERD + migrations
        │
        ▼
backend-api.md         ← API contract + endpoints
        │
        ├─► auth.md            (if user accounts)
        ├─► payment.md         (if charging)
        ▼
frontend-impl.md       ← React / SwiftUI / Flutter implementation
        │
        ├─► i18n-content.md    (if multi-language)
        ▼
testing.md             ← unit + integration + e2e + manual QA
        │
        ├─► seo-analytics.md   (if public web)
        ├─► legal-privacy.md   (if public + accounts)
        ▼
deployment.md          ← put it on the Internet
        │
        ▼
maintenance.md         ← post-launch operations
        │
        ▼
code-review.md         ← on every PR
```

## Conventions across all skill files

- **Frontmatter YAML:** `name`, `description`, `type`, `version`, `last_updated`
- **English body, Vietnamese user-facing questions** — the body is for the implementer (assistant or developer); the questions are for the end user who speaks Vietnamese and does not code.
- **No technical jargon in Phase 1** — translate every concept. If a user asks "what's a framework?", you went too technical.
- **Emoji** only in severity labels (🔴 🟠 🟡 ✅) and section headers in this README. Not in code, not in copy.
- **Each skill stands alone** — you can read it without reading the others.
- **Bump `version` and `last_updated`** when you edit content materially.

## Using this library

### With Claude Code / Cursor / Copilot
Drop the `skill/` folder anywhere in the project. In your top-level `CLAUDE.md` or system prompt, add:

```
When the user describes a software task that matches one of the domains below,
READ the matching file in ./skill/ before doing anything, and STRICTLY follow
Phase 1 (ask the user in Vietnamese) before writing any code.

Domain → Skill file
- New project pitch / "tôi muốn làm ..." → project-kickoff.md
- Break brief into stories / screens   → requirements.md
- Visual design                         → ui-ux.md
- Database / schema                     → database.md
- API design                            → backend-api.md
- Login / register / permissions        → auth.md
- Payment integration                   → payment.md
- Frontend implementation               → frontend-impl.md
- Multi-language / content              → i18n-content.md
- Testing strategy                      → testing.md
- Deployment / hosting                  → deployment.md
- SEO / analytics                       → seo-analytics.md
- Privacy / legal / GDPR / Vietnam ND13 → legal-privacy.md
- Post-launch ops / monitoring          → maintenance.md
- Code review                           → code-review.md
```

### As a human checklist
Read the relevant skill at the start of a task. Use Phase 1 as a personal checklist for what to clarify with stakeholders before opening the editor.

## Extending the library

Use this template:

```markdown
---
name: <skill-name>
description: <one-line description>
type: skill
version: 1.0.0
last_updated: YYYY-MM-DD
---

# <Skill name>

> One emphatic sentence on the golden rule.

## Phase 0 — When to activate
## Phase 1 — Ask the user (mandatory, in plain Vietnamese)
## Phase 2 — Principles
## Phase 3 — Output format
## Phase 4 — Anti-patterns
```

Then update the table above and the workflow diagram.

## Skills that could be added later

- `mobile-native.md` — iOS Swift / Android Kotlin native specifics
- `desktop-electron.md` — Electron / Tauri specifics
- `realtime.md` — WebSocket / SSE / WebRTC patterns
- `notifications.md` — push, email, SMS, in-app
- `search.md` — Postgres FTS / Meilisearch / Algolia / Typesense
- `recommendation.md` — collaborative filtering / vector search
- `ai-integration.md` — LLM features, RAG, prompt design
- `chatbot.md` — Conversational UX patterns
- `marketing-launch.md` — Product Hunt, Hacker News, social, PR
- `pricing.md` — pricing models, packaging, free tier design
- `growth.md` — referrals, viral loops, A/B test calendar

Open a new file when a new domain shows up more than twice.
