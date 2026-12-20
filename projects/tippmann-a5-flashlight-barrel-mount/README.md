# Flashlight mount for paintball gun barrel

# About

- Designed for Tippmann A5 standard barrel and S&W M&P 12 flashlight
- Derived from ["Double pipe clamp for 12mm" by clem38](https://www.thingiverse.com/thing:2752933)

## Materials

- #6-32 X 1-1/2in machine screws from Lowe's (cut to length with Dremel)
- PLA or TPU filament

## Versions

- v1.4 [Latest]: Made tube holes smaller (identical to v1.1)
- v1.3 : Made tube holes smaller but they're still too large (at least with TPU)
- v1.2 : Got nut hole size right. Made the tube holes too large
- v1.1 : Nut hole too small, soldering iron required to install nuts

I've successfully printed v1.4 in both TPU and PLA. Both prints turned out pretty well but I think I prefer the PLA one. It seems more secure whereas the TPU one is a bit looser and allows some movement. The advantage of the TPU one, on the other hand, is that it could flex to accommodate a bigger flashlight. I printed both at 15% infill.
# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout2.png)
<!-- screenshots:end -->

# Parts

## Front Half

Positive-Y half of the split barrel and flashlight clamp. [Source: split_tube_holder_block](src/scad/tippmann_a5_flashlight_barrel_mount.scad).

<!-- screenshot:front_half -->
![Front clamp half](screenshots/front_half.png)

## Back Half

Negative-Y half of the clamp with matching fastening holes. [Source: split_tube_holder_block](src/scad/tippmann_a5_flashlight_barrel_mount.scad).

<!-- screenshot:back_half -->
![Back clamp half](screenshots/back_half.png)

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE). Original model attribution is listed above.

# Development

Run `make` to export both parts to `out/`, or `make out/front_half.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
