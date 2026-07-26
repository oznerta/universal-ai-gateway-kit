#!/usr/bin/env bash
set -euo pipefail

# ANSI Colors & Formatting for Modern Minimalist Terminal
ESC=$'\x1b'
R="${ESC}[0m"; B="${ESC}[1m"; D="${ESC}[2m"
C="${ESC}[36m"; BC="${ESC}[96m"; M="${ESC}[35m"; BM="${ESC}[95m"
G="${ESC}[32m"; BG="${ESC}[92m"; Y="${ESC}[93m"; W="${ESC}[97m"
HC="${ESC}[?25l"; SC="${ESC}[?25h"; Up2="${ESC}[2A"; Up8="${ESC}[8A"; ClrD="${ESC}[0J"
Highlight="${ESC}[30;46m"

cH=$'\xe2\x94\x80'; cPlay=$'\xe2\x96\xb6'; cArrow=$'\xc2\xbb'
X=$'\xe2\x96\x88'; BlockDark=$'\xe2\x96\x93'; BlockLight=$'\xe2\x96\x91'
SpinChars=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")

TARGET_DIR="."; ASSISTANT=""; PROJECT_TYPE=""
RAW="https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --assistant) ASSISTANT="$2"; shift 2 ;;
    --project-type|--type) PROJECT_TYPE="$2"; shift 2 ;;
    -*) shift ;;
    *) TARGET_DIR="$1"; shift ;;
  esac
done

OPTS=(
  "Antigravity / Gemini:antigravity:Google DeepMind Agentic Pair Programming"
  "Claude Code:claude:Anthropic Claude Terminal Assistant"
  "Cursor:cursor:AI-Native Code Editor System"
  "Windsurf:windsurf:Codeium Cascade AI Environment"
  "GitHub Copilot:copilot:Microsoft Copilot Workspace Rules"
  "OpenAI Codex CLI:codex:OpenAI Autonomous Codex Engine"
  "Aider:aider:Git-Aware Terminal Pair Programmer"
  "Continue.dev:continue:Open-Source IDE Extension Protocol"
)
NUM=${#OPTS[@]}

TYPE_OPTS=(
  "Existing Codebase (Lean & Fast):existing:Drop-in governance rules & commands for existing projects"
  "Fresh / New Project (Full Blueprint):new:Full gateway + developer handbook & intake guides"
)
TYPE_NUM=${#TYPE_OPTS[@]}

print_header() {
  local line43=""
  for ((i=0; i<43; i++)); do line43+="$cH"; done
  echo ""
  echo -e "   ${BC}${B}O M N I G A T E   A I${R}  ${D}//${R}  ${Y}${B}v1.0.0${R}"
  echo -e "   ${D}Universal Agent Governance System${R}"
  echo -e "   ${BC}${line43}${R}"
  echo ""
}

# ── Interactive Assistant Selector ──
if [ -z "$ASSISTANT" ]; then
  echo -ne "$HC"
  SEL=0
  clear 2>/dev/null || true
  print_header
  echo -e "   ${W}${B}STEP 1: SELECT YOUR AI ASSISTANT ADAPTER${R}"
  echo -e "   ${D}Navigate with Up/Down Arrow keys, press Enter.${R}"
  echo ""

  draw_menu() {
    for ((i=0; i<NUM; i++)); do
      local item="${OPTS[i]}"
      local name="${item%%:*}"
      local namePad
      printf -v namePad "%-22s" "$name"

      if [ $i -eq $SEL ]; then
        echo -e "   ${BC}${cPlay}${R} ${Highlight} ${namePad} ${R}"
      else
        echo -e "     ${D}${namePad}${R}"
      fi
    done
  }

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
    echo -ne "${Up8}${ClrD}"
    draw_menu
  done
  echo -ne "$SC"
  selected_pair="${OPTS[$SEL]}"
  rest="${selected_pair#*:}"
  ASSISTANT="${rest%%:*}"
fi

# ── Interactive Project Type Selector ──
if [ -z "$PROJECT_TYPE" ]; then
  echo -ne "$HC"
  TYPE_SEL=0
  clear 2>/dev/null || true
  print_header
  echo -e "   ${W}${B}STEP 2: SELECT PROJECT TYPE${R}"
  echo -e "   ${D}Choose deployment scope for your codebase.${R}"
  echo ""

  draw_type_menu() {
    for ((i=0; i<TYPE_NUM; i++)); do
      local item="${TYPE_OPTS[i]}"
      local name="${item%%:*}"
      local namePad
      printf -v namePad "%-40s" "$name"

      if [ $i -eq $TYPE_SEL ]; then
        echo -e "   ${BC}${cPlay}${R} ${Highlight} ${namePad} ${R}"
      else
        echo -e "     ${D}${namePad}${R}"
      fi
    done
  }

  draw_type_menu
  while true; do
    read -rsn1 key 2>/dev/null || break
    if [[ $key == $'\x1b' ]]; then
      read -rsn2 key 2>/dev/null || break
      case $key in
        '[A') TYPE_SEL=$(( (TYPE_SEL - 1 + TYPE_NUM) % TYPE_NUM )) ;;
        '[B') TYPE_SEL=$(( (TYPE_SEL + 1) % TYPE_NUM )) ;;
      esac
    elif [[ $key == "" ]]; then
      break
    else
      continue
    fi
    echo -ne "${Up2}${ClrD}"
    draw_type_menu
  done
  echo -ne "$SC"
  selected_type_pair="${TYPE_OPTS[$TYPE_SEL]}"
  rest_type="${selected_type_pair#*:}"
  PROJECT_TYPE="${rest_type%%:*}"
