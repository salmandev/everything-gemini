---
name: stitch-loop
description: Orchestrates an autonomous multi-screen baton build loop using .stitch/next-prompt.md and .stitch/manifest.json to iteratively design, implement, and verify web apps.
---

# Stitch Loop: Autonomous Multi-Screen Baton Orchestrator

Implements an iterative, stateful baton loop for building multi-page web applications screen by screen while preserving strict consistency with `DESIGN.md`.

## When to Use

- Building multi-screen applications (Landing -> Onboarding -> Dashboard -> Settings) without losing context between iterations.
- Running `everything-gemini stitch init`, `everything-gemini stitch loop`, or `everything-gemini stitch status`.

## Baton Loop Architecture

```text
[.stitch/next-prompt.md] ---> Enhance Prompt ---> Generate/Build Screen
         ^                                                  |
         |                                                  v
Update Baton & Manifest <--- Verify A11y & Build <--- Bind DESIGN.md Tokens
```

## State Artifacts

- `.stitch/next-prompt.md` — Active screen brief, acceptance criteria, and next baton target.
- `.stitch/manifest.json` — Completed screens ledger, token compliance status, and route map.
- `DESIGN.md` — Canonical design system contract referenced on every pass.

## CLI Usage

```bash
# Inspect Stitch Design Studio status
everything-gemini stitch status

# Initialize .stitch baton state in current workspace
everything-gemini stitch init --output ./

# Generate canonical DESIGN.md starter
everything-gemini stitch design-md --output ./

# Run iterative baton loop preview
everything-gemini stitch loop --dry-run --json
```
