<!--
Copyright 2026 Wardeo
SPDX-License-Identifier: Apache-2.0
-->

# identity

**Status: written, and NOT RUN.** Nothing here has been compiled, proved or tested.

Five-part identities for people, businesses and the agents that act for them:

```
source::model::org::name::hardwareid
lab   ::model::human::agent::hardware
```

| Segment | What it is | Grammar | Cap in bytes |
|---|---|---|---|
| `source` | The lab that made the model | slug | 24 |
| `model` | The model | slug | 48 |
| `org` | The person or business | slug | 32 |
| `name` | The agent | a slug handle of at most 32, `-`, 8 lower-case hex | 41 |
| `hardwareid` | The hardware | `k` and 32 lower-case hex | 33 |

A slug is `[a-z0-9-]` that starts and ends with `[a-z0-9]`. A whole identity is at most 192 bytes. `k` and 32 zeros is reserved, and means that there is no hardware key.

`hardwareid` is `k` and the first 128 bits of the SHA-256 of the device's raw 32-byte Ed25519 public key.

## What an identity is worth

- **`source` and `model` are claimed by the client.** Use them to refuse, never to grant.
- **An identity is not a permission.** Parsing one shows that it is well formed, and nothing about who sent it.
- **`org` and `hardwareid` are worth what derived them.** Take them from what you checked yourself, never from a request field.
- **Rattle has no TLS.** `identity_net` enforces that a verifier that you gave ran. It doesn't prove who the peer is, and it doesn't protect the bytes that follow. `identity_proof`, below, is a verifier that checks a signature, with outside code that is trusted and not proved.

## `identity`

```rattle
let Some(who) = Identity::parse(text) else { return };
let org = who.org();
```

Parsing is strict: exactly five segments, and nothing is repaired. Only `hint::canonical_segment` and what is built on it fold case and separators, for what a client says about itself. It refuses non-ASCII and `:`.

Nothing allocates. A function that makes text writes it into a buffer that the caller gives.

| Module | What it has |
|---|---|
| the root | `Identity`, the caps and grammar checks |
| `hint` | `canonical_segment`, `label_segment`, `HintState`, `name_segment`, `compose` |
| `hardware` | `HardwareId`, from a raw key or an Ed25519 SubjectPublicKeyInfo |
| `sha256` | A small SHA-256, not tuned for speed |
| `tool_identity` | The record that a coding tool attaches to its output |

## The record for tools

```text
identity-record 1
identity: example-lab::example-model::example-org::agent-0a1b2c3d::k0123456789abcdef0123456789abcdef
source: asserted
model: asserted
org: verified
name: asserted
hardwareid: verified
```

Seven lines, in this order, each ended by `\n`. `source` and `model` are `asserted`, `absent` or `invalid`, and one that wasn't asserted is `unknown`. The rest are `asserted` or `verified`. An `unknown` org and the reserved hardware id can't be `verified`.

The record isn't signed. `verified` is only its writer's word. It is a library type: nothing in the compiler or the Bazel rules writes or reads it.

## `identity_net`

[`../identity_net`](../identity_net/src/lib.wdo) wraps `std`'s TCP types. An `Identified` stream is made only by running a `Verifier` that you give, and `IdentifiedListener` gives no other kind. A verifier sees a `Handshake`, which can read and write but can't be kept or turned back into the stream. A refusal closes the connection, and the reserved hardware id is refused unless you pass `Unkeyed::Allow`.

`verify` takes a stream that you made, so a descriptor that you kept from `try_clone` stays yours.

## `identity_proof`

[`../identity_proof`](../identity_proof/src/lib.rt) has `KeyProof`, a verifier that accepts a peer only if it signs a new challenge with an Ed25519 key that you listed. **It can't be built yet**: its signature check is outside Rust code, and nobody has approved those crates.

```rattle
let peers = [Peer { key, org: "example-org", name: "agent-0a1b2c3d" }];
let Some(mut proof) = KeyProof::new(&peers, "listener", "control", Channel::Loopback) else { return };
let stream = listener.accept(Unkeyed::Refuse, &mut proof);
```

