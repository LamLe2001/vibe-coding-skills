---
name: frontend-impl
description: Frontend implementation skill (React / Next.js / Vue / SwiftUI / Flutter). Use AFTER ui-ux.md design brief is locked. User-interview phase is in plain Vietnamese.
type: skill
stack: React 18+ / Next.js 14+ / Vue 3 / SwiftUI / Flutter / Tailwind
version: 1.1.0
last_updated: 2026-05-11
---

# Frontend Implementation Skill

> This skill runs **after** `ui-ux.md` has produced a confirmed design brief. It focuses on state, data fetching, performance, and type safety.

---

## Phase 0 — When to activate

- "Code phần giao diện này ..."
- "Kết nối API vào trang ..."
- "Trang chạy chậm, tối ưu giúp ..."
- "Khởi tạo dự án Next.js / Vite ..."

---

## Phase 1 — Ask the user (in plain Vietnamese)

Almost everything here is technical. Translate every question into something a non-developer can answer. If the user truly does not know, propose a sensible default and explain it in one short sentence.

- **Câu 1.** Bạn muốn người dùng truy cập bằng cách nào? (Mở trình duyệt như Chrome / Safari, hay cài app trên điện thoại, hay cài chương trình trên máy tính?)
- **Câu 2.** Bạn có muốn trang xuất hiện được trên Google khi người ta tìm kiếm không? (Nếu CÓ → cần SEO; nếu KHÔNG, ví dụ là trang quản trị nội bộ → không cần)
- **Câu 3.** Trang có cần tải nhanh ngay cả ở mạng yếu (3G) không?
- **Câu 4.** Bạn có muốn người dùng dùng được khi tạm mất mạng không? (Ví dụ ghi chú offline rồi đồng bộ sau)
- **Câu 5.** Trang sẽ có nhiều hình ảnh / video không? Có upload ảnh không?
- **Câu 6.** Bạn (hoặc người nào đó) có sẽ tự cập nhật nội dung sau này không? (Nếu CÓ → cần trang quản trị hoặc CMS)

> If the user is non-technical: propose a default stack (e.g. **Next.js 14 + TypeScript + Tailwind + shadcn/ui + TanStack Query**, deploy to Vercel) and explain it in one Vietnamese paragraph, then ask for approval.

---

## Phase 2 — Implementation principles

### 2.1. Component architecture
- **Server vs Client (Next.js App Router):** default Server, add `'use client'` only when state, effects, or event handlers are needed.
- **Folder shape:** `components/ui/` for primitives (from `ui-ux.md`), `components/feature/` for composites.
- **Co-locate:** test, story, and CSS module live in the same folder as the component.
- **Single responsibility:** components over 200 lines should be split.

### 2.2. State layers

| Layer        | Use for                                  | Tool                          |
|--------------|------------------------------------------|-------------------------------|
| URL          | Filters, pagination, modal-open state    | searchParams, router          |
| Server cache | Data from APIs                           | TanStack Query / SWR / RSC    |
| Global       | Auth user, theme, cart                   | Zustand / Context             |
| Local        | Input focus, hover, expanded             | useState                      |
| Form         | Form values & validation                 | react-hook-form               |

> The two layers people forget most are **URL** and **server cache**. Use them before reaching for global state.

### 2.3. Data fetching pattern (TanStack Query)
```ts
// 1. Query key factory
export const userKeys = {
  all: ['users'] as const,
  list: (filters: Filters) => [...userKeys.all, 'list', filters] as const,
  detail: (id: string) => [...userKeys.all, 'detail', id] as const,
};

// 2. Hook
export function useUser(id: string) {
  return useQuery({
    queryKey: userKeys.detail(id),
    queryFn: () => api.getUser(id),
    staleTime: 60_000,
  });
}

// 3. Mutation: invalidate targeted keys, not the world
useMutation({
  mutationFn: api.updateUser,
  onSuccess: (data) => {
    qc.invalidateQueries({ queryKey: userKeys.detail(data.id) });
  },
});
```

### 2.4. TypeScript discipline
- Strict mode: `"strict": true`, `"noUncheckedIndexedAccess": true`
- No `any`. Use `unknown` and narrow.
- Derive API response types from zod schemas: `z.infer<typeof Schema>`.
- Props interface lives next to the component; export it only when reused.

### 2.5. Performance checklist
- [ ] Code-split per route (Next.js auto, Vite manual `lazy()`)
- [ ] Images: `next/image`, or `<img loading="lazy" width height>`
- [ ] Fonts: preload, `font-display: swap`
- [ ] Long lists (>50 items) → virtualization (`@tanstack/react-virtual`)
- [ ] Memoize expensive computes with `useMemo`; wrap pure components with `memo()` only when props are stable
- [ ] Avoid re-renders: split context, use selector pattern
- [ ] Lighthouse score ≥ 90 (LCP < 2.5s, CLS < 0.1, INP < 200ms)

### 2.6. Accessibility
- Semantic HTML — `<button>`, not `<div onClick>`
- Every input has a `<label htmlFor=...>`
- Visible focus state — never `outline: none` without a custom focus style
- Modal: focus-trap, `Esc` closes, `aria-modal="true"`
- Everything reachable by keyboard

---

## Phase 3 — File structure reference (Next.js App Router)

```
app/
  layout.tsx
  page.tsx
  (auth)/
    login/page.tsx
  dashboard/
    layout.tsx
    page.tsx
    loading.tsx
    error.tsx
components/
  ui/        # primitives from ui-ux.md (Button, Input, Card)
  feature/   # composites (UserCard, OrderTable)
lib/
  api/       # API client + zod schemas
  hooks/
  utils/
stores/      # Zustand stores
styles/
public/
```

---

## Phase 4 — Anti-patterns

- ❌ Fetching inside `useEffect` instead of TanStack Query / RSC
- ❌ Prop drilling more than 3 levels — use context or composition
- ❌ Global state for transient data (form drafts, modal-open)
- ❌ `key={index}` for lists that can reorder
- ❌ Inline functions in a dependency array → infinite loop
- ❌ Importing whole libraries when one function is enough (`import _ from 'lodash'`)
- ❌ Runtime-heavy CSS-in-JS — prefer Tailwind, CSS Modules, or vanilla-extract
- ❌ Not handling loading / error / empty states — feels frozen
