# Glencairn Whisky Glass Cover (Maker's Mark)

# About

OpenSCAD cover for a Glencairn whisky glass with Maker's Mark logo (projected from SVG file). Print with TPU filament.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Maker's Mark Glass Cover

Flexible cover with a sealing trench and raised Maker's Mark artwork. [Source](src/scad/whisky-glass-cover-mm.scad).

<!-- screenshot:whisky_glass_cover_mm -->
![Glencairn whisky glass cover with Maker's Mark logo](screenshots/whisky_glass_cover_mm.png)

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../../LICENSE).

# Development

Run `make` to export all parts to `out/`, or `make out/whisky_glass_cover_mm.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
