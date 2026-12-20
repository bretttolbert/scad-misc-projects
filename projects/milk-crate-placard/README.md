# Milk Crate Placard

# About

Parametric placard and threaded retainer for a milk crate's diamond-shaped opening. The default placard measures 100 by 61.8 mm and uses an M18 x 2.5 threaded retainer.

![Milk crate](img/milk_crate.jpg)

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Placard

Placard with a stepped insert and threaded bore.

<!-- screenshot:placard -->
![Placard](screenshots/placard.png)

## Retainer

Threaded retainer with a notched grip.

<!-- screenshot:retainer -->
![Retainer](screenshots/retainer.png)

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

OpenSCAD and [BOSL2](https://github.com/BelfrySCAD/BOSL2) are required.
Run `make` to export both parts to `out/`, or `make out/placard.stl` or `make out/retainer.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
