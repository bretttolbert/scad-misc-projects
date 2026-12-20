# Fan Can Holder

# About

OpenSCAD design for a chair-arm-mounted holder for a beer can or a portable misting fan. The project includes a cylindrical sleeve designed to fit a standard 355ml beer can and a can-sized insert designed to fit the handle of a personal misting fan.

The model source is [`src/scad/fan_holder.scad`](src/scad/fan_holder.scad) and uses the BOSL2 library for screw geometry.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Sleeve

Can-sized insert with a rectangular pocket for the fan handle. [Source: Sleeve](src/scad/fan_holder.scad).

<!-- screenshot:sleeve -->
![Fan sleeve](screenshots/sleeve.png)

## Coupler

Threaded cylindrical holder that screws into the mounting base. [Source: SleeveHolderCoupler](src/scad/fan_holder.scad).

<!-- screenshot:coupler -->
![Threaded coupler](screenshots/coupler.png)

## Base

Chair-arm mounting plate with a threaded coupler socket and corner-screw holes. [Source: SleeveHolderBase](src/scad/fan_holder.scad).

<!-- screenshot:base -->
![Mounting base](screenshots/base.png)

## Corner Clip

One retaining clip; print four copies for the chair-arm mount. [Source: SleeveHolderCornerClip](src/scad/fan_holder.scad).

<!-- screenshot:corner_clip -->
![Corner clip](screenshots/corner_clip.png)

## In Use

![Portable fan mounted in the holder on a chair arm](img/PXL_20260726_212516187.jpg)

## Links

- https://www.printables.com/model/1792076-fancan-holder

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export all four parts to `out/`, or `make out/coupler.stl` for one part. OpenSCAD and BOSL2 are required.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
