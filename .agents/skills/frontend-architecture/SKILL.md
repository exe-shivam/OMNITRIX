---
name: frontend-architecture
description: >-
  Use this skill when building or refactoring React, Next.js, TypeScript, Tailwind CSS,
  state management (Zustand, TanStack Query), forms (React Hook Form + Zod), charts (Recharts),
  or frontend performance and SEO features.
---

# Frontend Architecture & Engineering

## Recommended Stack
- **Framework**: Next.js (App Router), React, TypeScript (`strict: true`, zero `any`).
- **Styling & UI**: Tailwind CSS, Shadcn/UI, Radix UI, Lucide Icons.
- **State & Data**:
  - Server/async state: **TanStack Query** (`@tanstack/react-query`) or React Server Components.
  - Client UI state: **Zustand** (keep stores small, sliced, and serializable).
- **Forms & Validation**: **React Hook Form** + **Zod** (`@hookform/resolvers/zod`). Share Zod schemas with backend/API contracts where possible.
- **Data Visualization**: **Recharts** with responsive containers, accessible tooltips, and clear legends.
- **Animation & 3D**: Framer Motion (`motion/react`), Three.js / React Three Fiber.

## Architecture Rules
1. **Server Components by Default**: Keep `"use client"` at leaf interactive components only.
2. **Eliminate Waterfalls**: Fetch independent data in parallel (`Promise.all`) or stream via `Suspense`.
3. **Bundle Discipline**: Use `next/dynamic` for heavy client-only modules (charts, 3D canvases, rich editors).
4. **SEO & Metadata**: Define `metadata` / `generateMetadata`, semantic landmarks (`main`, `nav`, `header`, `footer`), OpenGraph tags, and structured headings (`h1` once per page).
5. **Error & Loading States**: Provide `loading.tsx`, `error.tsx`, and empty states for every route and async widget.

## Verification Checklist
- `npm run lint` and `npx tsc --noEmit` pass with zero errors.
- Critical user flows verified in browser with zero console/network errors.
- Consult Context7 (`resolve-library-id` -> `query-docs`) for current Next.js, React, Tailwind, and Motion APIs.
