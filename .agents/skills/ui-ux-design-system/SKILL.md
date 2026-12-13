---
name: ui-ux-design-system
description: >-
  Use this skill when designing user interfaces, design systems, component libraries,
  landing pages, dashboards, 3D web experiences, animations, or performing visual QA
  and accessibility audits.
---

# UI/UX Design & Creative Engineering

## Core Design Principles
- **Visual Hierarchy**: Establish clear focal points using scale, weight, contrast, and whitespace—never clutter.
- **Typography**: Pair expressive display/heading type with highly legible body fonts; enforce consistent modular scale and line-height (`1.5` body, `1.1–1.25` headings).
- **Color & Contrast**: Use semantic design tokens (`bg-background`, `text-foreground`, `text-muted-foreground`, `border`). Meet **WCAG 2.1 AA** (`>= 4.5:1` normal text, `>= 3:1` large text/UI).
- **Layout & Responsiveness**: Mobile-first grid/flex architecture, consistent spacing rhythm (`4px`/`8px` base), zero horizontal overflow at `375px`, `768px`, `1280px`, and `1440px`.

## Anti-Slop Quality Gate
- Avoid generic AI-generated templates, rainbow/neon gradients, gratuitous glassmorphism, and decorative-only animations.
- Every micro-interaction must communicate state, causality, or spatial continuity.
- Always honor `prefers-reduced-motion`.

## Component & Motion Stack
- **Primitives & UI**: Radix UI (`@radix-ui/react-*`) + Shadcn/UI patterns + Tailwind CSS tokens + Lucide Icons (`lucide-react`) or Iconify.
- **Motion**: Framer Motion (`motion/react`) for layout transitions, spring physics, and gesture-driven micro-interactions. Animate `transform` and `opacity` only for 60fps performance.
- **3D Experiences**: Three.js + React Three Fiber (`@react-three/fiber`, `@react-three/drei`) with dynamic imports (`ssr: false`), disposal cleanup, and performance budgets.
- **Component Documentation**: Storybook for isolated component states, variants, and visual regression.

## Design-to-Code & Visual QA Workflow
1. Inspect design tokens, spacing, and responsive breakpoints (Figma MCP / Mobbin references when authenticated).
2. Build accessible semantic HTML + Radix primitives first, then layer styling and motion.
3. Verify live rendered UI across mobile and desktop viewports using Chrome DevTools / Playwright / browser inspection; check console errors, contrast, keyboard navigation, and CLS.
