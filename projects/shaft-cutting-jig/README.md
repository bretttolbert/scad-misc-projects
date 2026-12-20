# Shaft Cutting Jig

# About

OpenSCAD model for supporting an 8 mm rod in a vise while cutting it. The current design uses a 50 mm rod support length and a 50 mm section to fill the vise.

The model source is [`shaft_cutting_jig.scad`](shaft_cutting_jig.scad). Adjust the dimensions near the top of the file to suit the rod and vise.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Shaft Cutting Jig

Supports the rod and fills the vise. [Source](shaft_cutting_jig.scad).

<!-- screenshot:shaft_cutting_jig -->
![Shaft cutting jig](screenshots/shaft_cutting_jig.png)

## Links

- https://www.printables.com/model/1757252-jig-for-cutting-8mm-shafts

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export every part to `out/`, or `make out/shaft_cutting_jig.stl` for this part.
Open [main.scad](src/scad/main.scad) to select `parts`, `layout`, and `action`.
Run `make screenshots` to update the default layout, part previews, and README galleries.
Camera settings are in [screenshots.conf](screenshots.conf).
