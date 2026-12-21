// Copyright 2026 Wardeo
// SPDX-License-Identifier: Apache-2.0

use ed25519_dalek::{Signature, Verifier, VerifyingKey};

use crate::{ed25519_verify_strict, is_canonical, refuses_a_panic, strict_key};

/// Public key, message and signature, from RFC 8032, section 7.1: tests 1, 2, 3 and SHA(abc).
const PUBLISHED: [(&str, &str, &str); 4] = [
    (
        "d75a980182b10ab7d54bfed3c964073a0ee172f3daa62325af021a68f707511a",
        "",
        "e5564300c360ac729086e2cc806e828a84877f1eb8e5d974d873e065224901555fb8821590a33bacc61e39701cf9b46bd25bf5f0595bbe24655141438e7a100b",
    ),
    (
        "3d4017c3e843895a92b70aa74d1b7ebc9c982ccf2ec4968cc0cd55f12af4660c",
        "72",
        "92a009a9f0d4cab8720e820b5f642540a2b27b5416503f8fb3762223ebdb69da085ac1e43e15996e458f3613d0f11d8c387b2eaeb4302aeeb00d291612bb0c00",
    ),
    (
        "fc51cd8e6218a1a38da47ed00230f0580816ed13ba3303ac5deb911548908025",
        "af82",
        "6291d657deec24024827e69c3abe01a30ce548a284743a445e3680d7db5ac3ac18ff9b538d16f290ae67f760984dc6594a7c15e9716ed28dc027beceea1ec40a",
    ),
    (
        "ec172b93ad5e563bf4932c70e1245034c35467ef2efd4d64ebf819683467e2bf",
        "ddaf35a193617abacc417349ae20413112e6fa4e89a97ea20a9eeee64b55d39a2192992a274fc1a836ba3c23a3feebbd454d4423643ce80e2a9ac94fa54ca49f",
        "dc2a4459e7369633a52b1bf277839a00201009a3efbf3ecb69bea2186c26b58909351fc9ac90b3ecfdfbc7c66431e0303dca179c138ac17ad9bef1177331a704",
    ),
];

/// The group's order, `2^252 + 27742317777372353535851937790883648493`, the least significant byte first.
const ORDER: &str = "edd3f55c1a631258d69cf7a2def9de1400000000000000000000000000000010";

/// The encoding of the identity point, the weakest key there is.
const IDENTITY: [u8; 32] = {
    let mut bytes = [0; 32];
    bytes[0] = 1;
    bytes
};

fn bytes(hex: &str) -> Vec<u8> {
    (0..hex.len()).step_by(2).map(|at| u8::from_str_radix(&hex[at..at + 2], 16).unwrap()).collect()
}

fn published(index: usize) -> (Vec<u8>, Vec<u8>, Vec<u8>) {
    let (key, message, signature) = PUBLISHED[index];
    (bytes(key), bytes(message), bytes(signature))
}

/// What the crate says without the strict checks. It shows that a test's input reaches them.
fn passes_loosely(key: &[u8], message: &[u8], signature: &[u8]) -> bool {
    let key = VerifyingKey::from_bytes(key.try_into().unwrap()).unwrap();
    key.verify(message, &Signature::from_slice(signature).unwrap()).is_ok()
}

#[test]
fn accepts_the_published_signatures() {
    for index in 0..PUBLISHED.len() {
        let (key, message, signature) = published(index);
        assert!(ed25519_verify_strict(&key, &message, &signature), "test {index}");
    }
}

#[test]
fn refuses_another_key_message_or_signature() {
    for index in 0..PUBLISHED.len() {
        let (key, message, signature) = published(index);
        let (other_key, other_message, other_signature) = published((index + 1) % PUBLISHED.len());
        assert!(!ed25519_verify_strict(&other_key, &message, &signature));
        assert!(!ed25519_verify_strict(&key, &other_message, &signature));
        assert!(!ed25519_verify_strict(&key, &message, &other_signature));
    }
}

#[test]
fn refuses_every_change_of_one_bit() {
    let (key, message, signature) = published(2);
    for bit in 0..8 * signature.len() {
        let mut changed = signature.clone();
        changed[bit / 8] ^= 1 << (bit % 8);
        assert!(!ed25519_verify_strict(&key, &message, &changed), "bit {bit} of the signature");
    }
    for bit in 0..8 * key.len() {
        let mut changed = key.clone();
        changed[bit / 8] ^= 1 << (bit % 8);
        assert!(!ed25519_verify_strict(&changed, &message, &signature), "bit {bit} of the key");
    }
    for bit in 0..8 * message.len() {
        let mut changed = message.clone();
        changed[bit / 8] ^= 1 << (bit % 8);
        assert!(!ed25519_verify_strict(&key, &changed, &signature), "bit {bit} of the message");
    }
}

