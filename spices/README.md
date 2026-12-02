# Spices

Applets and extensions of Spicer82, each in the exact folder format of the Cinnamon Spices
repositories, so the folder can be copied as-is into a pull request there:

```
spices/applets/<uuid>/
├── info.json
├── screenshot.png
├── README.md
└── files/<uuid>/          # what Cinnamon installs: metadata.json, applet.js, po/ ...
```

Extensions follow the same layout under `spices/extensions/`. A spice must not use anything outside its
own folder. Install one for testing with `make install SPICE=<uuid>`.
