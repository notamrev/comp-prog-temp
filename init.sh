#!/usr/bin/env bash
# Run this once after cloning this repo to append a `study-cp` shell function
# to your rc file(s) (~/.zshrc and/or ~/.bashrc), only if not already present
# — never touches anything else already in those files.
#
# The repo path is auto-detected from where this script lives, so it works
# regardless of where you clone it.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"

FUNC_BLOCK=$(cat <<EOF

study-cp() {
  (cd "$REPO_DIR" && nohup python3 tracker-server.py >/tmp/tracker-server.log 2>&1 &)
  sleep 0.5
  cd "$REPO_DIR" && claude
}
EOF
)

APPENDED=false
for RC in "$HOME/.zshrc" "$HOME/.bashrc"; do
  [ -f "$RC" ] || continue
  echo "==> Checking $RC for study-cp"
  if grep -q '^study-cp()' "$RC" 2>/dev/null; then
    echo "  already present, leaving $RC untouched"
  else
    echo "$FUNC_BLOCK" >> "$RC"
    echo "  appended study-cp to $RC"
    APPENDED=true
  fi
done

if [ "$APPENDED" = false ]; then
  echo "Note: no new rc file was updated (either none found, or study-cp already present)."
fi

echo "Done. Run: source ~/.zshrc   (or: source ~/.bashrc)"
