# Six-key MX fidget keychain | 2 × 3

[Printables photos and makes](https://www.printables.com/model/1985948-six-key-mechanical-keyboard-fidget-keychain-2x3-mx) · [Download v1.0.0](https://github.com/spa-tech/mx-fidget-keychain/releases/tag/v1.0.0) · [STLs](stl/) · [OpenSCAD source](src/six-key-mx.scad)

Turn six spare mechanical switches and six 1U keycaps into a pocket-sized fidget. Mix clicky, tactile and linear switches, or give each row a different feel. A removable bottom covers the pins. The only extra hardware is a split ring or cord if you want to carry it on keys.

![Assembled housing with example keycaps](images/assembly.png)

## What to print

Already have the original frame? Print **cover.stl only**. This release keeps the switch plate, eyelet and frame unchanged. The replacement lid has four revised catches and six short guides to reduce movement in both directions. The outside stays flat.

For a new build, start with the coupon. All files use millimetres and are oriented for the bed. Keep scale at 100%.

| Part | Position on bed | PLA | Estimate |
|---|---|---:|---:|
| coupon.stl | Raised dots up | 1.79 g | 8 min |
| frame.stl | Switch face down, open cavity up | 8.93 g | 35 min |
| cover.stl | Flat outside down, catches up | 8.95 g | 23 min |

Estimates use PrusaSlicer 2.9.8, CORE One / One+ 0.4 mm, 0.15 mm STRUCTURAL and Prusament PLA. Use 0.15 mm for both the first and remaining layers, four perimeters, solid rectilinear infill and no supports. The thin parts use about 18 g together. Match temperature and cooling to your filament. For PETG use the corresponding material and sheet presets and repeat the fit test. Keep seams off the raised catches and guides.

## Choose the switch fit

Insert a switch from the smooth side of the coupon, pins toward the dots. One dot marks 14.0 mm, two mark 14.2 mm and three mark 14.4 mm. Start small. The flange should sit flat and both clips should spring out. Squeeze the clips to remove. Try a second switch before committing.

The supplied frame uses 14.0 mm. To change it, open six-key-mx.scad in OpenSCAD, set opening to the winning size, choose frame for part, render with F6 and export STL. If the clips cannot clear the ledge despite an easy sliding fit, try plate = 1.35 instead of 1.50 and reprint the coupon. For vertical switch play try 1.65. Keep pitch unchanged.

## Assembly

![Frame and cover shown in print orientation](images/inside.png)

1. Use six full-height MX-compatible switches with plate clips and six standard 1U MX caps. Both 3-pin and 5-pin layouts have open space underneath. Allow up to 9.0 mm from the seating flange to the longest pin for 0.6 mm of spare depth. For longer pins increase depth and export a new frame.
2. Support the frame around its edges. Press each switch housing straight in from the flat face. Check both clips and straighten any bent pins before closing. No trimming, wiring, PCB or glue is needed.
3. Align the cover with its catches facing inward. Start along one long edge and gently press near the opposite catches until the seam closes. Stop if a catch turns white or the cover bows.
4. Fit the caps and check that each travels freely. Thread a small ring or cord through the corner eyelet and check the nearest cap again.
5. To reopen, slip a plastic pick into the shallow recess on the long edge. Release one catch at a time. Avoid prying against pins. PLA catches may fatigue with repeated removal.

## Cover tuning

Test the closed housing before installing switches to isolate cover noise. Gently shake it, press opposite corners and check for lift at the seam. Repeat with switches installed. If the sound appears only after assembly, check for loose caps or switch housings.

| Symptom | Change in six-key-mx.scad |
|---|---|
| Guides rub before catches engage | Raise guide_gap from 0.10 to 0.15 or 0.20 mm per side |
| Cover slides sideways | Try guide_gap = 0.05 |
| Cover seats but rocks outward | Try lift_gap = 0.00 instead of 0.05 |
| Hooks resist the last fraction of closure | Check for blobs, then try lift_gap = 0.10 |
| Cover releases too easily | Increase snap_bite from 0.15 to 0.20 only if needed |

Change one setting at a time. Select cover for part, render and export only that part. Avoid forcing the catches. The coupon tests the switches only.

## Design notes

The body is 63 × 43.95 × 12.15 mm before switches, with R5 corners. Footprint including the eyelet is 73.25 × 54.20 mm. The 5 mm eyelet bore has 4.25 mm of radial material before edge softening. The grid uses 19.05 mm pitch, a 1.50 mm clip ledge and ribs between switches. The solid floor is 2.55 mm thick.

The original frame was printed and tested with switches. The revised cover was printed and tested on that frame. It snapped in snugly and eliminated the rattle. All three meshes passed watertightness checks and sliced without supports. Nominal guide and catch clearances are design dimensions. Actual fit depends on the printer and filament. The images are renders with illustrative caps. Inspect for cracked tabs or eyelet damage before carrying. Contains small removable parts.

## Rebuild the meshes

Install OpenSCAD and Python 3.9 or later. From the repository root run the following command.

    python scripts/build.py --check

Use --openscad with the path to your OpenSCAD executable if it is outside PATH. On Windows use openscad.com. The script exports ASCII STLs to build/ and checks edge pairing, winding and positive volume. The --check option also compares overall dimensions and volume against stl/. These checks do not measure physical fit.

For a remix, edit [six-key-mx.scad](src/six-key-mx.scad), run the script without --check, inspect the new STLs and replace the files in stl/ when ready. GitHub Actions rebuilds the parts on source changes and offers the checked meshes as a downloadable artifact. See [release notes](CHANGELOG.md) for design history.

## License

Six-key MX fidget keychain by LiquidTelemetry, shared under [CC BY 4.0](LICENSE). Please credit LiquidTelemetry, link to [this project](https://github.com/spa-tech/mx-fidget-keychain) and the [license](https://creativecommons.org/licenses/by/4.0/), and indicate any changes.
