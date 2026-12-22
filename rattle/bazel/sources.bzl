# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

"""How the name of a source file ends, and which files may be one module's."""

# `.wdo` and `.rt` mean the same. A `.rs` file is in the Rust dialect.
SOURCE_ENDINGS = [".rs", ".rt", ".wdo"]

def _module(file):
    """The path of the module that a file holds. The compiler finds `a/b` in `a/b.rt`, `a/b.wdo`, `a/b.rs` or `a/b/mod.rs`."""
    if file.endswith("/mod.rs"):
        return file.removesuffix("/mod.rs")
    return file.rpartition(".")[0]

def _names_file(source):
    """Whether this is a source file of the rule's own package, by its name. A `Label` or a rule's name isn't."""
    return type(source) == "string" and source.endswith(tuple(SOURCE_ENDINGS)) and ":" not in source and source[0] not in "/@"

def files_to_check(root, sources):
    """Every name that the modules of these files could have, as patterns for a `glob`.

    A sandbox shows the compiler only the files that a rule lists, so it can't see that one of them has a twin.
    `sources` that a `select` chooses can't be read here, so only the ones under src/ are checked then.
    """
    patterns = ["src/**/*" + ending for ending in SOURCE_ENDINGS]
    for source in [root] + (sources if type(sources) == "list" else []):
        name = source.removeprefix(":") if type(source) == "string" else source
        if _names_file(name):
            patterns += [_module(name) + ending for ending in SOURCE_ENDINGS + ["/mod.rs"]]
    return {it: None for it in patterns}.keys()

def two_files(files, root = None):
    """The first two of these files that would be the same module, or None.

    As upstream has it, a crate's root may be a `lib.rs` beside a `lib.rt`, since the rule's `root` says which. That
    holds for no submodule, whatever its name, and for no `.wdo` file.
    """
    roots = ["src/lib", "src/main"]
    if type(root) == "string":
        roots = roots + [_module(root.removeprefix(":"))]
    may_be_both = [stem + ending for stem in roots for ending in [".rs", ".rt"]]

    seen = {}
    for file in files:
        for other in seen.get(_module(file), []):
            if other != file and not (file in may_be_both and other in may_be_both):
                return (other, file)
        seen[_module(file)] = seen.get(_module(file), []) + [file]
    return None

def check_one_file_each(files, root = None):
    """Fails if two of these files would be the same module, and names both."""
    found = two_files(files, root)
    if found:
        fail("%s and %s are files of the same module, so remove one" % found)
