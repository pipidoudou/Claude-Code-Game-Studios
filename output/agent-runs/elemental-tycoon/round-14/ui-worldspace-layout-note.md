# Round 14 UI Art Worldspace Layout Note

## Target Objects

- `ET_BuildPads/ET_PrimaryExtractorPad`
- `ET_BattleGate/ET_BattleGate_Alpha`

## Layout Policy

- 每个提示锚点下创建 `WorldPrompt` 子节点
- 提示锚点默认高度：`y = 2.2`
- 文本层与背景层分离：`PromptText + PromptBackdrop`

## Readability Policy

- 文本颜色：近白（高亮）
- 背景颜色：深灰（高对比）
- 文案长度：短句，避免多行拥挤

## Semantic Separation Rule

- 屏幕 HUD：继续由 `ET_HUDRoot/ScreenHUD` 承载
- 世界提示：仅用于场景对象附近语义提示

## Handoff

- next: `technical-artist`
- implementation follow-up: `unity-configurer`
