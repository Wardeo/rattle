# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

"""Repositories that must always be refused, for refusals.sh. None uses the network."""

load("//bazel:outside_crates.bzl", "approval_problem", "fetch_crate", "refusal_build_file", "refuse_build_files")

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

def _own_build_file_impl(rctx):
    # As if a crate had been unpacked here.
    rctx.file("unpacked/src/lib.rs", "", executable = False)
    rctx.file("unpacked/src/deep/er/BUILD.bazel", "", executable = False)
    refuse_build_files(rctx, _package("0" * 64), "unpacked")

    # Reached only if that build file was missed.
    rctx.file("BUILD.bazel", "filegroup(name = %r)\n" % _NAME, executable = False)

own_build_file = repository_rule(implementation = _own_build_file_impl)

def _unapproved_impl(rctx):
    package = _package("0" * 64)
    problem = approval_problem(package, None)
    if problem:
        text = refusal_build_file(package, problem, ["//visibility:public"])
    else:
        text = "filegroup(name = %r)\n" % _NAME
    rctx.file("BUILD.bazel", text, executable = False)

unapproved = repository_rule(implementation = _unapproved_impl)
