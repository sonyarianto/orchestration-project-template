#!/usr/bin/env bash
set -euo pipefail

PRESET="generic"
TARGET_DIR=""

TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AVAILABLE_PRESETS="$(ls "$TEMPLATE_DIR/.opencode/presets" | sed 's/\.md$//' | paste -sd '|' -)"

while [ $# -gt 0 ]; do
  case "$1" in
    --preset)
      PRESET="${2:-}"
      shift 2
      ;;
    -h|--help)
      echo "Usage: $0 <target-directory> [--preset $AVAILABLE_PRESETS]"
      exit 0
      ;;
    *)
      if [ -z "$TARGET_DIR" ]; then
        TARGET_DIR="$1"
        shift
      else
        echo "Unknown argument: $1"
        exit 1
      fi
      ;;
  esac
done

if [ -z "$TARGET_DIR" ]; then
  echo "Usage: $0 <target-directory> [--preset $AVAILABLE_PRESETS]"
  exit 1
fi

PRESET_FILE="$TEMPLATE_DIR/.opencode/presets/${PRESET}.md"

if [ ! -f "$PRESET_FILE" ]; then
  echo "Error: unknown preset '$PRESET'. Available: $AVAILABLE_PRESETS"
  exit 1
fi

if [ -e "$TARGET_DIR" ] && [ -n "$(ls -A "$TARGET_DIR" 2>/dev/null || true)" ]; then
  echo "Error: target directory '$TARGET_DIR' already exists and is not empty."
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp -R "$TEMPLATE_DIR/.opencode" "$TARGET_DIR/"
cp -R "$TEMPLATE_DIR/.github" "$TARGET_DIR/"
cp "$TEMPLATE_DIR/AGENTS.md" "$TARGET_DIR/"
cp "$TEMPLATE_DIR/CLAUDE.md" "$TARGET_DIR/"
cp "$TEMPLATE_DIR/GEMINI.md" "$TARGET_DIR/"
cp "$TEMPLATE_DIR/PROJECT_PROFILE.md" "$TARGET_DIR/"
cp "$TEMPLATE_DIR/.gitignore" "$TARGET_DIR/"
cp "$TEMPLATE_DIR/README.md" "$TARGET_DIR/"

PROJECT_BASENAME="$(basename "$TARGET_DIR")"
{
  echo "# Project Profile: $PROJECT_BASENAME"
  echo ""
  echo "## Identity"
  echo "- **PROJECT_NAME:** \`$PROJECT_BASENAME\`"
  echo "- **PROJECT_TYPE:** \`<cli | tui | web-app | api-service | library | mobile>\`"
  echo "- **DESCRIPTION:** \`<short description>\`"
  echo ""
  echo "## Stack & Idioms (from preset: $PRESET)"
  cat "$PRESET_FILE"
  echo ""
  echo "## Orchestration Mode"
  echo "- **EXECUTION_MODE:** \`opencode-subagents\` <!-- opencode-subagents | multiplexer-worker -->"
  echo "- **MULTIPLEXER:** \`herdr\` <!-- herdr | rex | dactyl -->"
  echo "- **WORKER_AGENT:** \`freebuff\` <!-- freebuff | opencode -->"
  echo "- **WORKTREE_POLICY:** \`parallel-only\` <!-- parallel-only | always | never -->"
  echo ""
  echo "## Boundaries & Rules"
  echo "- **HAS_UI_SURFACE:** \`false\`"
  echo "- **DENY_READ:** \`[.env*, secrets/, *.pem, *.key]\`"
  echo "- **REQUIRE_GIT_COMMIT_ON_PASS:** \`false\`"
} > "$TARGET_DIR/PROJECT_PROFILE.md"

cd "$TARGET_DIR"
git init -q
git add .
git commit -q -m "Initialize $PROJECT_BASENAME from orchestration-project-template ($PRESET)"

echo "Project '$PROJECT_BASENAME' initialized with preset '$PRESET' at: $TARGET_DIR"
