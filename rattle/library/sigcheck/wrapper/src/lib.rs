// Copyright 2026 Wardeo
// SPDX-License-Identifier: Apache-2.0

//! All that Rattle code sees of `ed25519-dalek`: bytes in, and yes or no out.
//!
//! It keeps no state, starts no thread, calls nothing back and does no IO of its own, but that a caught panic
//! prints Rust's usual message. Rattle's proofs take on trust that this is safe to call at any arguments.

use std::panic::{UnwindSafe, catch_unwind};

use ed25519_dalek::{Signature, VerifyingKey};

#[cfg(test)]
mod tests;

// Without unwinding, a panic that a peer could cause would end the whole program.
#[cfg(not(panic = "unwind"))]
compile_error!("this wrapper turns panics into refusals, so it needs panic=unwind");

/// Whether `signature` is `key`'s Ed25519 signature of `message`, checked strictly.
///
/// It is `false` for a wrong length, a key or signature that isn't canonical, a weak key, and a caught panic.
pub fn ed25519_verify_strict(key: &[u8], message: &[u8], signature: &[u8]) -> bool {
    refuses_a_panic(|| is_valid(key, message, signature))
}

/// What `check` says, or `false` if it panics.
fn refuses_a_panic(check: impl FnOnce() -> bool + UnwindSafe) -> bool {
    catch_unwind(check).unwrap_or(false)
}

fn is_valid(key: &[u8], message: &[u8], signature: &[u8]) -> bool {
    let Ok(key): Result<&[u8; 32], _> = key.try_into() else { return false };
    let Ok(signature): Result<&[u8; 64], _> = signature.try_into() else { return false };
    let Some(key) = strict_key(key) else { return false };

    // This refuses an `S` that isn't reduced, an `R` that isn't canonical, and an `R` of small order.
    key.verify_strict(message, &Signature::from_bytes(signature)).is_ok()
}

/// The key, if it is one that key generation could have made.
///
/// `verify_strict` refuses only keys of small order. It would take a key with a small-order part, whose
/// signatures other verifiers may judge differently.
fn strict_key(bytes: &[u8; 32]) -> Option<VerifyingKey> {
    let key = VerifyingKey::from_bytes(bytes).ok()?;
    let is_strict = !key.is_weak() && key.to_edwards().is_torsion_free() && is_canonical(&key);
    is_strict.then_some(key)
}

/// Whether the key's bytes are the one encoding of its point that RFC 8032 allows.
///
/// Every other encoding that decodes is of a point with a small-order part, so the checks before this one refuse
/// it already. This is there in case one of them is ever lost.
fn is_canonical(key: &VerifyingKey) -> bool {
    key.to_edwards().compress().as_bytes() == key.as_bytes()
}
