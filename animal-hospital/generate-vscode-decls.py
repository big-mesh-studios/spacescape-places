#!/usr/bin/env python3
"""Keep the luau-lsp declarations in sync with `spacescape.d.luau`.

`spacescape.d.luau` stays the canonical declaration used by Neovim and the game
engine. luau-lsp cannot consume its declaration syntax directly, so this script
generates two files:

- `spacescape-vscode.d.luau` — the definitions file, with the non-Luau
  `declare class PlaceError` block replaced by an `export type` and the `read`
  property modifiers removed (they need Luau's new solver).
- `spacescape.luau` — an analysis-only module shim returning a value typed as
  `Spacescape`. It makes `require("spacescape")` resolve like any other module,
  so `require("./actions")` keeps its real types. A `declare function require`
  overload cannot do this: it takes over require resolution, and every place
  module ends up as `any`.

The shim is never part of a place: `manifest.json` does not name it, and the
place resolver maps `require("spacescape")` to the guest library before file
lookup. Do not add it to `scripts`.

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
VSCODE_TARGET = HERE / "spacescape-vscode.d.luau"
MODULE_TARGET = HERE / "spacescape.luau"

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

MODULE_ANCHOR = "local spacescape: Spacescape\nreturn spacescape\n"
# `= nil` keeps luau-lsp from reporting an uninitialized local in the shim. It is
# never executed; the type annotation is the whole point.
MODULE_RETURN = "local spacescape: Spacescape = nil\nreturn spacescape\n"

VSCODE_HEADER = """-- VS Code / luau-lsp definition file generated from `spacescape.d.luau`.
-- Kept separate so the Neovim setup can continue using `spacescape.d.luau` as-is.
-- It avoids syntax/modifiers that the default luau-lsp type solver does not accept
-- in definitions files.
-- Regenerate with: python3 generate-vscode-decls.py

"""

MODULE_HEADER = """-- Analysis-only module shim generated from `spacescape.d.luau`.
-- Not part of the place: `manifest.json` does not name it, and the place resolver
-- maps `require("spacescape")` to the guest library before it looks at files.
-- It exists so luau-lsp can type `require("spacescape")` without a `require`
-- declaration, which would make every place-local module `any`.
-- Regenerate with: python3 generate-vscode-decls.py

"""


def transformed_source() -> str:
    source = SOURCE.read_text(encoding="utf-8")

    source, replacements = PLACE_ERROR_PATTERN.subn(PLACE_ERROR_REPLACEMENT, source, count=1)
    if replacements != 1:
        raise SystemExit(
            f"Could not find the PlaceError block in {SOURCE.name}. "
            "Update PLACE_ERROR_PATTERN in this script."
        )

    # `read`/`write` property modifiers are only understood by Luau's new solver.
    source = re.sub(r"\bread\s+", "", source)

    if MODULE_ANCHOR not in source:
        raise SystemExit(
            f"Could not find the module return in {SOURCE.name}. "
            "Update MODULE_ANCHOR in this script."
        )

    return source


def build() -> dict[Path, str]:
    source = transformed_source()
    return {
        VSCODE_TARGET: VSCODE_HEADER + source,
        MODULE_TARGET: MODULE_HEADER + source.replace(MODULE_ANCHOR, MODULE_RETURN, 1),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check",
        action="store_true",
        help="exit non-zero if a generated file is out of date",
    )
    args = parser.parse_args()

    generated = build()

    if args.check:
        stale = []
        for path, text in generated.items():
            current = path.read_text(encoding="utf-8") if path.exists() else ""
            if current != text:
                stale.append(path.name)
        if stale:
            print(
                f"{', '.join(stale)} out of date; run python3 {Path(__file__).name}",
                file=sys.stderr,
            )
            return 1
        print("Generated declarations are up to date.")
        return 0

    for path, text in generated.items():
        path.write_text(text, encoding="utf-8")
        print(f"Wrote {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
