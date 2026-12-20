# OpenSCAD Miscellaneous Projects

This repository contains miscellaneous OpenSCAD projects of mine that do not have their own repositories.

## Projects

### Original projects with their own external repositories

- [scad-phone-holder-magnet](https://github.com/bretttolbert/scad-phone-holder-magnet)  
  ![Phone holder magnet](screenshots/scad-phone-holder-magnet.png)

### Original projects in this repository

- [12V Ceiling Fan Blade](projects/12V-ceiling-fan-blade/)  
<!-- screenshots:start projects/12V-ceiling-fan-blade -->
![All parts](projects/12V-ceiling-fan-blade/screenshots/layout.png)
<!-- screenshots:end projects/12V-ceiling-fan-blade -->

- [Bolt Handle](projects/bolt-handle/)
<!-- screenshots:start projects/bolt-handle -->
![All parts](projects/bolt-handle/screenshots/layout.png)
<!-- screenshots:end projects/bolt-handle -->

- [Bolt Handle Dexterity Trainer](projects/bolt-handle-dexterity-trainer/)
<!-- screenshots:start projects/bolt-handle-dexterity-trainer -->
![All parts](projects/bolt-handle-dexterity-trainer/screenshots/layout2.png)
<!-- screenshots:end projects/bolt-handle-dexterity-trainer -->

- [Fan Can Holder](projects/fan-can-holder/)
<!-- screenshots:start projects/fan-can-holder -->
![All parts](projects/fan-can-holder/screenshots/layout.png)
<!-- screenshots:end projects/fan-can-holder -->

- [Glencairn Whisky Glass Covers](projects/glencairn-whisky-glass-cover/)
<!-- screenshots:start projects/glencairn-whisky-glass-cover/whisky-glass-cover -->
![All parts](projects/glencairn-whisky-glass-cover/whisky-glass-cover/screenshots/layout.png)
<!-- screenshots:end projects/glencairn-whisky-glass-cover/whisky-glass-cover -->
<!-- screenshots:start projects/glencairn-whisky-glass-cover/whisky-glass-cover-mm -->
![All parts](projects/glencairn-whisky-glass-cover/whisky-glass-cover-mm/screenshots/layout.png)
<!-- screenshots:end projects/glencairn-whisky-glass-cover/whisky-glass-cover-mm -->

- [Milk Crate Placard](projects/milk-crate-placard/)
<!-- screenshots:start projects/milk-crate-placard -->
![All parts](projects/milk-crate-placard/screenshots/layout.png)
<!-- screenshots:end projects/milk-crate-placard -->

- [PCM2704 Mounts](projects/PCM2704/)  
<!-- screenshots:start projects/PCM2704 -->
![All parts](projects/PCM2704/screenshots/layout.png)
<!-- screenshots:end projects/PCM2704 -->

- [Phono Preamp Holder](projects/phono-preamp-holder/)
<!-- screenshots:start projects/phono-preamp-holder -->
![All parts](projects/phono-preamp-holder/screenshots/layout.png)
<!-- screenshots:end projects/phono-preamp-holder -->

- [Right-Hand-Drive Conversion Pulley Spacer](projects/right-hand-drive-conversion-pulley-spacer/)
<!-- screenshots:start projects/right-hand-drive-conversion-pulley-spacer -->
![All parts](projects/right-hand-drive-conversion-pulley-spacer/screenshots/layout.png)
<!-- screenshots:end projects/right-hand-drive-conversion-pulley-spacer -->

- [Tippmann A5 Flashlight Barrel Mount](projects/tippmann-a5-flashlight-barrel-mount/)  
<!-- screenshots:start projects/tippmann-a5-flashlight-barrel-mount -->
![All parts](projects/tippmann-a5-flashlight-barrel-mount/screenshots/layout2.png)
<!-- screenshots:end projects/tippmann-a5-flashlight-barrel-mount -->

- [SVG Magnets](projects/svg-magnets/)
<!-- screenshots:start projects/svg-magnets/starbucks/starbucks-workers-united-siren -->
![All parts](projects/svg-magnets/starbucks/starbucks-workers-united-siren/screenshots/layout.png)
<!-- screenshots:end projects/svg-magnets/starbucks/starbucks-workers-united-siren -->
<!-- screenshots:start projects/svg-magnets/starbucks/starbucks-workers-united-skeleton -->
![All parts](projects/svg-magnets/starbucks/starbucks-workers-united-skeleton/screenshots/layout.png)
<!-- screenshots:end projects/svg-magnets/starbucks/starbucks-workers-united-skeleton -->

- [Drumsticks Holder](projects/drumsticks-holder/)
<!-- screenshots:start projects/drumsticks-holder -->
![All parts](projects/drumsticks-holder/screenshots/layout.png)
<!-- screenshots:end projects/drumsticks-holder -->

- [Shaft Cutting Jig](projects/shaft-cutting-jig/)
<!-- screenshots:start projects/shaft-cutting-jig -->
![All parts](projects/shaft-cutting-jig/screenshots/layout.png)
<!-- screenshots:end projects/shaft-cutting-jig -->

- [Guitar Stand Protective Cover](projects/guitar-stand-protective-cover/)
<!-- screenshots:start projects/guitar-stand-protective-cover -->
![All parts](projects/guitar-stand-protective-cover/screenshots/layout.png)
<!-- screenshots:end projects/guitar-stand-protective-cover -->

### Non-original projects (mods)

- [Folding Knife Frame Lock (Modified)](projects/folding-knife-frame-lock-mod/)
<!-- screenshots:start projects/folding-knife-frame-lock-mod -->
![All parts](projects/folding-knife-frame-lock-mod/screenshots/layout.png)
<!-- screenshots:end projects/folding-knife-frame-lock-mod -->


## Development

OpenSCAD is required; the fan/can holder and milk crate placard also require [BOSL2](https://github.com/BelfrySCAD/BOSL2) in the OpenSCAD library path.

Run `make` (or `make -j4`) at the repository root to export every part of every leaf project to that project's `out/` directory. Nested cover and SVG-magnet projects are discovered recursively. Run `make projects/bolt-handle` to build one project, or `make -C projects/bolt-handle out/handle_inner.stl` to build one part. `make clean` removes generated `out/` directories.

Each leaf project has a [main.scad entrypoint](projects/bolt-handle/src/scad/main.scad) defining `PARTS`, `LAYOUTS`, and `ACTIONS`. `parts` defaults to all parts; `layout` defaults to `"default"` (also selected by `""`). A single part ignores `layout`. `action` defaults to `"render"`.

Query metadata with:

```sh
openscad --export-format=echo -o - \
  -D 'action="echovars"' -D 'echovars=["ACTIONS","LAYOUTS","PARTS"]' \
  projects/bolt-handle/src/scad/main.scad
```

The `echovars` action also accepts `action`, `layout`, `parts`, and `echovars`.

### Screenshots

Run `make screenshots` to update all projects, or `make -C projects/bolt-handle screenshots` for one. A full run renders all defined parts in the default layout to `screenshots/layout.png` (or the `layout_image` filename in the project's `screenshots.conf`), then each part to `screenshots/<part>.png`. Leaf READMEs show the layout and every part; ancestor READMEs show only each project's layout.

The [screenshot script](dev/scripts/update_screenshots.sh) accepts `-p DIR` to select a leaf project, `-w NUM` and `-H NUM` for image dimensions, and `-c FILE` or `-o DIR` overrides when `-p` is provided. Pass part names to update only matching previews without changing README galleries:

```sh
./dev/scripts/update_screenshots.sh -p projects/bolt-handle handle_inner
```

Camera settings live in each project's `screenshots.conf`, using `part_<part>` and optional `part_layout` variables. Unconfigured cameras fit and center the model automatically. The script discovers parts from OpenSCAD, not from the camera config. `OPENSCAD` can override the executable for both make and the script.

Multi-part layout images use OpenCSG preview so separate printable pieces do not require an expensive combined CGAL union. Set `layout_render=true` in a project's camera config to fully render its layout when preview surfaces have artifacts (as for the fan/can holder). Individual part images and STL exports use full geometry rendering.

PNG rendering needs a graphical display. On headless Linux, run `xvfb-run -a make screenshots`. Full runs maintain `screenshots:start` / `screenshots:end` gallery markers and `screenshot:<part>` image markers while preserving surrounding README text.

## License

See [LICENSE](LICENSE) for the GNU General Public License v3.0 terms.
