#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────
# OmniGate AI — One-Line Installer (Bash)
#
# Usage:
#   npx omnigate-ai --assistant antigravity
#   OR
#   curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/universal-ai-gateway-kit/main/install.sh | bash -s -- . --assistant antigravity
# ──────────────────────────────────────────────────────────────
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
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

if [ -z "$ASSISTANT" ]; then
  echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${BLUE}  OmniGate AI — Select your AI Assistant${NC}"
  echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo "  1) Antigravity / Gemini"
  echo "  2) Claude Code"
  echo "  3) Cursor"
  echo "  4) Windsurf"
  echo "  5) GitHub Copilot"
  echo "  6) OpenAI Codex CLI"
  echo "  7) Aider"
  echo "  8) Continue.dev"
  echo ""
  read -p "Select assistant (1-8): " choice
  case "$choice" in
    1) ASSISTANT="antigravity" ;;
    2) ASSISTANT="claude" ;;
    3) ASSISTANT="cursor" ;;
    4) ASSISTANT="windsurf" ;;
    5) ASSISTANT="copilot" ;;
    6) ASSISTANT="codex" ;;
    7) ASSISTANT="aider" ;;
    8) ASSISTANT="continue" ;;
    *) echo -e "${YELLOW}Invalid choice, defaulting to antigravity.${NC}"; ASSISTANT="antigravity" ;;
  esac
fi

mkdir -p "$TARGET_DIR"

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}  OmniGate AI — Installing to: ${TARGET_DIR}${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"

fetch_file() {
  local rel="$1"
  local dest="$TARGET_DIR/$rel"
  mkdir -p "$(dirname "$dest")"
  
  if [ -f "$SCRIPT_DIR/$rel" ] 2>/dev/null; then
    cp "$SCRIPT_DIR/$rel" "$dest"
  else
    curl -fsSL "$RAW_BASE/$rel" -o "$dest"
  fi
  echo -e "  ${GREEN}COPY${NC}  $rel"
}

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

for file in "${FILES[@]}"; do
  fetch_file "$file"
done

# Copy adapter
case "$ASSISTANT" in
  claude) fetch_file "adapters/claude/CLAUDE.md" && mv "$TARGET_DIR/adapters/claude/CLAUDE.md" "$TARGET_DIR/CLAUDE.md" && rmdir "$TARGET_DIR/adapters/claude" "$TARGET_DIR/adapters" 2>/dev/null || true ;;
  cursor) fetch_file "adapters/cursor/.cursorrules" && mv "$TARGET_DIR/adapters/cursor/.cursorrules" "$TARGET_DIR/.cursorrules" && rmdir "$TARGET_DIR/adapters/cursor" "$TARGET_DIR/adapters" 2>/dev/null || true ;;
  windsurf) fetch_file "adapters/windsurf/.windsurfrules" && mv "$TARGET_DIR/adapters/windsurf/.windsurfrules" "$TARGET_DIR/.windsurfrules" && rmdir "$TARGET_DIR/adapters/windsurf" "$TARGET_DIR/adapters" 2>/dev/null || true ;;
  copilot) fetch_file "adapters/copilot/.github/copilot-instructions.md" && mkdir -p "$TARGET_DIR/.github" && mv "$TARGET_DIR/adapters/copilot/.github/copilot-instructions.md" "$TARGET_DIR/.github/copilot-instructions.md" && rm -rf "$TARGET_DIR/adapters" 2>/dev/null || true ;;
  codex) fetch_file "adapters/codex/CODEX.md" && mv "$TARGET_DIR/adapters/codex/CODEX.md" "$TARGET_DIR/CODEX.md" && rmdir "$TARGET_DIR/adapters/codex" "$TARGET_DIR/adapters" 2>/dev/null || true ;;
  aider) fetch_file "adapters/aider/.aider.conf.yml" && mv "$TARGET_DIR/adapters/aider/.aider.conf.yml" "$TARGET_DIR/.aider.conf.yml" && rmdir "$TARGET_DIR/adapters/aider" "$TARGET_DIR/adapters" 2>/dev/null || true ;;
  continue) fetch_file "adapters/continue/.continuerules" && mv "$TARGET_DIR/adapters/continue/.continuerules" "$TARGET_DIR/.continuerules" && rmdir "$TARGET_DIR/adapters/continue" "$TARGET_DIR/adapters" 2>/dev/null || true ;;
  *) fetch_file "adapters/antigravity/AGENTS.md" && mv "$TARGET_DIR/adapters/antigravity/AGENTS.md" "$TARGET_DIR/AGENTS.md" && rmdir "$TARGET_DIR/adapters/antigravity" "$TARGET_DIR/adapters" 2>/dev/null || true ;;
esac

# 3. Secret Shielding (.gitignore)
GITIGNORE_FILE="$TARGET_DIR/.gitignore"
if [ -f "$GITIGNORE_FILE" ]; then
  if ! grep -q "OmniGate AI Secret Protection" "$GITIGNORE_FILE"; then
    printf "\n# OmniGate AI Secret Protection\n.env\n.env.*\n*.pem\n*.key\nsecrets.*\ncredentials.json\n.mcp.json\n" >> "$GITIGNORE_FILE"
    echo -e "  ${GREEN}SHIELD${NC} Appended secret protection rules to .gitignore"
  fi
else
  printf "# OmniGate AI Secret Protection\n.env\n.env.*\n*.pem\n*.key\nsecrets.*\ncredentials.json\n.mcp.json\n" > "$GITIGNORE_FILE"
  echo -e "  ${GREEN}SHIELD${NC} Created .gitignore with secret protection rules"
fi

echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  OmniGate AI installed successfully!${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
