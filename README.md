# Aware

A Norns sequencer patch for [tehn's Awake](https://github.com/tehn/awake), pinned to
`19c68fef`. Clone this repository, enter its directory, then run `./build.sh` on a Mac or Linux computer with Git and
copy the resulting **aware** folder to **dust/code**. Select
**aware** on Norns. Stock Awake is not replaced. No new audio engine.
This package contains the patch, not a published copy of upstream Awake;
the pinned upstream repository did not include a license file.

## Play it

- Stock first: melody on lane 1, scale-degree transpose on lane 2, lanes 3
  and 4 off. Each lane advances at the same rate and wraps at its own length.
- **STEP**: same middle knob to move, right knob to edit, K2 to switch
  lanes. On a 128 Grid the selected lane uses the full 16×8. K2 cycles
  through the lanes you've turned on; the screen keeps the melody on top
  and the last selected modulation lane below.
- **LOOP**: middle knob changes melody length; right knob changes the
  modulation lane shown below. To change which modulation lane is shown,
  switch to STEP and tap K2. No extra performance pages.
- **PARAMETERS → EDIT → lane assignments**: choose **Off, Transpose,
  Level, Probability, MIDI delay** for lanes 2–4. Roles are saved with the
  rest of the settings in a preset.

| Role | Active values (bottom to top) |
|---|---|
| Transpose | +1 to +8 selected-scale steps. Multiple lanes add; pitch is capped at the built scale's range. |
| Level | 1/8 to full; MIDI velocity (the synth decides how velocity affects loudness), or internal PolyPerc amplitude. |
| Probability | 1/8 to full, multiplied by Awake's global probability. |
| MIDI delay | 0 to 7/8 of a sequencer step. Shifts the MIDI note later, no echoes; the gate shortens if it would run into the next step. Internal audio stays on the original beat. |

A blank modulation step leaves that parameter alone. Level and probability
multiply if assigned twice; delays add but never exceed 7/8 of a step.

**First jam:** leave the melody at 8 steps, make transpose 3 steps, then
enable lane 3 for Level at 5 steps. Turn on only a couple of low level steps
and leave the rest blank. This makes the emphasis rotate without putting
another melody on the Grid.

Tested with mocked Norns components; not run on a physical Norns.
