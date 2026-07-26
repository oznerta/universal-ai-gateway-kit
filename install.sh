#!/usr/bin/env bash
set -euo pipefail

C='\033[0;36m'; G='\033[0;32m'; Y='\033[1;33m'; D='\033[0;90m'; H='\033[30;46m'; N='\033[0m'

TARGET_DIR="."; ASSISTANT=""
RAW="https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --assistant) ASSISTANT="$2"; shift 2 ;; -*) shift ;; *) TARGET_DIR="$1"; shift ;;
  esac
done

OPTS=("Antigravity / Gemini:antigravity" "Claude Code:claude" "Cursor:cursor"
  "Windsurf:windsurf" "GitHub Copilot:copilot" "OpenAI Codex CLI:codex"
  "Aider:aider" "Continue.dev:continue")

header() {
  echo ""
  echo -e "  ${D}================================================================${N}"
  echo -e "  ${C}   O M N I G A T E   A I                            v1.0.0${N}"
  echo -e "  ${D}================================================================${N}"
  echo ""
}

if [ -z "$ASSISTANT" ]; then
  SEL=0; NUM=${#OPTS[@]}

  draw_menu() {
    for ((i=0; i<NUM; i++)); do
      label="${OPTS[i]%%:*}"
      if [ $i -eq $SEL ]; then
        echo -e "  ${H} > ${label} ${N}"
      else
        echo -e "    ${D}${label}${N}"
      fi
    done
  }

  clear
  header
  echo -e "  SELECT YOUR AI ASSISTANT"
  echo -e "  ${D}Use arrow keys to navigate, Enter to confirm.${N}"
  echo ""
  tput civis 2>/dev/null || true
  MENU_TOP=$(tput lines 2>/dev/null || echo 10)
  MENU_TOP=$(( $(tput cuu 0 2>/dev/null; tput lines 2>/dev/null || echo 24) ))
  # Save cursor position via ANSI
  draw_menu

  while true; do
    read -rsn1 key 2>/dev/null || break
    if [[ $key == $'\x1b' ]]; then
      read -rsn2 key 2>/dev/null || break
      case $key in
        '[A') SEL=$(( (SEL - 1 + NUM) % NUM )) ;;
        '[B') SEL=$(( (SEL + 1) % NUM )) ;;
      esac
    elif [[ $key == "" ]]; then
      break
    else
      continue
    fi
    printf "\033[${NUM}A"
    draw_menu
  done

  tput cnorm 2>/dev/null || true
  ASSISTANT="${OPTS[$SEL]#*:}"
fi

mkdir -p "$TARGET_DIR"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

clear
header
echo -e "  ${D}TARGET  ${TARGET_DIR}${N}"
echo -e "  ${D}ADAPTER ${ASSISTANT^^}${N}"
echo ""

SD="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || echo "")"

FILES=(
  "OMNIGATE.md"
  ".omnigate/PROJECT-CONTEXT.md"
  ".omnigate/rules/hard-stops.md"
  ".omnigate/rules/secret-handling.md"
  ".omnigate/rules/production-readiness.md"
  ".omnigate/rules/database-and-data.md"
  ".omnigate/rules/ui-ux-quality.md"
  ".omnigate/rules/api-and-services.md"
  ".omnigate/rules/git-and-workflow.md"
  ".omnigate/rules/ai-features-governance.md"
  ".omnigate/rules/testing-strategy.md"
  ".omnigate/rules/observability.md"
  ".omnigate/rules/dependency-management.md"
  ".omnigate/rules/performance.md"
  ".omnigate/agents/code-reviewer.md"
  ".omnigate/agents/database-architect.md"
  ".omnigate/agents/release-manager.md"
  ".omnigate/agents/security-reviewer.md"
  ".omnigate/agents/test-engineer.md"
  ".omnigate/agents/devops-engineer.md"
)

case "${ASSISTANT,,}" in
  claude)   AS="adapters/claude/CLAUDE.md"; AD="CLAUDE.md" ;;
  cursor)   AS="adapters/cursor/.cursorrules"; AD=".cursorrules" ;;
  windsurf) AS="adapters/windsurf/.windsurfrules"; AD=".windsurfrules" ;;
  copilot)  AS="adapters/copilot/.github/copilot-instructions.md"; AD=".github/copilot-instructions.md" ;;
  codex)    AS="adapters/codex/CODEX.md"; AD="CODEX.md" ;;
  aider)    AS="adapters/aider/.aider.conf.yml"; AD=".aider.conf.yml" ;;
  continue) AS="adapters/continue/.continuerules"; AD=".continuerules" ;;
  *)        AS="adapters/antigravity/AGENTS.md"; AD="AGENTS.md" ;;
esac

TOTAL=$((${#FILES[@]} + 1)); STEP=0

progress() {
  local pct=$(($1 * 100 / $2)) w=40
  local f=$((pct * w / 100)) e=$((w - f))
  local bar=""
  for ((i=0; i<f; i++)); do bar+="\xe2\x96\x88"; done
  for ((i=0; i<e; i++)); do bar+="\xe2\x96\x91"; done
  printf "\r  ${C}${bar}  %3d%%  %s${N}\033[K" "$pct" "$3"
}

fetch() {
  local dest="$TARGET_DIR/${2:-$1}"
  mkdir -p "$(dirname "$dest")"
  if [ -f "$SD/$1" ] 2>/dev/null; then cp "$SD/$1" "$dest"
  else curl -fsSL "$RAW/$1" -o "$dest"; fi
}

for f in "${FILES[@]}"; do
  STEP=$((STEP + 1))
  progress $STEP $TOTAL "$(basename "$f")"
  fetch "$f"
done
STEP=$((STEP + 1))
progress $STEP $TOTAL "$AD"
fetch "$AS" "$AD"

printf "\r\033[K"

echo -e "  [${G}OK${N}] Core Loader        OMNIGATE.md"
echo -e "  [${G}OK${N}] Context Blueprint  .omnigate/PROJECT-CONTEXT.md"
echo -e "  [${G}OK${N}] Governance Engine  12 Task-Gated Rules"
echo -e "  [${G}OK${N}] Reviewer Agents    6 Subagent Reviewers"
echo -e "  [${G}OK${N}] Assistant Adapter  $AD"

GI="$TARGET_DIR/.gitignore"
SH=$'\n# OmniGate AI Secret Protection\n.env\n.env.*\n*.pem\n*.key\nsecrets.*\ncredentials.json\n.mcp.json'
if [ -f "$GI" ]; then
  grep -q "OmniGate AI Secret Protection" "$GI" || echo "$SH" >> "$GI"
else echo "$SH" | sed '1d' > "$GI"; fi
echo -e "  [${G}OK${N}] Secret Shielding   .gitignore updated"

echo ""
echo -e "  ${D}================================================================${N}"
echo -e "  ${G}   INSTALLATION COMPLETE${N}"
echo -e "  ${D}================================================================${N}"
echo ""
echo -e "  Next:"
echo -e "    ${D}1. Review .omnigate/PROJECT-CONTEXT.md${N}"
echo -e "    ${D}2. Start coding with your AI assistant${N}"
echo ""
