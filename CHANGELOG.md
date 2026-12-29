# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow
[Semantic Versioning](https://semver.org/). Product releases are tagged `vX.Y.Z`;
spices released on their own are tagged `<id>-vX.Y.Z` (see CONTRIBUTING.md).

## [Unreleased]

### Added

- Monorepo foundation: Spicer82 Appearance app skeleton (XApp window with the Modes,
  Theme, Components and Backup sections), Makefile and tools, ESLint, ruff, ShellCheck,
  gjs and Python tests, gettext with Brazilian Portuguese, meson build and CI.

### Fixed

- `make install`, `uninstall`, `reload` and `pot` stop with an error when `SPICE` is unknown or is
  not a valid UUID, instead of reporting success or touching other folders.
