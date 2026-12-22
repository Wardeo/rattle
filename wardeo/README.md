# The Wardeo language, a fork of Rattle

The Wardeo language is [Wardeo](https://github.com/Wardeo)'s fork of Anthropic's
[Rattle](https://github.com/anthropics/rattle) (Apache-2.0). It is not affiliated with or endorsed by Anthropic.
On this page, "Wardeo" alone is the company.

What Wardeo adds lives in this `wardeo/` folder, `.devcontainer/`, `.dockerignore` and `.gitattributes`, apart
from the `.wdo` ending and the fixes and libraries under [Gaps](#gaps-found-and-what-we-are-doing), which have
to sit in `rattle/`. Four of upstream's files outside it are changed too: `README.md`, `AGENTS.md`,
`skills/rattle/SKILL.md` and `antt/mathlib/tools/reach.py`. So the upstream tree stays easy to rebase onto. The
fork tracks upstream `main` (forked at `3237c149`, "Initial release").

Each of upstream's files that Wardeo changed says so near its top. These can't, since a test compares their
whole text, and Wardeo changed them on 2026-12-21:

- `rattle/compiler/backend/codegen/optimizing/tests/rules/stdout`
- `rattle/tests/errors/dialect/rs_attributes.stderr` and `rs_contracts.stderr`
- `rattle/tests/errors/modules/contract_words.stderr`
- `rattle/tests/errors/tests/conditions.stderr` and `in_macro.stderr`

It adds four things:

1. **Containers.** Build, use and check the language without installing anything on the host.
2. **Security checks.** These use open-source threat intelligence from [MagicSword](https://github.com/magicsword-io)
   and [Chainguard](https://github.com/chainguard-dev).
3. **Fixes for gaps found while translating real Rust crates into the language.** See [Gaps](#gaps-found-and-what-we-are-doing).
4. **A name and a file ending.** See [the next section](#the-name-and-the-wdo-ending).

## The name and the `.wdo` ending

**Status: written, and NOT RUN.** Nothing has compiled, proved or tested this yet.

A `.wdo` file means exactly what a `.rt` file does. A crate may mix the two, and its root may be either.

- **One module, one file.** If a module could be read from two files, such as `a.rt` and `a.wdo`, or `a.wdo` and
  `a/mod.rs`, the compiler and the Bazel rules refuse it and name both. The compiler sees only the files that it is
  given, so in a sandbox it is the Bazel rules that find a twin. They look under `src/`, and beside each file that
  a rule names in `root` or `srcs`, but not at files that a `select` chooses. Two cases are allowed, since the
  source or the build names the file, and nothing is picked silently:
  - A crate's root may be a `.rs` file beside a `.rt` one of the same name, as upstream has it. The rule's `root`
    says which. Neither may be beside a `.wdo` file.
  - `#[path = "a.rs"] mod a;` reads `a.rs`, even beside an `a.rt` or `a.wdo`. It can't name either of those.
- **Upstream's files keep `.rt`,** so that upstream's fixes still merge. Files that Wardeo wrote end in `.wdo`, but
  for `.rs` ones and a few that test how the endings mix.
- **Two files that Wardeo wrote keep `.rt`:** `rattle/library/core/src/ptr/volatile.rt` and
  `rattle/library/core/src/slice/wiping.rt`. They are modules of `core`, which every bootstrap reads first.
  `./bootstrap.sh build/rattle` starts from an older compiler, which may know only `.rt` and `.rs`. So no crate
  of the first stage may have a `.wdo` file while such a compiler could start a bootstrap.
- **GitHub shows `.wdo` as Rust,** by `.gitattributes`, since it doesn't know the language. Nothing registers the
  ending anywhere else.

These are still named `rattle`, and renaming them is a later step for the owner to decide: the compiler's
command, its crates and generated names such as `RattleGenerated`, the Bazel module and its rules, the folders,
the environment variables such as `RATTLE_HOME`, the container images, and this repository's URL.

## Containers (`wardeo/container/`)

| Target | What you get |
|---|---|
| `base` | Build tools only: rustup with antt's pinned nightly and the musl target, Bazelisk checked by SHA-256, and a non-root user (uid 65532). The dev container uses this target. |
| `bootstrap` | `base` plus a full `./bootstrap.sh`. This takes 4–6 hours on 12 cores with 32 GiB. Its last two stages must match byte for byte. |
| `toolchain` | The source tree and the compiler at `/opt/rattle`, with Bazel's downloads already fetched into the image. Programs then build with `--network=none`. |

```sh
# Build once (slow), then use anywhere
docker build -f wardeo/container/Containerfile --target toolchain -t wardeo/rattle:dev .

# Or skip the bootstrap: take a compiler you already built from this source, or from later source.
# One from upstream, or from before `.wdo`, can't read those files. Run ./bootstrap.sh build/rattle with it first.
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

Everything is downloaded over HTTPS only, so the images also build where plain HTTP is blocked.

`Containerfile.wolfi` builds the same thing on Chainguard's [Wolfi](https://github.com/wolfi-dev). **Status:
NOT RUN,** and neither has the Debian one been, with the source as it is now. Use the Debian file until the Wolfi
one has bootstrapped once.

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

**How far these checks reach:** LOLDrivers covers Windows drivers, while the Wardeo language targets x86-64 Linux.
Here the LOLDrivers rules guard against something smuggled into the tree or a build, not against programs in the
language. LOLRMM's domains and program names apply to any platform.

## Gaps found, and what we are doing

In December 2026 we had models that know the language translate real Rust crates into it. Most of what they reported
as missing turned out to be undocumented, not absent. [`API.md`](API.md) is a generated listing of every public
library item and built-in macro, made by `tools/api_listing.py`, to close that gap.
It has to be generated again: it lacks the volatile functions and the identity crates.

The real gaps in the language and compiler:

| Gap | Effect | Plan |
|---|---|---|
| No volatile memory access (`write_volatile`) | A secret-wiping routine can be optimised away | `ptr::write_volatile` is written, with a proof and tests, and is NOT RUN: nothing has compiled it yet. It is a store and then a `black_box` of the pointer, which every backend already treats as a barrier, so it needs no new intrinsic. `slice::wipe` clears a whole slice behind one barrier. `ptr::read_volatile` reads past the same barrier. Neither is for a device's memory |
| `crate_features` applies to `.rs` files only | Features have to collapse to `cfg(test)` | Written for `.rt` and `.wdo` files too, and NOT RUN. A false feature can't leave out a contract, a macro or a `mod name;` there |
| No doctests and no compile-fail tests | API tripwire tests cannot be ported | Written, and NOT RUN: `rattle_compile_fail_test` and `rattle_doc_test`. Neither can test that a proof fails |
| `include_str!` only reads inside the crate's folder | Shared files at the repository root cannot be included | Written, and NOT RUN: `included_files` names the exact files that a crate may include from outside |
| No outside crates (tokio, rustls, serde and the rest) | Most real Rust services cannot be ported | The first slice is written. `rattle/outside` pins crates by checksum and refuses each one until a reviewer approves it. It covers `ed25519-dalek` and what it needs, 14 crates in all, behind one wrapper. The wrapper is tested with Cargo; the Bazel build and the Rattle code around it are NOT RUN. Outside code is trusted and not proved, and a program's verdict says so |
| No way to name who is on a connection, or who made an output | Each program invents its own, and can't tell a checked name from a claimed one | Written, and NOT RUN: [`rattle/library/identity`](../rattle/library/identity/README.md) and `identity_net`. A verifier has to run before a stream counts as identified. `identity_proof` checks an Ed25519 signature, for loopback and tunnels only, and can't be built until its outside crates are approved. Nothing in the build writes the record yet |

Any change to this fork touches what the language's proofs rely on. Before a release,
each one must have its own tests, and pass them, and the compiler must pass a `malcontent diff` against upstream's.
**Both are NOT RUN so far,** since no compiler has been built from this source. Nothing here is offered back
upstream without review.
