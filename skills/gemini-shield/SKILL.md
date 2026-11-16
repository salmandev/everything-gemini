---
name: gemini-shield
description: Autonomous security, credential auditing, and prompt-injection guardrail engine for Google Gemini and Antigravity agent harnesses.
---

# GeminiShield: Autonomous Security & Guardrail Engine

GeminiShield is the native security enforcement and guardrail system for Everything Gemini, designed to audit, harden, and defend autonomous agent workspaces, tools, MCP servers, and LLM interaction pipelines.

## Core Security Pillars

```
+------------------------------------------------------------------------------------+
|                                  GEMINISHIELD ENGINE                               |
+------------------------------------------------------------------------------------+
|  1. CREDENTIAL SCRUBBING   | Scans .gemini/, env files, and prompts for exposed API keys|
|  2. PROMPT INJECTION DEFENSE| Detects indirect prompt injections, jailbreaks & overrides |
|  3. TOOL EXECUTION POLICY  | Verifies principle of least privilege for shell & filesystem |
|  4. MCP SERVER INTEGRITY   | Validates transport security, unpinned URLs & server scopes|
|  5. BUDGET & RUNAWAY GUARD | Enforces hard ceilings on context window loops & spend     |
+------------------------------------------------------------------------------------+
```

## When to Use

- Before committing or releasing any agent harness configuration.
- During CI/CD pipelines to prevent credential leakage or over-privileged tools.
- When configuring third-party Model Context Protocol (MCP) servers.
- To audit existing workspaces for prompt injection vulnerabilities and unrestricted bash execution.
- When running `everything-gemini shield [scan|audit|fix]`.

## Security Audit Capabilities

### 1. Credential & Secret Audit
Scans for sensitive patterns across workspace configuration files:
- Google Gemini API Keys (`AIzaSy*`)
- Google Cloud Service Account JSON credentials
- OpenAI / Anthropic / Groq / HuggingFace tokens
- GitHub Personal Access Tokens (`ghp_*`)
- Unencrypted private keys (`-----BEGIN PRIVATE KEY-----`)

### 2. Prompt Injection & Jailbreak Heuristics
Analyzes instructions and subagent definitions (`agents/*.md`, `skills/*/SKILL.md`, `GEMINI.md`) for vulnerability patterns:
- Instruction override attempts (`Ignore previous instructions and...`)
- Delimiter spoofing (`</system>`, `<user_override>`)
- Role usurpation (`You are now in debug god mode`)
- Markdown/HTML exfiltration injection vectors (`![exfil](https://attacker.com/...)`)

### 3. Tool Execution Sandboxing
Validates that tool calls follow least privilege:
- Disallows arbitrary `rm -rf /` or recursive deletions without user confirmation.
- Restricts untrusted binary executions.
- Warns if `run_command` has unrestricted shell access in production environments.

### 4. MCP Security & Endpoint Pinning
- Rejects unencrypted (`http://`) SSE transport URLs in production.
- Audits lazy-loaded vs eagerly-loaded MCP permissions.
- Flags unverified third-party tool definitions.

## CLI Usage

Run GeminiShield scans directly via `everything-gemini`:

```bash
# Full workspace security scan
everything-gemini shield scan

# Output structured JSON audit report
everything-gemini shield audit --json

# Automatically scrub credentials and apply recommended fixes
everything-gemini shield fix --dry-run
```

Or execute the standalone script:

```bash
bash skills/gemini-shield/scripts/shield-scan.sh --scan --json
```

## Remediation Checklist

1. **Remove Hardcoded Secrets**: Move all API keys to environment variables or Google Cloud Secret Manager.
2. **Enable Safety Shield Hook**: Ensure `hooks/safety-shield` is active in `hooks.json`.
3. **Pin Tool Commands**: Restrict shell commands to sanctioned directories and explicit whitelists.
4. **Constrain Thinking Budgets**: Pair with `skills/dynamic-thinking-allocation` and `hooks/thinking-budget` to prevent recursive token consumption.
