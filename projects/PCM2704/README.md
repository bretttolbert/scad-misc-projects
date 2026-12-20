# PCM2704 Mounts

# About

OpenSCAD mounts and enclosure parts for a PCM2704 project.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Banana Pi Zero Bottom

Enclosure bottom with board studs and openings for ports and controls. [Source](src/scad/banana_pi_zero_mount_bottom.scad).

<!-- screenshot:banana_pi_zero_mount_bottom -->
![Banana Pi Zero mount bottom](screenshots/banana_pi_zero_mount_bottom.png)

## Banana Pi Zero Top

Enclosure top with display openings and mounting studs. [Source](src/scad/banana_pi_zero_mount_top.scad).

<!-- screenshot:banana_pi_zero_mount_top -->
![Banana Pi Zero mount top](screenshots/banana_pi_zero_mount_top.png)

## PCM2704 Bottom

Mounting enclosure with USB and audio connector openings. [Source](src/scad/PCM2704_mount_bottom.scad).

<!-- screenshot:PCM2704_mount_bottom -->
![PCM2704 mount bottom](screenshots/PCM2704_mount_bottom.png)

## PCM2704 Top

Matching top cover and board mounting studs. [Source](src/scad/PCM2704_mount_top.scad).

<!-- screenshot:PCM2704_mount_top -->
![PCM2704 mount top](screenshots/PCM2704_mount_top.png)

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export all four parts to `out/`, or `make out/PCM2704_mount_bottom.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
