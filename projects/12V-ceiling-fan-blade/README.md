# 12V Ceiling Fan Blade

# About

OpenSCAD model for a 12V ceiling fan blade and mounting bracket.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Ceiling Fan Blade

Replacement blade with its integral mounting bracket and coupler. [Source](src/scad/12V-ceiling_fan_blade.scad).

<!-- screenshot:ceiling_fan_blade -->
![12V ceiling fan blade](screenshots/ceiling_fan_blade.png)

## Links

- https://www.printables.com/model/1795250-replacement-blades-for-12v-ceiling-fan-tent-fan

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export all parts to `out/`, or `make out/ceiling_fan_blade.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
