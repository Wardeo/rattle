# Copyright 2026 Wardeo
# SPDX-License-Identifier: Apache-2.0

"""Pinned Rust crates from crates.io, as the repository `@outside`, for wrappers that Rattle code calls.

The crates, versions and SHA-256s are in outside/Cargo.lock. Each also has a record in outside/approvals.json,
which starts as NOT APPROVED. Until a reviewer approves that version and checksum, the crate isn't downloaded,
and everything that needs it refuses to build.

To approve a crate, a reviewer that the owner of this repository has named, a person or an agent, reads its source,
looks up its advisories and tests it. Then they edit its record: `status` to `APPROVED`, who they are in `approver`,
the date as YYYY-MM-DD in `approved_at`, and what they found in `reason`. Each of `advisories` that they judge not to
matter here goes in `accepted_advisories` too. No script may do this. The names aren't authenticated, so whoever
merges the change has to check who made it.

No build script or procedural macro runs, and a crate that has build files of its own is refused. A crate that has
a build script is listed below, with the flags that stand in for it. Only `_USERS` can depend on a crate here
directly.

`_CRATES` has the version that each crate's flags were read from. For another version, read its Cargo.toml and
build.rs again, and then change the flags and that version together. Until then every crate is refused.

Follows antt_src.bzl.
"""

load(":rust.bzl", "RUSTC_FLAGS")

_REGISTRY = "registry+https://github.com/rust-lang/crates.io-index"

# The packages that may name an outside crate, and which one. The rest see each other alone.
_USERS = {
    "ed25519-dalek": [Label("//library/sigcheck/wrapper:__pkg__")],
}

def _crate(version, edition, features = [], skipped_script = None, cfgs = []):
    return struct(version = version, edition = edition, features = features, skipped_script = skipped_script, cfgs = cfgs)

# What Cargo would resolve for ed25519-dalek with no default features, on x86-64 Linux with the `fiat` backend.
_CRATES = {
    "block-buffer": _crate("0.10.4", "2018"),
    "cfg-if": _crate("1.0.4", "2018"),
    "cpufeatures": _crate("0.2.17", "2018"),
    "crypto-common": _crate("0.1.7", "2018"),
    "curve25519-dalek": _crate(
        "4.1.3",
        "2021",
        ["digest"],
        skipped_script = "It only picks the word size and the backend, and on a nightly compiler sets `nightly`, which we leave out.",
        # RUSTSEC-2026-0620 is about the AVX-512 code, which is compiled only for `simd` with `nightly`.
        cfgs = ['curve25519_dalek_backend="fiat"', 'curve25519_dalek_bits="64"'],
    ),
    "digest": _crate("0.10.7", "2018", ["block-buffer", "core-api", "default"]),
    "ed25519": _crate("2.2.3", "2021"),
    "ed25519-dalek": _crate("2.2.0", "2021"),
    "fiat-crypto": _crate("0.2.9", "2018"),
    "generic-array": _crate(
        "0.14.7",
        "2015",
        ["more_lengths"],
        skipped_script = "It only sets this flag, for Rust 1.41 and later.",
        cfgs = ["relaxed_coherence"],
    ),
    "sha2": _crate("0.10.9", "2018"),
    "signature": _crate("2.2.0", "2021"),
    "subtle": _crate("2.6.1", "2018"),
    "typenum": _crate("1.20.0", "2018"),
}

_RECORD_FIELDS = sorted([
    "accepted_advisories",
    "advisories",
    "approved_at",
    "approver",
    "licence",
    "reason",
    "sha256",
    "status",
    "version",
])

def is_sha256(text):
    """Whether this is 64 lower-case hex digits. Bazel takes an empty checksum to mean that any file will do."""
    return type(text) == "string" and len(text) == 64 and all([it in "0123456789abcdef" for it in text.elems()])

def parse_lock(text):
    """Returns each package of a Cargo.lock, in order."""
    packages = []
    for part in text.split("[[package]]")[1:]:
        fields, deps, is_in_deps = {}, [], False
        for line in part.splitlines():
            if line == "dependencies = [":
                is_in_deps = True
            elif line == "]":
                is_in_deps = False
            elif is_in_deps:
                deps.append(line.strip(' ",'))
            elif " = " in line:
                key, _, value = line.partition(" = ")
                fields[key] = value.strip('"')
        packages.append(struct(
            name = fields.get("name", ""),
            version = fields.get("version", ""),
            source = fields.get("source", ""),
            sha256 = fields.get("checksum", ""),
            deps = deps,
        ))
    return packages

