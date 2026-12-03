#!/bin/bash
# install.sh: copy every tool in bin/ into a bin directory.
#
# Usage: ./install.sh [DIR]     (default: ~/.local/bin)

set -euo pipefail

dest=${1:-$HOME/.local/bin}
src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/bin"

for tool in jq base64 rex; do
  command -v "$tool" >/dev/null 2>&1 || echo "warning: $tool is not on your PATH." >&2
done

mkdir -p "$dest"
for f in "$src"/*; do
  [ -f "$f" ] || continue
  install -m 0755 "$f" "$dest/$(basename "$f")"
  echo "installed $dest/$(basename "$f")"
done

case ":$PATH:" in
  *":$dest:"*) ;;
  *) echo "note: $dest is not on your PATH. Add it, or pass another directory." >&2 ;;
esac

echo "Next: follow each tool's setup steps in docs/."
