# GitHub 主题集

- GitHub Dark Default
- GitHub Dark High Contrast
- GitHub Dark Colorblind
- GitHub Dark Dimmed
- GitHub Light Default
- GitHub Light High Contrast
- GitHub Light Colorblind
- GitHub Light（经典）
- GitHub Dark（经典）

在 PadNorm 中从文件安装本目录的 `manifest.yaml`，然后在设置页“其他”的主题配色中选择并保存。v0.1.11 需要支持 `secondary` 的 PadNorm 构建。v0.1.10 需要支持 `radii.control` 和 `radii.segment` 的新版主题接口。v0.1.9 需要支持选区填充色 `controller_fill` 的 PadNorm 构建。v0.1.8 需要包含开关滑块配色接口 `active_thumb` 的 PadNorm 构建。v0.1.7 需要包含[主题圆角接口](https://github.com/ICEcrysta1/PadNorm/pull/82)的 PadNorm 构建。v0.1.6 的最低要求是包含[警告与错误文字配色接口](https://github.com/ICEcrysta1/PadNorm/pull/65)的 PadNorm 构建。

配色取自 [GitHub Theme 6.7.0](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/package.json) 和该版本锁定的 [@primer/primitives 11.10.1](https://www.npmjs.com/package/@primer/primitives/v/11.10.1)。七套现代主题参考上游的 [UI 配色](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/theme-ui.js)、[色阶](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/colors.js) 和 [语法高亮](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/theme-syntax.js)。两套经典主题使用上游的 [Dark](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/themes/dark.json) 和 [Light](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/themes/light.json)，补充色取自[原始经典色表](https://github.com/primer/github-vscode-theme/blob/cd78e5e4e7bcf132a6f428ae0f32264bb1b729cf/src/classic/colors.json)（基于 `@primer/primitives` 2.0.1）。

## 主题圆角

九套配色共用一组圆角，依据 GitHub 网页的 Primer 组件和[圆角尺寸](https://primer.style/product/primitives/size/)。数值以 PadNorm 逻辑像素计。

| `radii` 字段 | 圆角 | Primer 对应项 |
| --- | ---: | --- |
| `control` | 6 | [按钮](https://github.com/primer/react/blob/main/packages/react/src/Button/ButtonBase.module.css)和菜单浮层使用 `borderRadius.medium` |
| `segment` | 6 | [SegmentedControl](https://github.com/primer/react/blob/main/packages/react/src/SegmentedControl/SegmentedControl.module.css) 的选中项使用 `borderRadius.medium` |

PadNorm 的控件和面板外框共用 `control`，所以面板也使用 6 像素。Primer 的 [Card](https://primer.style/product/components/card/) 默认使用 12 像素。PadNorm 的分段控件选中与悬停共用 `segment`，这里采用 Primer 选中态的 6 像素。Primer 的未选中悬停背景为 4 像素。

## 颜色映射

PadNorm 只接受 RGB。侧栏描边取 `sideBar.border`，按其透明度叠加在 `sideBar.background` 上，逐通道四舍五入。宿主将面板外框和悬停描边合用 `outline`，普通按钮、输入框和下拉框合用 `control_outline`。GitHub Theme 未单独指定 `button.secondaryBorder`，这里使用九套主题中均与 `dropdown.border` 相同的 `input.border`。

每套配色返回 31 个 RGB 字段。下表中并列的深浅色阶按深色、浅色的顺序列出。经典色阶直接按原始数组索引取值。现代 Colorblind 主题按上游规则用蓝色替代绿色、橙色替代红色。

| 宿主字段 | 现代主题 | 经典主题 |
| --- | --- | --- |
| `background` | `bgColor-default` | `editor.background` |
| `panel` | `sideBar.background` | `sideBar.background` |
| `outline` | `sideBar.border` | `sideBar.border` |
| `control` | `button.secondaryBackground` | `button.secondaryBackground` |
| `control_outline` | `input.border` | `input.border` |
| `drag_handle` | `modernSash.gripForeground`（`fgColor-muted`） | `sideBar.border` |
| `secondary` | `descriptionForeground` | `descriptionForeground` |
| `text_primary`、`mapping_icon_foreground` | `fgColor-default` | `editor.foreground` |
| `text_bright`、`controller_foreground` | `fgColor-onEmphasis` / `fgColor-default` | `gray[0]` / `black` |
| `mapping_line` | `borderColor-emphasis` | `gray[6]` / `gray[4]` |
| `controller_flow` | `prettylights-syntax-entity` | `entity` |
| `accent_background` | `bgColor-accent-muted` 叠加在窗口底色上，逐通道四舍五入 | `list.hoverBackground` |
| `accent_emphasis` | `bgColor-accent-emphasis` | `activityBarBadge.background` |
| `active_thumb` | `controlKnob-bgColor-checked` | `black` / `white` |
| `blue` | `textLink.foreground`（`fgColor-accent`，Dark Dimmed 取 `blue[3]`） | `textLink.foreground` |
| `blue_text` | `blue[2]` / `blue[7]` | `terminal.ansiBrightBlue` |
| `curve` | `blue[3]` / `blue[6]` | `editorGutter.modifiedBackground` |
| `axis` | `fgColor-disabled` | `activityBar.inactiveForeground` |
| `success` | `button-primary-bgColor-rest` | `button.background` |
| `success_outline` | `button-primary-bgColor-hover` | `button.hoverBackground` |
| `success_foreground` | `button-primary-fgColor-rest` | `button.foreground` |
| `success_text` | `green[1]` / `green[8]` | `green[5]` / `green[6]` |
| `warning` | `fgColor-attention` | `notificationsWarningIcon.foreground` |
| `warning_text` | `yellow[1]` / `yellow[7]` | `orange[1]` / `orange[9]` |
| `danger` | `fgColor-danger` | `errorForeground` |
| `danger_text` | `red[2]` / `red[7]`，Dark High Contrast 和 Dark Dimmed 取 `red[1]` | `red[1]` / `red[8]` |

`controller_glow`、`controller_inner_glow` 和 `controller_fill` 均取 `accent_emphasis`，选区填充透明度由宿主控制。未选中的映射线用 `mapping_line`，选中后用 `blue`。`success_outline` 同时用于成功按钮的悬停背景和成功状态图标。

上游 MIT 许可证原文见 [LICENSES.txt](./LICENSES.txt)。

本项目采用 **The MIT License（MIT）**，完整条款见 [LICENSE](./LICENSE)。

Copyright (C) 2026 ICE_crystal.
