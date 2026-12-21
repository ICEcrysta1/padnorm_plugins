# Touchpad Acceleration Stick

The plugin adds stick input in the direction of your swipe. It uses your finger’s smoothed acceleration to determine how far the stick moves. Speeding up, slowing down, or changing direction all produce a response. The added input fades as you swipe at a steady speed in a straight line and drops to zero when you stop. Swiping up adds upward input.

## Installation and binding

1. On PadNorm’s “Plugins” page, click “Install Plugin” and select [manifest.yaml](./manifest.yaml). Then enable “Touchpad Acceleration Stick”.
2. In “Controller Mapping”, select the left or right stick. Under “Additional Plugin”, choose “Touchpad Acceleration Stick / Acceleration Stick”.
3. In the stick’s settings, set “Touchpad” to 1 for a single touchpad or the left pad, or 2 for the right pad. If the controller has no matching pad, the plugin adds no input. Set “Touch area” to `0` for the whole pad (default), `-1` for the left half, or `1` for the right half. Click “Save & Apply”.

The plugin reads touch contacts directly, so the touchpad remains available for other mappings. It works independently of the whole-pad and split-pad modes in “Controller Mapping”.

You can use the physical stick while swiping. PadNorm combines both inputs before applying the stick’s deadzone and response curve. The plugin checks finger slots in order and tracks the first contact in the selected area. When you lift your finger or leave the area, the plugin removes the added input. It starts sampling again when the tracked finger, touchpad, or area changes.

## Adjusting sensitivity

On the “Plugins” page, adjust “Acceleration for Full Deflection”. The default is `25 s⁻²`. The plugin measures acceleration in normalized coordinates, where `1` represents the full width of the touchpad on the X axis and its full height on the Y axis. Lower the value to reach full deflection with a gentler swipe. PadNorm still applies the target stick’s deadzone and response curve to the resulting input.

## License

This plugin is licensed under the MIT License. See [LICENSE](./LICENSE) for the full terms.
