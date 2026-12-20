# Bolt Handle Dexterity Trainer

# About

Parametric OpenSCAD set of bolt-handle nuts for practicing fine-motor control.
The layout contains nine combinations of handle length and width. Each piece is labeled with its calculated length and width, making it possible to progress through progressively more difficult grips. Longer handles increase resistance from thread friction, while narrower widths reduce leverage and make turning more difficult.

## Possible Applications

The different handle sizes provide a graded way to practice gripping and turning a threaded part. Possible uses include:

- Practicing thumb-and-forefinger pinching, twisting, and rotational dexterity.
- Fine-motor coordination exercises, progressing between the nine handle sizes.
- A supervised physical or occupational therapy rehab activity when recommended by a clinician.

This is a practice aid, not a medical device or a substitute for professional therapy guidance.

Open `src/scad/BoltHandleDexterityTrainer.scad` to adjust the trainer sizes, spacing, bolt dimensions, and view. The model reuses the bolt-handle geometry from the neighboring project.

- A compression spring may be added to increase resistance. As a starting-point suggestion, use a spring with 2.0 mm wire diameter, 18 mm outer diameter, and 100 mm free length; check that it fits your assembly and desired resistance.
- Alternatively beeswax or rosin may be used to increase resistance.

# Layout

<!-- screenshots:start -->
![All parts](screenshots/layout.png?v=2)
<!-- screenshots:end -->

# Parts

## Inner Handle

Threaded inner bolt-handle grip. [Source: bolt_handle_inner](../bolt-handle/src/scad/BoltHandle.scad).

<!-- screenshot:handle_inner -->
![Inner handle](screenshots/handle_inner.png)

## Outer Handle

Labeled outer bolt-handle shell, oriented for printing. [Source: bolt_handle_outer](../bolt-handle/src/scad/BoltHandle.scad).

<!-- screenshot:handle_outer -->
![Outer handle](screenshots/handle_outer.png)

## Nut 1 / 1

Short length, narrow width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_1_1 -->
![Nut 1 / 1](screenshots/nut_1_1.png)

## Nut 1 / 2

Short length, medium width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_1_2 -->
![Nut 1 / 2](screenshots/nut_1_2.png)

## Nut 1 / 3

Short length, wide width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_1_3 -->
![Nut 1 / 3](screenshots/nut_1_3.png)

## Nut 2 / 1

Medium length, narrow width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_2_1 -->
![Nut 2 / 1](screenshots/nut_2_1.png)

## Nut 2 / 2

Medium length, medium width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_2_2 -->
![Nut 2 / 2](screenshots/nut_2_2.png)

## Nut 2 / 3

Medium length, wide width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_2_3 -->
![Nut 2 / 3](screenshots/nut_2_3.png)

## Nut 3 / 1

Long length, narrow width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_3_1 -->
![Nut 3 / 1](screenshots/nut_3_1.png)

## Nut 3 / 2

Long length, medium width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_3_2 -->
![Nut 3 / 2](screenshots/nut_3_2.png)

## Nut 3 / 3

Long length, wide width. [Source: dexterity_trainer_nut](src/scad/BoltHandleDexterityTrainer.scad).

<!-- screenshot:nut_3_3 -->
![Nut 3 / 3](screenshots/nut_3_3.png)

# License

Licensed under the GNU General Public License v3.0. See [LICENSE](../../LICENSE).

# Development

Run `make` to export all eleven parts to `out/`, or `make out/nut_2_3.stl` for one part.
Select `parts`, `layout`, and `action` in [main.scad](src/scad/main.scad); dimensions remain in [BoltHandleDexterityTrainer.scad](src/scad/BoltHandleDexterityTrainer.scad).
Run `make screenshots` to update previews and galleries; edit [screenshots.conf](screenshots.conf) for camera settings.
