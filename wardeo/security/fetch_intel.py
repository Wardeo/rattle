#!/usr/bin/env python3
"""Fetch MagicSword's LOLDrivers YARA rules and LOLRMM catalog at pinned commits.

Usage: fetch_intel.py <pins.env> <out-dir>

Every download is checked against the SHA-256 in pins.env; a mismatch stops the
build. HTTPS only.
"""
import hashlib, io, pathlib, sys, tarfile, urllib.request

pins = dict(l.split("=", 1) for l in pathlib.Path(sys.argv[1]).read_text().splitlines()
            if l and not l.startswith("#") and "=" in l)
out = pathlib.Path(sys.argv[2])


def get(url: str, sha256: str) -> bytes:
    assert url.startswith("https://"), url
    with urllib.request.urlopen(url, timeout=120) as r:
        data = r.read()
    got = hashlib.sha256(data).hexdigest()
    if got != sha256:
        sys.exit(f"checksum mismatch for {url}: got {got}, pinned {sha256}")
    return data


drv = f"https://raw.githubusercontent.com/magicsword-io/LOLDrivers/{pins['LOLDRIVERS_COMMIT']}/detections/yara"
(out / "loldrivers").mkdir(parents=True, exist_ok=True)
(out / "loldrivers/mal_drivers.yar").write_bytes(
    get(f"{drv}/yara-rules_mal_drivers.yar", pins["LOLDRIVERS_MAL_YAR_SHA256"]))
(out / "loldrivers/vuln_drivers.yar").write_bytes(
    get(f"{drv}/yara-rules_vuln_drivers_strict.yar", pins["LOLDRIVERS_VULN_YAR_SHA256"]))

rmm = get(f"https://codeload.github.com/magicsword-io/LOLRMM/tar.gz/{pins['LOLRMM_COMMIT']}",
          pins["LOLRMM_TARBALL_SHA256"])
prefix = f"LOLRMM-{pins['LOLRMM_COMMIT']}/yaml/"
(out / "lolrmm").mkdir(parents=True, exist_ok=True)
n = 0
with tarfile.open(fileobj=io.BytesIO(rmm), mode="r:gz") as t:
    for m in t.getmembers():
        name = pathlib.PurePosixPath(m.name)
        if not m.isfile() or not m.name.startswith(prefix) or name.suffix != ".yaml" or ".." in name.parts:
            continue
        (out / "lolrmm" / name.name).write_bytes(t.extractfile(m).read())
        n += 1
(out / "VERSIONS").write_text(f"loldrivers {pins['LOLDRIVERS_COMMIT']}\nlolrmm {pins['LOLRMM_COMMIT']} ({n} tools)\n")
print(f"intel: 2 LOLDrivers rule files, {n} LOLRMM entries")
