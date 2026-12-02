"""Theme section. Placeholder until stage 13."""

import gettext

from gi.repository import Gtk

_ = gettext.gettext


def build():
    label = Gtk.Label(label=_("Theme: coming soon."))
    label.get_style_context().add_class("dim-label")
    return label
