"""Components section. Placeholder until phase 1."""

import gettext

from gi.repository import Gtk

_ = gettext.gettext


def build():
    label = Gtk.Label(label=_("Components: coming soon."))
    label.get_style_context().add_class("dim-label")
    return label
