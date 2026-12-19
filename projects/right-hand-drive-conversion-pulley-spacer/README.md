# Right-Hand-Drive (RHD) Conversion Pulley Spacer

OpenSCAD model for a pulley mounting spacer with a center bore and six mounting holes. The current dimensions are defined in millimeters in `PARAMS_V1`.

This spacer was needed to make a right-hand-drive conversion kit work on my Mom's Honda CR-V for her USPS rural mail delivery route.

The model source is [`src/scad/RHDConversionPulleySpacer.scad`](src/scad/RHDConversionPulleySpacer.scad), which renders the 3D solid defined by the `mounting_ring()` module.

## Design and Verification

Set `SHOW_2D_PROJECTION` to `true` in the OpenSCAD source to generate a 2D projection of the spacer. This projection was exported as an [SVG](doc/RHDConversionPulleySpacer_V1.svg), then converted to a [PDF](doc/RHDConversionPulleySpacer_V1.pdf) at scale. The PDF was printed and used to verify the model dimensions remotely before the part was printed and shipped.

## Screenshot

![Right-hand-drive conversion pulley spacer](screenshots/RHDConversionPulleySpacer.png)