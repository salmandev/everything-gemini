---
name: stitch-enhance-prompt
description: Transforms rough UI concepts into structured, high-fidelity design prompts with explicit layout grids, typography, color hierarchy, and responsive states.
---

# Stitch Enhance Prompt

Expands vague interface requests into deterministic, design-system-aware prompts ready for Stitch MCP screen synthesis and frontend generation.

## When to Use

- The user provides a brief or ambiguous UI idea (e.g., "build a fintech dashboard" or "make a pricing page").
- Starting a new screen in `stitch-design` before invoking layout generation or `stitch-design-md`.

## Prompt Expansion Protocol

1. **Extract Intent & Primary User Action**:
   - Identify the target persona, core task (JTBD), and information hierarchy.
2. **Inject Structural Layout Grid**:
   - Specify viewport constraints (Desktop `1440px` 12-column grid, Mobile `390px` 4-column stack).
   - Define landmark regions: persistent sidebar/header, hero summary strip, primary canvas, secondary inspector.
3. **Define Aesthetic & Token Direction**:
   - Pull existing palette, font pairings, radius scale, and shadow elevation from `DESIGN.md` if present; otherwise propose an accessible high-contrast token palette.
4. **Enumerate Micro-States**:
   - Require explicit loading skeletons, empty states, error banners, hover/focus feedback, and responsive collapse rules.

## Output Template

```markdown
### Enhanced Design Brief: [Screen Name]
- **Viewport Targets**: Desktop (1440x900), Mobile (390x844)
- **Visual Direction**: [Surface hierarchy, primary/accent palette, typography scale]
- **Layout Architecture**: [Grid structure, card density, spacing cadence]
- **Interactive & Edge States**: [Loading skeletons, empty state CTA, validation feedback]
- **Accessibility Baseline**: WCAG 2.2 AA contrast, keyboard focus order, semantic landmarks
```
