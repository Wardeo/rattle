# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

"""A check of which files the rules take for one module's."""

load("//bazel:sources.bzl", "files_to_check", "two_files")

_REFUSED = [
    ("src/a.rt", "src/a.wdo"),
    ("src/a.rs", "src/a.wdo"),
    ("src/a.rs", "src/a.rt"),
    ("src/a.wdo", "src/a/mod.rs"),
    ("src/a.rt", "src/a/mod.rs"),
    ("src/a.rs", "src/a/mod.rs"),
    ("src/lib.rt", "src/lib.wdo"),
    ("src/lib.rs", "src/lib.wdo"),
    ("src/main.rt", "src/main.wdo"),
    ("refused.rt", "refused.wdo"),
    ("checks.rs", "checks.rt"),
    # These are submodules, and not a crate's root.
    ("src/net/lib.rs", "src/net/lib.rt"),
    ("src/net/main.rs", "src/net/main.rt"),
]

_ACCEPTED = [
    ("src/lib.wdo", "src/main.wdo"),
    ("src/lib.wdo", "src/main.rt"),
    # Upstream lets a rule choose between these with `root`.
    ("src/lib.rs", "src/lib.rt"),
    ("src/a.wdo", "src/b.rt"),
    ("src/a.wdo", "src/a/b.rt"),
    ("src/a.wdo", "src/b/a.rt"),
]

# What a rule with this `root` and these `srcs` has to look for, beside what is under src/.
_LOOKED_FOR = [
    ("main.rt", ["checks.rt", "main.rt"], ["checks.wdo", "checks.rs", "checks/mod.rs", "main.wdo"]),
    (":main.rt", [":checks.wdo"], ["checks.rt", "main.wdo"]),
    ("main.rs", ["shapes/mod.rs"], ["shapes.rt", "shapes.wdo", "shapes.rs"]),
    (None, ["cases/none.rs"], ["cases/none.wdo"]),
]

def check_two_files():
    for files in _REFUSED:
        if two_files(list(files)) != files:
            fail("%s and %s should be refused" % files)
    for files in _ACCEPTED:
        if two_files(list(files)):
            fail("%s and %s should be accepted" % files)

    # Only the root may be both, and only without a `.wdo` file.
    if two_files(["app.rs", "app.rt"], "app.rt") or two_files(["app.rs", "app.rt"], ":app.rt"):
        fail("a root may be a .rs file beside a .rt one")
    if not two_files(["app.rt", "app.wdo"], "app.rt") or not two_files(["part.rs", "part.rt"], "app.rt"):
        fail("a root's .wdo twin and a submodule's twin should be refused")

    for root, sources, names in _LOOKED_FOR:
        patterns = files_to_check(root, sources)
        for name in names:
            if name not in patterns:
                fail("%s should be looked for" % name)
    for other in [Label("//bazel/harness:plain.rt"), "//bazel/harness:plain.rt", "@rattle//bazel:x.rt", "source"]:
        if len(files_to_check(other, [other])) != len(files_to_check(None, None)):
            fail("%s isn't a file of this package" % other)
