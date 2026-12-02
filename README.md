# Spicer82

**Modern desktop for Cinnamon**, by [OITO2](https://oito2.com).

![Cinnamon](https://img.shields.io/badge/cinnamon-6.8%2B-informational) ![License](https://img.shields.io/badge/license-GPL--3.0--or--later-blue) [![CI](https://github.com/oito2/spicer82/actions/workflows/ci.yml/badge.svg)](https://github.com/oito2/spicer82/actions/workflows/ci.yml)

🌐 **Language:** English · [Português](docs/pt-br/leiame.md)

> **Status:** early development. Nothing here is ready to use yet; the first release (0.1) is planned for Fedora 45 Cinnamon.

## Overview

Spicer82 modernizes **Cinnamon 6.8+** without forking it: a theme, applets, extensions and one app that applies them. It works on both X11 and Wayland sessions.

**Spicer82 Appearance** switches the desktop between ready-made modes:

| Mode | Layout |
|---|---|
| **Classic** | Panel attached to the bottom of the screen. |
| **Modern** | Floating bottom panel that attaches when a window is maximized. |
| **Elegant** | Top bar and a dock. |
| **Side** | Vertical panel on the left. |

The app can also take a backup of the current desktop and restore the original one.

## Components

| Component | Kind | ID | Planned for |
|---|---|---|---|
| Spicer82 Appearance | App (Python, GTK 3, XApp) | `com.oito2.Spicer82.Appearance` | 0.1 |
| Spicer82 Theme | Cinnamon and GTK theme, light and dark | `Spicer82` | 0.1 |
| Spicer82 Menu | Applet with 6 menu types | `spicer82-menu@oito2` | 0.1 |
| Spicer82 Panels | Extension that restyles the native panels when a window is maximized | `spicer82-panels@oito2` | 0.1 |
| Spicer82 Dock | Extension, a floating dock | `spicer82-dock@oito2` | 0.1 |
| Spicer82 Workspaces | Workspace overview | `spicer82-workspaces@oito2` | 0.2 |
| Spicer82 Sidebar | Side panel with quick settings, media and notifications | `spicer82-sidebar@oito2` | 0.2 |

Each applet and extension also stays publishable on its own in [Cinnamon Spices](https://cinnamon-spices.linuxmint.com).

## Repository layout

```
app/          Spicer82 Appearance (Python package, launcher, desktop and AppStream files)
theme/        Spicer82 Theme
spices/       applets/ and extensions/, each in the exact Cinnamon Spices folder format
layouts/      Desktop modes, as JSON
po/           Translations of the app (gettext domain "spicer82")
tests/        gjs runner for the spices, Python tests for the app
tools/        Install, reload, validate and translation scripts used by the Makefile
packaging/    RPM packaging (COPR)
```

## Development

The short version:

```bash
make help                              # list the targets
make lint test validate                # what CI runs
make install                           # install the app in ~/.local
make install SPICE=<uuid>              # install one applet or extension for the current user
make reload SPICE=<uuid>               # reload it in the running Cinnamon
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for the setup, the conventions and how releases are tagged.

## License

[GPL-3.0-or-later](LICENSE). Third-party work used in Spicer82 is listed in [CREDITS.md](CREDITS.md).

Spicer82 is an independent project by OITO2. It is not affiliated with or endorsed by the Linux Mint project.
