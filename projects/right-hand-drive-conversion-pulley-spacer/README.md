# Right-Hand-Drive (RHD) Conversion Pulley Spacer

# About

OpenSCAD model for a pulley mounting spacer with a center bore and six mounting holes. The current dimensions are defined in millimeters in `PARAMS_V1`.

This spacer was needed to make a right-hand-drive conversion kit work on my Mom's Honda CR-V for her USPS rural mail delivery route.

The model source is [`src/scad/RHDConversionPulleySpacer.scad`](src/scad/RHDConversionPulleySpacer.scad), which renders the 3D solid defined by the `mounting_ring()` module.

## Design and Verification

Set `SHOW_2D_PROJECTION` to `true` in the OpenSCAD source to generate a 2D projection of the spacer. This projection was exported as an [SVG](doc/RHDConversionPulleySpacer_V1.svg), then converted to a [PDF](doc/RHDConversionPulleySpacer_V1.pdf) at scale. The PDF was printed and used to verify the model dimensions remotely before the part was printed and shipped.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Pulley Spacer

Mounting ring with center bore and six mounting holes. [Source: mounting_ring](src/scad/RHDConversionPulleySpacer.scad).

<!-- screenshot:pulley_spacer -->
![Right-hand-drive conversion pulley spacer](screenshots/pulley_spacer.png)

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export all parts to `out/`, or `make out/pulley_spacer.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
