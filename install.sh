#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="deals-hunter-radar"
REPO="${DEALS_RADAR_REPO:-cura-h/deals-hunter-radar}"
BRANCH="${DEALS_RADAR_BRANCH:-main}"
TARGET="${1:-auto}"
SKILL_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}/SKILL.md"

install_to() {
  local label="$1"
  local dir="$2"
  mkdir -p "$dir"
  if [ -f "./SKILL.md" ]; then
    cp "./SKILL.md" "$dir/SKILL.md"
  else
    curl -fsSL "$SKILL_URL" -o "$dir/SKILL.md"
  fi
  echo "[OK] Installed ${SKILL_NAME} for ${label} -> ${dir}/SKILL.md"
}

targets=()
case "$TARGET" in
  all)
    targets=(antigravity claude cursor agents)
    ;;
  auto)
    [ -d "$HOME/.gemini/config" ] && targets+=(antigravity)
    [ -d "$HOME/.claude" ] && targets+=(claude)
    [ -d "$HOME/.cursor" ] && targets+=(cursor)
    [ -d "$HOME/.agents" ] && targets+=(agents)
    if [ ${#targets[@]} -eq 0 ]; then
      targets=(antigravity)
    fi
    ;;
  antigravity|claude|cursor|agents)
    targets=("$TARGET")
    ;;
  *)
    echo "Usage: $0 [auto|antigravity|claude|cursor|agents|all]"
    exit 1
    ;;
esac

for t in "${targets[@]}"; do
  case "$t" in
    antigravity) install_to "Antigravity" "$HOME/.gemini/config/skills/${SKILL_NAME}" ;;
    claude)      install_to "Claude Code" "$HOME/.claude/skills/${SKILL_NAME}" ;;
    cursor)      install_to "Cursor"      "$HOME/.cursor/skills/${SKILL_NAME}" ;;
    agents)      install_to "Agents"      "$HOME/.agents/skills/${SKILL_NAME}" ;;
  esac
done

echo ""
echo "Done! Start a new chat and ask about Steam sales, Epic freebies, or AI API deals."
