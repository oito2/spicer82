"""Application and main window: XApp.GtkWindow + XApp.StackSidebar (D-X3)."""

import gettext
import importlib
import sys

import gi

gi.require_version("Gtk", "3.0")
gi.require_version("XApp", "1.0")
from gi.repository import Gio, GLib, Gtk, XApp  # noqa: E402

from spicer82 import APP_ID, GETTEXT_DOMAIN, __version__  # noqa: E402

_ = gettext.gettext


def N_(message):
    """Mark a string for translation without translating it yet."""
    return message


# (id, title, icon). Each id is a module in spicer82.pages, loaded on first visit.
PAGES = (
    ("modes", N_("Modes"), "preferences-desktop-display-symbolic"),
    ("theme", N_("Theme"), "preferences-desktop-theme-symbolic"),
    ("components", N_("Components"), "application-x-addon-symbolic"),
    ("backup", N_("Backup"), "document-save-symbolic"),
)
PAGE_IDS = tuple(page[0] for page in PAGES)


class MainWindow(XApp.GtkWindow):
    def __init__(self, application):
        super().__init__(application=application, title=_("Spicer82 Appearance"))
        self.set_default_size(960, 640)
        self.set_icon_name("preferences-desktop-theme")

        self._stack = Gtk.Stack(transition_type=Gtk.StackTransitionType.CROSSFADE)
        self._loaded = set()
        for page_id, title, icon in PAGES:
            holder = Gtk.Box(orientation=Gtk.Orientation.VERTICAL)
            self._stack.add_titled(holder, page_id, _(title))
            self._stack.child_set_property(holder, "icon-name", icon)
        self._stack.connect("notify::visible-child-name", self._on_page_changed)

        sidebar = XApp.StackSidebar()
        sidebar.set_stack(self._stack)

        box = Gtk.Box(orientation=Gtk.Orientation.HORIZONTAL)
        box.pack_start(sidebar, False, False, 0)
        box.pack_start(Gtk.Separator(orientation=Gtk.Orientation.VERTICAL), False, False, 0)
        box.pack_start(self._stack, True, True, 0)
        self.add(box)
        box.show_all()
        self._load_page(self._stack.get_visible_child_name())

    def show_page(self, page_id):
        if page_id not in PAGE_IDS:
            return False
        self._stack.set_visible_child_name(page_id)
        return True

    def _on_page_changed(self, stack, _pspec):
        self._load_page(stack.get_visible_child_name())

    def _load_page(self, page_id):
        if page_id in self._loaded:
            return
        self._loaded.add(page_id)
        module = importlib.import_module(f"spicer82.pages.{page_id}")
        holder = self._stack.get_child_by_name(page_id)
        widget = module.build()
        holder.pack_start(widget, True, True, 0)
        widget.show_all()


class Application(Gtk.Application):
    def __init__(self):
        super().__init__(application_id=APP_ID, flags=Gio.ApplicationFlags.HANDLES_COMMAND_LINE)
        self._window = None
        self.add_main_option(
            "page",
            ord("p"),
            GLib.OptionFlags.NONE,
            GLib.OptionArg.STRING,
            _("Open a section: %s") % ", ".join(PAGE_IDS),
            "PAGE",
        )
        self.add_main_option(
            "version", 0, GLib.OptionFlags.NONE, GLib.OptionArg.NONE, _("Show the version"), None
        )

    def do_handle_local_options(self, options):
        if options.contains("version"):
            print(f"spicer82-appearance {__version__}")
            return 0
        page = options.lookup_value("page", GLib.VariantType.new("s"))
        if page is not None and page.get_string() not in PAGE_IDS:
            print(_("Unknown section: %s") % page.get_string(), file=sys.stderr)
            return 2
        return -1

    def do_command_line(self, command_line):
        options = command_line.get_options_dict().end().unpack()
        page = options.get("page")
        self.activate()
        if page:
            self._window.show_page(page)
        return 0

    def do_activate(self):
        if self._window is None:
            self._window = MainWindow(self)
        self._window.present()


def main(argv=None, localedir=None):
    gettext.bindtextdomain(GETTEXT_DOMAIN, localedir)
    gettext.textdomain(GETTEXT_DOMAIN)
    return Application().run(sys.argv if argv is None else argv)
