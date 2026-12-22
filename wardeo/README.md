# Wardeo fork of Rattle

This is [Wardeo](https://github.com/Wardeo)'s fork of [anthropics/rattle](https://github.com/anthropics/rattle)
(Apache-2.0). What Wardeo adds lives in this `wardeo/` folder, `.devcontainer/` and `.dockerignore`, apart from
the fixes and libraries under [Gaps](#gaps-found-and-what-we-are-doing), which have to sit in `rattle/`. So
the upstream tree stays easy to rebase onto. The fork tracks upstream `main` (forked at `3237c149`, "Initial
release").

It adds three things:

1. **Containers.** Build, use and check Rattle without installing anything on the host.
2. **Security checks.** These use open-source threat intelligence from [MagicSword](https://github.com/magicsword-io)
   and [Chainguard](https://github.com/chainguard-dev).
3. **Fixes for gaps found while translating real Rust crates into Rattle.** See [Gaps](#gaps-found-and-what-we-are-doing).

## Containers (`wardeo/container/`)

| Target | What you get |
|---|---|
| `base` | Build tools only: rustup with antt's pinned nightly and the musl target, Bazelisk checked by SHA-256, and a non-root user (uid 65532). The dev container uses this target. |
| `bootstrap` | `base` plus a full `./bootstrap.sh`. This takes 4–6 hours on 12 cores with 32 GiB. Its last two stages must match byte for byte. |
| `toolchain` | The source tree and the compiler at `/opt/rattle`, with Bazel's downloads already fetched into the image. Rattle programs then build with `--network=none`. |

```sh
# Build once (slow), then use anywhere
docker build -f wardeo/container/Containerfile --target toolchain -t wardeo/rattle:dev .

# Or skip the bootstrap: take a compiler you already built
docker build -f wardeo/container/Containerfile --target toolchain \
  --build-arg COMPILER_FROM=prebuilt --build-context prebuilt=/dir/with/rattle -t wardeo/rattle:dev .

# Build your project. Its MODULE.bazel needs:
#   bazel_dep(name = "rattle")
#   local_path_override(module_name = "rattle", path = "/opt/rattle/rattle")
PROJECT=$PWD docker compose -f wardeo/container/compose.yaml run --rm rattle build //...
```

Every service runs hardened: non-root, read-only root filesystem, all capabilities dropped, no privilege
escalation, and no network.

**Caches are never shared between checkouts.** Rattle's proof cache (antt's) trusts whatever it finds, so the
entry point gives each project path its own Bazel output base.

Everything is downloaded over HTTPS only. The first Wardeo build host blocks plain HTTP, and the Debian image
handles that.

`Containerfile.wolfi` builds the same thing on Chainguard's [Wolfi](https://github.com/wolfi-dev). **Status:
NOT RUN.** Use the Debian file until the Wolfi one has bootstrapped once.

## Security checks (`wardeo/security/`)

```sh
wardeo/security/scan.sh --baseline /path/to/upstream/build/rattle
```

| Check | Source | What it catches |
|---|---|---|
| intel | MagicSword [LOLDrivers](https://github.com/magicsword-io/LOLDrivers) YARA rules (344 for malicious drivers, 1,999 for vulnerable ones) and [LOLRMM](https://github.com/magicsword-io/LOLRMM) (358 remote-management tools) | A known-bad or known-vulnerable driver anywhere in the tree, such as a vendored blob or a build output. Remote-management tool domains or program names in sources, Bazel files or built binaries, for example a program that phones home to an RMM relay. |
| malware | Chainguard [malcontent](https://github.com/chainguard-dev/malcontent) `scan` | Malware-like capabilities in `third_party/` and in the built compiler. Any file of HIGH or CRITICAL risk fails. |
| diff | malcontent `diff` | A rise in risk, or a new HIGH or CRITICAL behavior, in our compiler compared with upstream's. This is the check that catches a supply-chain change in a fork. |

Everything is pinned in `wardeo/security/pins.env`: the catalogs by commit **and** SHA-256, and the Chainguard
images by digest.

Each scan runs offline in its own container, and `scan.sh` exits 0 only when every check says PASS. malcontent's
JSON report is judged (by `malcontent_verdict.py`, which needs `python3` on the host), not its exit status. A
check that could not run, found its target or the built compiler missing, looked at no file or gave output that
cannot be read is NOT-RUN, and NOT-RUN is never a pass. A file the intel scan cannot read, or a symlink to
content it did not cover, fails the run.

Every finding is printed. MEDIUM intel findings show as REVIEW, which is not a pass. An intel exception goes in
`allow.tsv` with a written reason, and stays listed as accepted. There is no exception list for malcontent yet.

The checks have tests that need no container:

```sh
python3 -m unittest discover -s wardeo/security/tests -v
bash wardeo/security/tests/test_scan.sh
```

**How far these checks reach:** LOLDrivers covers Windows drivers, while Rattle targets x86-64 Linux. Here the
LOLDrivers rules guard against something smuggled into the tree or a build, not against Rattle programs
themselves. LOLRMM's domains and program names apply to any platform.

## Gaps found, and what we are doing

In December 2026 we had Rattle-fluent models translate real Rust crates into Rattle. Most of what they reported
as missing turned out to be undocumented, not absent. [`API.md`](API.md) is a generated listing of every public
library item and built-in macro, made by `tools/api_listing.py`, to close that gap.

The real gaps in the language and compiler:

| Gap | Effect | Plan |
|---|---|---|
| No volatile memory access (`write_volatile`) | A secret-wiping routine can be optimised away | `ptr::write_volatile` is written, with a proof and tests, and is NOT RUN: nothing has compiled it yet. It is a store and then a `black_box` of the pointer, which every backend already treats as a barrier, so it needs no new intrinsic. `slice::wipe` clears a whole slice behind one barrier. `ptr::read_volatile` reads past the same barrier. Neither is for a device's memory |
| `crate_features` applies to `.rs` files only | Features have to collapse to `cfg(test)` | Written for `.rt` files too, and NOT RUN. A false feature can't leave out a contract, a macro or a `mod name;` there |
| No doctests and no compile-fail tests | API tripwire tests cannot be ported | Written, and NOT RUN: `rattle_compile_fail_test` and `rattle_doc_test`. Neither can test that a proof fails |
| `include_str!` only reads inside the crate's folder | Shared files at the repository root cannot be included | Written, and NOT RUN: `included_files` names the exact files that a crate may include from outside |
| No outside crates (tokio, rustls, serde and the rest) | Most real Rust services cannot be ported | The first slice is written. `rattle/outside` pins crates by checksum and refuses each one until a reviewer approves it. It covers `ed25519-dalek` and what it needs, 14 crates in all, behind one wrapper. The wrapper is tested with Cargo; the Bazel build and the Rattle code around it are NOT RUN. Outside code is trusted and not proved, and a program's verdict says so |
| No way to name who is on a connection, or who made an output | Each program invents its own, and can't tell a checked name from a claimed one | Written, and NOT RUN: [`rattle/library/identity`](../rattle/library/identity/README.md) and `identity_net`. A verifier has to run before a stream counts as identified. `identity_proof` checks an Ed25519 signature, for loopback and tunnels only, and can't be built until its outside crates are approved. Nothing in the build writes the record yet |

Any change to this fork touches what Rattle's proofs rely on. Each one ships with its own tests and a
`malcontent diff` against upstream, and nothing here is offered back upstream without review.
