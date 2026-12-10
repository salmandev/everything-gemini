# 📜 Changelog

All notable changes to **Everything Gemini (`everything-gemini`)** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [4.1.0] - 2026-12-04

### Added
- **Plugin Marketplace 2.0 & Stitch Design Studio (183 Total Components, 134 Progressive Skills, 36 Scoped Subagents, 13 Lifecycle Hooks, 10 First-Party Plugins)**:
  - **Everything Gemini Plugin Spec v2 & Marketplace Registry** ([`plugins/marketplace.json`](plugins/marketplace.json)):
    - Upgraded all 6 existing plugin manifests (`core`, `gemini-argon-3d`, `google-cloud`, `python-ai`, `security-shield`, `web-fullstack`) to Plugin Spec v2 (`name`, `displayName`, `version`, `description`, `category`, `skills`, `rules`, `agents`, `hooks`, `mcpServers`).
    - Added automated Plugin Spec v2 and `marketplace.json` integrity validation to [`scripts/validate.sh`](scripts/validate.sh).
  - **Stitch Design Studio Plugin** (`plugins/stitch-design/`, 6 skills):
    - [`stitch-enhance-prompt`](plugins/stitch-design/skills/stitch-enhance-prompt/SKILL.md): Expands rough UI requests into structured design briefs with grids, typography, and micro-states.
    - [`stitch-design-md`](plugins/stitch-design/skills/stitch-design-md/SKILL.md): Extracts and maintains a canonical `DESIGN.md` token contract.
    - [`stitch-react-components`](plugins/stitch-design/skills/stitch-react-components/SKILL.md): Generates token-bound, modular React 19 components.
    - [`stitch-shadcn-ui`](plugins/stitch-design/skills/stitch-shadcn-ui/SKILL.md): Discovers and configures accessible Radix / `shadcn/ui` primitives aligned with `DESIGN.md`.
    - [`stitch-loop`](plugins/stitch-design/skills/stitch-loop/SKILL.md) + executable runner [`stitch-loop.sh`](plugins/stitch-design/skills/stitch-loop/scripts/stitch-loop.sh): Autonomous multi-screen baton loop (`.stitch/next-prompt.md`).
    - [`stitch-remotion-walkthrough`](plugins/stitch-design/skills/stitch-remotion-walkthrough/SKILL.md): Programmatic Remotion React video walkthrough compositions.
  - **Plugin Forge Meta-Plugin** (`plugins/plugin-forge/`, 1 skill):
    - [`plugin-forge-architect`](plugins/plugin-forge/skills/plugin-forge-architect/SKILL.md): Blueprints, validates, and packages portable Everything Gemini plugins.
  - **Observability & Incident Ops Plugin** (`plugins/observability-ops/`, 2 skills):
    - [`log-trace-triage`](plugins/observability-ops/skills/log-trace-triage/SKILL.md) & [`crash-dump-analyzer`](plugins/observability-ops/skills/crash-dump-analyzer/SKILL.md): OpenTelemetry log/trace correlation and thread stack/heap crash forensics.
  - **Workspace & Delivery Connectors Plugin** (`plugins/workspace-connect/`, 1 skill):
    - [`issue-pr-sync-orchestrator`](plugins/workspace-connect/skills/issue-pr-sync-orchestrator/SKILL.md): Cross-tool PR, issue tracker, and team chat release synchronization.
  - **2 New Scoped Subagents (`agents/`)**:
    - [`stitch-design-engineer`](agents/stitch-design-engineer.md) (35th subagent) & [`plugin-architect`](agents/plugin-architect.md) (36th subagent).
  - **CLI Commands (`everything-gemini plugin` & `everything-gemini stitch`)**:
    - Full marketplace management (`list`, `info`, `validate`, `create`, `export --format portable`) and Stitch Design Studio runner (`init`, `design-md`, `loop`, `status`), plus `stitch` and `observability` install profiles.

## [4.0.0] - 2026-11-16

### Added
- **Everything Gemini 4.0 "The Gemini Enterprise OS" (171 Total Components, 124 Progressive Skills, 34 Scoped Subagents, 13 Lifecycle Hooks)**:
  - **5-Layer Operating System Architecture Specification** ([`docs/GEMINI-4.0-REFERENCE-ARCHITECTURE.md`](docs/GEMINI-4.0-REFERENCE-ARCHITECTURE.md)):
    - Formally defines the 5 operating system layers: (1) Operator Surface, (2) Cognitive & Runtime Engine, (3) Virtual Agency & Swarm Layer, (4) Design & Craftsmanship Engine, and (5) GeminiShield Security & Governance Platform.
  - **GeminiShield Autonomous Security & Guardrail Engine** ([`skills/gemini-shield/SKILL.md`](skills/gemini-shield/SKILL.md)):
    - Deep credential scanning for Google Gemini API keys, service accounts, OpenAI/Anthropic keys, and GitHub tokens.
    - Automated prompt injection & jailbreak heuristics detection.
    - Tool execution sandboxing verifying principle of least privilege.
    - Standalone executable scanner script ([`skills/gemini-shield/scripts/shield-scan.sh`](skills/gemini-shield/scripts/shield-scan.sh)) supporting `scan`, `audit`, `fix`, `--dry-run`, and `--json`.
  - **34th Scoped Subagent: `gemini-shield-sentinel`** ([`agents/gemini-shield-sentinel.md`](agents/gemini-shield-sentinel.md)):
    - Lead Security Sentinel & Guardrail Auditor verifying workspace permissions, intercepting unsafe bash operations, and guarding against prompt injection.
  - **Viral Launch Craftsman Runbook** ([`skills/viral-launch-craftsman/SKILL.md`](skills/viral-launch-craftsman/SKILL.md)):
    - Multi-channel product distribution engine for Product Hunt, Hacker News Show HN, X/Twitter technical threads, Reddit community discussions, and LinkedIn narratives.
  - **Market Intelligence Researcher** ([`skills/market-intelligence-researcher/SKILL.md`](skills/market-intelligence-researcher/SKILL.md)):
    - Autonomous competitor analysis, perceptual positioning maps, and developer TAM modeling.
  - **Guided Onboarding Wizard & CLI Subcommands**:
    - Added `everything-gemini setup` / `everything-gemini install --guided` for interactive persona-based profile selection.
    - Added `everything-gemini shield [scan|audit|fix]` for direct security audits.
    - Added `everything-gemini marketing [launch|research]` for synchronized launch distribution.
    - Added modular installation profiles: `agency`, `game`, `astryx`, `shield`, and `cloud`.
  - **Comprehensive Test Suite & Ecosystem Validation**:
    - Updated [`tests/cli.test.js`](tests/cli.test.js) asserting all 171 ecosystem components across 66 tests with 0 failures.

## [3.6.0] - 2026-11-15

### Added
- **Meta Astryx Agent-Ready Design System, Micro-Components & UI Craftsman (167 Total Components, 121 Progressive Skills, 33 Scoped Subagents, 13 Lifecycle Hooks)**:
  - **Meta Astryx Design System Architecture** ([`skills/astryx-agent-design-system/SKILL.md`](skills/astryx-agent-design-system/SKILL.md)):
    - Integrated Meta Astryx (`meta/astryx`) open-source design system conventions, StyleX compile-time CSS-in-JS abstractions, and cascade-based token overrides.
    - Eject / Swizzle CLI runner ([`skills/astryx-agent-design-system/scripts/astryx-catalog.sh`](skills/astryx-agent-design-system/scripts/astryx-catalog.sh)) supporting `list`, `preview`, `swizzle`, and `status`.
  - **Agent UI Micro-Components Runbook** ([`skills/agent-ui-micro-components/SKILL.md`](skills/agent-ui-micro-components/SKILL.md)):
    - Practical runbook for autonomous agents building realistic feedback states: determinate/indeterminate progress bars (`aria-valuenow`, percentage width transitions), zero-CLS skeleton shimmer screens, streaming LLM token carets, circular SVG gauges, and terminal CLI spinners.
  - **33rd Scoped Subagent: `frontend-ui-craftsman`** ([`agents/frontend-ui-craftsman.md`](agents/frontend-ui-craftsman.md)):
    - Lead Frontend & UI Systems Engineer mastering React 19, Meta Astryx component patterns, StyleX/CSS Cascade tokens, zero-CLS skeleton loaders, progress bars, and accessible feedback widgets.
  - **Astryx CLI Command (`everything-gemini astryx` / `everything-gemini uikit`)**:
    - Direct CLI orchestration for listing available agent-ready components, previewing token contracts, and swizzling unminified source code into projects.
  - **Comprehensive Test Suite & Ecosystem Validation**:
    - Updated [`tests/cli.test.js`](tests/cli.test.js) asserting all 167 ecosystem components across 65 tests with 0 failures.

## [3.5.0] - 2026-11-11

