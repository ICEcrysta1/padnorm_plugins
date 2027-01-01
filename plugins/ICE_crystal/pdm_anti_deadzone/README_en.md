# PDM Anti-Deadzone

Make small stick movements register in games while keeping your PadNorm stick response curve.

## Getting started

Bind **Anti-Deadzone Stick** in the stick properties, then open **Plugin Settings**.

| Setting | When to use it |
| --- | --- |
| Game deadzone | Defaults to 20%. Enter the game's deadzone for rescaling, or set it slightly higher for PDM. |
| Rescale anti-deadzone | On by default for games that rescale input above a deadzone. Turn it off for PDM. |
| Axial anti-deadzone | Off by default. Enable to rescale X and Y independently, or pulse each axis in PDM mode. |

PDM pulses at the configured threshold. Smaller movements produce fewer pulses, and input at or above the threshold passes through. The feel depends on the game's sampling rate.
