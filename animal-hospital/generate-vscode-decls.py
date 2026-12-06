#!/usr/bin/env python3
"""Keep the VS Code luau-lsp declaration in sync with spacescape.d.luau.

`spacescape.d.luau` stays the canonical declaration used by Neovim and the game
engine. luau-lsp needs a definitions file with a plain `require("spacescape")`
overload, so this script generates `spacescape-vscode.d.luau` with:

- the non-Luau `declare class PlaceError` block replaced by an `export type`
- `read` property modifiers removed (they need Luau's new solver)
- a `declare function require(path: "spacescape"): Spacescape` overload, plus a
  fallback `require(path: string): any` so a place's own modules (`require("./actions")`)
  are not rejected as not being `"spacescape"`

Usage:
    python3 generate-vscode-decls.py
    python3 generate-vscode-decls.py --check
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "spacescape.d.luau"
TARGET = HERE / "spacescape-vscode.d.luau"

PLACE_ERROR_PATTERN = re.compile(
    r"declare class PlaceError\n"
    r"\tmessage: string\n"
    r"\tfunction new\(self: PlaceError, message: string\): PlaceError\n"
    r"end\n"
)
PLACE_ERROR_REPLACEMENT = (
    "export type PlaceError = {\n"
    "\tmessage: string,\n"
    "\tnew: (self: PlaceError, message: string) -> PlaceError,\n"
    "}\n"
)

REQUIRE_ANCHOR = "local spacescape: Spacescape\nreturn spacescape\n"
REQUIRE_DECLARATION = (
    'declare function require(path: "spacescape"): Spacescape\n'
    'declare function require(path: string): any\n\n'
)

HEADER = """-- VS Code / luau-lsp definition file generated from `spacescape.d.luau`.
-- Kept separate so the Neovim setup can continue using `spacescape.d.luau` as-is.
-- It adds a `require("spacescape")` overload (with a fallback for place modules) and
-- avoids syntax/modifiers that the default luau-lsp type solver does not accept in
-- definitions files.
-- Regenerate with: python3 generate-vscode-decls.py

"""


def build() -> str:
    source = SOURCE.read_text(encoding="utf-8")

    source, replacements = PLACE_ERROR_PATTERN.subn(PLACE_ERROR_REPLACEMENT, source, count=1)
    if replacements != 1:
        raise SystemExit(
            f"Could not find the PlaceError block in {SOURCE.name}. "
            "Update PLACE_ERROR_PATTERN in this script."
        )

    # `read`/`write` property modifiers are only understood by Luau's new solver.
    source = re.sub(r"\bread\s+", "", source)

    if REQUIRE_ANCHOR not in source:
        raise SystemExit(
            f"Could not find the module return in {SOURCE.name}. "
            "Update REQUIRE_ANCHOR in this script."
        )
    source = source.replace(REQUIRE_ANCHOR, REQUIRE_DECLARATION + REQUIRE_ANCHOR, 1)

    return HEADER + source


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check",
        action="store_true",
        help="exit non-zero if spacescape-vscode.d.luau is out of date",
    )
    args = parser.parse_args()

    generated = build()

    if args.check:
        current = TARGET.read_text(encoding="utf-8") if TARGET.exists() else ""
        if current != generated:
            print(
                f"{TARGET.name} is out of date; run python3 {Path(__file__).name}",
                file=sys.stderr,
            )
            return 1
        print(f"{TARGET.name} is up to date.")
        return 0

    TARGET.write_text(generated, encoding="utf-8")
    print(f"Wrote {TARGET}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
