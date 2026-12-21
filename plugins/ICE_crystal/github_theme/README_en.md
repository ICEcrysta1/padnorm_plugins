# GitHub Themes for PadNorm

- GitHub Dark Default
- GitHub Dark High Contrast
- GitHub Dark Colorblind
- GitHub Dark Dimmed
- GitHub Light Default
- GitHub Light High Contrast
- GitHub Light Colorblind
- GitHub Light (classic)
- GitHub Dark (classic)

In PadNorm, install the plugin from `manifest.yaml` in this folder. Go to Settings > Other, choose a theme under “Interface theme”, and click “Save & Apply”. This release requires a build of PadNorm that supports all 27 color fields, including `outline_secondary`, `foreground`, and `active_thumb`.

The colors come from [GitHub Theme 6.7.0](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/package.json) and the version of Primer it pins, [@primer/primitives 11.10.1](https://www.npmjs.com/package/@primer/primitives/v/11.10.1). The seven modern themes use GitHub Theme’s [UI colors](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/theme-ui.js), [color scales](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/colors.js), and [syntax highlighting colors](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/theme-syntax.js). The two classic themes use the upstream [Dark](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/themes/dark.json) and [Light](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/themes/light.json) palettes. Additional colors come from the [original classic color scales](https://github.com/primer/github-vscode-theme/blob/cd78e5e4e7bcf132a6f428ae0f32264bb1b729cf/src/classic/colors.json), based on `@primer/primitives` 2.0.1.

## Corner radii

All nine themes share the same corner radii, based on the Primer components used on GitHub and Primer’s [radius tokens](https://primer.style/product/primitives/size/). Values are in PadNorm logical pixels.

| `radii` field | Radius | Primer equivalent |
| --- | ---: | --- |
| `control` | 6 | [Buttons](https://github.com/primer/react/blob/main/packages/react/src/Button/ButtonBase.module.css) and menu overlays use `borderRadius.medium` |
| `segment` | 6 | The selected option in a [SegmentedControl](https://github.com/primer/react/blob/main/packages/react/src/SegmentedControl/SegmentedControl.module.css) uses `borderRadius.medium` |

PadNorm uses `control` for both controls and panel borders, so panels also have a 6 px radius. Primer’s [Card](https://primer.style/product/components/card/) defaults to 12 px. PadNorm uses `segment` for both selected and hovered options in segmented controls. These themes use Primer’s 6 px radius for the selected option. In Primer, the hover background of an unselected option has a 4 px radius.

## Color mapping

Each theme returns 27 RGB fields. PadNorm accepts only opaque RGB colors. To calculate `outline`, we blend `sideBar.border` over `sideBar.background` using the border’s opacity and round each channel to the nearest integer. Panel borders, focus outlines, draggable dividers, and scrollbar thumbs all use this color. Controls use `outline_secondary` for their default borders.

Body text and labels on enabled success buttons share `foreground`. The switch thumb uses `active_thumb` when the switch is on and enabled. When the switch is off or disabled, the thumb uses `foreground_secondary`. Switch tracks, slider fills, response curves, and selected mapping lines share `accent`. The classic themes have no dedicated background color for disabled primary buttons, so `success_inactive` uses the secondary button background from the same theme.

Where a cell lists two values, the first is for dark themes and the second for light themes. The classic color scales retain their original array indices. Following GitHub Theme’s conventions, the Colorblind variants replace green with blue and red with orange.

| PadNorm field | Modern themes | Classic themes |
| --- | --- | --- |
| `background` | `editor.background` | `editor.background` |
| `panel` | `sideBar.background` | `sideBar.background` |
| `outline` | `sideBar.border` | `sideBar.border` |
| `outline_secondary` | `input.border` | `input.border` |
| `foreground`, `mapping_icon_foreground` | `editor.foreground` | `editor.foreground` |
| `foreground_secondary` | `descriptionForeground` | `descriptionForeground` |
| `control` | `button.secondaryBackground` | `button.secondaryBackground` |
| `control_hover` | `button.secondaryHoverBackground` | `button.secondaryHoverBackground` |
| `accent` | `control-checked-bgColor-rest` | `activityBarBadge.background` |
| `active_thumb` | `controlKnob-bgColor-checked` | `black` / `white` |
| `axis_inactive` | `fgColor-disabled` | `activityBar.inactiveForeground` |
| `success` | `button.background` | `button.background` |
| `success_inactive` | `button-primary-bgColor-disabled` | `button.secondaryBackground` |
| `success_icon` | `gitDecoration.addedResourceForeground` | `gitDecoration.addedResourceForeground` |
| `success_text` | `green[1]` / `green[8]` | `green[5]` / `green[6]` |
| `danger` | `errorForeground` | `errorForeground` |
| `danger_inactive` | `button-danger-borderColor-rest` (same color as `input.border`) | `input.border` |
| `danger_icon` | `notificationsErrorIcon.foreground` | `notificationsErrorIcon.foreground` |
| `danger_text` | `red[2]` / `red[7]` (Dark High Contrast and Dark Dimmed use `red[1]`) | `red[1]` / `red[8]` |
| `warning` | `notificationsWarningIcon.foreground` | `notificationsWarningIcon.foreground` |
| `mapping_line` | `borderColor-emphasis` | `gray[6]` / `gray[4]` |
| `controller_foreground` | `fgColor-onEmphasis` / `fgColor-default` | `gray[0]` / `black` |
| `controller_glow`, `controller_inner_glow`, `controller_fill` | `accent` | `accent` |
| `controller_flow` | `prettylights-syntax-entity` | `entity` |

See [LICENSES.txt](./LICENSES.txt) for the full text of the upstream MIT licenses.

This project is licensed under the **MIT License**. See [LICENSE](./LICENSE) for the full terms.

Copyright (C) 2026 ICE_crystal.
