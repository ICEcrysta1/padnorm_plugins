# GitHub 主題集

- GitHub Dark Default
- GitHub Dark High Contrast
- GitHub Dark Colorblind
- GitHub Dark Dimmed
- GitHub Light Default
- GitHub Light High Contrast
- GitHub Light Colorblind
- GitHub Light（經典）
- GitHub Dark（經典）

在 PadNorm 的「外掛管理」頁面按一下「安裝外掛」，選取此目錄下的 `manifest.yaml`。接著在「設定」頁面的「其他」區段選擇「介面主題」，再按一下「儲存並套用」。這個版本需要支援 `outline_secondary`、`foreground` 和 `active_thumb` 等 27 個色彩欄位的 PadNorm。

配色取自 [GitHub Theme 6.7.0](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/package.json) 和該版本鎖定的 [@primer/primitives 11.10.1](https://www.npmjs.com/package/@primer/primitives/v/11.10.1)。七套現代主題參考上游的[介面配色](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/theme-ui.js)、[色階](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/colors.js)和[語法醒目提示配色](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/src/theme-syntax.js)。兩套經典主題使用上游的 [Dark](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/themes/dark.json) 和 [Light](https://github.com/primer/github-vscode-theme/blob/62134a7423a0931648708f7062412128fd9fc097/themes/light.json)，補充色取自[原始經典色表](https://github.com/primer/github-vscode-theme/blob/cd78e5e4e7bcf132a6f428ae0f32264bb1b729cf/src/classic/colors.json)（以 `@primer/primitives` 2.0.1 為基礎）。

## 主題圓角

九套配色共用一組圓角半徑，依據 GitHub 網頁的 Primer 元件和[圓角尺寸](https://primer.style/product/primitives/size/)。數值以 PadNorm 的邏輯像素為單位。

| `radii` 欄位 | 圓角半徑 | Primer 對應項目 |
| --- | ---: | --- |
| `control` | 6 | [按鈕](https://github.com/primer/react/blob/main/packages/react/src/Button/ButtonBase.module.css)和浮動選單使用 `borderRadius.medium` |
| `segment` | 6 | [SegmentedControl](https://github.com/primer/react/blob/main/packages/react/src/SegmentedControl/SegmentedControl.module.css) 的已選取項目使用 `borderRadius.medium` |

PadNorm 的控制項與面板外框共用 `control`，因此面板的圓角半徑也是 6 像素。Primer 的 [Card](https://primer.style/product/components/card/) 預設為 12 像素。PadNorm 的分段控制項在選取及滑鼠懸停時共用 `segment`，這裡採用 Primer 選取狀態的 6 像素。Primer 在滑鼠懸停於未選取項目時，背景的圓角半徑為 4 像素。

## 色彩對應

九套主題各自傳回 27 個 RGB 欄位。PadNorm 只接受不透明的 RGB 色彩，因此 `outline` 會依 `sideBar.border` 的透明度將邊框色疊加在 `sideBar.background` 上，再將各色彩通道的值四捨五入。面板外框、焦點外框、可拖曳的分隔線和捲軸滑塊共用此值。控制項在一般狀態下的外框使用 `outline_secondary`。

內文和可用的成功按鈕文字共用 `foreground`。開關開啟且可操作時，滑塊使用獨立的 `active_thumb`。關閉或停用時則使用 `foreground_secondary`。開關軌道、滑桿填色、反應曲線和已選取的映射線共用 `accent`。經典主題未提供停用主要按鈕時的專用背景色，因此 `success_inactive` 採用同一主題的次要按鈕背景色。

下表中的色階依深色、淺色的順序列出。經典色階使用原始陣列索引。Colorblind 主題依照上游規則，以藍色取代綠色、橘色取代紅色。

| 宿主欄位 | 現代主題 | 經典主題 |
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
| `danger_inactive` | `button-danger-borderColor-rest`，與 `input.border` 同色 | `input.border` |
| `danger_icon` | `notificationsErrorIcon.foreground` | `notificationsErrorIcon.foreground` |
| `danger_text` | `red[2]` / `red[7]`，Dark High Contrast 和 Dark Dimmed 採用 `red[1]` | `red[1]` / `red[8]` |
| `warning` | `notificationsWarningIcon.foreground` | `notificationsWarningIcon.foreground` |
| `mapping_line` | `borderColor-emphasis` | `gray[6]` / `gray[4]` |
| `controller_foreground` | `fgColor-onEmphasis` / `fgColor-default` | `gray[0]` / `black` |
| `controller_glow`、`controller_inner_glow`、`controller_fill` | `accent` | `accent` |
| `controller_flow` | `prettylights-syntax-entity` | `entity` |

上游的 MIT 授權條款原文請見 [LICENSES.txt](./LICENSES.txt)。

本專案採用 **The MIT License（MIT）**，完整條款請見 [LICENSE](./LICENSE)。

Copyright (C) 2026 ICE_crystal.
