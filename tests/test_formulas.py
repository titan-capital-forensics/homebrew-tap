# SPDX-FileCopyrightText: 2026 TITAN Capital Forensics LLC
# SPDX-License-Identifier: Apache-2.0

import pathlib
import re
import subprocess
import unittest

ROOT = pathlib.Path(__file__).resolve().parent.parent


class TestHomebrewFormulas(unittest.TestCase):
    def test_ruby_syntax_valid(self) -> None:
        formulas = sorted((ROOT / "Formula").glob("*.rb"))
        self.assertGreaterEqual(len(formulas), 2)
        for formula in formulas:
            res = subprocess.run(["ruby", "-c", str(formula)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, msg=f"{formula.name}: {res.stderr}")

    def test_pinned_https_and_sha256(self) -> None:
        for formula in sorted((ROOT / "Formula").glob("*.rb")):
            text = formula.read_text(encoding="utf-8")
            self.assertRegex(text, r'url "https://[^"]+"')
            self.assertRegex(text, r'sha256 "[0-9a-f]{64}"')
            self.assertIn("test do", text)


if __name__ == "__main__":
    unittest.main()
