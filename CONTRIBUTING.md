# Contributing to Spicer82

🌐 **Language:** English · [Português](docs/pt-br/contribuindo.md)

Thanks for considering a contribution. This document covers how to set up, check and test the project, what a pull request needs, and how releases are tagged.

By participating in this project you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Before you start

For anything beyond a small fix (a new desktop mode, a new menu type, a new dependency), open an issue first to discuss the approach.

## Development setup

Spicer82 targets **Cinnamon 6.8+**. Day-to-day development happens on **Linux Mint 27**, and every version is also tested on **Fedora 45 Cinnamon** before it is closed, in both X11 and Wayland sessions. If you would rather not change your own desktop, a virtual machine with 3D acceleration works well; take a snapshot of a clean install before you start.

On the machine where you edit and run the checks:

- Python 3.12+ with PyGObject, GTK 3 and the XApp introspection data (`python3-gi`, `gir1.2-gtk-3.0` and `gir1.2-xapp-1.0` on Linux Mint; `python3-gobject`, `gtk3` and `xapps` on Fedora).
- `gjs`, GNU gettext and Node.js (ESLint).
- [ruff](https://docs.astral.sh/ruff/) (the Makefile falls back to `pipx run ruff`), ShellCheck and shfmt.
- Optional: `desktop-file-utils` and `appstream`, which `make validate` uses when present.

Then run:

```bash
npm ci                  # ESLint, the only Node.js tooling
make lint test validate
```

To try a change on your own Cinnamon, run `make install`. For a VM, clone the repository there and run `make install`, or push the working tree with `SPICER82_VM=user@host tools/sync-vm.sh`.

## Make targets

| Target | What it does |
|---|---|
| `make install` / `make uninstall` | The app in `~/.local`; with `SPICE=<uuid>`, one applet or extension in `~/.local/share/cinnamon` |
| `make reload SPICE=<uuid>` / `make reload-theme` | Reload a spice or the theme in the running Cinnamon (D-Bus `org.Cinnamon`) |
| `make settings [SPICE=<uuid>]` | Open the spice settings, or the app |
| `make run` | Run the app from the source tree |
| `make logs` | Follow Cinnamon's log |
| `make pot [SPICE=<uuid>]` | Update the translation template and merge the `.po` files |
| `make lint` / `make format` | ESLint, ruff, ShellCheck and shfmt |
| `make test` | gjs tests (`tests/**/*.test.js`) and Python tests (`tests/python`) |
| `make validate` | JSON, translations, desktop and AppStream files |

## Code rules

- **Spices are self-contained.** An applet or extension must not depend on anything outside its folder in `spices/`, so it can still be published alone in Cinnamon Spices. UUIDs end in `@oito2`.
- **Translations.** The app uses the gettext domain `spicer82`. Each spice uses its own UUID as its domain. User-visible names of features (modes, menu types, sections) are descriptive and translatable.
- **Licenses.** Spicer82 is GPL-3.0-or-later. Only adapt code whose license is compatible, keep its copyright notices and add it to [CREDITS.md](CREDITS.md). Projects with incompatible licenses (for example, GPL-2.0-only) may serve as inspiration for behaviour, but their code must not be copied.
- **Style.** JavaScript follows ESLint (`eslint.config.mjs`), Python follows ruff (`pyproject.toml`) and shell scripts follow ShellCheck and shfmt. `.editorconfig` sets the indentation.

## Commits and pull requests

- Branches: `feat/<scope>`, `fix/<scope>`, `docs/…`, `chore/…`, `refactor/…`.
- Commits follow [Conventional Commits](https://www.conventionalcommits.org/). The scope starts with the component: `appearance`, `theme`, `menu`, `panels`, `dock`, `workspaces`, `sidebar`, `layouts`, `tools`, `ci`. For example: `feat(menu/search): add keyboard navigation`.
- A pull request needs green CI. It is squash-merged into `main`, which must always install.
- Update `CHANGELOG.md` under **Unreleased** for any change a user would notice.

## Versions and tags

- **Product:** each release of the whole set gets a `vX.Y.Z` tag. The `.deb` and `.rpm` packages are built from these tags and served from a signed apt/dnf repository on GitHub Pages. The first one is `v1.0.0`; milestones 0.1 to 0.7 are internal and are not published.
- **Component:** when an applet or extension is released on its own in Cinnamon Spices, it also gets a tag with its ID: `<id>-vX.Y.Z`, for example `spicer82-menu-v1.0.0`.
- Versions follow [SemVer](https://semver.org). A spice's version is the `version` field of its `metadata.json`.
