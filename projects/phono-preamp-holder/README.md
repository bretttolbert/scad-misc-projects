# Phono Preamp Holder

# About

OpenSCAD design for a two-pocket holder for a phono preamp and a separate switch. The pockets are sized for footprints of 142.5 x 72 mm and 95 x 104 mm, respectively, with a raised retaining lip along one edge.

The model is [`src/scad/phono-preamp-holder.scad`](src/scad/phono-preamp-holder.scad). STL and 3MF exports are in `out/`.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Preamp Holder

Two-pocket mounting tray with a retaining lip. [Source](src/scad/phono-preamp-holder.scad).

<!-- screenshot:phono_preamp_holder -->
![Phono preamp and switch holder](screenshots/phono_preamp_holder.png)

## Printed Part

![Printed phono preamp holder](img/PXL_20260730_104601373.jpg)

## Installed

![Phono preamp and switch installed in the holder](img/PXL_20260730_104809981.jpg)

## Links

- https://www.printables.com/model/1795238-preamp-and-input-switch-holder

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export all parts to `out/`, or `make out/phono_preamp_holder.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
