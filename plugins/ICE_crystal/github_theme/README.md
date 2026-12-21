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

在 PadNorm 中从文件安装本目录的 `manifest.yaml`，然后在设置页“其他”的主题配色中选择并保存。本版需要支持 `outline_secondary`、`foreground` 和 `active_thumb` 等 27 个颜色字段的 PadNorm 构建。

配色取自 [GitHub Theme 6.7.0](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/package.json) 和该版本锁定的 [@primer/primitives 11.10.1](https://www.npmjs.com/package/@primer/primitives/v/11.10.1)。七套现代主题参考上游的 [UI 配色](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/theme-ui.js)、[色阶](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/colors.js) 和 [语法高亮](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/theme-syntax.js)。两套经典主题使用上游的 [Dark](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/themes/dark.json) 和 [Light](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/themes/light.json)，补充色取自[原始经典色表](https://github.com/primer/github-vscode-theme/blob/cd78e5e4e7bcf132a6f428ae0f32264bb1b729cf/src/classic/colors.json)（基于 `@primer/primitives` 2.0.1）。

## 主题圆角

九套配色共用一组圆角，依据 GitHub 网页的 Primer 组件和[圆角尺寸](https://primer.style/product/primitives/size/)。数值以 PadNorm 逻辑像素计。

| `radii` 字段 | 圆角 | Primer 对应项 |
| --- | ---: | --- |
| `control` | 6 | [按钮](https://github.com/primer/react/blob/main/packages/react/src/Button/ButtonBase.module.css)和菜单浮层使用 `borderRadius.medium` |
| `segment` | 6 | [SegmentedControl](https://github.com/primer/react/blob/main/packages/react/src/SegmentedControl/SegmentedControl.module.css) 的选中项使用 `borderRadius.medium` |

PadNorm 的控件和面板外框共用 `control`，所以面板也使用 6 像素。Primer 的 [Card](https://primer.style/product/components/card/) 默认使用 12 像素。PadNorm 的分段控件选中与悬停共用 `segment`，这里采用 Primer 选中态的 6 像素。Primer 的未选中悬停背景为 4 像素。

## 颜色映射

九套主题各返回 27 个 RGB 字段。PadNorm 只接受不透明的 RGB，因此 `outline` 按 `sideBar.border` 的透明度叠加在 `sideBar.background` 上，逐通道四舍五入。面板外框、聚焦描边、分栏拖动线和滚动条滑块共用该值。控件常态描边使用 `outline_secondary`。

正文和可用的成功按钮文字共用 `foreground`。开关打开且可操作时，滑块使用独立的 `active_thumb`。关闭或禁用时使用 `foreground_secondary`。开关轨道、滑条填充、响应曲线和选中映射线共用 `accent`。经典主题未提供禁用主按钮的专用背景，`success_inactive` 采用同一主题的次要按钮背景。

下表中的色阶按深色、浅色的顺序列出。经典色阶使用原始数组索引。Colorblind 主题按上游规则用蓝色替代绿色、橙色替代红色。

| 宿主字段 | 现代主题 | 经典主题 |
| --- | --- | --- |
| `background` | `editor.background` | `editor.background` |
| `panel` | `sideBar.background` | `sideBar.background` |
| `outline` | `sideBar.border` | `sideBar.border` |
| `outline_secondary` | `input.border` | `input.border` |
| `foreground`、`mapping_icon_foreground` | `editor.foreground` | `editor.foreground` |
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
| `danger_inactive` | `button-danger-borderColor-rest`，与 `input.border` 同色 | `input.border` |
| `danger_icon` | `notificationsErrorIcon.foreground` | `notificationsErrorIcon.foreground` |
| `danger_text` | `red[2]` / `red[7]`，Dark High Contrast 和 Dark Dimmed 取 `red[1]` | `red[1]` / `red[8]` |
| `warning` | `notificationsWarningIcon.foreground` | `notificationsWarningIcon.foreground` |
| `mapping_line` | `borderColor-emphasis` | `gray[6]` / `gray[4]` |
| `controller_foreground` | `fgColor-onEmphasis` / `fgColor-default` | `gray[0]` / `black` |
| `controller_glow`、`controller_inner_glow`、`controller_fill` | `accent` | `accent` |
| `controller_flow` | `prettylights-syntax-entity` | `entity` |

上游 MIT 许可证原文见 [LICENSES.txt](./LICENSES.txt)。

本项目采用 **The MIT License（MIT）**，完整条款见 [LICENSE](./LICENSE)。

Copyright (C) 2026 ICE_crystal.