#[test]
fn refuses_wrong_lengths() {
    let (key, message, signature) = published(1);
    for length in (0..key.len()).chain([key.len() + 1, 64, 4096]) {
        let mut cut = key.clone();
        cut.resize(length, 0);
        assert!(!ed25519_verify_strict(&cut, &message, &signature), "a key of {length} bytes");
    }
    for length in (0..signature.len()).chain([signature.len() + 1, 128, 4096]) {
        let mut cut = signature.clone();
        cut.resize(length, 0);
        assert!(!ed25519_verify_strict(&key, &message, &cut), "a signature of {length} bytes");
    }
    assert!(!ed25519_verify_strict(&[], &[], &[]));
}

/// Adding the group's order to `S` gives another signature that satisfies the equation.
#[test]
fn refuses_a_scalar_that_is_not_reduced() {
    for index in 0..PUBLISHED.len() {
        let (key, message, mut signature) = published(index);
        let mut carry = 0;
        for (byte, order) in signature[32..].iter_mut().zip(bytes(ORDER)) {
            let sum = u16::from(*byte) + u16::from(order) + carry;
            *byte = sum as u8;
            carry = sum >> 8;
        }
        assert!(carry == 0);
        assert!(!ed25519_verify_strict(&key, &message, &signature));
    }
}

/// With the identity as the key, `R` as the base point and `S` as 1 "sign" every message.
#[test]
fn refuses_a_weak_key_that_signs_everything() {
    let mut signature = [0x66; 64];
    signature[0] = 0x58;
    signature[32..].copy_from_slice(&IDENTITY);
    for message in [&b""[..], b"one", b"another"] {
        assert!(passes_loosely(&IDENTITY, message, &signature));
        assert!(!ed25519_verify_strict(&IDENTITY, message, &signature));
    }
    // `verify_strict` refuses this key as well, so this asks `strict_key` by itself.
    assert!(strict_key(&IDENTITY).is_none());
}

/// With the identity as `R`, the equation holds if `S` is the key's secret times the message's hash. So only the
/// key's holder can make this signature, but `R` has small order. It is for the first published key, and no bytes.
#[test]
fn refuses_an_r_of_small_order() {
    let (key, message, _) = published(0);
    let mut signature = IDENTITY.to_vec();
    signature.extend(bytes("756cf9b1d6f0d7a979b9d2af3dc2bc1294ec7cb6daa20eaff534c024fc57920f"));
    assert!(passes_loosely(&key, &message, &signature));
    assert!(!ed25519_verify_strict(&key, &message, &signature));
}

/// No input is known that makes the outside code panic, so this makes its own.
#[test]
fn a_panic_is_a_refusal() {
    assert!(!refuses_a_panic(|| panic!("this panic is part of the test")));
    assert!(!refuses_a_panic(|| false));
    assert!(refuses_a_panic(|| true));
}

/// The largest numbers of 255 bits encode small `y`s a second time. Where `x` is 0, so does the other sign.
///
/// The other checks refuse each of these too, so this asks `is_canonical` by itself.
#[test]
fn refuses_keys_that_are_not_canonical() {
    let mut second_encodings = Vec::new();
    for y in 0..19 {
        for sign in [0, 0x80] {
            let mut key = [0xff; 32];
            key[0] = 0xed + y;
            key[31] = 0x7f | sign;
            second_encodings.push(key);
        }
    }
    let mut identity = IDENTITY;
    identity[31] = 0x80;
    let mut minus_one = [0xff; 32];
    minus_one[0] = 0xec;
    second_encodings.extend([identity, minus_one]);

    let mut decoded = 0;
    for bytes in &second_encodings {
        if let Ok(key) = VerifyingKey::from_bytes(bytes) {
            decoded += 1;
            assert!(!is_canonical(&key), "{bytes:02x?}");
        }
        assert!(strict_key(bytes).is_none(), "{bytes:02x?}");
    }
    // Of the 19 `y`s, 12 are on the curve.
    assert_eq!(decoded, 2 * 12 + 2);

    for index in 0..PUBLISHED.len() {
        let (key, _, _) = published(index);
        assert!(is_canonical(&VerifyingKey::from_bytes(key.as_slice().try_into().unwrap()).unwrap()));
    }
}

/// Adding the point of order 2 to a good key negates both coordinates. The sum isn't weak, but isn't a key
/// that anyone generates.
#[test]
fn refuses_a_key_with_a_small_order_part() {
    let (key, _, _) = published(0);
    let mut prime = [0xffu8; 32];
    prime[0] = 0xed;
    prime[31] = 0x7f;

    let mut y: [u8; 32] = key.clone().try_into().unwrap();
    let sign = y[31] & 0x80;
    y[31] &= 0x7f;

    let mut mixed = [0; 32];
    let mut borrow = 0;
    for (index, byte) in mixed.iter_mut().enumerate() {
        let difference = i16::from(prime[index]) - i16::from(y[index]) - borrow;
        *byte = difference.rem_euclid(256) as u8;
        borrow = i16::from(difference < 0);
    }
    mixed[31] |= sign ^ 0x80;

    assert!(strict_key(key.as_slice().try_into().unwrap()).is_some());
    let decoded = VerifyingKey::from_bytes(&mixed).unwrap();
    assert!(!decoded.is_weak());
    assert!(strict_key(&mixed).is_none());
}
