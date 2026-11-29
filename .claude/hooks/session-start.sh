#!/bin/bash
set -euo pipefail

cd "${CLAUDE_PROJECT_DIR:-.}"

src_dir="agents"
dest_dir="$HOME/.claude/agents"
mkdir -p "$dest_dir"

hashes="$dest_dir/.session-start-engineering-healthcare.sha256"

src_files=("$src_dir"/engineering/*.md "$src_dir"/healthcare/*.md)

if ! sha256sum --check --status "$hashes" 2>/dev/null; then
  rm -f "$hashes"

  cp "$src_dir"/engineering/*.md "$dest_dir"/
  cp "$src_dir"/healthcare/*.md "$dest_dir"/

  sha256sum .claude/hooks/session-start.sh "${src_files[@]}" > "$hashes" 2>/dev/null || rm -f "$hashes"
fi
