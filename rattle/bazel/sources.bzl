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

def _is_named_root(file):
    """Upstream lets a crate have a `lib.rs` beside a `lib.rt`, if its rule sets `root`. A `.wdo` file gets no such leave."""
    return file.rpartition("/")[2] in ["lib.rs", "lib.rt", "main.rs", "main.rt"]

def two_files(files):
    """The first two of these files that would be the same module, or None."""
    seen = {}
    for file in files:
        for other in seen.get(_module(file), []):
            if other != file and not (_is_named_root(file) and _is_named_root(other)):
                return (other, file)
        seen[_module(file)] = seen.get(_module(file), []) + [file]
    return None

def check_one_file_each(files):
    """Fails if two of these files would be the same module, and names both."""
    found = two_files(files)
    if found:
        fail("%s and %s are files of the same module, so remove one" % found)
