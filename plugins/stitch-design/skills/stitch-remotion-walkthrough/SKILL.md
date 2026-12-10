---
name: stitch-remotion-walkthrough
description: Generates programmatic Remotion React video compositions with smooth camera pans, highlights, and feature callouts showcasing built UI screens.
---

# Stitch Remotion Walkthrough

Builds deterministic, code-driven Remotion product walkthrough videos from completed React/Stitch screens for release launches, docs, and stakeholder demos.

## When to Use

- Creating animated launch demos or product tour MP4s after building screens with `stitch-react-components`.
- Generating social-ready showcase clips synchronized with `viral-launch-craftsman`.

## Video Composition Architecture

1. **Composition Registration (`src/remotion/Root.tsx`)**:
   - Define `1920x1080` at `30fps` (or `60fps` for smooth cursor animations) with structured input props.
2. **Scene Sequences**:
   - **Intro Slate (`0-60f`)**: Product title + canonical `DESIGN.md` visual theme backdrop.
   - **Screen Pan & Zoom (`60-240f`)**: Animated viewport showcase using `spring()` and `interpolate()`.
   - **Feature Callouts (`240-360f`)**: Highlight cards anchored over key UI metrics or micro-components.
3. **Render Command**:
   ```bash
   npx remotion render src/remotion/index.ts ProductWalkthrough out/walkthrough.mp4
   ```

## Quality Guardrails

- Clamp all `interpolate()` calls with `{ extrapolateLeft: 'clamp', extrapolateRight: 'clamp' }`.
- Reuse colors and font families directly from `DESIGN.md` so launch videos match production UI identically.
