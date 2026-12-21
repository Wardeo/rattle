"""intel_scan.py against a made-up catalog. The indicators here are fake on purpose, so
that the real scan of this tree does not flag this file.

Uses the real yara-x and PyYAML when installed (the scanner image has them), otherwise the
small stand-ins in stubs/. Run: python3 -m unittest discover -s wardeo/security/tests -v
"""
import importlib.util, os, pathlib, subprocess, sys, tempfile, unittest

HERE = pathlib.Path(__file__).resolve().parent
SCANNER = HERE.parent / "intel_scan.py"
DOMAIN = "planted-relay.example"
EXE = "plantedtool.exe"


class IntelScan(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.tmp = pathlib.Path(tmp.name)
        self.intel = self.tmp / "intel"
        (self.intel / "lolrmm").mkdir(parents=True)
        (self.intel / "loldrivers").mkdir()
        # JSON is also YAML.
        (self.intel / "lolrmm" / "planted.yaml").write_text(
            '{"Name": "Planted", "Artifacts": {"Network": [{"Domains": ["%s", "github.com"]}]}, '
            '"Details": {"PEMetadata": [{"Filename": "%s"}]}}' % (DOMAIN, EXE))
        for kind in ("mal", "vuln"):
            (self.intel / "loldrivers" / f"{kind}_drivers.yar").write_text(
                'rule planted_%s { strings: $a = "PLANTED-%s-DRIVER" condition: $a }\n' % (kind, kind.upper()))
        (self.intel / "VERSIONS").write_text("test\n")
        self.tree = self.tmp / "tree"
        self.tree.mkdir()
        self.put("clean.txt", "nothing to see")

    def put(self, name, text):
        p = self.tree / name
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(text)
        return p

    def scan(self, *paths, allow=None):
        env = dict(os.environ, PYTHONDONTWRITEBYTECODE="1")
        if not (importlib.util.find_spec("yara_x") and importlib.util.find_spec("yaml")):
            env["PYTHONPATH"] = str(HERE / "stubs")
        args = [sys.executable, str(SCANNER), "--intel", str(self.intel)]
        if allow:
            args += ["--allow", str(allow)]
        r = subprocess.run(args + [str(p) for p in paths or (self.tree,)], env=env,
                           capture_output=True, text=True, timeout=60)
        return r.returncode, r.stdout + r.stderr

    def test_planted_finding_fails_in_folders_that_used_to_be_skipped(self):
        for folder in ("bazel-planted", "node_modules"):
            with self.subTest(folder=folder):
                p = self.put(f"{folder}/x.txt", DOMAIN)
                code, out = self.scan()
                self.assertEqual(code, 1, out)
                self.assertIn(str(p), out)
                self.assertIn("intel_scan: result FAIL", out)
                p.unlink()

    def test_empty_folder_is_not_run(self):
        empty = self.tmp / "empty"
        empty.mkdir()
        code, out = self.scan(empty)
        self.assertEqual(code, 2, out)
        self.assertIn("intel_scan: result NOT-RUN", out)

    def test_missing_path_is_not_run_even_beside_a_good_one(self):
        code, out = self.scan(self.tree, self.tmp / "no-such")
        self.assertEqual(code, 2, out)
        self.assertIn("does not exist", out)

    def test_medium_is_reported_and_is_not_a_pass(self):
        self.put("a.txt", f"run {EXE} now")
        self.put("b.bin", "PLANTED-VULN-DRIVER")
        code, out = self.scan()
        self.assertEqual(code, 3, out)
        self.assertIn(EXE, out)
        self.assertIn("planted_vuln", out)
        self.assertIn("2 unaccepted MEDIUM", out)
        self.assertIn("intel_scan: result REVIEW", out)

    def test_accepted_finding_stays_visible(self):
        self.put("a.txt", f"run {EXE} now")
        allow = self.tmp / "allow.tsv"
        allow.write_text(f"*/a.txt\t{EXE}\ttest reason\n")
        code, out = self.scan(allow=allow)
        self.assertEqual(code, 0, out)
        self.assertIn("accepted lolrmm-exe", out)
        self.assertIn("1 accepted", out)

    def test_symlink_leaving_the_tree_fails(self):
        outside = self.tmp / "outside.txt"
        outside.write_text("x")
        (self.tree / "out-link").symlink_to(outside)
        code, out = self.scan()
        self.assertEqual(code, 1, out)
        self.assertIn("symlink leaves the tree", out)

    def test_symlinks_inside_the_tree_are_listed(self):
        (self.tree / "in-link").symlink_to("clean.txt")
        (self.tree / "gone-link").symlink_to("never-there")
        (self.tree / "bazel-out").symlink_to(self.tmp)
        code, out = self.scan()
        self.assertEqual(code, 0, out)
        for name in ("in-link", "gone-link", "bazel-out"):
            self.assertIn(name, out)

    def test_symlink_into_skipped_metadata_fails(self):
        self.put(".git/hidden", DOMAIN)
        (self.tree / "peek").symlink_to(".git/hidden")
        code, out = self.scan()
        self.assertEqual(code, 1, out)
        self.assertIn("content that was not scanned", out)

    @unittest.skipIf(os.geteuid() == 0, "root can read every file")
    def test_unreadable_file_is_reported_and_the_scan_goes_on(self):
        p = self.put("locked.txt", "x")
        p.chmod(0)
        self.put("z.txt", DOMAIN)
        code, out = self.scan()
        self.assertEqual(code, 1, out)
        self.assertIn("NOT-SCANNED (unreadable", out)
        self.assertIn(DOMAIN, out)

    def test_shared_hosting_is_not_an_indicator(self):
        self.put("license.txt", "https://github.com/some/project")
        code, out = self.scan()
        self.assertEqual(code, 0, out)
        self.assertIn("set aside as shared hosting", out)


if __name__ == "__main__":
    unittest.main()
