// Copyright 2026 Wardeo
// SPDX-License-Identifier: Apache-2.0

//! A file above the folder of the root, which the build names.

mod inner;

fn main() {
    assert!(include_str!("../version.txt") == "1.2.3\n");
    assert!(inner::version::number() == "1.2.3\n");
}
