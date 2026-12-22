// Copyright 2026 Wardeo
// SPDX-License-Identifier: Apache-2.0

#[cfg(feature = "wrong")]
fn main() -> u32 {
    0
}

#[cfg(not(feature = "wrong"))]
fn main() {}