def lock_problem(packages, expected):
    """Returns why these packages can't be used, or None. `expected` maps each name to the version it must have."""
    names = [it.name for it in packages]
    if sorted(names) != sorted(expected):
        return "it has to list exactly these crates, once each: %s" % ", ".join(sorted(expected))
    for it in packages:
        if it.source != _REGISTRY:
            return "%s doesn't come from crates.io" % it.name
        if not it.version or not it.version[0].isdigit() or not all([char.isalnum() or char in ".-+" for char in it.version.elems()]):
            return "%s has no exact version" % it.name
        if it.version != expected[it.name]:
            return "%s is %s, and its flags in outside_crates.bzl were read from %s" % (it.name, it.version, expected[it.name])
        if not is_sha256(it.sha256):
            return "%s has no SHA-256" % it.name
        for dep in it.deps:
            if dep not in names:
                return "%s needs %s, which isn't listed" % (it.name, dep)
    return None

def _is_text(value):
    return type(value) == "string" and value.strip() != ""

def _is_date(value):
    if type(value) != "string" or len(value) != 10:
        return False
    parts = value.split("-")
    return [len(it) for it in parts] == [4, 2, 2] and all([it.isdigit() for it in parts])

def _is_texts(value):
    return type(value) == "list" and all([_is_text(it) for it in value])

def approval_problem(package, record):
    """Returns why an approval doesn't cover this package, or None if it does."""
    if type(record) != "dict":
        return "is NOT APPROVED: it has no approval record"
    if sorted(record.keys()) != _RECORD_FIELDS:
        return "is NOT APPROVED: its approval record has to have exactly the fields %s" % ", ".join(_RECORD_FIELDS)
    if record["version"] != package.version or record["sha256"] != package.sha256:
        return "is NOT APPROVED: its approval record is for another version or checksum"
    if record["status"] != "APPROVED":
        return "is NOT APPROVED"
    for field in ["approver", "reason"]:
        if not _is_text(record[field]):
            return "is NOT APPROVED: its approval record has no `%s`" % field
    if not _is_date(record["approved_at"]):
        return "is NOT APPROVED: its approval record has no date in `approved_at`"
    if not _is_texts(record["advisories"]) or not _is_texts(record["accepted_advisories"]):
        return "is NOT APPROVED: its approval record's advisories aren't lists of ids"
    for advisory in record["advisories"]:
        if advisory not in record["accepted_advisories"]:
            return "is NOT APPROVED: nobody has accepted its advisory %s" % advisory
    return None

def manifest_problem(manifest, has_build_file, skipped_script):
    """Returns what a downloaded crate would run in a build that nobody has listed, or None.

    This doesn't parse TOML, which can spell one key in many ways. So it refuses every line that could be such a key,
    and with that some that are harmless."""
    for escape in ["\\u", "\\U", "\\x"]:
        if escape in manifest:
            return "has an escape in its Cargo.toml, which could hide a key"

    names_script = False
    for line in manifest.splitlines():
        line = line.replace(" ", "").replace("\t", "")
        if "proc-macro" in line or "proc_macro" in line:
            return "may be a procedural macro, which would run in the build"

        key, equals, value = line.partition("=")
        if not equals:
            continue
        key = key.split(".")[-1].strip("\"'")
        if key in ["lib", "package"] and value.startswith("{"):
            return "has its `%s` on one line in its Cargo.toml, which isn't read here" % key
        if key == "build" and value != "false":
            if value != '"build.rs"':
                return "may have a build script that isn't build.rs"
            names_script = True

    if (has_build_file or names_script) and not skipped_script:
        return "has a build script that outside_crates.bzl doesn't list"
    if skipped_script and not has_build_file:
        return "has no build script, though outside_crates.bzl lists one"
    return None

# What Bazel reads to find rules, or where a package or a repository starts.
_BUILD_FILES = ["BUILD", "BUILD.bazel", "MODULE.bazel", "REPO.bazel", "WORKSPACE", "WORKSPACE.bazel"]

# Starlark has no loop without a bound. No crate here has nearly as many folders.
_MOST_FOLDERS = 10000

def own_build_file(folder):
    """Returns a build file in this folder or below it, or None. It could give the crate rules of its own."""
    pending = [folder]
    for _ in range(_MOST_FOLDERS):
        if not pending:
            return None
        for it in pending.pop().readdir():
            if it.basename in _BUILD_FILES:
                return it
            if it.is_dir:
                pending.append(it)
    fail("%s has too many folders to look through" % folder)

def _refused_crate_impl(ctx):
    fail(ctx.attr.message)

refused_crate = rule(
    doc = "Stands for a crate that isn't approved. Whatever depends on it fails to build, with this message.",
    implementation = _refused_crate_impl,
    attrs = {"message": attr.string(mandatory = True)},
)

