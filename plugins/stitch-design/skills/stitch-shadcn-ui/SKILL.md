---
name: stitch-shadcn-ui
description: Discovers, configures, and customizes accessible shadcn/ui and Radix primitives strictly aligned with DESIGN.md tokens and keyboard navigation standards.
---

# Stitch shadcn/ui Integration

Wires accessible `shadcn/ui` and Radix primitives into React workspaces while enforcing `DESIGN.md` CSS variable theming and strict ARIA compliance.

## When to Use

- Scaffolding accessible dialogs, popovers, command palettes, tables, forms, or toast notifications.
- Aligning `components.json` and CSS theme tokens (`--background`, `--foreground`, `--primary`, `--ring`) with `DESIGN.md`.

## Integration Workflow

1. **Audit Theme Mapping**:
   - Map `DESIGN.md` surface, foreground, accent, muted, and destructive colors to standard CSS custom properties in `globals.css`.
2. **Select Minimal Primitives**:
   - Add only required primitives (`button`, `card`, `dialog`, `badge`, `tabs`, `table`, `skeleton`) rather than importing unused bloat.
3. **Enforce Accessibility**:
   - Preserve Radix keyboard shortcuts (`Escape` to close, arrow-key navigation in menus/tabs, roving `tabIndex`).
   - Pair icon-only buttons with descriptive `aria-label` attributes.
4. **Compose Domain Variants**:
   - Extend primitive variants via `class-variance-authority` (`cva`) for domain-specific states (`status`, `severity`, `density`).
