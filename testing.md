---
name: testing
description: Test strategy — unit, integration, E2E, manual QA. Pyramid model, coverage targets, and tools per language.
type: skill
version: 1.0.0
last_updated: 2026-05-11
---

# Testing Skill

> A well-tested product is one where every change can be shipped on Friday afternoon without fear. Goal: catch regressions automatically, free humans for exploration.

---

## Phase 0 — When to activate

- "Viết test cho ..."
- "Tỷ lệ test coverage đang thấp"
- "Cần CI tự động kiểm tra mỗi lần push"
- Before launch — testing.md is part of the default flow.

---

## Phase 1 — Ask the user (in plain Vietnamese)

- **Câu 1.** Hiện tại bạn có quy trình kiểm thử nào chưa? Tự test tay hay đã có người test?
- **Câu 2.** Có phần nào của sản phẩm mà nếu hỏng sẽ ảnh hưởng nhiều nhất? (Ví dụ: thanh toán, đăng nhập, gửi email cho khách) — đây là phần cần test kỹ nhất.
- **Câu 3.** Khi bạn (hoặc lập trình viên) đẩy code mới lên, bạn muốn:
  - (A) Hệ thống tự chạy kiểm tra rồi báo OK / lỗi → đỡ phải test tay mỗi lần
  - (B) Vẫn test tay, nhưng có "danh sách kiểm tra" rõ ràng
  - (C) Cả hai
- **Câu 4.** Có thể chấp nhận lỗi nhỏ thỉnh thoảng xuất hiện ở vùng nào không? (Để mình ưu tiên test các vùng quan trọng trước, không cần test mọi thứ)
- **Câu 5.** Trước khi ra mắt, bạn muốn có 1 đợt người dùng thử (beta) không?

---

## Phase 2 — Test pyramid

```
              ▲           E2E (5%)
             ╱ ╲         — Cypress, Playwright
            ╱   ╲          slow, flaky, expensive
           ╱─────╲
          ╱       ╲      Integration (15%)
         ╱         ╲     — TestContainers, supertest
        ╱───────────╲      medium speed, real DB
       ╱             ╲
      ╱               ╲   Unit (80%)
     ╱─────────────────╲  — Vitest, Jest, Pytest
    (━━━━━━━━━━━━━━━━━━━) fast, isolated, lots of them
```

| Layer        | Speed    | What it proves                                   |
|--------------|----------|--------------------------------------------------|
| Unit         | ms       | A single function / component behaves correctly  |
| Integration  | sec      | Multiple units cooperate (API ↔ DB)              |
| E2E          | minutes  | A real user journey works in a real browser      |

> Inverted pyramids (all E2E) are slow, flaky, and expensive. Diamond pyramids (heavy integration) work for some teams.

---

## Phase 3 — Tools by stack

### TypeScript / JavaScript
- **Unit / Integration:** Vitest (modern) or Jest
- **React component:** @testing-library/react
- **E2E:** Playwright (preferred) or Cypress
- **HTTP mock:** MSW (Mock Service Worker)
- **Snapshot:** built into Vitest/Jest — use sparingly
- **Visual regression:** Chromatic / Percy / Playwright screenshot

### Python
- **Unit / Integration:** pytest
- **HTTP:** httpx + respx
- **DB:** pytest-postgresql or TestContainers
- **E2E:** Playwright Python

### .NET
- **Unit:** xUnit + FluentAssertions
- **Integration:** WebApplicationFactory
- **E2E:** Playwright

### Go
- **Built-in `testing`** + testify
- **HTTP:** httptest
- **DB:** TestContainers-go

---

## Phase 4 — What to test (priority order)

### 4.1. Always test
- Payment & billing logic
- Auth & permission checks
- Data mutations (CRUD)
- Anything that touches money, PII, or external APIs
- Functions with branching logic > 2 paths

### 4.2. Test smart
- Public API contracts (input → output)
- Critical user journeys end-to-end (1 happy path each)
- Cross-cutting concerns: rate limit, error handler, logging

### 4.3. Skip / minimize
- Trivial getters/setters
- Third-party library internals
- Auto-generated code

---

## Phase 5 — Writing testable code

- **Pure functions first.** A function that takes inputs and returns outputs (no side effects) is trivially testable.
- **Inject dependencies.** `class Service(db, mailer)` not `class Service { db = new DB(); }`.
- **Avoid hidden globals.** `process.env.X` baked into the function makes it hard to test. Read once at boot, pass in.
- **Clock injection.** `Date.now()` in business logic → bug. Pass a `clock()` function so tests can freeze time.
- **Small functions, single responsibility.** Easier to test thoroughly.

---

## Phase 6 — Coverage targets (rule of thumb)

| Code type                        | Coverage target |
|----------------------------------|-----------------|
| Business logic                   | 80-90%          |
| Utilities, parsers, formatters   | 90-100%         |
| Glue / framework code            | 40-60%          |
| UI presentation (no logic)       | snapshot or visual only |

> Coverage is a **floor, not a ceiling.** 100% coverage with bad assertions is worthless. 60% with high-quality tests is gold.

---

## Phase 7 — CI integration

`.github/workflows/test.yml` example:

```yaml
name: test
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:16
        env: { POSTGRES_PASSWORD: postgres }
        ports: ['5432:5432']
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
      - run: npm ci
      - run: npm run lint
      - run: npm run typecheck
      - run: npm run test:unit -- --coverage
      - run: npm run test:integration
      - run: npx playwright install --with-deps
      - run: npm run test:e2e
```

Rules:
- All tests must pass before merge — branch protection.
- Coverage must not decrease — Codecov / Codacy diff check.
- Flaky test → quarantine within 24 hours, fix within 1 week.

---

## Phase 8 — Manual QA checklist (per release)

Even with automated tests, run this manually before each release:

- [ ] Sign up new user → email arrives → verify works
- [ ] Log in / out / forgot password
- [ ] Critical user journey end-to-end (per persona)
- [ ] Payment in test mode → check webhook → check DB state
- [ ] On smallest mobile device (320px)
- [ ] On largest desktop (1920px)
- [ ] On slow 3G (Chrome DevTools throttling)
- [ ] With JavaScript disabled (graceful degradation if applicable)
- [ ] In dark mode
- [ ] In Vietnamese AND in any other supported language

---

## Phase 9 — Anti-patterns

- ❌ Tests that mirror the implementation 1:1 — every refactor breaks all tests
- ❌ Sleeping in tests (`setTimeout`, `Thread.sleep`) — use proper synchronization
- ❌ Tests that depend on test execution order
- ❌ Shared test database across tests with no cleanup
- ❌ Mocking your own code instead of the boundary — defeats the purpose
- ❌ Asserting against the entire object when only one field matters
- ❌ "Disable this test for now" — disabled tests are dead tests
- ❌ E2E tests that hit external services in production (use staging or mocked)
- ❌ Snapshot tests for everything — they become rubber-stamp noise
