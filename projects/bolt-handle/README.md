# Bolt Handle

# About

Parametric OpenSCAD bolt-handle library and example for adding a removable grip to a bolt. The example includes printable inner and outer handle parts, fastener clearances, and configurable labeling.

`src/scad/BoltHandle.scad` provides reusable modules; open `src/scad/BoltHandleExample.scad` to configure the model and choose a print or assembly view.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png)
<!-- screenshots:end -->

# Parts

## Inner Handle

Threaded inner grip with mounting-screw holes. [Source: bolt_handle_inner](src/scad/BoltHandle.scad).

<!-- screenshot:handle_inner -->
![Inner handle](screenshots/handle_inner.png)

## Outer Handle

Labeled outer shell that captures the bolt head, oriented for printing. [Source: bolt_handle_outer](src/scad/BoltHandle.scad).

<!-- screenshot:handle_outer -->
![Outer handle](screenshots/handle_outer.png)

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export both parts to `out/`, or `make out/handle_inner.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad); dimensions remain in [BoltHandleExample.scad](src/scad/BoltHandleExample.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
