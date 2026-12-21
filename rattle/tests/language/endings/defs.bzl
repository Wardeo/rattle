# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

"""A check of which files the rules take for one module's."""

load("//bazel:sources.bzl", "two_files")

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

def check_two_files():
    for files in _REFUSED:
        if two_files(list(files)) != files:
            fail("%s and %s should be refused" % files)
    for files in _ACCEPTED:
        if two_files(list(files)):
            fail("%s and %s should be accepted" % files)