fi

case "${PROJECT_TYPE,,}" in
  new|fresh) PROJECT_TYPE="new" ;;
  *)          PROJECT_TYPE="existing" ;;
esac

# ── Deployment Sequence ──
mkdir -p "$TARGET_DIR"
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"

line43=""
for ((i=0; i<43; i++)); do line43+="$cH"; done

echo ""
echo -e "   ${BC}${line43}${R}"
echo -e "   ${BM}${B}DEPLOYING OMNIGATE AI${R}"
echo -e "   ${BC}${line43}${R}"
echo -e "   ${D}Target  :${R} ${W}${TARGET_DIR}${R}"
echo -e "   ${D}Adapter :${R} ${BC}${B}${ASSISTANT^^}${R}"
echo -e "   ${D}Scope   :${R} ${Y}${B}${PROJECT_TYPE^^}${R}"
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
  ".omnigate/commands/fresh-project-start.md"
  ".omnigate/commands/verified-closeout.md"
  ".omnigate/commands/document-code.md"
  ".omnigate/skills/ui-ux-design/SKILL.md"
  ".omnigate/skills/ui-ux-design/assets/README.md"
  ".omnigate/skills/ui-ux-design/reference/design-tokens.md"
  ".omnigate/skills/ui-ux-design/reference/brand-identity.md"
  ".omnigate/skills/ui-ux-design/reference/component-patterns.md"
)

if [ "$PROJECT_TYPE" == "new" ]; then
  FILES+=(
    "developer-handbook/README.md"
    "developer-handbook/getting-started/HOW_TO_USE.md"
    "developer-handbook/getting-started/WORKING_WITH_AI.md"
    "developer-handbook/guidelines/APPROVED_PLUGINS.md"
    "developer-handbook/guidelines/DO_AND_DO_NOT.md"
    "developer-handbook/guidelines/MODEL-ROUTING.md"
    "developer-handbook/prompts/DAY_HANDOFF_PROMPT.md"
    "developer-handbook/prompts/DAY_START_PROMPT.md"
    "developer-handbook/prompts/GIT_PROMPTS.md"
    "developer-handbook/prompts/PROJECT_INTAKE_PROMPT.md"
    "developer-handbook/reference/PROJECT-CONTEXT-UNDERSTANDING.md"
    "developer-handbook/reference/CREDIT-OPTIMIZATION.md"
    "developer-handbook/reference/CONTEXT-COST-FIX-MIGRATION-NOTES.md"
  )
fi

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

