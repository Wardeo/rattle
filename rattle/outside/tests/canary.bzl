# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

"""Repositories that must always be refused, for refusals.sh. Neither uses the network."""

load("//bazel:outside_crates.bzl", "approval_problem", "fetch_crate", "refusal_build_file")

_NAME = "canary"

def _package(sha256):
    return struct(name = _NAME, version = "0.0.0", source = "", sha256 = sha256, deps = [])

def _wrong_checksum_impl(rctx):
    # Bazel compares the checksum before it unpacks, so this needn't be an archive.
    rctx.file("canary.crate", "not the file that was pinned\n", executable = False)
    fetch_crate(rctx, "file://%s" % rctx.path("canary.crate"), _package("0" * 64), "unpacked")

    # Reached only if the wrong file was taken. Then this builds, and refusals.sh fails.
    rctx.file("BUILD.bazel", "filegroup(name = %r)\n" % _NAME, executable = False)

wrong_checksum = repository_rule(implementation = _wrong_checksum_impl)

def _unapproved_impl(rctx):
    package = _package("0" * 64)
    problem = approval_problem(package, None)
    if problem:
        text = refusal_build_file(package, problem, ["//visibility:public"])
    else:
        text = "filegroup(name = %r)\n" % _NAME
    rctx.file("BUILD.bazel", text, executable = False)

unapproved = repository_rule(implementation = _unapproved_impl)
