# Packaging

The `.deb` and `.rpm` packages arrive with milestone 0.1, as CI artifacts for testing. They will be
built with nfpm from the root `meson.build` and will install the app, the theme, the Cinnamon
`.styles` file and the spices.

From release 1.0 on, both are served from a signed apt/dnf repository on GitHub Pages.
