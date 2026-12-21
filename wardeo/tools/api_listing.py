#!/usr/bin/env python3
"""List Rattle's library API and built-in macros, for people and models writing Rattle.

Usage: api_listing.py <rattle-dir> > API.md

Why: the guide and reference describe the language, not the library. A model given
only those docs (Savant, Dec 2026) reported `std::error::Error`, `env!`,
`include_str!` and others as missing when the library or the expander has them.
This listing is generated from the source, so it cannot drift from it.

For every public item in library/*/src/**/*.rt and *.wdo it prints the one-line signature,
marked [contract] when `requires`/`ensures` sit between the signature and the body,
then the macros: library `macro_rules!`, and the compiler's built-in and eager ones.
"""
import pathlib, re, sys

root = pathlib.Path(sys.argv[1])
lib = root / "library"
ITEM = re.compile(r"^\s*(pub(?:\([^)]*\))?\s+(?:unsafe\s+|const\s+|async\s+)*(?:fn|struct|enum|trait|type|const|static|mod|use|union)\b"
                  r"|impl\b|unsafe\s+impl\b)")


def signature(lines, i):
    """Join lines from i until the item's body or end; return (text, has_contract)."""
    buf, contract = [], False
    for j in range(i, min(i + 40, len(lines))):
        s = lines[j].split("//")[0].rstrip()
        if re.match(r"^\s*(requires|ensures|decreases)\b", s):
            contract = True
            continue
        if contract and not s.strip():
            continue
        cut = len(s)
        for ch in "{;":
            k = s.find(ch)
            if k >= 0:
                cut = min(cut, k)
        buf.append(s[:cut])
        if cut < len(s):
            break
    text = re.sub(r"\s+", " ", " ".join(buf)).strip()
    return text, contract


def main():
    out = ["# Rattle library API (generated)", "",
           "Source: the `rattle/` folder of this repository. Public items per file; [contract] marks a `requires`/`ensures`.", ""]
    total = 0
    for crate in sorted(p for p in lib.iterdir() if (p / "src").is_dir()):
        files = sorted(f for f in (crate / "src").rglob("*") if f.suffix in (".rt", ".wdo"))
        if not files:
            continue
        out += [f"## {crate.name}", ""]
        for f in files:
            lines = f.read_text(errors="replace").splitlines()
            items = []
            in_impl = 0
            for i, line in enumerate(lines):
                if ITEM.match(line):
                    sig, c = signature(lines, i)
                    if sig.startswith("impl") or sig.startswith("unsafe impl"):
                        items.append(f"- `{sig}`")
                    elif sig.startswith("pub"):
                        items.append(f"- `{sig}`" + (" [contract]" if c else ""))
                elif re.match(r"^\s*macro_rules!\s*(\w+)", line):
                    items.append(f"- macro `{re.match(r'^\s*macro_rules!\s*(\w+)', line).group(1)}!`")
            if items:
                out += [f"### {f.relative_to(lib)}", *items, ""]
                total += len(items)
    expand = root / "compiler/syntax/expand/src"
    built = set()
    for name in ("built_in.rt", "splice/eager.rt"):
        p = expand / name
        if p.exists():
            built |= set(re.findall(r'"([a-z_]+)"\s*(?:=>|\||$)', p.read_text(errors="replace"), re.M))
    out += ["## Compiler built-in macros", "",
            "Handled by the expander itself (compiler/syntax/expand), in addition to the library's `macro_rules!`:", "",
            ", ".join(f"`{m}!`" for m in sorted(built)), "",
            "Notes from the expander source: `include_str!` reads a UTF-8 file inside the crate's own folder and "
            "cannot take its path from another macro; `env!`/`option_env!` read `crate_env` from BUILD.bazel.", ""]
    out.insert(3, f"{total} entries.")
    print("\n".join(out))


main()
