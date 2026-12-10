# Everything Gemini Stitch Design-to-Code Standards

1. **Canonical `DESIGN.md` First**: Extract or author a `DESIGN.md` token specification before generating application UI components so palette, typography, spacing, and elevation remain unified across screens.
2. **Semantic Design Tokens Only**: Never hardcode arbitrary hex colors or pixel magic numbers when a semantic CSS variable or Tailwind/StyleX token exists in `DESIGN.md`.
3. **WCAG AA/AAA Contrast & Keyboard Semantics**: All interactive controls, buttons, dialogs, and navigation landmarks must preserve >= 4.5:1 contrast, visible focus rings, and proper ARIA roles.
4. **Zero-CLS Layout Stability**: Reserve explicit dimensions or aspect ratios for async images, skeletons, cards, and modals to prevent Cumulative Layout Shift during hydration.
5. **Baton State Continuity**: When iterating across multi-page applications, always update `.stitch/next-prompt.md` and `.stitch/manifest.json` after verifying each completed screen.