### Added
- **Autonomous Company OS Phase 2: Growth, Marketing & Product Design Division (164 Total Components, 119 Progressive Skills, 32 Scoped Subagents, 13 Lifecycle Hooks)**:
  - **Growth & Design Avatars Fleet** (`agents/`):
    - **`cmo`** ([`agents/cmo.md`](agents/cmo.md)): Chief Marketing Officer directing brand positioning, competitive differentiators, multi-channel GTM launch campaigns, DevRel distribution, and marketing OKRs.
    - **`growth-hacker`** ([`agents/growth-hacker.md`](agents/growth-hacker.md)): Growth & Viral Loop Engineer designing product-led growth (PLG) mechanics, AARRR pirate metric funnels, viral sharing incentives ($K$-factor $\ge 1.2$), and scientific A/B test experiments.
    - **`ui-ux-designer`** ([`agents/ui-ux-designer.md`](agents/ui-ux-designer.md)): Lead Product & Interaction Designer architecting design token systems, responsive wireframe layouts, WCAG AAA accessibility compliance, and 6-state component catalogs.
    - **`copywriter`** ([`agents/copywriter.md`](agents/copywriter.md)): Senior Technical Copywriter crafting high-converting landing page value propositions, multi-platform social launch packs (LinkedIn, X/Twitter, Reddit), developer documentation quickstarts, and empathetic terminal microcopy.
  - **Growth Engine & Design System Skills** (`skills/`):
    - **`agency-growth-engine`** ([`skills/agency-growth-engine/SKILL.md`](skills/agency-growth-engine/SKILL.md)): GTM campaign orchestrator and AARRR conversion pipeline builder with automated runner script ([`skills/agency-growth-engine/scripts/agency-growth.sh`](skills/agency-growth-engine/scripts/agency-growth.sh)).
    - **`agency-design-system`** ([`skills/agency-design-system/SKILL.md`](skills/agency-design-system/SKILL.md)): Scalable design token architecture, typographic scales, 4px/8px spacing grids, responsive breakpoints, and WCAG 2.1 AA/AAA accessibility matrices.
  - **Agency CLI Enhancements (`everything-gemini agency`)**:
    - Added `agency campaign` subcommand for rapid GTM campaign synthesis and growth playbook generation.
    - Updated `agency status` to report 10 active avatars across Executive, Growth & Design, Delivery, and Operations divisions.
  - **Comprehensive Test Suite & Ecosystem Validation**:
    - Updated [`tests/cli.test.js`](tests/cli.test.js) validating all 164 ecosystem components across 64 tests with 0 failures.

## [3.4.0] - 2026-11-10

### Added
- **Autonomous Company OS & C-Suite Boardroom Intelligence (158 Total Components, 117 Progressive Skills, 28 Scoped Subagents, 13 Lifecycle Hooks)**:
  - **Autonomous C-Suite & Engineering Avatars Fleet** (`agents/`):
    - **`ceo`** ([`agents/ceo.md`](agents/ceo.md)): Chief Executive Officer setting overarching company vision, OKRs, MVP feature boundaries, executive consensus, and final ship/no-ship authority.
    - **`cto`** ([`agents/cto.md`](agents/cto.md)): Chief Technology Officer leading system architecture, ADR governance, non-functional requirements, and tech debt containment.
    - **`ciso`** ([`agents/ciso.md`](agents/ciso.md)): Chief Information Security Officer enforcing zero-trust defense, STRIDE threat modeling, OWASP compliance, and holding unilateral security veto authority.
    - **`cpo`** ([`agents/cpo.md`](agents/cpo.md)): Chief Product Officer authoring PRDs, user journey maps, feature roadmaps, and BDD acceptance criteria.
    - **`fullstack-developer`** ([`agents/fullstack-developer.md`](agents/fullstack-developer.md)): Lead Fullstack Engineer implementing production features with clean architecture, surgical diffs, API endpoints, modern frontend UI, and database schemas.
    - **`automation-tester`** ([`agents/automation-tester.md`](agents/automation-tester.md)): Senior QA Automation Engineer building Playwright E2E suites, visual regression pixel testing, fuzzing suites, and certifying gold release criteria.
  - **Executive Boardroom & Sprint Runner Skills** (`skills/`):
    - **`agency-boardroom`** ([`skills/agency-boardroom/SKILL.md`](skills/agency-boardroom/SKILL.md)): Structured boardroom debate and consensus protocol inspired by `agency-agents`. Convenes executive avatars to resolve strategic dilemmas, enforce security/architecture vetoes, and synthesize formal Sprint Directives.
    - **Boardroom Runner Engine** ([`skills/agency-boardroom/scripts/agency-boardroom.sh`](skills/agency-boardroom/scripts/agency-boardroom.sh)): Automated CLI runner supporting `debate`, `plan`, `veto-check`, and `status` with `--dry-run` and `--json`.
    - **`agency-sprint-runner`** ([`skills/agency-sprint-runner/SKILL.md`](skills/agency-sprint-runner/SKILL.md)): Four-stage autonomous software delivery pipeline (Spec $\rightarrow$ Build $\rightarrow$ Verify $\rightarrow$ Certify) orchestrating CPO, Fullstack Dev, Automation QA, and C-Suite sign-offs.
  - **Agency CLI Command (`everything-gemini agency` / `everything-gemini company`)**:
    - Direct CLI orchestration for executive debates, boardroom status dashboards, and CISO/CTO/CEO veto checks.
  - **Comprehensive Test Suite & Ecosystem Validation**:
    - Expanded [`tests/cli.test.js`](tests/cli.test.js) to assert 158 total components, 117 progressive skills, 28 scoped subagents, and 13 hooks across 64 test suites.

## [3.3.0] - 2026-11-03

### Added
- **Gemini Game Studios Architecture (150 Total Components, 115 Progressive Skills, 22 Scoped Subagents, 13 Lifecycle Hooks)**:
  - **`game-director`** ([`agents/game-director.md`](agents/game-director.md)): 22nd Scoped Subagent managing multi-department game production, GDD authoring, sprint milestone roadmaps, and gold release certification.
  - **`game-studio`** ([`skills/game-studio/SKILL.md`](skills/game-studio/SKILL.md)): Complete virtual game studio orchestrator covering creative, engineering, art, audio, and QA tracks.
  - **`game-audio-synthesizer`** ([`skills/game-audio-synthesizer/SKILL.md`](skills/game-audio-synthesizer/SKILL.md)): Pure Web Audio API procedural sound synthesizer (lasers, jumps, explosions, coin chimes, engine drones, and dynamic ambient music).
  - **Game Studio CLI Orchestration**: Added `everything-gemini game-studio` (`game`, `studio`) supporting `gdd`, `plan`, `audit`, and `init`.

## [3.2.0] - 2026-11-01

### Added
- **Gemini 4 Argon 3D Games & Spatial Computing Suite (147 Total Components, 113 Progressive Skills, 21 Scoped Subagents, 13 Lifecycle Hooks)**:
  - **`spatial-game-architect`** ([`agents/spatial-game-architect.md`](agents/spatial-game-architect.md)): 21st Scoped Subagent specializing in real-time 3D web graphics, browser game loops, procedural asset pipelines, and multi-turn visual critique loops.
  - **`argon-3d-scene-architect`** ([`skills/argon-3d-scene-architect/SKILL.md`](skills/argon-3d-scene-architect/SKILL.md)): High-performance Three.js, WebGL2, and WebGPU scene graphs, PBR materials, soft shadows, EffectComposer post-processing (Bloom, SSAO), and WebGL context-loss recovery.
  - **`argon-3d-game-engine`** ([`skills/argon-3d-game-engine/SKILL.md`](skills/argon-3d-game-engine/SKILL.md)): Decoupled fixed-timestep physics loops (60Hz accumulator), player controllers, camera follow rigs, and finite state machines.
  - **`argon-procedural-asset-generator`** ([`skills/argon-procedural-asset-generator/SKILL.md`](skills/argon-procedural-asset-generator/SKILL.md)): Algorithmic mesh generation, elevation-gradient vertex-colored terrain, procedural pine trees, canvas textures, and massive `InstancedMesh` batching.
  - **`argon-visual-critique-loop`** ([`skills/argon-visual-critique-loop/SKILL.md`](skills/argon-visual-critique-loop/SKILL.md)): Multi-turn visual critique and autonomous self-refinement evaluating camera framing, lighting contrast, shadow acne, and PBR materials.
  - **`gemini-argon-3d` Plugin** ([`plugins/gemini-argon-3d/`](plugins/gemini-argon-3d/)): Modular plugin packaging including `argon-webgpu-pbr` skill and spatial engineering standards.
  - **`argon-3d-spatial` Rules** ([`rules/paradigms/argon-3d-spatial.md`](rules/paradigms/argon-3d-spatial.md)): Strict browser 3D game invariants (60 FPS budget, DPR clamping, draw call ceilings, recursive `.dispose()` teardowns).

## [3.1.0] - 2026-10-28

### Added
- **Enterprise Agent Substrates: Google AX & Google Cloud Plugin Federation (141 Total Components)**:
  - **`google-ax`** ([`skills/google-ax/SKILL.md`](skills/google-ax/SKILL.md)): Declarative Kubernetes-native agent substrate orchestration using `ax.io/v1alpha1` CRDs (Task, Workspace, Gateway, Model).
  - **`plugins/google-cloud/`**: Modular enterprise plugin with `agent-platform-eval-flywheel`, `agent-platform-rag-engine`, `developing-genkit`, `gke-ai-troubleshooting-tpu`, and `google-cloud-storage-fuse`.
  - **CLI Federation Subcommands**: Added `everything-gemini ax init` and `everything-gemini skills sync google/skills`.

## [3.0.0] - 2026-10-27

### Added
- **The Dual Standard: Google Elephant-Goldfish Model (EGM) & Superpowers TDD Orchestration (135 Total Components, 102 Progressive Skills, 20 Scoped Subagents, 13 Lifecycle Hooks)**:
  - **`elephant-goldfish-model`** ([`skills/elephant-goldfish-model/SKILL.md`](skills/elephant-goldfish-model/SKILL.md)): Implements Google's Elephant-Goldfish Model (Dave Rensin, `google/elephant-goldfish-model`) for spec-driven development. Eliminates **Context Collapse** and **Model Sycophancy** by separating long-horizon architectural exploration from stateless adversarial peer review. Enforces the strict **"NO CODE"** invariant during the Elephant specification phase.
  - **Elephant-Goldfish Harness Engine** ([`skills/elephant-goldfish-model/scripts/egm-harness.sh`](skills/elephant-goldfish-model/scripts/egm-harness.sh)): Automated harness script supporting `brainstorm`, `draft`, `review`, `drift-report`, and `check` with full `--dry-run` and `--json` compatibility.
  - **19th & 20th Scoped Subagents**:
    - **`elephant-architect`** ([`agents/elephant-architect.md`](agents/elephant-architect.md)): Deep-context technical design architect bound by the strict "NO CODE" invariant, focused on living design documentation in `docs/designs/`.
    - **`goldfish-reviewer`** ([`agents/goldfish-reviewer.md`](agents/goldfish-reviewer.md)): Stateless zero-memory adversarial peer reviewer auditing designs and code across 4 critical lenses (Design Critic, Naive Reader, Tech Lead, Codebase Auditor) with zero conversational sycophancy.
  - **Elephant-Goldfish CLI Command (`everything-gemini egm` / `everything-gemini elephant-goldfish`)**:
    - Automated terminal commands for living spec drafting, multi-lens goldfish auditing, and architectural drift detection.
  - **Unified Python SDK Orchestration Pipeline**:
    - Authored [`examples/python-sdk/elephant_goldfish_and_superpowers_pipeline.py`](examples/python-sdk/elephant_goldfish_and_superpowers_pipeline.py) orchestrating Phase 0 EGM Spec Hardening through Phase 1-5 Superpowers Red-Green TDD execution.
  - **Expanded CLI E2E Test Suite**:
    - Updated [`tests/cli.test.js`](tests/cli.test.js) to assert 135 total components, 102 progressive skills, 20 scoped subagents, and 13 hooks across 58 test suites.
  - **Launch Kit v3.0.0**:
    - Authored [`docs/LAUNCH_KIT_v3.0.0.md`](docs/LAUNCH_KIT_v3.0.0.md) with complete multi-platform social launch copy for LinkedIn, X/Twitter, Reddit, and Hacker News.

