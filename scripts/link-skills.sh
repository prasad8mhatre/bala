#!/usr/bin/env bash
# Links every skill in this repo into ~/.gemini/config/skills, ~/.agents/skills, and ~/.claude/skills
# so Antigravity, Gemini CLI, Codex, and Claude Code discover all 22 BALA skills immediately.
# Usage: ./scripts/link-skills.sh [--prefix bala-]
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PREFIX=""
if [[ "${1:-}" == "--prefix" && -n "${2:-}" ]]; then
  PREFIX="$2"
fi

TARGETS=(
  "$HOME/.gemini/config/skills"
  "$HOME/.agents/skills"
  "$HOME/.claude/skills"
)

for target in "${TARGETS[@]}"; do
  mkdir -p "$target"
  for skill_dir in "$REPO"/skills/*/*/; do
    skill_dir="${skill_dir%/}"
    [[ -f "$skill_dir/SKILL.md" ]] || continue
    name="$(basename "$skill_dir")"
    link_name="${PREFIX}${name}"
    # Avoid clobbering a real non-symlink built-in skill directory if one shares a generic name
    if [[ -e "$target/$link_name" && ! -L "$target/$link_name" ]]; then
      echo "skipping non-symlink $target/$link_name"
      continue
    fi
    ln -sfn "$skill_dir" "$target/$link_name"
    echo "$target/$link_name -> $skill_dir"
  done
done
