# Drumsticks Holder

# About

OpenSCAD model for the bottom insert of a drumstick holder made with 3-inch Schedule 40 PVC. The insert has a 6 mm outer ring and a raised sleeve sized to a measured 77.37 mm pipe inside diameter.

The model source is [`src/scad/drumsticks_holder_bottom.scad`](src/scad/drumsticks_holder_bottom.scad).

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Bottom Insert

Ring and raised sleeve that fit the PVC drumstick holder. [Source](src/scad/drumsticks_holder_bottom.scad).

<!-- screenshot:drumsticks_holder_bottom -->
![Drumsticks holder bottom insert](screenshots/drumsticks_holder_bottom.png)

## In Use

![Drumsticks stored in the holder](img/PXL_20260730_113656491.jpg)

![Bottom of the holder](img/PXL_20260730_113704530.jpg)

## Links

- https://www.printables.com/model/1795244-3d-printed-plug-for-drumsticks-holder-made-from-3

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export all parts to `out/`, or `make out/drumsticks_holder_bottom.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
