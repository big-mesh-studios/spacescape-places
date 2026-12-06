#!/usr/bin/env bash
# Run luau-lsp analyze against this place with the spacescape declarations loaded.
#
# The `.d.luau` beside main.luau is for Neovim and the game engine. luau-lsp's
# command line expects declarations via `--definitions`, so use the generated
# spacescape-vscode.d.luau instead of analyzing the `.d.luau` directly.
#
# Usage:
#   ./analyze.sh                 # checks main.luau
#   ./analyze.sh main.luau ...   # checks the given files
#
# Set LUAU_LSP if the binary is not named `luau-lsp` or not on PATH.

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd -- "$SCRIPT_DIR"

python3 generate-vscode-decls.py >/dev/null

if [ "$#" -eq 0 ]; then
  set -- main.luau
fi

exec "${LUAU_LSP:-luau-lsp}" analyze \
  --platform standard \
  "--definitions=@spacescape=spacescape-vscode.d.luau" \
  "$@"