def refusal_build_file(package, problem, visibility):
    """The build file of a crate that was not downloaded."""
    message = "\n".join([
        "the outside crate %s %s %s." % (package.name, package.version, problem),
        "It was not downloaded, and nothing that needs it can be built.",
        "A reviewer has to read and test it, and then fill in its record in rattle/outside/approvals.json.",
    ])
    rule_file = str(Label("//bazel:outside_crates.bzl"))
    return "load(%r, \"refused_crate\")\n\nrefused_crate(name = %r, message = %r, visibility = %r)\n" % (
        rule_file,
        package.name,
        message,
        visibility,
    )

def _crate_build_file(package, crate, visibility):
    cfgs = ["--cfg=" + it for it in crate.cfgs]
    attributes = {
        "name": package.name,
        "crate_features": crate.features,
        "crate_root": "src/lib.rs",
        "deps": ["//" + it for it in package.deps],
        "edition": crate.edition,
        "rustc_flags": RUSTC_FLAGS + ["--cap-lints=allow", "-Copt-level=3"] + cfgs,
        "target_compatible_with": ["@platforms//cpu:x86_64", "@platforms//os:linux"],
        "version": package.version,
        "visibility": visibility,
    }
    return 'load("@rules_rust//rust:defs.bzl", "rust_library")\n\nrust_library(srcs = glob(["src/**/*.rs"]), compile_data = glob(["**"]), %s)\n' % (
        ", ".join(["%s = %r" % it for it in attributes.items()])
    )

def fetch_crate(rctx, url, package, output):
    """Downloads one crate, and refuses any file but the one with its checksum, and a crate with a build file."""
    if not is_sha256(package.sha256):
        fail("the outside crate %s has no SHA-256, so it can't be downloaded" % package.name)
    rctx.download_and_extract(
        url = url,
        output = output,
        sha256 = package.sha256,
        strip_prefix = "%s-%s" % (package.name, package.version),
        type = "tar.gz",
    )
    refuse_build_files(rctx, package, output)

def refuse_build_files(rctx, package, output):
    """Fails if the unpacked crate has a build file at any depth. Ours is written after this."""
    found = own_build_file(rctx.path(output))
    if found:
        fail("the outside crate %s %s has a build file of its own: %s" % (package.name, package.version, found))

def _component(package):
    """The entry that the known-issue gate reads."""
    return {
        "evidence": "rattle/outside/Cargo.lock",
        "id": package.name,
        "name": package.name,
        "relation": "linked",
        "sha256": package.sha256,
        "type": "cargo",
        "version": package.version,
    }

def _outside_crates_impl(rctx):
    packages = parse_lock(rctx.read(Label("//outside:Cargo.lock")))
    problem = lock_problem(packages, {name: crate.version for name, crate in _CRATES.items()})
    if problem:
        fail("rattle/outside/Cargo.lock is refused: %s" % problem)

    approvals = json.decode(rctx.read(Label("//outside:approvals.json")))
    if type(approvals) != "dict" or approvals.get("format") != 1 or type(approvals.get("crates")) != "dict":
        fail("rattle/outside/approvals.json is refused: it isn't in format 1")
    records = approvals["crates"]
    for name in records:
        if name not in _CRATES:
            fail("rattle/outside/approvals.json is refused: Cargo.lock has no crate %s" % name)

    for package in packages:
        crate = _CRATES[package.name]
        visibility = ["//:__subpackages__"] + [str(it) for it in _USERS.get(package.name, [])]
        problem = approval_problem(package, records.get(package.name))
        if problem:
            text = refusal_build_file(package, problem, visibility)
        else:
            url = "https://static.crates.io/crates/{0}/{0}-{1}.crate".format(package.name, package.version)
            fetch_crate(rctx, url, package, package.name)
            manifest = rctx.read(package.name + "/Cargo.toml")
            has_build_file = rctx.path(package.name + "/build.rs").exists
            problem = manifest_problem(manifest, has_build_file, crate.skipped_script)
            if problem:
                fail("the outside crate %s %s %s" % (package.name, package.version, problem))
            text = _crate_build_file(package, crate, visibility)
        rctx.file(package.name + "/BUILD.bazel", text, executable = False)

    components = {"components": [_component(it) for it in packages], "format": 1}
    rctx.file("components.json", json.encode_indent(components, indent = "  ") + "\n", executable = False)
    rctx.file("BUILD.bazel", 'exports_files(["components.json"], visibility = ["//visibility:public"])\n', executable = False)

outside_crates = repository_rule(
    doc = "The crates of outside/Cargo.lock that a reviewer has approved, and a refusal in place of each other one.",
    implementation = _outside_crates_impl,
)
