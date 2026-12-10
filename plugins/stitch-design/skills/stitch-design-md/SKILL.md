---
name: stitch-design-md
description: Synthesizes and maintains a canonical DESIGN.md specification capturing color tokens, typography, spacing, elevation, and component anatomy from screens or codebases.
---

# Stitch DESIGN.md Synthesizer

Extracts visual decisions from generated Stitch screens or existing frontend repositories into a single canonical `DESIGN.md` file that anchors every subsequent UI component.

## When to Use

- Onboarding an existing React/Next.js codebase onto deterministic design tokens.
- Locking visual consistency after approving an initial Stitch UI screen.
- Running `everything-gemini stitch design-md` to scaffold a design specification.

## Canonical `DESIGN.md` Sections

1. **Brand & Visual Atmosphere**: Theme polarity, surface contrast philosophy, motion personality.
2. **Color Palette & Semantic Roles**: Background (`--bg-canvas`, `--bg-surface`), text (`--text-primary`, `--text-muted`), border, accent, and status tokens (`success`, `warning`, `danger`).
3. **Typography Scale**: Display, heading, body, and monospace font families, weights, sizes, line-heights, and letter-spacing.
4. **Spacing & Radius Grid**: Base `4px`/`8px` spatial scale, container widths, and border-radius tiers.
5. **Component Anatomy Rules**: Buttons, inputs, cards, badges, tables, and focus-ring contracts.

## Extraction Workflow

```bash
# Scaffold or refresh DESIGN.md cleanly
everything-gemini stitch design-md --output ./DESIGN.md
```

- Audit existing CSS variables, `tailwind.config.*`, and `theme` objects to eliminate duplicate near-identical color values.
- Cross-reference every semantic role against WCAG 2.2 AA contrast ratios (`>= 4.5:1` for body text, `>= 3:1` for UI controls).
