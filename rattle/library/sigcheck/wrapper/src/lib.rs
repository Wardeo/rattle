// Copyright 2026 Wardeo
// SPDX-License-Identifier: Apache-2.0

//! All that Rattle code sees of `ed25519-dalek`: bytes in, and yes or no out.
//!
//! It keeps no state, starts no thread, calls nothing back and does no IO of its own, but that a caught panic
//! prints Rust's usual message. Rattle's proofs take on trust that this is safe to call at any arguments.

use std::panic::catch_unwind;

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
    catch_unwind(|| is_valid(key, message, signature)).unwrap_or(false)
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
/// `verify_strict` refuses only keys of small order. It would take a second encoding of the same key, and a key
/// with a small-order part, whose signatures other verifiers may judge differently.
fn strict_key(bytes: &[u8; 32]) -> Option<VerifyingKey> {
    let key = VerifyingKey::from_bytes(bytes).ok()?;
    let point = key.to_edwards();
    let is_strict = !key.is_weak() && point.is_torsion_free() && point.compress().as_bytes() == bytes;
    is_strict.then_some(key)
}
