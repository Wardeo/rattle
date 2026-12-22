# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

"""Tests of the checks that decide whether an outside crate may be used. They need no approval and no network."""

load("@bazel_skylib//lib:unittest.bzl", "asserts", "unittest")
load("//bazel:outside_crates.bzl", "approval_problem", "is_sha256", "lock_problem", "manifest_problem", "parse_lock")

_SHA256 = "0123456789abcdef" * 4

_LOCK = """
version = 4

[[package]]
name = "one"
version = "1.2.3"
source = "registry+https://github.com/rust-lang/crates.io-index"
checksum = "%s"
dependencies = [
 "two",
]

[[package]]
name = "two"
version = "0.1.0"
source = "registry+https://github.com/rust-lang/crates.io-index"
checksum = "%s"
""" % (_SHA256, _SHA256)

def _lock_test_impl(ctx):
    env = unittest.begin(ctx)
    versions = {"one": "1.2.3", "two": "0.1.0"}
    packages = parse_lock(_LOCK)
    asserts.equals(env, ["one", "two"], [it.name for it in packages])
    asserts.equals(env, ["1.2.3", "0.1.0"], [it.version for it in packages])
    asserts.equals(env, [["two"], []], [it.deps for it in packages])
    asserts.equals(env, None, lock_problem(packages, versions))

    # Each edit is refused.
    for old, new in [
        ('checksum = "%s"' % _SHA256, ""),
        (_SHA256, ""),
        (_SHA256, _SHA256[1:]),
        (_SHA256, _SHA256.upper()),
        ('"1.2.3"', '"1.2.4"'),
        ("registry+https://github.com/rust-lang/crates.io-index", "git+https://example.com/one"),
        (' "two",', ' "three",'),
        ('name = "two"', 'name = "one"'),
        ('name = "two"', 'name = "three"'),
    ]:
        edited = _LOCK.replace(old, new)
        asserts.true(env, edited != _LOCK)
        asserts.true(env, lock_problem(parse_lock(edited), versions) != None, "accepted %r for %r" % (new, old))

    # These aren't exact versions, so they are refused even if they are the ones that are listed.
    for version in ["^1.2", "*", ""]:
        edited = parse_lock(_LOCK.replace("1.2.3", version))
        asserts.true(env, lock_problem(edited, versions | {"one": version}) != None, "accepted %r" % version)

    asserts.true(env, lock_problem([], versions) != None)
    asserts.true(env, lock_problem(packages, versions | {"three": "1.0.0"}) != None)
    asserts.true(env, lock_problem(packages, {"one": "1.2.3"}) != None)

    asserts.true(env, is_sha256(_SHA256))
    asserts.false(env, is_sha256(None))
    asserts.false(env, is_sha256("g" * 64))
    return unittest.end(env)

_lock_test = unittest.make(_lock_test_impl)

def _approval_test_impl(ctx):
    env = unittest.begin(ctx)
    package = struct(name = "one", version = "1.2.3", sha256 = _SHA256)

    # An invented crate, so that the test approves nothing real.
    good = {
        "accepted_advisories": ["EXAMPLE-1"],
        "advisories": ["EXAMPLE-1"],
        "approved_at": "2000-01-01",
        "approver": "nobody, this is a test",
        "licence": "MIT",
        "reason": "a test",
        "sha256": _SHA256,
        "status": "APPROVED",
        "version": "1.2.3",
    }
    asserts.equals(env, None, approval_problem(package, good))

    refused = [None, {}, [], "APPROVED", True]
    refused += [{key: value for key, value in good.items() if key != left_out} for left_out in good]
    refused += [good | edit for edit in [
        {"status": "NOT APPROVED"},
        {"status": "approved"},
        {"status": None},
        {"status": True},
        {"approver": None},
        {"approver": " "},
        {"reason": None},
        {"approved_at": None},
        {"approved_at": "today"},
        {"version": "1.2.4"},
        {"sha256": "f" * 64},
        {"accepted_advisories": []},
        {"accepted_advisories": None},
        {"advisories": None},
        {"advisories": ["EXAMPLE-1", "EXAMPLE-2"]},
        {"extra": 1},
    ]]
    for record in refused:
        problem = approval_problem(package, record)
        asserts.true(env, problem != None and problem.startswith("is NOT APPROVED"), "accepted %r" % record)
    return unittest.end(env)

_approval_test = unittest.make(_approval_test_impl)

def _manifest_test_impl(ctx):
    env = unittest.begin(ctx)
    plain = '[package]\nname = "one"\nbuild = false\n'
    listed = '[package]\nname = "one"\nbuild = "build.rs"\n'
    asserts.equals(env, None, manifest_problem(plain, False, None))
    asserts.equals(env, None, manifest_problem(plain, True, "why it can be left out"))
    asserts.equals(env, None, manifest_problem(listed, True, "why it can be left out"))
    asserts.equals(env, None, manifest_problem('[dependencies.two]\npackage = "three"\n', False, None))
    asserts.true(env, manifest_problem(plain, True, None) != None)
    asserts.true(env, manifest_problem(listed, True, None) != None)
    asserts.true(env, manifest_problem(listed, False, None) != None)
    asserts.true(env, manifest_problem(plain, False, "why it can be left out") != None)

    # Each is refused, whether or not the crate is listed with a build.rs that is left out.
    for manifest in [
        plain + "[lib]\nproc-macro = true\n",
        plain + "[lib]\nproc_macro=true\n",
        plain + '[lib]\n"proc-macro" = true\n',
        plain + '[lib]\n"proc\\u002dmacro" = true\n',
        plain + '[lib]\ncrate-type = ["proc-macro"]\n',
        plain + '[lib]\ncrate-type = [\n    "proc-macro",\n]\n',
        "lib.proc-macro = true\n",
        "lib = { proc-macro = true }\n",
        'lib = { path = "other.rs" }\n',
        '[package]\nbuild = "make.rs"\n',
        '[package]\n"build" = "make.rs"\n',
        "[package]\n'build' = 'make.rs'\n",
        '[package]\n"b\\u0075ild" = "make.rs"\n',
        '[package]\nbuild = ["build.rs", "make.rs"]\n',
        "[package]\nbuild = true\n",
        'package.build = "make.rs"\n',
        'package . "build" = "make.rs"\n',
        'package = { name = "one", build = "make.rs" }\n',
    ]:
        for has_build_file, skipped_script in [(False, None), (True, "why it can be left out")]:
            problem = manifest_problem(manifest, has_build_file, skipped_script)
            asserts.true(env, problem != None, "accepted %r" % manifest)
    return unittest.end(env)

_manifest_test = unittest.make(_manifest_test_impl)

def outside_checks(name):
    unittest.suite(name, _lock_test, _approval_test, _manifest_test)
