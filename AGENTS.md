# Working with this repository

The Wardeo language is a Rust-like language whose contracts and proofs are written in AnTT, a proof assistant. It is Wardeo's fork of Anthropic's Rattle, not affiliated with or endorsed by Anthropic, and its compiler and folders are still named `rattle`. This file was modified by Wardeo, 2026-12-21. Neither is Rust, Lean or Agda, so read the matching skill before you write any.

| To write | Read |
|---|---|
| Code in the language, contracts or proofs (`.wdo` and `.rt` files, `specs/`, `proofs/`) | [skills/rattle/SKILL.md](skills/rattle/SKILL.md), then the one below |
| AnTT definitions or proofs (`.antt` files) | [skills/antt/SKILL.md](skills/antt/SKILL.md) |

End a new source file in `.wdo`. Upstream's files keep `.rt`, which means the same, and so do [those that the bootstrap reads first](wardeo/README.md#the-name-and-the-wdo-ending). A module may have only one file.

The compiler has to be [built from source](rattle/README.md#building-from-source) first, which takes hours. Check for `rattle/build/rattle` before you start that.
