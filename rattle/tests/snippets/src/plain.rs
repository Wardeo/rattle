// Copyright 2026 Wardeo
// SPDX-License-Identifier: Apache-2.0

//! In a `.rs` file, the examples are Rust.

/// ```rust
/// assert_eq!(documented::plain::half(4), 2);
/// ```
pub fn half(number: u8) -> u8 {
    number / 2
}