render_progress() {
  local step=$1 total=$2 label=$3
  local pct=$((step * 100 / total)) barWidth=20
  local filled=$((pct * barWidth / 100))
  local edge="" empty=0
  if [ $filled -gt 0 ] && [ $filled -lt $barWidth ]; then
    edge="$BlockDark"
    empty=$((barWidth - filled - 1))
  else
    empty=$((barWidth - filled))
  fi
  [ $empty -lt 0 ] && empty=0

  local barStr=""
  for ((i=0; i<filled; i++)); do barStr+="$X"; done
  barStr+="$edge"
  for ((i=0; i<empty; i++)); do barStr+="$BlockLight"; done

  local spin="${SpinChars[$((step % ${#SpinChars[@]}))]}"
  printf "\r   ${BM}%s${R} ${BC}%s${R} ${Y}%3d%%${R} ${D}%s${R}\033[K" "$spin" "$barStr" "$pct" "$label"
}

fetch_file() {
  local rel="$1" dest="$TARGET_DIR/${2:-$1}"
  mkdir -p "$(dirname "$dest")"
  if [ -f "$SD/$rel" ] 2>/dev/null; then cp "$SD/$rel" "$dest"
  else curl -fsSL -s "$RAW/$rel" -o "$dest"; fi
}

echo -ne "$HC"
for f in "${FILES[@]}"; do
  STEP=$((STEP + 1))
  render_progress $STEP $TOTAL "Compiling $(basename "$f")"
  fetch_file "$f"
  sleep 0.015
done
STEP=$((STEP + 1))
render_progress $STEP $TOTAL "Binding $AD"
fetch_file "$AS" "$AD"

sleep 0.25
printf "\r\033[K"
echo -ne "$SC"

# ── Secret Shielding (.gitignore) ──
GI="$TARGET_DIR/.gitignore"
SH=$'\n# OmniGate AI Secret Protection\n.env\n.env.*\n*.pem\n*.key\nsecrets.*\ncredentials.json\n.mcp.json'
if [ -f "$GI" ]; then
  grep -q "OmniGate AI Secret Protection" "$GI" || echo "$SH" >> "$GI"
else
  echo "$SH" | sed '1d' > "$GI"
fi

# ── Staggered Matrix Cascade Reveal ──
show_ok() {
  sleep 0.06
  local namePad
  printf -v namePad "%-18s" "$1"
  echo -e "   ${BC}[${BG}+${BC}]${R} ${W}${namePad}${R} ${D}${cArrow}${R} ${BC}$2${R}"
}

show_ok "Core Bootstrap"     "OMNIGATE.md (v1.0.0)"
show_ok "Project Blueprint"  ".omnigate/PROJECT-CONTEXT.md"
show_ok "UI/UX Design Skill" ".omnigate/skills/ui-ux-design/"
show_ok "Governance Engine"  "12 Task-Gated Rules Active"
show_ok "Reviewer Agents"    "6 Autonomous Subagents"
show_ok "Command Shortcuts"  "3 Drop-In Commands"

if [ "$PROJECT_TYPE" == "new" ]; then
  show_ok "Dev Handbook"     "developer-handbook/ (13 Guides)"
fi

show_ok "Assistant Adapter"  "$AD"
show_ok "Secret Shielding"   "Protected via .gitignore"

echo ""
echo -e "   ${BG}${B}OMNIGATE ONLINE -- READY FOR PAIR PROGRAMMING${R}"
echo -e "   ${BC}${line43}${R}"
echo ""

if [ "$PROJECT_TYPE" == "existing" ]; then
  echo -e "   ${W}${B}Next Steps for Existing Project:${R}"
  echo -e "     ${BC}1.${R} ${W}Open ${BC}.omnigate/PROJECT-CONTEXT.md${W} and fill in your tech stack${R}"
  echo -e "     ${BC}2.${R} ${W}Prompt: ${Y}'Read OMNIGATE.md before starting'${R}"
else
  echo -e "   ${W}${B}Next Steps for Fresh / New Project:${R}"
  echo -e "     ${BC}1.${R} ${W}Open ${BC}developer-handbook/prompts/PROJECT_INTAKE_PROMPT.md${W}${R}"
  echo -e "     ${BC}2.${R} ${W}Prompt: ${Y}'Read developer-handbook/prompts/PROJECT_INTAKE_PROMPT.md and run fresh project intake'${R}"
fi
echo ""