## [2.9.0] - 2026-10-27

### Added
- **Agentic Superpowers Software Methodology & TDD Orchestrator (101 Progressive Skills & 132 Total Components)**:
  - **`superpowers`** ([`skills/superpowers/SKILL.md`](skills/superpowers/SKILL.md)): Enforces a disciplined agentic software development methodology (inspired by Jesse Vincent's `obra/superpowers` and customized for Google Antigravity & Gemini 3.8). Conducts interactive specification interviews, creates step-by-step red-green TDD implementation plans, orchestrates scoped subagents, and guarantees zero-drift verification before committing changes.
  - **Superpowers Harness Script** ([`skills/superpowers/scripts/superpowers-harness.sh`](skills/superpowers/scripts/superpowers-harness.sh)): Automated workspace initializer, spec/plan checker, and TDD verification engine.
- **Superpowers CLI Command (`everything-gemini superpowers`)**:
  - `everything-gemini superpowers init`: Scaffolds `.superpowers/` directory with `spec.md`, `plan.md`, and `tdd-checklist.json`.
  - `everything-gemini superpowers check`: Verifies workspace adherence to specifications, TDD status, and subagent assignments.
  - `everything-gemini superpowers run`: Evaluates automated TDD cycles with full `--dry-run` and `--json` support.
- **Production Python SDK Orchestration Pipeline**:
  - Authored [`examples/python-sdk/superpowers_tdd_orchestration.py`](examples/python-sdk/superpowers_tdd_orchestration.py) demonstrating programmatic 5-phase Superpowers execution with multi-subagent coordination.
- **Ecosystem Test Suite Expansion**:
  - Expanded [`tests/cli.test.js`](tests/cli.test.js) to 57 end-to-end integration tests verifying 132 total components, 101 progressive skills, 18 scoped subagents, and 13 lifecycle hooks.
- **Distribution Launch Kit**:
  - Authored [`docs/LAUNCH_KIT_v2.9.0.md`](docs/LAUNCH_KIT_v2.9.0.md) containing ready-to-publish social media announcements (LinkedIn, X/Twitter, Reddit, Hacker News, Dev.to) and npm release instructions.

## [2.8.0] - 2026-10-26

### Added
- **The 100-Skill Century Landmark: 131 Production Components & 100 Progressive Disclosure Skills**:
  - **`autonomous-incident-healer`** ([`skills/autonomous-incident-healer/SKILL.md`](skills/autonomous-incident-healer/SKILL.md)): Autonomously detects production incident anomalies, executes deterministic self-healing runbooks, triggers automated canary traffic draining or rollback, and compiles blameless root-cause analysis (RCA).
  - **`spanner-distributed-locks`** ([`skills/spanner-distributed-locks/SKILL.md`](skills/spanner-distributed-locks/SKILL.md)): Implements enterprise distributed locks, leader election, and mutual exclusion leases on Google Cloud Spanner using TrueTime and conditional mutations.
  - **`gemini-live-audio-transcriber`** ([`skills/gemini-live-audio-transcriber/SKILL.md`](skills/gemini-live-audio-transcriber/SKILL.md)): Streams bidirectional low-latency audio via WebSocket/WebRTC to the Gemini Live API, handling Opus framing, Voice Activity Detection (VAD), live turn interruptions, and real-time pair-programming transcription.
  - **`multi-modal-screen-actor`** ([`skills/multi-modal-screen-actor/SKILL.md`](skills/multi-modal-screen-actor/SKILL.md)): Executes autonomous GUI perception and mouse/keyboard action loops for Desktop 2.0, normalizing screen coordinates (0-1000), grounding UI elements, and verifying visual side-effects.
  - **`spanner-vector-search`** ([`skills/spanner-vector-search/SKILL.md`](skills/spanner-vector-search/SKILL.md)): Executes high-performance Approximate Nearest Neighbor (ANN) vector search and hybrid Graph RAG queries on Google Cloud Spanner using ScaNN indexes and COSINE_DISTANCE functions.
  - **`cloud-deploy-canary`** ([`skills/cloud-deploy-canary/SKILL.md`](skills/cloud-deploy-canary/SKILL.md)): Orchestrates automated progressive delivery, canary traffic splitting, and metric-based rollback gates using Google Cloud Deploy for Cloud Run and GKE.
  - **`alloydb-omni-vector`** ([`skills/alloydb-omni-vector/SKILL.md`](skills/alloydb-omni-vector/SKILL.md)): Configures AlloyDB Omni with pgvector and the Columnar Engine for ultra-fast HNSW vector similarity search and analytical queries.
  - **`zero-trust-workload-identity`** ([`skills/zero-trust-workload-identity/SKILL.md`](skills/zero-trust-workload-identity/SKILL.md)): Configures GCP Workload Identity Federation, SPIFFE/SPIRE cryptographic attestation, and short-lived STS tokens for multi-cloud autonomous agents without static service account keys.
- **18th Scoped Subagent Fleet Expansion**:
  - **`cve-mitigator`** ([`agents/cve-mitigator.md`](agents/cve-mitigator.md)): Dedicated specialist for zero-day vulnerability remediation, runtime isolation, host kernel ASLR verification, container least-privilege, and memory inode auditing.
- **13th Lifecycle Safety Hook**:
  - **`zero-trust-gate`** ([`hooks/zero-trust-gate/`](hooks/zero-trust-gate/)): PreToolUse deterministic safety hook inspecting container execution flags, blocking privileged execution (`--privileged`), dangerous capabilities (`CAP_SYS_ADMIN`), and unsafe docker socket mounts.
- **Harness³ Darwin Prompt Evolution CLI (`everything-gemini darwin`)**:
  - Multi-generation genetic prompt tournament selection, trait cross-pollination, and Pareto frontier reporting.
- **Zero-Day CVE Remediation Orchestrator CLI (`everything-gemini cve`)**:
  - 4-layer defense-in-depth security verification, host ASLR compliance checks, and container read-only rootfs auditing.
- **Production Python SDK Pipeline**:
  - Authored [`examples/python-sdk/cve_remediation_and_darwin_evolution.py`](examples/python-sdk/cve_remediation_and_darwin_evolution.py) demonstrating end-to-end zero-day remediation and genetic prompt optimization.
- **Distribution Launch Kit**:
  - Authored [`docs/LAUNCH_KIT_v2.8.0.md`](docs/LAUNCH_KIT_v2.8.0.md) celebrating the 100-Skill Century Milestone across LinkedIn, X, Reddit, and Hacker News.

## [2.7.0] - 2026-10-24

### Added
- **PHP2Shell Defensive Auditor, CVE Remediation & Darwin Prompt Evolution**:
  - **`cve-remediation-orchestrator`** ([`skills/cve-remediation-orchestrator/SKILL.md`](skills/cve-remediation-orchestrator/SKILL.md)): Exploit-agnostic 4-layer defensive remediation for critical CVEs (virtual patching, kernel ASLR, container least-privilege, worker memory verification).
  - **`php2shell-version-auditor`** ([`skills/php2shell-version-auditor/SKILL.md`](skills/php2shell-version-auditor/SKILL.md)): Vulnerability triage runbook and package backport auditor for PHP2Shell (CVE-2026-109618 & CVE-2026-109619).
  - **`phpcheck-url`** ([`skills/phpcheck-url/SKILL.md`](skills/phpcheck-url/SKILL.md)) & **`phpcheck-server`** ([`skills/phpcheck-server/SKILL.md`](skills/phpcheck-server/SKILL.md)): Non-intrusive remote banner audit and server-side worker memory inspection CLI (`everything-gemini phpcheck`).
  - **`adversarial-fuzz-generator`** ([`skills/adversarial-fuzz-generator/SKILL.md`](skills/adversarial-fuzz-generator/SKILL.md)): Property-based and adversarial test suite synthesizer using hypothesis-style fuzzing.
  - **`genetic-prompt-cross-pollinator`** ([`skills/genetic-prompt-cross-pollinator/SKILL.md`](skills/genetic-prompt-cross-pollinator/SKILL.md)): Genetic crossover operators and Pareto tournament selection for agent prompt engineering.
  - **`instinct-distillation-compiler`** ([`skills/instinct-distillation-compiler/SKILL.md`](skills/instinct-distillation-compiler/SKILL.md)): Compiles runtime edge cases into persistent deterministic rules in `.agents/hooks/learned-instincts/`.
  - **`gemini-live-screen-vision`** ([`skills/gemini-live-screen-vision/SKILL.md`](skills/gemini-live-screen-vision/SKILL.md)): Streams active IDE screens and DOM repaints to Gemini Live for real-time visual pair-programming.
- **17th Scoped Subagent**:
  - **`darwin-prompt-engineer`** ([`agents/darwin-prompt-engineer.md`](agents/darwin-prompt-engineer.md)): Dedicated specialist for Darwinian genetic prompt optimization and adversarial fuzzing.

## [2.6.0] - 2026-10-23

### Added
- **The Distributed Swarm & Cognitive Distillation Milestone: 112 Production Components & 84 Progressive Skills**:
  - **`cross-repo-swarm-sync`** ([`skills/cross-repo-swarm-sync/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/cross-repo-swarm-sync/SKILL.md)): Coordinates distributed multi-repository agent swarm synchronization, atomic dependency alignment, and cross-boundary git branch PR orchestration via Google Cloud Pub/Sub and Cloud Run.
  - **`ebpf-microvm-sandbox`** ([`skills/ebpf-microvm-sandbox/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/ebpf-microvm-sandbox/SKILL.md)): Enforces rootless ephemeral Micro-VM isolation (Firecracker/gVisor), Linux Landlock filesystem jails, and Cilium eBPF network filtering for zero-trust speculative tool and code execution.
  - **`context-distillation-compressor`** ([`skills/context-distillation-compressor/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/context-distillation-compressor/SKILL.md)): Performs AST-guided semantic context distillation, lossy-to-lossless prompt compaction, and memory pruning to prevent context bloat and token degradation in long agent trajectories.
  - **`speculative-decoding-orchestrator`** ([`skills/speculative-decoding-orchestrator/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/speculative-decoding-orchestrator/SKILL.md)): Orchestrates dual-model speculative decoding routing draft tokens via Gemini 2.0 Flash and parallel verification via Gemini 3.8 Extended Thinking for 3.5x inference acceleration.
- **16th Scoped Subagent Fleet Expansion**:
  - **`cross-repo-orchestrator`** ([`agents/cross-repo-orchestrator.md`](file:///Users/salmanshaikh/development/github/everything-gemini/agents/cross-repo-orchestrator.md)): Dedicated specialist for multi-repository dependency synchronization, cross-boundary pull request coordination, and distributed agent swarm management.
- **12th Lifecycle Safety Hook**:
  - **`context-compactor`** ([`hooks/context-compactor/`](file:///Users/salmanshaikh/development/github/everything-gemini/hooks/context-compactor/)): PreToolUse deterministic context monitor inspecting tool payload token pressure and recommending Tree-Sitter AST distillation before context overflow occurs.
- **Cross-Repository Swarm Synchronization CLI (`everything-gemini cross-repo`)**:
  - Multi-repo dependency discovery, Two-Phase Commit (2PC) consensus state management, branch synchronization, and Cloud Pub/Sub event mesh dispatch.
- **AST Context Distillation & Semantic Compaction CLI (`everything-gemini compact`)**:
  - Prompt buffer token analysis, Tree-Sitter AST outline compaction, tool log artifact deduplication, and structured markdown summary synthesis.
- **Production Python SDK Pipeline**:
  - Authored [`examples/python-sdk/cross_repo_swarm_and_compaction.py`](file:///Users/salmanshaikh/development/github/everything-gemini/examples/python-sdk/cross_repo_swarm_and_compaction.py) demonstrating end-to-end 2PC multi-repo sync, AST context compaction, and speculative verification.
- **Distribution Launch Kit**:
  - Authored [`docs/LAUNCH_KIT_v2.6.0.md`](file:///Users/salmanshaikh/development/github/everything-gemini/docs/LAUNCH_KIT_v2.6.0.md) for LinkedIn, X (Twitter), Reddit, and Hacker News.

## [2.5.0] - 2026-10-22

### Added
- **The 80-Skill Frontier: 106 Production Components & 80 Progressive Disclosure Skills**:
  - **`webrtc-agent-gateway`** ([`skills/webrtc-agent-gateway/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/webrtc-agent-gateway/SKILL.md)): Real-time bidirectional WebRTC audio duplex gateways, Opus audio transcoding, STUN/TURN ICE candidate negotiation, and sub-200ms voice streaming for Gemini Live pair programming.
  - **`opentelemetry-agent-observability`** ([`skills/opentelemetry-agent-observability/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/opentelemetry-agent-observability/SKILL.md)): OpenTelemetry GenAI semantic conventions (v1.30+), distributed multi-agent W3C trace propagation, tool call span attributes, and Google Cloud Trace export.
  - **`harness3-mutation-testing`** ([`skills/harness3-mutation-testing/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/harness3-mutation-testing/SKILL.md)): Autonomous mutation testing, adversarial fault injection, schema perturbation, and mathematical resilience scoring across agent prompts and tool surfaces.
  - **`envoy-ai-gateway`** ([`skills/envoy-ai-gateway/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/envoy-ai-gateway/SKILL.md)): Envoy Proxy AI Gateway for Gemini models with token-aware rate limiting, multi-model circuit breakers, active health checks, and zero-trust mTLS termination.
- **15th Scoped Subagent Fleet Expansion**:
  - **`resilience-engineer`** ([`agents/resilience-engineer.md`](file:///Users/salmanshaikh/development/github/everything-gemini/agents/resilience-engineer.md)): Dedicated specialist for Chaos Engineering, Harness Mutation Testing, adversarial fault injection, and zero-downtime failover auditing across autonomous agent architectures.
- **11th Lifecycle Safety Hook**:
  - **`drift-detector`** ([`hooks/drift-detector/`](file:///Users/salmanshaikh/development/github/everything-gemini/hooks/drift-detector/)): PreToolUse deterministic safety hook inspecting tool input arguments for adversarial prompt injection vectors, unexpected environment variable leakage, and schema drift.
- **Harness³ Mutation Testing & Chaos Resilience Engine (`everything-gemini resilience`)**:
  - Simulated latency injection, schema drift, 429 rate limit shocks, thinking token exhaustion, and poisoned tool output recovery with mathematical resilience scoring.
- **OpenTelemetry GenAI Distributed Tracing Inspector (`everything-gemini telemetry`)**:
  - W3C traceparent context verification, GenAI semantic spans, token usage telemetry, and Google Cloud Trace export.
- **Enhanced Visual Mission Control UI v2.5.0 (`everything-gemini ui`)**:
  - Updated to reflect 106 components (80 skills, 15 subagents, 11 hooks), added live endpoints for `/api/resilience` and `/api/telemetry`, with interactive dashboard cards for Chaos Resilience and OpenTelemetry.
- **Python SDK Resilience & Telemetry Showcase**:
  - Authored [`examples/python-sdk/resilience_and_telemetry_pipeline.py`](file:///Users/salmanshaikh/development/github/everything-gemini/examples/python-sdk/resilience_and_telemetry_pipeline.py) demonstrating end-to-end fault injection, W3C trace propagation, circuit breaking, and resilience certification.
- **Turnkey Social Media Launch Kit**:
  - Authored [`docs/LAUNCH_KIT_v2.5.0.md`](file:///Users/salmanshaikh/development/github/everything-gemini/docs/LAUNCH_KIT_v2.5.0.md) for LinkedIn, X (Twitter), Reddit, and Hacker News.

## [2.4.0] - 2026-10-22

### Added
- **The Century Milestone: 100 Production Components & 76 Progressive Disclosure Skills**:
  - **`ephemeral-swarm-orchestrator`** ([`skills/ephemeral-swarm-orchestrator/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/ephemeral-swarm-orchestrator/SKILL.md)): Dynamically synthesizes, deploys, and reclaims ephemeral multi-agent swarms for cross-repository parallel refactoring and consensus aggregation.
  - **`dynamic-thinking-allocation`** ([`skills/dynamic-thinking-allocation/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/dynamic-thinking-allocation/SKILL.md)): Profiles cognitive task complexity and dynamically routes between low-latency Gemini Flash and Gemini 3.8 Extended Thinking reasoning budgets (0 to 24,576 tokens).
  - **`ebpf-sandbox-enforcer`** ([`skills/ebpf-sandbox-enforcer/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/ebpf-sandbox-enforcer/SKILL.md)): Enforces zero-trust rootless micro-VM and eBPF kernel security boundaries for speculative agent tool executions and container sandboxes.
  - **`quantum-safe-cryptography`** ([`skills/quantum-safe-cryptography/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/quantum-safe-cryptography/SKILL.md)): Implements NIST FIPS 203 (ML-KEM / Kyber) and FIPS 204 (ML-DSA / Dilithium) post-quantum cryptography algorithms, hybrid TLS 1.3 key exchange, and quantum-resistant API authentication.
- **14th Scoped Subagent Fleet Expansion**:
  - **`swarm-coordinator`** ([`agents/swarm-coordinator.md`](file:///Users/salmanshaikh/development/github/everything-gemini/agents/swarm-coordinator.md)): Dedicated specialist for Swarm Intelligence, Dynamic Ephemeral Subagent Spawning, cross-repository parallel refactoring, and consensus aggregation across autonomous micro-agents.
- **10th Lifecycle Safety Hook**:
  - **`thinking-budget`** ([`hooks/thinking-budget/`](file:///Users/salmanshaikh/development/github/everything-gemini/hooks/thinking-budget/)): PreToolUse deterministic lifecycle hook allocating and capping internal reasoning / thinking token limits and preventing uncontrolled thinking token runaways.
- **Ephemeral Swarm Intelligence Engine (`everything-gemini swarm`)**:
  - Dynamic micro-agent synthesis, worker allocation (`--workers <n>`), swarm topologies (`hierarchical`, `mesh`, `ring`), and multi-agent Byzantine consensus voting.
- **Dynamic Thinking Allocation & Cognitive Profiler (`everything-gemini thinking`)**:
  - Task entropy profiling, cognitive complexity scoring, thinking token budgeting (`--budget <n>`, `--level <flash|balanced|deep|exhaustive>`), and automated model routing.
- **Enhanced Visual Mission Control UI v2.4.0 (`everything-gemini ui`)**:
  - Updated to reflect 100 components (76 skills, 14 subagents, 10 hooks), added live endpoints for `/api/swarm` and `/api/thinking`, with interactive dashboard cards.
- **Python SDK Swarm Showcase**:
  - Authored [`examples/python-sdk/ephemeral_swarm_orchestration.py`](file:///Users/salmanshaikh/development/github/everything-gemini/examples/python-sdk/ephemeral_swarm_orchestration.py) demonstrating end-to-end swarm synthesis, parallel execution, consensus voting, and zero-leak reclamation.
- **Turnkey Social Media Launch Kit**:
  - Authored [`docs/LAUNCH_KIT_v2.4.0.md`](file:///Users/salmanshaikh/development/github/everything-gemini/docs/LAUNCH_KIT_v2.4.0.md) for LinkedIn, X (Twitter), Reddit, and Hacker News.

## [2.3.0] - 2026-10-21

### Added
- **72 Progressive Disclosure Skills & 94-Component Landmark Milestone**:
  - **`gemini-live-multimodal`** ([`skills/gemini-live-multimodal/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/gemini-live-multimodal/SKILL.md)): Real-time bidirectional WebSocket streaming audio and video pair programming with Gemini Live API, ephemeral client tokens, and Voice Activity Detection (VAD).
  - **`cost-oracle-finops`** ([`skills/cost-oracle-finops/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/cost-oracle-finops/SKILL.md)): Pre-flight predictive token cost modeling, spend budgeting, and pricing tier optimization across Gemini 2.0 Flash, Pro, and Gemini 3.8 extended reasoning agents.
  - **`vertex-ai-feature-store`** ([`skills/vertex-ai-feature-store/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/vertex-ai-feature-store/SKILL.md)): Provisions and queries Google Cloud Vertex AI Feature Store, point-in-time correct historical joins, low-latency online serving, and Gemini embedding feature tables.
  - **`spanner-change-streams`** ([`skills/spanner-change-streams/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/spanner-change-streams/SKILL.md)): Google Cloud Spanner Change Streams for real-time transaction log Change Data Capture (CDC), Pub/Sub integration, and event-driven database synchronization.
- **Predictive FinOps Cost Oracle (`everything-gemini estimate`)**:
  - Pre-flight predictive token cost modeling, confidence intervals (P50, P90, P99), multi-model price arbitrage (Flash 2.0 vs Pro vs 3.8 Extended Thinking), and hard spend ceiling gating (`--max-usd`).
- **Harness³ Genetic Darwinism & Auto-Bench Engine (`everything-gemini harness3`)**:
  - Autonomous agentic Darwinism, multi-generation tournament selection, property-based adversarial probe evaluation, and Pareto frontier optimization with autonomous instinct distillation into `.agents/hooks/learned-instincts/`.
- **Interactive Visual Mission Control (`everything-gemini ui`)**:
  - Local web dashboard rendering real-time multi-agent execution graphs, live token burn velocity, Pareto probe frontiers, and interactive human-in-the-loop approval queues.
- **Autonomous AGI Agent Operating System Roadmap**:
  - Published [`ROADMAP_AGI_v3.0.md`](file:///Users/salmanshaikh/development/github/everything-gemini/ROADMAP_AGI_v3.0.md) detailing the 5 strategic pillars toward the Century Milestone (100 Skills) and enterprise runtime.

## [2.2.0] - 2026-10-21

### Added
- **68 Progressive Disclosure Skills & 90-Component Landmark Milestone**:
  - **`bigquery-vector-search`** ([`skills/bigquery-vector-search/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/bigquery-vector-search/SKILL.md)): Native BigQuery vector search, `VECTOR_SEARCH` SQL statements, `ML.GENERATE_TEXT_EMBEDDING` with Gemini, IVF indexing, and BigLake hybrid semantic RAG.
  - **`cloud-run-agents`** ([`skills/cloud-run-agents/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/cloud-run-agents/SKILL.md)): Containerized autonomous agent hosting on Google Cloud Run, Cloud Run Jobs for Harness² recursive probing, Eventarc triggers, and NVIDIA L4 GPU acceleration.
  - **`pubsub-event-mesh`** ([`skills/pubsub-event-mesh/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/pubsub-event-mesh/SKILL.md)): Asynchronous event mesh architectures, exactly-once delivery, dead-letter queues (DLQ), and schema-validated multi-agent message routing.
  - **`spanner-graph-rag`** ([`skills/spanner-graph-rag/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/spanner-graph-rag/SKILL.md)): Distributed Spanner Graph schemas, ISO GQL queries, knowledge graph traversal, and hybrid graph-vector RAG pipelines for Gemini agents.
  - **`context-warmer`** ([`skills/context-warmer/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/context-warmer/SKILL.md)): Automated workspace repository analysis, Knowledge Item clustering, and pre-warming prefix context caches before subagent execution.
- **9th Lifecycle Safety Hook**:
  - **`human-gate`** ([`hooks/human-gate/`](file:///Users/salmanshaikh/development/github/everything-gemini/hooks/human-gate/)): PreToolUse deterministic lifecycle hook enforcing interactive human signoff for speculative harness mutations on prompts, guardrails, and tool guidance.
- **Google Antigravity & Gemini 3.8 Token-Efficiency Benchmark**:
  - Published [`BENCHMARK.md`](file:///Users/salmanshaikh/development/github/everything-gemini/BENCHMARK.md) showing >85% (up to 92.7%) reduction in recurring token overhead and 3.2x faster TTFT across 90 ecosystem components.
- **Google Ecosystem Partnership & Runtime Integration Proposal**:
  - Published [`PARTNERSHIP.md`](file:///Users/salmanshaikh/development/github/everything-gemini/PARTNERSHIP.md) proposing official runtime alignment with Google Antigravity, Gemini 3.8, and Google Research Harness².
- **Expanded CLI E2E Test Suite (38 Assertions)**:
  - Updated `tests/cli.test.js` validating 90 components, 68 skills, 13 subagents, 9 hooks, and info command coverage for all new skills.

## [2.1.0] - 2026-10-19

### Added
- **Google Research Harness² (`google-research/harness2`) Integration & Google Family Handshake**:
  - **`harness2-recursive-optimization`** ([`skills/harness2-recursive-optimization/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/harness2-recursive-optimization/SKILL.md)): Implementation of Google Research's Harness² framework (*Harness²: Recursive Agent Harnessing for an Open World*, arXiv:2610.14224), test-time recursive agent optimization, Propose-Probe-Compose cycles, and the 8 file-based harness surfaces.
  - **`google-flow-orchestrator`** ([`skills/google-flow-orchestrator/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/google-flow-orchestrator/SKILL.md)): Google Agentic Flow state machine orchestration, cyclic multi-agent graph execution, conditional state transitions, human approval pauses, and error boundary checkpoints.
  - **`dataproc-spark-analytics`** ([`skills/dataproc-spark-analytics/SKILL.md`](file:///Users/salmanshaikh/development/github/everything-gemini/skills/dataproc-spark-analytics/SKILL.md)): Google Cloud Dataproc Serverless Spark, PySpark batch pipelines, Gemini embedding UDFs, BigLake vector indexing, and large-scale probe score verification.
- **5 Enterprise Architectural Pillars for Google Research Harness²**:
  - **Spend Guardrails (`hooks/budget-guard/`)**: PreToolUse deterministic lifecycle hook enforcing hard USD spend caps (`MAX_USD_BUDGET`), tracking step-by-step token expenditure and denying execution when financial limits are met.
  - **Local Task Optimization Runner (`everything-gemini harness2 run`)**: Native benchmark runner supporting local task directories (`--dir`, `--bench local`), spend limits (`--max-usd`), state rollbacks, and JSON reporting.
  - **Opt-in Human-in-the-Loop Gating (`--hitl`)**: Interactive approval gating for candidate mutations across prompts, guardrails, and tool guidance before composition.
  - **Multi-Modal & Tool State Persistence (`scripts/harness_snapshot.sh` & `scripts/harness_rollback.sh`)**: Snapshot and rollback isolation scripts guaranteeing workspace immunity during speculative probe execution.
  - **Production Observability & Trace Ingestion (`everything-gemini harness2 ingest-trace <trace.json>`)**: Convert production telemetry error traces into automated regression probes for Harness² test-time optimization.
- **63 Progressive Disclosure Skills, 8 Hooks & 84-Component Ecosystem Landmark**:
  - Expanded catalog to 63 progressive skills, 13 scoped subagents, and 8 lifecycle safety hooks totaling 84 enterprise components with >56,000 runbook tokens (>85% token economy savings per turn).
- **CLI Harness² Workspace Synthesizer (`everything-gemini harness2 [outDir]`)**:
  - Native command synthesizing the 8 canonical Harness² surfaces: `prompts/`, `guardrails/`, `memory/`, `guidance/`, `subagents/`, `skills/`, `scripts/`, `plugins/`, alongside `harness.yaml` and `harness.json` architecture manifests.
  - Added `--format harness2` flag to `everything-gemini export` for direct translation into the Google Research Harness² directory structure.
  - Added `--dry-run` and `--json` support for automated agent evaluation loops.
- **Harness² Recursive Optimization Python SDK Showcase**:
  - Created [`examples/python-sdk/harness2_recursive_loop.py`](file:///Users/salmanshaikh/development/github/everything-gemini/examples/python-sdk/harness2_recursive_loop.py) demonstrating the 3-stage Propose-Probe-Compose test-time optimization loop with Pareto frontier selection.
- **36-Assertion Automated E2E Test Suite**:
  - Expanded `tests/cli.test.js` validating the `harness2` command in dry-run, live, and JSON modes, `harness2 run`, `harness2 ingest-trace`, `budget-guard` inspection, and updated 84-component benchmark invariants.

## [2.0.0] - 2026-10-19

### Added
- **60 Progressive Disclosure Skills & 80-Component Ecosystem Landmark Milestone**:
  - **`keda-event-autoscaling`**: Kubernetes Event-driven Autoscaling (KEDA) ScaledObjects, ScaledJobs, scale-to-zero workloads, and external triggers for Kafka consumer lag, Redis queues, and Prometheus custom metrics.
  - **`chromadb-vector-store`**: Persistent vector database storage, Google Gemini `text-embedding-004` embedding integration, collection metadata partitioning, and cosine similarity semantic retrieval.
  - **`opa-gatekeeper-policy`**: Open Policy Agent (OPA) Gatekeeper ConstraintTemplates and Rego admission policies for Kubernetes governance, rootless containers, and shift-left CI testing (`gator`).
  - **`triton-inference-server`**: NVIDIA Triton Inference Server multi-model serving, dynamic batching, TensorRT-LLM and vLLM backends, GPU instance scheduling, and low-latency gRPC inference.
- **13th Scoped Subagent Fleet Expansion**:
  - **`mlops-engineer`** ([`agents/mlops-engineer.md`](file:///Users/salmanshaikh/development/github/everything-gemini/agents/mlops-engineer.md)): Dedicated MLOps/LLMOps specialist agent for model inference serving, vector database clustering, prefix context caching strategies, and continuous model evaluation.
- **CLI Interaction & Dependency Graph Visualization (`everything-gemini graph`)**:
  - Visualize multi-agent interaction and dependency topology in terminal ASCII tree, Mermaid flowchart (`--mermaid`), or machine-readable JSON (`--json`).
  - Updated shell completion scripts (`bin/everything-gemini completion`) registering `graph`, all 60 skills, and 13 subagents.
- **Curated 14th MCP Blueprint**:
  - Added `@modelcontextprotocol/server-brave-search` to [`mcp/mcp_config.example.json`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/mcp_config.example.json), [`templates/full-power/mcp_config.json`](file:///Users/salmanshaikh/development/github/everything-gemini/templates/full-power/mcp_config.json), and [`mcp/README.md`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/README.md) for live grounded search and documentation retrieval.
- **Autonomous MLOps & RAG Pipeline (`examples/python-sdk/autonomous_mlops_rag_pipeline.py`)**:
  - 4-stage multi-agent LLMOps delivery loop orchestrating Architect -> MLOps Engineer -> Security Auditor -> Release Engineer with Gemini context caching and token economy projections.
- **Social Media Launch Kit (`docs/LAUNCH_KIT_v2.0.0.md`)**:
  - Turnkey launch posts and threads formatted for LinkedIn, X (Twitter), Hacker News, Reddit (r/LocalLLaMA & r/programming), and Product Hunt.
- **31-Assertion Automated E2E Test Suite & Benchmark**:
  - Expanded `tests/cli.test.js` validating `graph` (terminal, mermaid, json), component info for all new v2.0.0 skills/subagents, and updated 80-component benchmark invariants.
- **Showcase Web App 80-Component Milestone**:
  - Catalog and live metrics on [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/) updated to 60 progressive skills, 13 subagents, 14 MCP blueprints, 7 hooks, interactive topology tab, and `v2.0.0` release badge.

## [1.9.0] - 2026-10-19

### Added
- **56 Progressive Disclosure Skills & 75-Component Ecosystem Milestone**:
  - **`milvus-vector-clustering`**: Enterprise Milvus vector clustering, HNSW vs. IVF-PQ indexing tradeoffs, hybrid dense-sparse search (BM25 + cosine), dynamic schema partition keys, and scalar metadata filtering.
  - **`cloudflare-r2-object-storage`**: Zero-egress fee object storage, S3-compatible APIs, pre-signed upload URL delegation, multipart parallel streaming uploads, and Workers edge CDN caching.
  - **`vault-secrets-management`**: HashiCorp Vault enterprise secrets orchestration, AppRole machine-to-machine authentication, dynamic ephemeral database credentials with auto-revocation, and PKI mTLS certificate rotation.
  - **`distributed-rate-limiting`**: High-throughput distributed rate limiting architectures, Redis Lua script atomic sliding window logs, token bucket replenishment, tiered tenant quotas, and RFC 6585 compliance.
- **12th Scoped Subagent Fleet Expansion**:
  - **`platform-engineer`** ([`agents/platform-engineer.md`](file:///Users/salmanshaikh/development/github/everything-gemini/agents/platform-engineer.md)): Dedicated cloud platform, Infrastructure as Code (IaC), and Internal Developer Platform (IDP) specialist enforcing multi-zone Kubernetes topology, container resource right-sizing, zero-trust network boundaries, and developer self-service golden paths.
- **CLI Workspace Synchronization & Unified Component Scaffolding**:
  - **`everything-gemini sync`**: Synchronize installed workspace skills, subagents, and hooks against the latest catalog, verifying checksum integrity and auto-updating stale components with `--dry-run` and `--json` support.
  - **`everything-gemini scaffold <skill|agent|hook> <name>`** (aliases `new`, `create`): Scaffold 100% compliant progressive disclosure skills, scoped subagent specifications, and lifecycle hooks with YAML frontmatter, reference schemas, and executable helper scripts.
  - Expanded shell completion scripts (`bin/everything-gemini completion`) for Bash and Zsh to autocomplete `sync`, `scaffold`, all 56 skills, and 12 subagents.
- **Curated MCP Puppeteer Blueprint**:
  - Added `@modelcontextprotocol/server-puppeteer` to [`mcp/mcp_config.example.json`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/mcp_config.example.json), [`templates/full-power/mcp_config.json`](file:///Users/salmanshaikh/development/github/everything-gemini/templates/full-power/mcp_config.json), and [`mcp/README.md`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/README.md) for headless browser automation and visual testing.
- **Cloud Platform Provisioning Pipeline (`examples/python-sdk/platform_provisioning_pipeline.py`)**:
  - 4-stage multi-agent infrastructure delivery loop orchestrating Architect -> Platform Engineer -> Security Auditor -> Release Engineer using the Python SDK.
- **29-Assertion Automated E2E Test Suite & Benchmark**:
  - Expanded `tests/cli.test.js` validating the new `sync` and `scaffold` commands (dry-run and live modes), component inspections for new skills/subagents, and updated 75-component benchmark invariants.
- **Showcase Web App 75-Component Expansion**:
  - Catalog and live metrics on [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/) updated to 56 progressive skills, 12 subagents, 7 hooks, and `v1.9.0` release badge.

## [1.8.0] - 2026-10-19

### Added
- **52 Progressive Disclosure Skills & 70-Component Ecosystem Milestone**:
  - **`vllm-inference`**: High-throughput LLM serving, PagedAttention KV cache memory management, continuous iteration-level batching, multi-GPU tensor parallelism, and OpenAI-compatible API architecture.
  - **`debezium-cdc`**: Change Data Capture (CDC) streaming architectures using Debezium, PostgreSQL logical decoding (`pgoutput`), Kafka Connect, strict partition ordering, and transactional outbox patterns.
  - **`cilium-ebpf-networking`**: Cloud-native eBPF networking, Kubernetes CNI replacement, transparent mTLS/WireGuard encryption, L7 CiliumNetworkPolicies, and Hubble network observability.
  - **`litellm-proxy-gateway`**: Enterprise LLM proxy gateway, multi-provider routing (Gemini, Claude, OpenAI, vLLM), virtual keys, budget tracking, fallback cascading, and rate-limiting.
- **11th Scoped Subagent Fleet Expansion**:
  - **`incident-responder`** ([`agents/incident-responder.md`](file:///Users/salmanshaikh/development/github/everything-gemini/agents/incident-responder.md)): Dedicated Site Reliability Engineering (SRE) and production triage specialist enforcing rapid incident triage (SEV-1/SEV-2), OpenTelemetry trace correlation, blast radius containment, canary rollback mitigation, and blameless postmortems.
- **CLI Offline Distribution Bundle Command (`everything-gemini bundle [profile]`)**:
  - Package self-contained, air-gapped distribution archives or directories with auto-generated `bundle-manifest.json` (SHA-256 integrity digests of all assets) and executable `offline-install.sh`. Supports `--dry-run` and `--json` for automated CI/CD gating.
  - Expanded shell completion scripts (`bin/everything-gemini completion`) for Bash and Zsh to autocomplete `bundle`, `pack`, all 52 skills, and 11 subagents.
- **Curated MCP Slack Blueprint**:
  - Added `@modelcontextprotocol/server-slack` to [`mcp/mcp_config.example.json`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/mcp_config.example.json), [`templates/full-power/mcp_config.json`](file:///Users/salmanshaikh/development/github/everything-gemini/templates/full-power/mcp_config.json), and [`mcp/README.md`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/README.md) for automated incident room management and alert broadcasting.
- **Automated Incident Triage Pipeline (`examples/python-sdk/incident_triage_pipeline.py`)**:
  - 4-stage multi-agent SRE triage loop orchestrating Incident Responder -> Performance Tuner -> Release Engineer -> Postmortem Generator using the Python SDK.
- **26-Assertion Automated E2E Test Suite & Benchmark**:
  - Expanded `tests/cli.test.js` validating the new `bundle` command (dry-run and live modes), component inspections for new skills/subagents, and updated 70-component benchmark invariants.
- **Showcase Web App 70-Component Expansion**:
  - Catalog and live metrics on [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/) updated to 52 progressive skills, 11 subagents, 7 hooks, offline bundle preset, and `v1.8.0` release badge.

## [1.7.0] - 2026-10-18

### Added
- **48 Progressive Disclosure Skills & 65-Component Ecosystem Milestone**:
  - **`langgraph-orchestrator`**: Production multi-agent StateGraphs, cyclic branching, persistent checkpointers (`MemorySaver` / `AsyncPostgresSaver`), and human-in-the-loop validation (`interrupt_before`).
  - **`playwright-visual-regression`**: Automated pixelmatch screenshot diffing, cross-browser viewport matrices, dynamic element masking, and containerized Docker stability.
  - **`open-telemetry-tracing`**: End-to-end distributed tracing, OTLP HTTP/gRPC exporters, W3C `traceparent` propagation, custom span attributes, and metric correlations.
  - **`argo-workflows`**: Kubernetes-native DAG workflows, artifact passing (S3/GCS/MinIO), container steps, exponential retry strategies, and CronWorkflows.
- **10th Scoped Subagent Fleet Expansion**:
  - **`release-engineer`** ([`agents/release-engineer.md`](file:///Users/salmanshaikh/development/github/everything-gemini/agents/release-engineer.md)): Dedicated release gatekeeper enforcing Semantic Versioning (`semver`), automated changelog compilation, build artifact checksumming, git release tagging, and canary rollouts.
- **CLI Ecosystem Audit Command (`everything-gemini audit [path]`)**:
  - Comprehensive static quality inspection across skills (YAML frontmatter schema and token budgets), subagents (role, permissions, handoff contracts), lifecycle hooks (`chmod +x` executability), and secret hygiene. Supports both human-readable terminal output and `--json` format for automated CI integration.
  - Expanded shell completion scripts (`bin/everything-gemini completion`) for Bash and Zsh to autocomplete `audit`, all 48 skills, and 10 subagents.
- **Curated MCP Sentry Blueprint**:
  - Added `@modelcontextprotocol/server-sentry` to [`mcp/mcp_config.example.json`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/mcp_config.example.json), [`templates/full-power/mcp_config.json`](file:///Users/salmanshaikh/development/github/everything-gemini/templates/full-power/mcp_config.json), and [`mcp/README.md`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/README.md) for real-time error tracking and issue triage.
- **Automated Release Readiness Pipeline (`examples/python-sdk/release_readiness_audit.py`)**:
  - 4-stage multi-agent qualification loop orchestrating Planner -> Code Reviewer -> Security Auditor -> Release Engineer before release candidate tagging.
- **24-Assertion Automated E2E Test Suite & Benchmark**:
  - Expanded `tests/cli.test.js` validating the new `audit` command (terminal reports and `--json`), component inspections for new skills/subagents, and updated 65-component benchmark invariants.
- **Showcase Web App 65-Component Expansion**:
  - Catalog and live metrics on [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/) updated to 48 progressive skills, 10 subagents, 7 hooks, and `v1.7.0` release badge.

## [1.6.0] - 2026-10-18

### Added
- **44 Progressive Disclosure Skills & 60-Component Ecosystem Milestone**:
  - **`turborepo-monorepo`**: High-performance monorepo build orchestration, declarative task graphs (`turbo.json`), hash-based remote caching, micro-frontend package boundaries, and Docker deployment pruning (`turbo prune`).
  - **`dbt-transformation`**: Production data engineering with dbt Core, modular DAG modeling (`stg_`, `int_`, `fct_`), Jinja macros, incremental idempotency, and automated schema testing (`dbt test`).
  - **`apache-kafka-streams`**: Resilient event-driven streaming with KafkaJS, transactional exactly-once processing (EOS), cooperative sticky partition rebalancing, and stateful tumbling time-window aggregations.
  - **`grpc-connect-rpc`**: Modern, browser-native RPC services using Connect-ES and Connect-Go, type-safe streaming without Envoy proxy bottlenecks, Buf schema registry workflows, and compact binary Protobuf serialization.
- **9th Scoped Subagent Fleet Expansion**:
  - **`documentation-writer`** ([`agents/documentation-writer.md`](file:///Users/salmanshaikh/development/github/everything-gemini/agents/documentation-writer.md)): Dedicated technical documentation and architectural runbook specialist enforcing Antigravity progressive disclosure principles, strict frontmatter conventions, and clickable `file://` hyperlink integrity.
- **Curated MCP Sequential Thinking Blueprint**:
  - Added `@modelcontextprotocol/server-sequential-thinking` to [`mcp/mcp_config.example.json`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/mcp_config.example.json), [`templates/full-power/mcp_config.json`](file:///Users/salmanshaikh/development/github/everything-gemini/templates/full-power/mcp_config.json), and [`mcp/README.md`](file:///Users/salmanshaikh/development/github/everything-gemini/mcp/README.md) for dynamic step-by-step problem decomposition and hypothesis revision.
- **CLI Search & Discovery Command (`everything-gemini search <query>`)**:
  - Integrated full ecosystem search across skills, subagents, lifecycle hooks, and MCP blueprints with colored terminal cards and `--json` format output for scripting and IDE integration.
  - Expanded shell completion scripts (`bin/everything-gemini completion`) for Bash and Zsh to autocomplete `search`, `find`, all 44 skills, and 9 subagents.
- **Automated Documentation Audit Pipeline (`examples/python-sdk/documentation_audit_pipeline.py`)**:
  - Python SDK automation pipeline verifying documentation integrity, frontmatter schema adherence, broken link detection, and token budget enforcement.
- **22-Assertion Automated E2E Test Suite & Benchmark**:
  - Expanded `tests/cli.test.js` validating the new `search` command (terminal cards and `--json`), component inspection for new skills/subagents, and updated 60-component benchmark invariants.
- **Showcase Web App 60-Component Expansion**:
  - Catalog and live metrics on [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/) updated to 44 progressive skills, 9 subagents, 7 hooks, and `v1.6.0` release badge.

## [1.5.0] - 2026-10-17

### Added
- **40 Progressive Disclosure Skills & 55-Component Milestone**:
  - **`duckdb-local-olap`**: Embedded in-process analytical SQL (OLAP), direct zero-copy Apache Arrow querying, S3 Parquet integration, and MotherDuck hybrid cloud synchronization.
  - **`nats-jetstream`**: Production event-driven messaging, at-least-once & exactly-once semantics, consumer deduplication windows, KV distributed buckets, and ephemeral push/pull consumers.
  - **`axum-web-service`**: Ergonomic, high-performance Rust web service architecture with Tokio async runtime, Tower middleware chains, compile-time SQLx queries, and RFC 7807 error envelopes.
- **Agent Profile Import Command (`everything-gemini import`)**:
  - Full CLI roundtrip management: import exported agent profiles (`everything-gemini-profile.json`) into workspace (`.agents/`) or global (`~/.gemini/config/`) targets with `--dry-run` simulation safety.
- **Autonomous Multi-Agent Pipeline Harness (`examples/python-sdk/multi_agent_pipeline.py`)**:
  - End-to-end 4-stage pipeline orchestrating Planner -> Database Migrator -> Performance Tuner -> Code Reviewer using the official `google-antigravity` Python SDK with automated syntax verification.
- **19-Assertion Automated E2E Test Suite**:
  - Expanded `tests/cli.test.js` validating the new `import` command across dry-run simulations, file-path sources, and target locations, alongside updated 55-component benchmark checks.
- **Showcase Web App 55-Component Expansion**:
  - Catalog and metrics on [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/) updated to 40 progressive skills and `v1.5.0` badge.

## [1.4.0] - 2026-10-17

### Added
- **37 Progressive Disclosure Skills & 52-Component Milestone**:
  - **`clickhouse-analytics`**: High-throughput OLAP schemas, MergeTree engines, Kafka streaming ingestion, and vector similarity search.
  - **`temporal-workflows`**: Fault-tolerant distributed workflow orchestration, retry policies, async activities, and saga compensations.
  - **`trpc-react-query`**: End-to-end type safety with tRPC v11 routers, TanStack React Query v5 cache management, and optimistic UI mutations.
  - **`wasm-rust-optimizer`**: High-performance WebAssembly compilation from Rust using `wasm-pack`, zero-copy memory buffers (`Uint8Array`), and SIMD.
- **8 Scoped Subagents Fleet**:
  - **`database-migrator`**: Dedicated database schema evolution specialist designing zero-downtime expand/contract SQL migrations and rollback safety.
  - **`performance-tuner`**: Systems performance specialist diagnosing flamegraphs, memory leaks, slow database query plans, and N+1 waterfalls.
- **7th Lifecycle Safety Gate (`secret-scrubber`)**:
  - PreToolUse security gate intercepting file write operations (`write_to_file`, `replace_file_content`, `multi_replace_file_content`) to block accidental raw credential leaks (AWS, OpenAI, Gemini, GitHub PAT, Stripe, and private keys).
- **New CLI Commands (`diff` and `export`)**:
  - `everything-gemini diff`: Compares installed workspace components against master catalog to inspect local modifications vs upstream updates.
  - `everything-gemini export`: Exports installed skills, subagents, and hook configurations into portable JSON bundles (`everything-gemini-profile.json`).
- **Expanded Curated MCP Blueprints**:
  - Added `@modelcontextprotocol/server-docker` (container inspection) and `@modelcontextprotocol/server-clickhouse` (real-time OLAP).
- **18-Assertion Automated E2E Test Suite**:
  - Expanded `tests/cli.test.js` validating `diff`, `export`, and new subagent/skill inspections across all platforms.

## [1.3.0] - 2026-10-16

### Added
- **33 Progressive Disclosure Skills Milestone**:
  - **`fastapi-production`**: Production async FastAPI architecture, Pydantic v2 schemas, lifespan context management, JWT auth, dependency injection, and Kubernetes health probes.
  - **`redis-cache-patterns`**: Enterprise Redis caching (cache-aside with jitter), safe distributed locks with atomic Lua token release (Redlock), sliding-window rate limiting, and streams.
  - **`svelte-kit-architect`**: Modern SvelteKit web applications using Svelte 5 runes (`$state`, `$derived`, `$effect`, `$props`), SSR/prerendering, and progressive form actions.
- **Viral Launch & Distribution Kit (`docs/launch-kit.md`)**:
  - Comprehensive copy-paste submissions for Hacker News (Show HN), X/Twitter 6-tweet launch thread, Reddit (r/LocalLLaMA & r/programming), and Product Hunt.
- **Showcase Web App 45-Component Expansion**:
  - Live index now hosts 33 progressive skills, 6 scoped subagents, and 6 lifecycle hooks with instant search and 1-click CLI copy buttons.
- **CLI Shell Completion Updates**:
  - Added new skills to Bash and Zsh autocomplete dictionary in `everything-gemini completion`.

## [1.2.0] - 2026-10-15

### Added
- **30 Progressive Disclosure Skills Milestone**:
  - **`agent-evals`**: Automated evaluation pipelines, LLM-as-a-judge rubrics, golden test datasets, and regression testing.
  - **`docker-compose-orchestrator`**: Multi-container local environments (Postgres + pgvector, Redis), healthcheck dependency wiring, and persistent volumes.
  - **`graphql-architect`**: Schema-first GraphQL APIs, DataLoader N+1 query batching, and Relay cursor-based pagination.
- **Universal Terminal Playbook Inspector (`info` / `show`)**:
  - `everything-gemini info <name>` seamlessly inspects and previews runbooks for skills, subagent specifications, and lifecycle hook configurations directly in the terminal.
- **Granular Lifecycle Hook Management**:
  - Added `everything-gemini add hook <name>` and `everything-gemini remove hook <name>` with automatic execution permission enforcement (`chmod +x`) on hook scripts.
- **Interactive Web Showcase 42-Component Expansion**:
  - Complete index of all 30 progressive skills, 6 scoped subagents, and 6 lifecycle hooks on [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/).
  - Direct GitHub spec links (`View Spec ↗`) and 1-click CLI copy buttons (`Copy Add CLI`) on every catalog card.
  - Dedicated `Lifecycle Hooks` filter pill and amber badge styling (`.tag-hook`).
- **Multi-OS CI Matrix**:
  - Automated GitHub Actions testing across `ubuntu-latest` and `macos-latest` verifying validations, CLI diagnostics, and skill test runners.
- **Composite GitHub Action (`action.yml`)**:
  - Official GitHub composite action allowing any CI/CD workflow to run `- uses: salmandev/everything-gemini@v1` with configurable profile and scope inputs.
- **Ecosystem Benchmark Suite (`everything-gemini test-all`)**:
  - High-speed terminal diagnostic benchmark verifying all 42 ecosystem components, computing token metrics (~15,500 total tokens) and demonstrating >85% token reduction per turn.
- **Shell Autocompletion Generator (`everything-gemini completion`)**:
  - Native Bash and Zsh autocomplete generation for commands, profiles, and component types.
- **Ecosystem Status Dashboard (`everything-gemini status` / `check`)**:
  - Live terminal dashboard reporting installed progressive skills, scoped subagents, lifecycle hooks, and active rules across local (`.agents/`) or global (`~/.gemini/config/`) targets.
- **Ecosystem Update Pipeline (`everything-gemini update`)**:
  - In-place synchronization updating installed skills, subagent definitions, and hook configurations from the master catalog without destructive overwrites.
- **Persistent Semantic Memory & Web Fetch MCP Blueprints**:
  - Curated `@modelcontextprotocol/server-memory` (knowledge graph semantic memory across agent sessions) and `@modelcontextprotocol/server-fetch` in `mcp/mcp_config.example.json` and `templates/full-power/mcp_config.json`.
- **Python SDK Test Suite & Compilation Validation**:
  - Added native Python syntax compilation verification (`python3 -m py_compile`) to `scripts/validate.sh` to ensure all Python SDK examples compile without syntax or import errors.
- **Dry Run Simulation (`--dry-run`)**:
  - Zero-risk previews for `everything-gemini install` and `everything-gemini update` that detail which files, rules, skills, and hooks would be created without disk mutations.
- **Machine-Readable JSON Output (`--json`)**:
  - Full structured JSON payloads for `everything-gemini status --json` and `everything-gemini benchmark --json`, ideal for CI/CD scripting and automated health checks.
- **Automated CLI E2E Test Suite (`tests/cli.test.js`)**:
  - 15-assertion integration test suite validating doctor, list, dry-run installations, workspace isolation, component addition/removal, completion installation, and JSON exports across all operating systems.
- **Automated Shell Completion Installer (`everything-gemini completion --install`)**:
  - Automatically and idempotently installs tab completions into user shell configuration files (`~/.zshrc`, `~/.bashrc`, or custom `--rc`) with `--dry-run` inspection.
- **Curated Redis Cache MCP Server Blueprint**:
  - Added `@modelcontextprotocol/server-redis` to `mcp/mcp_config.example.json`, `templates/full-power/mcp_config.json`, and documented in `mcp/README.md`.
- **Automated Relative Documentation Link Validator**:
  - Integrated recursive markdown relative link verification into Phase 3 of `scripts/validate.sh` to prevent broken links across all documentation and skill files.
- **Community Contributor Onboarding & Wishlist**:
  - Added GitHub issue templates for Subagent Proposals and Feature Requests, plus a curated wishlist of high-demand skills in `CONTRIBUTING.md`.
- **Enterprise Security Policy**: Added [`SECURITY.md`](SECURITY.md) establishing formal vulnerability disclosure workflows.
- **IDE Extensions**: Added [`.vscode/extensions.json`](.vscode/extensions.json) for developer workspace onboarding.

---

## [1.1.1] - 2026-10-15

### Added
- **Social Media Preview Engine**: Rich Open Graph (`og:*`) and Twitter Card (`twitter:*`) metadata embedded in `docs/index.html` for rich link unfurling on social platforms.
- **Turnkey Launch & Marketing Kit**: Added [`docs/LAUNCH_KIT.md`](docs/LAUNCH_KIT.md) featuring viral launch tweets, a 4-part thread, Reddit discussions, and Hacker News (Show HN) copy.
- **Enhanced CLI Catalog Discovery**: `everything-gemini list` now dynamically scans and highlights namespaced skills packaged within domain plugins.
- **Automated NPM Release CI**: Integrated automated npm publishing within `.github/workflows/release.yml` with provenance.

---

## [1.1.0] - 2026-10-15

### Added
- **27 Progressive Disclosure Skills Milestone**:
  - **`github-ops`**: End-to-end GitHub automation, PR generation, code review triage, and semantic releases via `gh` CLI and GitHub MCP.
  - **`ai-first-engineering`**: Requirement decomposition, executable acceptance criteria, and blast-radius containment.
  - **`rag-architect`**: RAG engineering with `text-embedding-004`, hybrid search (dense + BM25), and Gemini re-ranking.
  - **`gemini-function-calling`**: Production tool schemas, Pydantic output formatting, parallel execution, and error recovery envelopes.
- **Interactive Web Catalog Expansion**: Updated [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/) to feature all 27 progressive skills with instant search and category filtering.
- **Enhanced CLI Commands**: Added `everything-gemini init` for quickstart setup, `everything-gemini remove <type> <name>` for component uninstallation, and `everything-gemini test-skill <name>` for validation.

---

## [1.0.2] - 2026-10-15

### Added
- **Interactive Web Showcase**: Launched official documentation and interactive skill catalog at [https://salmandev.github.io/everything-gemini/](https://salmandev.github.io/everything-gemini/).
- **Component Granular Management**: Added `everything-gemini add <type> <name>` to install individual skills, agents, or plugins into any workspace on demand.
- **Skill Quality Gate**: Added `everything-gemini test-skill <name>` validating frontmatter boundary syntax, descriptions, and script execution bits.
- **Python SDK Multi-Agent Orchestration**: Complete runnable pipeline example in `examples/python-sdk/` showcasing programmatic leasing of Planner and Reviewer subagents with token streaming.
- **Frontier Cloud & AI Skills**: Integrated `cloudflare-workers`, `supabase-architect`, `stripe-integration`, and `kubernetes-operator`.

### Changed
- CLI dynamically resolves package version from `package.json`.
- Updated comprehensive CLI documentation across README and repository references.

---

## [1.0.1] - 2026-10-15

### Added
- **`gemini-grounding` Skill**: Native Google Search Grounding and dynamic fact-verification playbook.
- **Automated Release Workflow**: `.github/workflows/release.yml` for automated GitHub releases and npm publishing.
- **NPM Package Verification**: Published to npm registry as `everything-gemini`.

### Changed
- Normalized all documentation, plugins, and lifecycle hook manifests to `everything-gemini`.
- Added instant `npx everything-gemini install` installation instructions to README.
- Credited Everything Claude Code (ECC) by Affan Mustafa in dedicated `Acknowledgements & Prior Art` section.

---

## [1.0.0] - 2026-10-15

### Initial Public Launch
- **18 Progressive Disclosure Skills**:
  - `gemini-multimodal`: Visual mockups, diagram extraction, and automated UI regression testing.
  - `context-caching`: 1M-2M token context optimization with static prefix caching.
  - `subagent-handoff`: Multi-agent scoped delegation and synthesis.
  - `api-craftsman`, `database-architect`, `devops-pipeline`, `root-cause-debugger`, `tdd-workflow`, `browser-qa-tester`, `architecture-designer`, `repo-onboarding`, `git-craftsman`, `performance-profiler`, `fullstack-nextjs`, `security-audit`, `continuous-learning`.
- **6 Scoped Subagents (`agents/`)**:
  - `planner.md`, `code-reviewer.md`, `build-repair.md`, `browser-qa.md`, `security-auditor.md`, `architect.md`.
- **GeminiShield Safety Gate & Lifecycle Hooks**:
  - `PreToolUse`: Catastrophic command blocker (`rm -rf`, `DROP TABLE`, `git push --force`).
  - `PostToolUse`: Auto-lint formatter.
  - `Stop`: Goal-verifier preventing premature agent completion on broken tests.
  - `PreInvocation`: Ephemeral context injector.
- **4 Modular Plugins**:
  - `plugins/core`, `plugins/web-fullstack`, `plugins/python-ai`, `plugins/security-shield`.
- **Zero-Dependency CLI (`bin/everything-gemini`)**:
  - `doctor`, `install`, `list`, `new-skill`, `new-agent`, `validate`.
- **Comprehensive Documentation**:
  - Architectural comparison breakdown against Everything Claude Code (ECC) (`docs/ecc-vs-everything-gemini.md`).
  - 4 Antigravity Surfaces guide (Desktop 2.0, IDE, CLI, Python SDK).
  - Progressive disclosure specifications and Cortex event loop diagrams.
