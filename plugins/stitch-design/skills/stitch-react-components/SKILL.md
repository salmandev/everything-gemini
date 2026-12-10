---
name: stitch-react-components
description: Converts UI layouts and DESIGN.md specifications into modular, strongly-typed React 19 and Vite components with bidirectional design synchronization.
---

# Stitch React Components

Translates Stitch UI screens and `DESIGN.md` design tokens into clean, composable React 19 / TypeScript components ready for production Vite or Next.js workspaces.

## When to Use

- Converting approved visual designs or mockups into typed React components.
- Refactoring monolithic JSX pages into reusable, token-driven presentation and container components.
- Syncing updated layout changes back to the repository's `DESIGN.md` contract.

## Component Engineering Rules

1. **Strict TypeScript Interfaces**: Export explicit `Props` types with sensible defaults and zero `any` leaks.
2. **Design Token Binding**: Bind all colors, radii, spacing, and typography exclusively to `DESIGN.md` CSS custom properties or Tailwind utility aliases.
3. **Zero-CLS Resilience**: Pair async data blocks with dimension-matched skeleton placeholders and accessible `aria-busy` attributes.
4. **Modular File Layout**:
   - `src/components/<domain>/<ComponentName>.tsx`
   - `src/components/<domain>/<ComponentName>.test.tsx`
   - Barrel exports in `src/components/index.ts`

## Verification Checklist

- Confirm TypeScript compilation (`tsc --noEmit`) with zero warnings.
- Verify responsive behavior at `375px`, `768px`, and `1440px` viewports.
- Audit rendered DOM landmarks and keyboard focus traversal.
