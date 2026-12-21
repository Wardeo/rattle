// Copyright 2026 Wardeo
// SPDX-License-Identifier: Apache-2.0

//! Signs for tests, with keys that the test makes up as it runs. Never use it for a real key: it copies the
//! secret about and wipes nothing.

use std::panic::catch_unwind;

use ed25519_dalek::{Signer, SigningKey};

fn key(seed: &[u8]) -> Option<SigningKey> {
    Some(SigningKey::from_bytes(seed.try_into().ok()?))
}

fn give(bytes: &[u8], out: &mut [u8]) -> bool {
    if bytes.len() != out.len() {
        return false;
    }
    out.copy_from_slice(bytes);
    true
}

/// Writes the public key of a 32-byte seed.
pub fn public_key(seed: &[u8], out: &mut [u8]) -> bool {
    key(seed).is_some_and(|key| give(key.verifying_key().as_bytes(), out))
}

/// Writes the 64-byte signature of `message`.
pub fn sign(seed: &[u8], message: &[u8], out: &mut [u8]) -> bool {
    key(seed).is_some_and(|key| give(&key.sign(message).to_bytes(), out))
}

/// Panics, and catches that as the wrapper does. For a test of the stack that it takes.
pub fn catches_a_panic(message: &str) -> bool {
    let panics = || {
        if !message.is_empty() {
            panic!("{message}")
        }
    };
    catch_unwind(panics).is_err()
}
