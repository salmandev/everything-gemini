---
name: plugin-forge-architect
description: Architects, scaffolds, validates, and exports modular Everything Gemini plugins with v2 plugin.json manifests, marketplace indexing, and portable bundles.
---

# Plugin Forge Architect

Guides agents through designing cohesive domain plugins, authoring Everything Gemini Plugin Spec v2 manifests, registering in `plugins/marketplace.json`, and exporting portable bundles.

## When to Use

- Creating a new domain plugin (`everything-gemini plugin create <name>`).
- Upgrading legacy single-field `plugin.json` files to the v2 schema.
- Exporting a plugin into a portable cross-IDE package (`everything-gemini plugin export <name> --format portable`).

## Plugin Blueprint Layout

```text
plugins/<plugin-name>/
├── plugin.json             # Required v2 manifest
├── rules/<domain>.md       # Scoped architectural & safety guardrails
└── skills/<skill-name>/
    ├── SKILL.md            # Progressive disclosure runbook (<=250 lines)
    └── scripts/*.sh        # Optional executable automation
```

## Lifecycle Commands

```bash
# List all registered plugins in Marketplace 2.0
everything-gemini plugin list

# Scaffold a new plugin cleanly
everything-gemini plugin create my-domain --dry-run

# Validate manifests against schema & marketplace index
everything-gemini plugin validate --json

# Export portable cross-IDE bundle
everything-gemini plugin export stitch-design --format portable --output ./dist/stitch-design
```
