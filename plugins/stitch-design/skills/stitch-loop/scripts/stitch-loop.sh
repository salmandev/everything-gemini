#!/usr/bin/env bash
# Everything Gemini Stitch Design Studio CLI Runner
set -euo pipefail

ACTION="${1:-status}"
if [[ $# -gt 0 ]]; then
  shift
fi

OUTPUT_DIR="."
DRY_RUN=false
AS_JSON=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    -o|--output) OUTPUT_DIR="$2"; shift 2 ;;
    --output=*) OUTPUT_DIR="${1#*=}"; shift ;;
    --dry-run) DRY_RUN=true; shift ;;
    --json) AS_JSON=true; shift ;;
    *) OUTPUT_DIR="$1"; shift ;;
  esac
done

case "$ACTION" in
  init|design-md|loop|status) ;;
  *) ACTION="status" ;;
esac

STATUS="OPERATIONAL"
ARTIFACTS=()

if [[ "$ACTION" == "init" || "$ACTION" == "loop" ]]; then
  ARTIFACTS+=("$OUTPUT_DIR/.stitch/next-prompt.md" "$OUTPUT_DIR/.stitch/manifest.json")
  if [[ "$DRY_RUN" == false ]]; then
    mkdir -p "$OUTPUT_DIR/.stitch"
    cat > "$OUTPUT_DIR/.stitch/next-prompt.md" <<'EOF'
# Next Stitch Baton Task

- **Screen**: Primary Overview Workspace
- **Contract**: Reference `DESIGN.md` semantic tokens and WCAG 2.2 AA contrast.
- **Verification**: Check TypeScript build, responsive breakpoints, and zero-CLS skeletons.
EOF
    cat > "$OUTPUT_DIR/.stitch/manifest.json" <<'EOF'
{
  "studio": "Everything Gemini Stitch Design Studio",
  "version": "4.1.0",
  "designSpec": "DESIGN.md",
  "completedScreens": [],
  "pendingScreens": ["overview", "settings"]
}
EOF
    STATUS="INITIALIZED"
  else
    STATUS="DRY_RUN"
  fi
elif [[ "$ACTION" == "design-md" ]]; then
  TARGET_FILE="$OUTPUT_DIR/DESIGN.md"
  if [[ "$OUTPUT_DIR" == *.md ]]; then
    TARGET_FILE="$OUTPUT_DIR"
  fi
  ARTIFACTS+=("$TARGET_FILE")
  if [[ "$DRY_RUN" == false ]]; then
    mkdir -p "$(dirname "$TARGET_FILE")"
    cat > "$TARGET_FILE" <<'EOF'
# DESIGN.md — Everything Gemini Stitch Design Studio

## 1. Visual Polarity & Palette
- `--bg-canvas`: `#07090e`
- `--bg-surface`: `#10141f`
- `--accent-primary`: `#00e5ff`
- `--text-primary`: `#f0f4f9`
- `--text-muted`: `#9aa5b5`

## 2. Typography & Spacing Scale
- Display / Body Font: `Plus Jakarta Sans`
- Monospace Font: `JetBrains Mono`
- Spacing Grid: `4px` base (`8px`, `16px`, `24px`, `32px`)

## 3. Component & Accessibility Rules
- Contrast minimum: `4.5:1` for body copy, `3.0:1` for controls.
- Zero-CLS skeletons required for all async lists and metric cards.
EOF
    STATUS="GENERATED"
  else
    STATUS="DRY_RUN"
  fi
else
  ARTIFACTS+=("stitch-enhance-prompt" "stitch-design-md" "stitch-react-components" "stitch-shadcn-ui" "stitch-loop" "stitch-remotion-walkthrough")
  if [[ "$DRY_RUN" == true ]]; then
    STATUS="DRY_RUN"
  fi
fi

if [[ "$AS_JSON" == true ]]; then
  ARTIFACTS_JSON=$(printf '"%s",' "${ARTIFACTS[@]}")
  ARTIFACTS_JSON="[${ARTIFACTS_JSON%,}]"
  cat <<EOF
{
  "studio": "Everything Gemini Stitch Design Studio",
  "version": "4.1.0",
  "action": "$ACTION",
  "status": "$STATUS",
  "dryRun": $DRY_RUN,
  "output": "$OUTPUT_DIR",
  "skillsCount": 6,
  "artifacts": $ARTIFACTS_JSON
}
EOF
else
  echo -e "\033[1;36m🎨 Everything Gemini Stitch Design Studio v4.1.0\033[0m"
  echo -e "\033[90mAction: $ACTION | Output: $OUTPUT_DIR | Status: $STATUS\033[0m\n"
  echo -e "  \033[32m✔\033[0m Skills Active: 6 (enhance-prompt, design-md, react-components, shadcn-ui, loop, remotion-walkthrough)"
  for item in "${ARTIFACTS[@]}"; do
    echo -e "  \033[32m✔\033[0m Target: $item"
  done
  echo ""
fi
