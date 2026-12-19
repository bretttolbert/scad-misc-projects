# Right-Hand-Drive (RHD) Conversion Pulley Spacer

OpenSCAD model for a pulley mounting spacer with a center bore and six mounting holes. The current dimensions are defined in millimeters in `PARAMS_V1`.

This spacer was needed to make a right-hand-drive conversion kit work on my Mom's Honda CR-V for her USPS rural mail delivery route.

The model source is [`src/scad/RHDConversionPulleySpacer.scad`](src/scad/RHDConversionPulleySpacer.scad). Its top-level output is a 2D projection of the mounting ring; the `mounting_ring()` module defines the 3D solid.

## Screenshot

![Right-hand-drive conversion pulley spacer](screenshots/RHDConversionPulleySpacer.png)