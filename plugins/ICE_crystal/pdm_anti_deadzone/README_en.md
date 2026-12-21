# PDM Anti-Deadzone

By default, PDM Anti-Deadzone varies the fraction of time the stick sends input. Each frame, the plugin applies PadNorm’s response curve, including the input deadzone and sensitivity. If the mapped magnitude falls below the game’s deadzone, the plugin sends short pulses just strong enough to clear it, with zero output between pulses. Even small movements can register. Once the mapped magnitude reaches the threshold, the input passes through unchanged. If the game simply discards values below its deadzone, the long-term average matches the mapped magnitude. If the game rescales values above its deadzone, turn on “Rescale anti-deadzone” to use a static mapping.

## How it works

Let `s` be the stick input magnitude, `f` be PadNorm’s response curve (including the input deadzone and sensitivity), `m` be the game deadzone (the pulse target), and `p` be the pulse width. The mapped magnitude is `t = f(s)`. The plugin finds the smallest input magnitude `a` for which `f(a)` reaches `m`. For a continuous curve, `f(a) = m`.

```
Duty cycle = t / f(a)
Period     = p / duty cycle = p × f(a) / t
```

In each period, the plugin spends `p` milliseconds at magnitude `a` and the remaining time at zero. Before the game applies its deadzone, the average magnitude is `f(a) × (t / f(a)) = t`.

- At `t = 0`, the input is inside PadNorm’s own deadzone. The plugin leaves the output at zero.
- For `0 < t < m`, the plugin sends pulses with a duty cycle of `t / f(a)`.
- At `t ≥ m`, the input passes through unchanged.
- At `t = m / 2` with an identity curve, the pulse and the gap have equal duration.

With an identity curve, `m = 20%`, and `p = 4 ms`, the output follows this pattern.

| Input | Mapped magnitude | Duty cycle | Output |
| --- | --- | --- | --- |
| 2% | 2% | 10% | 4 ms on, 36 ms off |
| 5% | 5% | 25% | 4 ms on, 12 ms off |
| 10% | 10% | 50% | 4 ms on, 4 ms off |
| 20% | 20% | 100% | Continuous 20% |
| 30% | 30% | 100% | 30% passed through |

The plugin normalizes the stick direction to a unit vector and sets the pulse position to `direction × a`. PadNorm adds the plugin’s output to the original position, so the plugin returns the difference between the two positions.

## Response curve

During `init`, the plugin stores a reference to the stable function `host.curves.stick`. Before each Process call, PadNorm updates the curve data for the current binding and mapping layer. Calling `curve(strength)` maps a candidate input magnitude in `0..1` to an output magnitude in `0..1`, accounting for the deadzone and sensitivity. In pulse mode, the plugin uses binary search to find the input magnitude that just reaches the game deadzone. Rescale mode uses the same search to reach its target. Both modes account for sensitivity and work with built-in and custom curves.

- The curve must be monotonically increasing. The inverse is undefined for non-monotonic custom curves.
- `curve` returns a value before the output protocol quantizes it. In pulse mode, set “Game deadzone” slightly above the actual threshold so rounding does not push a pulse below it.
- Input inside PadNorm’s deadzone maps to 0 in both modes. The plugin respects that deadzone.
- Switching Shift layers, editing the curve, or changing the binding source updates the curve data without calling Init again. Store the function reference during Init and evaluate it during Process.

## Settings

All three settings apply to individual bindings (`scope: binding`). Adjust them under “Plugin Settings” in the stick’s properties. To restore pass-through for a stick, remove its plugin binding. There is no separate master switch for compensation. PadNorm manages the input deadzone.

| Setting | Default | Purpose |
| --- | --- | --- |
| Pulse width | 4 ms | Duration of each pulse. This setting has no effect in rescale mode. |
| Game deadzone | 20% | The game’s threshold after PadNorm applies the curve. In pulse mode, it sets both the pulse target and the pass-through threshold. Set it slightly above the actual deadzone. In rescale mode, use the game’s actual deadzone. |
| Rescale anti-deadzone | Off | Enables a static mapping that uses only the game deadzone. |

## Rescale anti-deadzone

Some games rescale input above the deadzone using a formula such as `(a - deadzone) / (1 - deadzone)`. In pulse mode, this changes the response slope where compensation ends and pass-through begins. For these games, enable “Rescale anti-deadzone” in the stick’s properties and set “Game deadzone” to the actual threshold, such as 20%.

With this option enabled, the plugin uses a static mapping to convert the mapped magnitude `t` into the input sent to the game.

```
Game input = game deadzone + t × (1 - game deadzone)
```

The plugin then inverts PadNorm’s curve to find the required stick magnitude. When the game rescales the `game input` using `(a - deadzone) / (1 - deadzone)`, the result is `t`, matching PadNorm’s curve across the stick’s range. This mode uses only “Game deadzone” and ignores the pulse width.

The game now receives the magnitude intended by PadNorm’s curve. This also increases the output above the deadzone compared with the game’s own rescaling alone. If the stick feels too sensitive, lower the in-game sensitivity.

- Set “Game deadzone” to the actual value or slightly lower. Underestimating it leaves a small deadzone. Overestimating it can turn small fluctuations near the center into drift.
- If the game only discards input below the threshold and leaves larger values unchanged, keep “Rescale anti-deadzone” off and use pulse mode.

## Limitations

- Output changes only once per frame. The plugin raises pulse widths shorter than the frame interval to one frame so that rounding to whole frames does not amplify weak input.
- In pulse mode, set “Game deadzone” slightly above the actual threshold so the pulses clear it. Lower the default value for games with a small deadzone.
- The average applies before the game processes its deadzone. Many games rescale input using `(a - deadzone) / (1 - deadzone)`. This reduces a pulse from `f(a)` to `(f(a) - deadzone) / (1 - deadzone)`, changing the response slope where pass-through begins. Enable “Rescale anti-deadzone” and enter the actual threshold to compensate.
- The plugin can only invert PadNorm’s curve. It cannot model arbitrary nonlinear curves that the game applies after its deadzone. “Rescale anti-deadzone” covers only the linear transformation `(a - deadzone) / (1 - deadzone)`.
- With an identity curve, a 4 ms pulse width, and a 20% game deadzone, a 2% input produces about 4 ms on and 36 ms off. A 5% input produces about 4 ms on and 12 ms off.
- A game sampling at 60 Hz can miss pulses shorter than about 17 ms. This can cause occasional stutter even when the plugin’s long-term average is correct.
- The inverse search requires a monotonic curve. The curve editor allows non-monotonic shapes, for which the result is undefined.
- In pulse mode, if the maximum output of PadNorm’s curve falls below “Game deadzone”, the plugin passes the original stick input through unchanged.
- `curve` returns a value before protocol quantization. Rounding can push weak pulses below the threshold, so set “Game deadzone” slightly above the actual value.

## Installation

Copy the `pdm_anti_deadzone` folder into **`plugins/offline/` next to the PadNorm executable** and restart PadNorm. You can also click “Install Plugin” and select `manifest.yaml` in this folder.

In the stick’s properties, under “Additional Plugin”, choose “PDM Anti-Deadzone / Anti-Deadzone Stick”. The following example binds the plugin to the left stick.

```yaml
axes:
  left_stick:
    kind: stick
    plugin: {plugin: ecabea6e-4e13-4dd2-bc0d-9a5afc2ced14, id: stick}
```

This project is licensed under the **GNU General Public License v3 (GPLv3)**. See [LICENSE](./LICENSE) for the full terms.

Copyright (C) 2026 ICE_crystal.
