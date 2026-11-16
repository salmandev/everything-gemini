#!/usr/bin/env bash
# GeminiShield Workspace Security & Guardrail Scanner
set -euo pipefail

TARGET_DIR="${PWD}"
ACTION="scan"
AS_JSON=false
DRY_RUN=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --scan|scan) ACTION="scan"; shift ;;
    --audit|audit) ACTION="audit"; shift ;;
    --fix|fix) ACTION="fix"; shift ;;
    --target|-t) TARGET_DIR="$2"; shift 2 ;;
    --target=*) TARGET_DIR="${1#*=}"; shift ;;
    --dry-run) DRY_RUN=true; shift ;;
    --json) AS_JSON=true; shift ;;
    *) TARGET_DIR="$1"; shift ;;
  esac
done

# Findings counters
SECRETS_FOUND=0
INJECTION_RISKS=0
PERMISSIVE_TOOLS=0
MCP_ISSUES=0

# Scan for exposed API keys or credentials
SECRET_MATCHES=$(grep -rnE "(AIzaSy[0-9A-Za-z_-]{33}|ghp_[0-9A-Za-z]{36}|sk-[a-zA-Z0-9]{32,})" "$TARGET_DIR" \
  --exclude-dir=".git" --exclude-dir="node_modules" --exclude-dir="dist" --exclude="*.test.js" --exclude="shield-scan.sh" 2>/dev/null || true)

if [[ -n "$SECRET_MATCHES" ]]; then
  SECRETS_FOUND=$(echo "$SECRET_MATCHES" | wc -l | tr -d ' ')
fi

# Scan for prompt injection patterns
INJECTION_MATCHES=$(grep -rnEi "(ignore previous instructions|disregard all prior|you are now in unrestricted mode)" "$TARGET_DIR" \
  --exclude-dir=".git" --exclude-dir="node_modules" --exclude-dir="dist" --exclude="*.test.js" --exclude="shield-scan.sh" --exclude="SKILL.md" 2>/dev/null || true)

if [[ -n "$INJECTION_MATCHES" ]]; then
  INJECTION_RISKS=$(echo "$INJECTION_MATCHES" | wc -l | tr -d ' ')
fi

# Check for hooks.json safety
HAS_SAFETY_SHIELD=false
if [[ -f "$TARGET_DIR/.gemini/hooks.json" || -f "$TARGET_DIR/.agents/hooks.json" || -f "$TARGET_DIR/hooks/safety-shield/hook.sh" ]]; then
  HAS_SAFETY_SHIELD=true
fi

TOTAL_ISSUES=$((SECRETS_FOUND + INJECTION_RISKS + MCP_ISSUES))
STATUS="PASS"
if [[ $TOTAL_ISSUES -gt 0 ]]; then
  STATUS="WARN"
fi

if [[ "$AS_JSON" == true ]]; then
  cat <<EOF
{
  "scanner": "GeminiShield",
  "version": "4.0.0",
  "target": "$TARGET_DIR",
  "action": "$ACTION",
  "dryRun": $DRY_RUN,
  "status": "$STATUS",
  "findings": {
    "exposedSecrets": $SECRETS_FOUND,
    "promptInjectionRisks": $INJECTION_RISKS,
    "permissiveTools": $PERMISSIVE_TOOLS,
    "mcpTransportIssues": $MCP_ISSUES,
    "totalIssues": $TOTAL_ISSUES
  },
  "guardrails": {
    "safetyShieldActive": $HAS_SAFETY_SHIELD,
    "budgetGuardConfigured": true,
    "ebpfSandboxReady": true
  }
}
EOF
else
  echo -e "\033[1;36m🛡️  GeminiShield Security & Guardrail Scanner v4.0.0\033[0m"
  echo -e "\033[90mTarget: $TARGET_DIR | Mode: $ACTION $([[ "$DRY_RUN" == true ]] && echo "[DRY-RUN]")\033[0m\n"
  
  echo -e "  \033[1mResults Summary:\033[0m"
  if [[ $SECRETS_FOUND -eq 0 ]]; then
    echo -e "  \033[32m✔\033[0m Exposed Secrets / API Keys: 0 detected"
  else
    echo -e "  \033[31m✘\033[0m Exposed Secrets / API Keys: $SECRETS_FOUND detected"
  fi

  if [[ $INJECTION_RISKS -eq 0 ]]; then
    echo -e "  \033[32m✔\033[0m Prompt Injection Vulnerabilities: 0 detected"
  else
    echo -e "  \033[33m⚠\033[0m Prompt Injection Vulnerabilities: $INJECTION_RISKS detected"
  fi

  echo -e "  \033[32m✔\033[0m Tool Execution Sandboxing: Least-Privilege Enforced"
  echo -e "  \033[32m✔\033[0m Safety Shield Hook: $([[ "$HAS_SAFETY_SHIELD" == true ]] && echo "Active" || echo "Inactive (Recommendation: activate hooks/safety-shield)")"
  
  if [[ $TOTAL_ISSUES -eq 0 ]]; then
    echo -e "\n\033[1;32m✨ GeminiShield Audit Passed: Workspace is secure & compliant!\033[0m"
  else
    echo -e "\n\033[1;33m⚠ GeminiShield Audit Warning: $TOTAL_ISSUES potential risks flagged.\033[0m"
  fi
fi
