# Elemental Tycoon Round 01 Unity Configurer Delivery

## Delivery Goal

把 `elemental-tycoon` Round 01 的场景落地要求固定成可执行配置说明，使后续 UI、技术美术、review-checker 和 QA 都能围绕同一份 Unity 事实推进。

## Target Scene

- `Assets/Scenes/ElementalTycoon.unity`

## Required Root Objects

- `DouyinWorldRoot`
- `ET_BaseRoot`
- `ET_EconomyManagers`
- `ET_BuildPads`
- `ET_BattleGate`
- `ET_HUDRoot`

## Required Runtime Objects

### Base / Economy

- `ET_PlayerSpawn`
- `ET_CoreCrystal`
- `ET_PrimaryExtractorPad`
- `ET_RefineryPad_A`

### Battle

- `ET_BattleGate_Alpha`

### UI Anchors

- `ET_BuildPromptAnchor`
- `ET_RewardPopupAnchor`
- `ET_BattleGateLabelAnchor`

## Required Script Bindings

### Manager Layer

- `ET_EconomyManagers`
  - `DouyinScript`
  - script path: `Assets/GamePlay/Scripts/System/ElementalTycoonSystemRegister.lua`

### Build Layer

- `ET_PrimaryExtractorPad`
  - `DouyinScript`
  - script path: `Assets/GamePlay/Scripts/View/ExtractorPadView.lua`

- `ET_BuildPromptAnchor`
  - `DouyinScript`
  - script path: `Assets/GamePlay/Scripts/View/BuildPadPromptView.lua`

### Battle Layer

- `ET_BattleGate_Alpha`
  - `DouyinScript`
  - script path: `Assets/GamePlay/Scripts/View/BattleGateView.lua`

- `ET_RewardPopupAnchor`
  - `DouyinScript`
  - script path: `Assets/GamePlay/Scripts/View/RewardPopupView.lua`

### HUD Layer

- `ET_HUDRoot`
  - `DouyinScript`
  - script path: `Assets/GamePlay/Scripts/View/ElementHUDView.lua`

## Loader Baseline

- `DouyinWorldRoot` 上必须存在 `DouyinScriptLoader`
- `CustomScriptsPath` 必须指向 `Assets/GamePlay`
- `NetSpawnObjectAsset` 必须可回读

## Component Expectations

### ET_PrimaryExtractorPad

- 必须有可交互碰撞体或触发区域
- 必须允许 `ExtractorPadView` 读取当前状态

### ET_BattleGate_Alpha

- 必须有明确入口区域
- 必须允许 `BattleGateView` 表达“未解锁 / 可进入 / 已完成”

### ET_HUDRoot

- 必须能挂基础文本或占位结构
- 至少要能承载：
  - 货币
  - 基础元素数
  - 当前目标提示

## MCP Readback Checklist

首轮场景回读至少确认：

1. `DouyinWorldRoot` 存在
2. `CustomScriptsPath = Assets/GamePlay`
3. `ET_EconomyManagers` 存在并挂 `ElementalTycoonSystemRegister`
4. `ET_PrimaryExtractorPad` 存在并挂 `ExtractorPadView`
5. `ET_BattleGate_Alpha` 存在并挂 `BattleGateView`
6. `ET_HUDRoot` 存在并挂 `ElementHUDView`
7. 3 个 world-space anchor 全部存在

## Rule Notes

本轮 Unity 配置默认必须满足：

- `DVR-RULE-LOADER-001`
- `DVR-RULE-SCENE-001`
- `DVR-RULE-SPAWN-001`

### Explicit Non-Patterns

- 不在场景里额外扩 contract 外大型系统
- 不擅自重命名已冻结对象
- 不把 UI 文本结构和 manager 挂点混在同一个对象里

## Handoff To UI Art And Technical Artist

下一步交给 `ui-art` 和 `technical-artist` 时，最重要的是：

- HUDRoot 已经有稳定挂点
- world-space anchors 已经固定
- 提示类 View 都有明确对象归属
- 占位资源不需要再决定“挂在哪”

## Exit Criteria

- `unity-configurer` 已把对象、脚本、loader 和 UI anchor 的最低要求固定下来
- `ui-art` 可以直接围绕 HUD / prompt / reward popup 开始
- `review-checker` 可以据此做 MCP 回读项设计
