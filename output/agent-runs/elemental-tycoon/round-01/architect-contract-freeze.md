# Elemental Tycoon Round 01 Contract Freeze

## Goal

把 `elemental-tycoon` 的 Round 01 contract 从“方向正确”收紧到“可直接给实现角色消费”。

## Freeze Decisions

### Scene Baseline

- 目标场景固定为 `Assets/Scenes/ElementalTycoon.unity`
- 根对象固定为：
  - `DouyinWorldRoot`
  - `ET_BaseRoot`
  - `ET_EconomyManagers`
  - `ET_BuildPads`
  - `ET_BattleGate`
  - `ET_HUDRoot`

### Primary Player Path Objects

- `ET_PlayerSpawn`
- `ET_CoreCrystal`
- `ET_PrimaryExtractorPad`
- `ET_RefineryPad_A`
- `ET_BattleGate_Alpha`

### Lua Responsibility Split

- `ElementEconomySystem`
  - 负责基础资源与货币增长
- `BuildPadSystem`
  - 负责建造位激活、建造、升级状态
- `BattleLoopSystem`
  - 负责第一类战斗入口和奖励回流
- `ElementalTycoonSystem`
  - 负责首轮跨系统编排和事件聚合

### UI Responsibility Split

- `ElementHUDView`
  - 货币
  - 基础元素数
  - 当前目标提示
- `BuildPadPromptView`
  - 建造 / 升级提示
- `BattleGateView`
  - 战斗入口提示
- `RewardPopupView`
  - 奖励回流反馈

## Handoff Implications

### To Lua Programmer

- 不要发明 contract 外系统
- 优先实现事件流和状态流，而不是复杂数值
- `ElementalTycoonSystemRegister` 负责首轮编排入口

### To Unity Configurer

- 先落场景对象和脚本绑定
- 先让 HUDRoot 和三个 world-space anchor 可回读
- 不要提前扩更多区域

### To UI Art

- 提示文案和状态层级要直接对应主路径

### To Technical Artist

- 占位资源只围绕首轮对象名工作

## Exit Criteria

- contract 已能直接驱动 Lua / Unity / UI / QA
- 下一棒切到实现层不会再因为命名和边界不清而卡住