The signature covers a fixed label, which side of the connection signs, 32 random bytes from each side, the listener's name, the purpose, the whole identity and the key. The [formats](../identity_proof/src/message.rt) are fixed by tests. Anything that isn't right is refused: a key that isn't listed or is weak, a hardware id that isn't the key's, an org or name that isn't the list's, a second form of the same signature, an answer that is cut off or too long, and an exchange that takes over 10 seconds in all.

- **Use it only on loopback, or in a tunnel that is already encrypted and authenticated.** Someone in the middle can pass the exchange along and then take the connection over. `Channel::Loopback` checks both addresses. `Channel::Tunnel` is your word, and nothing checks it.
- **It checks the side that made the connection.** To check a listener from `Identified::connect`, use `of_listener`. A proof that one side made is refused where the other is checked.
- **How long a refusal takes tells a peer something.** It takes longer if the key, org and name are listed together. So someone who has a public key and guesses the rest can learn that they are listed. That lets nobody in.
- **It turns blocking on**, since time limits don't work on a stream without it.
- **The stack that the outside code needs is unmeasured.** Foreign code can count on 100 KiB, and going over it ends the program. `library/sigcheck/tests/stack` checks that it is enough, and is NOT RUN.
- **Unix sockets don't work yet**, since `identity_net` takes only TCP streams.
- **`source` and `model` are still only claims**, though the peer signed them.
- **The verdict is weaker.** A program that uses it lists `sigcheck` in its `axioms`. Its verdict is about its MIR and not its executable, and `NAME.verdict.axioms` names the outside function.

### The outside crates

[`sigcheck`](../sigcheck/src/lib.rt) calls a small Rust wrapper around `ed25519-dalek` 2.2.0. Only the wrapper's package can depend on an outside crate.

`outside/Cargo.lock` pins 14 crates by version and SHA-256, and `outside/approvals.json` has a record for each. Every record starts as `NOT APPROVED`, and such a crate isn't even downloaded: building it fails, and says so. A reviewer that the owner has named, a person or an agent, reads and tests the crate at that checksum, accepts each advisory that is listed, and then fills in who they are, the date and the reason. All 14 are approved. A new version needs a new approval, and someone has to read its flags again: `bazel/outside_crates.bzl` names the version that they came from, and refuses any other. A crate that has a build file of its own is refused too.

One advisory is listed: `RUSTSEC-2026-0620`, for `curve25519-dalek` 4.1.3. It is in the AVX-512 backend, and the build selects the `fiat` backend, which the advisory says is unaffected.

## Proofs

Few functions say more than that they don't panic.

| Function | Claim |
|---|---|
| `Identity::parse` | What it accepts is at most 192 bytes |
| `is_slug` | What it accepts is at most `limit` bytes |
| `canonical_segment` | What it gives is at most `limit` bytes |
| `admits`, in `identity_net` | It lets the reserved hardware id pass only if the caller allowed it |
| `admits`, in `identity_proof` | It lets a peer pass only if all four checks gave `true` |

**No contract says** what a `true` from the signature check means, or that `KeyProof` gives `admits` the right answers. Nor does one say that parsing accepts exactly the grammar, that rendering and parsing are inverses, that SHA-256 is computed correctly, that canonicalising gives a slug, or that `Identified::verify` runs the verifier. The tests are what check these, but for the last, which the private fields of `Identified` give.

## Tests

```sh
bazel test //library/identity:identity_test
bazel test //library/identity_net:all
bazel test //library/identity_net/tests/refusals:identity_net_refusals_test
```

The last opens sockets on loopback, so it runs only when named.

The next ones need no approval. The script starts Bazel itself, and exits with 2 if any of its checks didn't run:

```sh
bazel test //outside/tests:checks
bazel test //library/identity_proof/tests/verdict:axioms_cases_test
outside/tests/refusals.sh
```

These need every outside crate to be approved. They are `manual`, so `//...` leaves them out, and that isn't a pass:

```sh
bazel test //library/sigcheck/wrapper:sigcheck_wrapper_test
bazel test //library/sigcheck:sigcheck_test //library/sigcheck:forged_signer_test
bazel test //library/sigcheck/tests/stack:signature_test //library/sigcheck/tests/stack:panic_test
bazel test //library/identity_proof:identity_proof_test
bazel test //library/identity_proof/tests/handshake:identity_proof_handshake_test
bazel test //library/identity_proof/tests/verdict:axioms_test
```
