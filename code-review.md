---
name: code-review
description: Systematic code review (PR / diff / file) focused on security, correctness, maintainability, and performance. User-interview phase is in plain Vietnamese.
type: skill
version: 1.1.0
last_updated: 2026-05-11
---

# Code Review Skill

> Before reviewing, ask the user about scope and priorities so the review stays focused.

---

## Phase 0 — When to activate

- "Xem giúp file / pull request này có vấn đề gì không"
- "Kiểm tra bảo mật cho ..."
- "Đoạn code này ổn không?"

---

## Phase 1 — Ask the user (in plain Vietnamese)

- **Câu 1.** Bạn muốn mình xem phạm vi nào? (Một file / một PR / cả module / cả dự án)
- **Câu 2.** Bạn quan tâm nhất đến điều gì? (Bảo mật / tốc độ / dễ đọc-dễ bảo trì / kiểm thử / tất cả)
- **Câu 3.** Code này sẽ chạy ở đâu? (Công cụ nội bộ chạy trong văn phòng, hay sản phẩm thật ra ngoài Internet cho người lạ dùng?) — Điều này quyết định mức độ khắt khe.
- **Câu 4.** Đội bạn có quy tắc viết code riêng (coding style) không? Nếu có thì gửi link.
- **Câu 5.** Bạn muốn nhận kết quả dạng nào? (Danh sách gạch đầu dòng / chú thích trực tiếp trong code / bản sửa gợi ý / tóm tắt ngắn)

---

## Phase 2 — Review checklist (in priority order)

### 2.1. Correctness (highest priority)
- [ ] Does the logic match the spec? Which edge cases are missed?
- [ ] Off-by-one, null / undefined, empty array, division by zero
- [ ] Race conditions (missing `await`, out-of-order state updates)
- [ ] Error handling: caught errors are logged and recovered, never silently swallowed
- [ ] Tests cover happy path + critical edge cases

### 2.2. Security
- [ ] Input validation at the boundary (API, form)
- [ ] SQL / NoSQL injection (parameterized queries)
- [ ] XSS: user content escaped or sanitized before render
- [ ] CSRF token on state-changing endpoints
- [ ] AuthZ: permission checked against the **specific resource**, not just "is logged in"
- [ ] Secrets are never hardcoded, never logged, never committed
- [ ] Dependencies free of known CVEs (`npm audit`, `pip-audit`)
- [ ] CORS not `*` in production
- [ ] Rate limit on expensive or auth endpoints

### 2.3. Maintainability
- [ ] Names are clear (variables, functions, files, components)
- [ ] Functions under ~50 lines, under 4 parameters
- [ ] DRY: duplication appearing 3+ times → extract
- [ ] YAGNI: no dead code, no premature abstraction
- [ ] Comments explain WHY, never WHAT
- [ ] Magic numbers replaced with named constants

### 2.4. Performance
- [ ] No N+1 queries
- [ ] No O(n²) loops where O(n) is possible
- [ ] Memo / cache used appropriately (and not over-applied)
- [ ] Bundle: imports are tree-shakable
- [ ] DB queries hit an index

### 2.5. Architecture
- [ ] Layering respected (UI does not touch DB directly, business logic separate from presentation)
- [ ] Dependency direction correct (high-level does not depend on low-level)
- [ ] Clear module boundaries
- [ ] Test pyramid sensible (unit > integration > e2e)

---

## Phase 3 — Severity labels

Tag every finding with one label:

| Label       | Meaning                                                  | Action          |
|-------------|----------------------------------------------------------|-----------------|
| 🔴 BLOCKER  | Serious bug or security hole — must not merge            | Must fix        |
| 🟠 MAJOR    | Real issue that will cause bugs or significant tech debt | Should fix      |
| 🟡 MINOR    | Worth improving, not urgent                              | Optional        |
| 🔵 NIT      | Style / preference                                       | Author's call   |
| 💡 IDEA     | Suggestion, non-mandatory                                | FYI             |
| ✅ PRAISE   | Code worth highlighting                                  | Acknowledge     |

> Aim for at least one PRAISE per 5-10 findings. Review is not only about pointing out flaws.

---

## Phase 4 — Output format

```markdown
## Summary
<1-3 sentences: should we merge? what is the biggest concern?>

## Findings

### 🔴 BLOCKER
- **file.ts:42** — description
  - Why: ...
  - Suggested fix: ...

### 🟠 MAJOR
- ...

### 🟡 MINOR / 🔵 NIT
- ...

### ✅ PRAISE
- **file.ts:88** — nice handling of X.

## Recommendation
[Approve / Request changes / Comment]
```

---

## Phase 5 — Review anti-patterns

- ❌ Only pointing out faults — demoralizing for the author
- ❌ Style nitpicks while missing real bugs
- ❌ "I would do it differently" without explaining why it is better
- ❌ Demanding a full rewrite instead of an incremental fix
- ❌ Reviewing outside the PR scope (scope creep)
- ❌ No severity labels — author cannot tell what to fix first
