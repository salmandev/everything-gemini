---
name: issue-pr-sync-orchestrator
description: Synchronizes engineering progress across GitHub pull requests, issue trackers, changelogs, and team chat channels with traceable release summaries.
---

# Issue & PR Sync Orchestrator

Unifies issue triage, PR validation summaries, release note generation, and team status updates across external developer productivity tools via MCP servers.

## When to Use

- Linking open issues to implementation PRs and verifying all acceptance criteria before merge.
- Drafting concise release notes and stakeholder status digests from merged PR histories.

## Orchestration Workflow

1. **Collect Delivery Delta**:
   - Gather merged PRs, closed issue IDs, and breaking-change labels since the previous release tag.
2. **Verify Acceptance & Security Gates**:
   - Confirm CI checks pass, `CHANGELOG.md` entries are updated, and `everything-gemini shield scan` is clean.
3. **Format Channel-Specific Summaries**:
   - Generate crisp technical release notes for GitHub Releases and concise impact bullets for team chat (after explicit user sign-off).
