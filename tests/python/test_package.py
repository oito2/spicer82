"""Checks of the app package that need no GTK, so they run anywhere."""

import ast
import importlib.util
import pathlib
import re
import unittest

import spicer82

APP = pathlib.Path(spicer82.__file__).resolve().parent


def page_ids():
    """Reads PAGES from application.py without importing GTK."""
    tree = ast.parse((APP / "application.py").read_text())
    for node in tree.body:
        if isinstance(node, ast.Assign) and node.targets[0].id == "PAGES":
            return [entry.elts[0].value for entry in node.value.elts]
    raise AssertionError("PAGES not found")


class PackageTest(unittest.TestCase):
    def test_ids(self):
        self.assertEqual(spicer82.APP_ID, "com.oito2.Spicer82.Appearance")
        self.assertEqual(spicer82.GETTEXT_DOMAIN, "spicer82")

    def test_version_is_semver(self):
        self.assertRegex(spicer82.__version__, r"^\d+\.\d+\.\d+$")

    def test_version_matches_meson(self):
        meson = (APP.parent.parent / "meson.build").read_text()
        match = re.search(r"version:\s*'([^']+)'", meson)
        self.assertIsNotNone(match)
        self.assertEqual(match.group(1), spicer82.__version__)

    def test_every_page_has_a_module(self):
        self.assertEqual(page_ids(), ["modes", "theme", "components", "backup"])
        for page in page_ids():
            with self.subTest(page=page):
                self.assertIsNotNone(importlib.util.find_spec(f"spicer82.pages.{page}"))


if __name__ == "__main__":
    unittest.main()
