# Folding Knife (frame lock) Blade Mod

# About

Derived from [Folding Knife Frame Lock Kizer Begleiter by fumbucker](https://www.thingiverse.com/thing:2590320/files)

## Original files (resources; only blade is modified)

- [blade.stl](./src/resources/blade.stl)
- [handle.stl](./src/resources/handle.stl)
- [pin.stl](./src/resources/pin.stl)

## Modifications (output)

- `src/scad/blade_mod.scad` - Moves the hole 1 mm forward on the Y axis to get a tighter lock and eliminate blade wiggle. The rendered model is in `out/blade_mod.stl`.

I used an M5x16mm bolt & nut instead of the printed pin. I also glued washers on either side of the blade.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Modified Blade

Moves the pivot hole forward for a tighter frame lock. [Source](src/scad/blade_mod.scad).

<!-- screenshot:blade_mod -->
![Modified folding knife blade](screenshots/blade_mod.png)

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE). Original model attribution is listed above.

# Development

Run `make` to export all parts to `out/`, or `make out/blade_mod.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
