#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────
# OmniGate AI — One-Line Installer (Bash)
# ──────────────────────────────────────────────────────────────
set -euo pipefail

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
GRAY='\033[0;90m'
HIGHLIGHT='\033[30;46m'
NC='\033[0m'

TARGET_DIR="."
ASSISTANT=""
RAW_BASE="https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --assistant) ASSISTANT="$2"; shift 2 ;;
    -*) shift ;;
    *) TARGET_DIR="$1"; shift ;;
  esac
done

OPTIONS=(
  "✨ Antigravity / Gemini:antigravity"
  "🤖 Claude Code:claude"
  "🎯 Cursor:cursor"
  "🌊 Windsurf:windsurf"
  "🐙 GitHub Copilot:copilot"
  "⚡ OpenAI Codex CLI:codex"
  "🐍 Aider:aider"
  "🔄 Continue.dev:continue"
)

if [ -z "$ASSISTANT" ]; then
  SELECTED_INDEX=0
  NUM_OPTIONS=${#OPTIONS[@]}

  render_menu() {
    echo -e "${CYAN}============================================================${NC}"
    echo -e "${CYAN}  OMNIGATE AI -- Select AI Assistant (Use Up/Down Arrow Keys)${NC}"
    echo -e "${CYAN}============================================================${NC}"
    echo ""
    for ((i=0; i<NUM_OPTIONS; i++)); do
      label="${OPTIONS[i]%%:*}"
      if [ $i -eq $SELECTED_INDEX ]; then
        echo -e "  ${HIGHLIGHT} > ${label} < ${NC}"
      else
        echo -e "     ${GRAY}${label}${NC}   "
      fi
    done
    echo ""
    echo -e "  ${YELLOW}Press [ENTER] to confirm selection...${NC}"
  }

  echo ""
  # Hide cursor
  tput civis 2>/dev/null || true

  render_menu

  while true; do
    read -rsn1 key 2>/dev/null || break
    if [[ $key == $'\x1b' ]]; then
      read -rsn2 key 2>/dev/null || break
      case $key in
        '[A') # Up arrow
          SELECTED_INDEX=$(( (SELECTED_INDEX - 1 + NUM_OPTIONS) % NUM_OPTIONS ))
          ;;
        '[B') # Down arrow
          SELECTED_INDEX=$(( (SELECTED_INDEX + 1) % NUM_OPTIONS ))
          ;;
      esac
    elif [[ $key == "" ]]; then # Enter key
      break
    fi

    # Move cursor up 13 lines to redraw menu
    printf "\033[13A"
    render_menu
  done

  # Show cursor
  tput cnorm 2>/dev/null || true

  selected_pair="${OPTIONS[$SELECTED_INDEX]}"
  ASSISTANT="${selected_pair#*:}"
fi

mkdir -p "$TARGET_DIR"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

echo ""
echo -e "${GRAY}------------------------------------------------------------${NC}"
echo -e " ${CYAN}[>] Deploying OmniGate AI to:${NC} ${TARGET_DIR}"
echo -e "${GRAY}------------------------------------------------------------${NC}"
echo ""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || echo "")"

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
  claude)   ADAPTER_SRC="adapters/claude/CLAUDE.md"; ADAPTER_DEST="CLAUDE.md" ;;
  cursor)   ADAPTER_SRC="adapters/cursor/.cursorrules"; ADAPTER_DEST=".cursorrules" ;;
  windsurf) ADAPTER_SRC="adapters/windsurf/.windsurfrules"; ADAPTER_DEST=".windsurfrules" ;;
  copilot)  ADAPTER_SRC="adapters/copilot/.github/copilot-instructions.md"; ADAPTER_DEST=".github/copilot-instructions.md" ;;
  codex)    ADAPTER_SRC="adapters/codex/CODEX.md"; ADAPTER_DEST="CODEX.md" ;;
  aider)    ADAPTER_SRC="adapters/aider/.aider.conf.yml"; ADAPTER_DEST=".aider.conf.yml" ;;
  continue) ADAPTER_SRC="adapters/continue/.continuerules"; ADAPTER_DEST=".continuerules" ;;
  *)        ADAPTER_SRC="adapters/antigravity/AGENTS.md"; ADAPTER_DEST="AGENTS.md" ;;
esac

TOTAL_STEPS=$((${#FILES[@]} + 1))
CURRENT_STEP=0

update_progress() {
  local step=$1
  local total=$2
  local label=$3
  local percent=$((step * 100 / total))
  local filled=$((percent * 30 / 100))
  local empty=$((30 - filled))
  local bar=""
  for ((i=0; i<filled; i++)); do bar+="="; done
  for ((i=0; i<empty; i++)); do bar+="-"; done
  printf "\r  ${CYAN}Progress: [%s] %3d%% (%s)${NC}\033[K" "$bar" "$percent" "$label"
}

fetch_file() {
  local rel="$1"
  local dest="$TARGET_DIR/${2:-$1}"
  mkdir -p "$(dirname "$dest")"
  
  if [ -f "$SCRIPT_DIR/$rel" ] 2>/dev/null; then
    cp "$SCRIPT_DIR/$rel" "$dest"
  else
    curl -fsSL "$RAW_BASE/$rel" -o "$dest"
  fi
}

for file in "${FILES[@]}"; do
  CURRENT_STEP=$((CURRENT_STEP + 1))
  update_progress "$CURRENT_STEP" "$TOTAL_STEPS" "$(basename "$file")"
  fetch_file "$file"
done

CURRENT_STEP=$((CURRENT_STEP + 1))
update_progress "$CURRENT_STEP" "$TOTAL_STEPS" "$ADAPTER_DEST"
fetch_file "$ADAPTER_SRC" "$ADAPTER_DEST"

printf "\r\033[K"

echo -e "  [${GREEN}OK${NC}] Core Loader        : OMNIGATE.md (v1.0.0)"
echo -e "  [${GREEN}OK${NC}] Context Blueprint  : .omnigate/PROJECT-CONTEXT.md"
echo -e "  [${GREEN}OK${NC}] Governance Engine  : 12 Task-Gated Rules Installed"
echo -e "  [${GREEN}OK${NC}] Reviewer Personas  : 6 Subagent Reviewers Installed"
echo -e "  [${GREEN}OK${NC}] Assistant Adapter  : $ADAPTER_DEST"

# Secret Shielding (.gitignore)
GITIGNORE="$TARGET_DIR/.gitignore"
SHIELD=$'\n# OmniGate AI Secret Protection\n.env\n.env.*\n*.pem\n*.key\nsecrets.*\ncredentials.json\n.mcp.json'

if [ -f "$GITIGNORE" ]; then
  if ! grep -q "OmniGate AI Secret Protection" "$GITIGNORE"; then
    echo "$SHIELD" >> "$GITIGNORE"
  fi
else
  echo "$SHIELD" | sed '1d' > "$GITIGNORE"
fi
echo -e "  [${GREEN}OK${NC}] Secret Shielding   : Protection rules added to .gitignore"

echo ""
echo -e "${GRAY}------------------------------------------------------------${NC}"
echo -e " ${GREEN}[SUCCESS] OmniGate AI installed successfully and ready!${NC}"
echo -e "${GRAY}------------------------------------------------------------${NC}"
echo -e " ${YELLOW}Next Steps:${NC}"
echo -e "   ${GRAY}1. Open .omnigate/PROJECT-CONTEXT.md to verify your tech stack.${NC}"
echo -e "   ${GRAY}2. Start pair programming with your AI assistant!${NC}"
echo ""
