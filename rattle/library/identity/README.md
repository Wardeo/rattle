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
- **Rattle has no TLS and no signature checking.** `identity_net` enforces that a verifier that you gave ran. It doesn't prove who the peer is, and it doesn't protect the bytes that follow.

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

## Proofs

Few functions say more than that they don't panic.

| Function | Claim |
|---|---|
| `Identity::parse` | What it accepts is at most 192 bytes |
| `is_slug` | What it accepts is at most `limit` bytes |
| `canonical_segment` | What it gives is at most `limit` bytes |
| `admits`, in `identity_net` | It lets the reserved hardware id pass only if the caller allowed it |

**No contract says** that parsing accepts exactly the grammar, that rendering and parsing are inverses, that SHA-256 is computed correctly, that canonicalising gives a slug, or that `Identified::verify` runs the verifier. The tests are what check the first four, and the private fields of `Identified` give the last.

## Tests

```sh
bazel test //library/identity:identity_test
bazel test //library/identity_net:all
bazel test //library/identity_net/tests/refusals:identity_net_refusals_test
```

The last opens sockets on loopback, so it runs only when named.
