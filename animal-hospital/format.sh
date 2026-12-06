#!/usr/bin/env bash
# Format Luau source with StyLua.
#
# The `.d.luau` declaration files are listed in .styluaignore, so they are
# skipped even when formatting the whole place.
#
# Usage:
#   ./format.sh                  # formats the whole place
#   ./format.sh --check          # checks formatting without writing
#   ./format.sh main.luau ...    # formats the given files
#
# Set STYLUA if the binary is not named `stylua` or not on PATH.

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd -- "$SCRIPT_DIR"

STYLUA_BIN="${STYLUA:-stylua}"
check=0

if [ "${1:-}" = "--check" ]; then
  check=1
  shift
fi

if [ "$#" -eq 0 ]; then
  set -- .
fi

if [ "$check" -eq 1 ]; then
  exec "$STYLUA_BIN" --check --respect-ignores --output-format Summary "$@"
else
  exec "$STYLUA_BIN" --respect-ignores "$@"
fi
