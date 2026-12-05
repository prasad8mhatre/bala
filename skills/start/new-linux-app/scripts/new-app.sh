#!/usr/bin/env bash
# Creates a new native Linux app (Rust + GTK 4 + Libadwaita + SQLite) from the BALA template.
# Usage: new-app.sh <AppName> [parent-folder] [app-id-prefix]
# Example: new-app.sh QuickNotes ~/Work
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $(basename "$0") <UpperCamelCaseName> [parent-folder] [app-id-prefix]" >&2
  exit 1
fi

APP_NAME="$1"
PARENT="${2:-$(pwd)}"
ID_PREFIX="${3:-app.bala}"

if [[ ! "$APP_NAME" =~ ^[A-Z][A-Za-z0-9]*$ ]]; then
  echo "AppName must be UpperCamelCase letters and digits (e.g. Tasks, QuickNotes, ClipVault)" >&2
  exit 1
fi

# Convert UpperCamelCase -> kebab-case slug and snake_case crate identifier
APP_SLUG="$(python3 -c 'import re, sys; s = sys.argv[1]; print(re.sub(r"(?<!^)(?=[A-Z])", "-", s).lower())' "$APP_NAME")"
APP_CRATE="${APP_SLUG//-/_}"
APP_ID="${ID_PREFIX}.${APP_CRATE}"

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE_DIR="$SKILL_DIR/template"
DEST="$PARENT/$APP_NAME"

if [[ -f "$DEST/Cargo.toml" ]]; then
  echo "$DEST already has a Cargo.toml" >&2
  exit 1
fi

mkdir -p "$DEST"

python3 - "$TEMPLATE_DIR" "$DEST" "$APP_NAME" "$APP_SLUG" "$APP_CRATE" "$APP_ID" <<'PY'
import os, shutil, stat, sys

template_dir, dest_dir, app_name, app_slug, app_crate, app_id = sys.argv[1:7]

def sub(text: str) -> str:
    return (
        text.replace("__APP_NAME__", app_name)
        .replace("__APP_SLUG__", app_slug)
        .replace("__APP_CRATE__", app_crate)
        .replace("__APP_ID__", app_id)
    )

text_exts = {".rs", ".toml", ".sh", ".md", ".desktop", ".svg", ".json", ".gitignore", ".gitattributes"}

for root, _, files in os.walk(template_dir):
    for fname in files:
        src = os.path.join(root, fname)
        rel = os.path.relpath(src, template_dir)
        dst = os.path.join(dest_dir, sub(rel))
        if os.path.exists(dst):
            continue
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        _, ext = os.path.splitext(fname)
        if ext in text_exts or fname.startswith(".git"):
            with open(src, "r", encoding="utf-8") as fh:
                body = fh.read()
            with open(dst, "w", encoding="utf-8") as fh:
                fh.write(sub(body))
        else:
            shutil.copy2(src, dst)
        if dst.endswith(".sh"):
            st = os.stat(dst)
            os.chmod(dst, st.st_mode | stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH)
PY

(
  cd "$DEST"
  if [[ ! -d .git ]]; then
    git init -q -b main
  fi
  git add -A
  git commit -qm "Create $APP_NAME from the BALA Linux app template"
)

echo "created $DEST (slug: $APP_SLUG, app-id: $APP_ID)"
echo "next: cd \"$DEST\" && ./build.sh --dev"
