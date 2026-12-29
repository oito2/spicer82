"""Runs the tools/ scripts on a copy of the repository, with a temporary HOME."""

import os
import pathlib
import shutil
import subprocess
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[2]
UUID = "example@oito2"
BAD_UUIDS = ("missing@oito2", "../applets", "..", "example@oito2/../example@oito2")


class SpiceToolsTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = pathlib.Path(tmp.name) / "repo"
        self.home = pathlib.Path(tmp.name) / "home"
        shutil.copytree(ROOT / "tools", self.root / "tools")
        files = self.root / "spices/applets" / UUID / "files" / UUID
        files.mkdir(parents=True)
        (files / "applet.js").write_text("const label = _('Example');\n")
        (self.root / "spices/extensions").mkdir()
        self.applets = self.home / ".local/share/cinnamon/applets"
        # An applet of the user's that no script may touch.
        self.other = self.applets / "other@someone"
        self.other.mkdir(parents=True)

    def run_tool(self, name, uuid):
        env = {**os.environ, "HOME": str(self.home)}
        env.pop("PREFIX", None)
        # reload.sh must fail before it reaches the running Cinnamon.
        env["DBUS_SESSION_BUS_ADDRESS"] = "unix:path=/nonexistent"
        return subprocess.run(
            [self.root / "tools" / name, uuid], env=env, capture_output=True, text=True
        )

    def tree(self):
        return sorted(str(path) for path in self.root.parent.rglob("*"))

    def test_unknown_uuid_fails_and_changes_nothing(self):
        for name in ("install.sh", "uninstall.sh", "reload.sh", "makepot.sh"):
            for uuid in BAD_UUIDS:
                with self.subTest(tool=name, uuid=uuid):
                    before = self.tree()
                    result = self.run_tool(name, uuid)
                    self.assertNotEqual(result.returncode, 0)
                    self.assertRegex(result.stderr, r"^error: [^\n]*\n$")
                    self.assertEqual(result.stdout, "")
                    self.assertEqual(self.tree(), before)

    def test_install_and_uninstall(self):
        result = self.run_tool("install.sh", UUID)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertTrue((self.applets / UUID / "applet.js").is_file())

        result = self.run_tool("uninstall.sh", UUID)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertFalse((self.applets / UUID).exists())
        self.assertTrue(self.other.is_dir())


if __name__ == "__main__":
    unittest.main()
