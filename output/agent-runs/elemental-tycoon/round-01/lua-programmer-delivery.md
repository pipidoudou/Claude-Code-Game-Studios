# Elemental Tycoon Round 01 Lua Programmer Delivery

## Delivery Goal

为 `elemental-tycoon` 的首轮玩家主路径固定 Lua 实现骨架，使后续 Unity 配置、review-checker、QA 和 reconciliation 都有明确的代码层事实基础。

## Planned Module Set

### Config

- `Assets/GamePlay/Scripts/Config/ElementalTycoonConfig.lua`
- `Assets/GamePlay/Scripts/Config/ElementEconomyConfig.lua`
- `Assets/GamePlay/Scripts/Config/BattleRewardConfig.lua`

### Model

- `Assets/GamePlay/Scripts/Model/ElementalTycoonModel.lua`

### System

- `Assets/GamePlay/Scripts/System/ElementalTycoonSystem.lua`
- `Assets/GamePlay/Scripts/System/ElementalTycoonSystemRegister.lua`
- `Assets/GamePlay/Scripts/System/ElementEconomySystem.lua`
- `Assets/GamePlay/Scripts/System/BuildPadSystem.lua`
- `Assets/GamePlay/Scripts/System/BattleLoopSystem.lua`

### View

- `Assets/GamePlay/Scripts/View/ExtractorPadView.lua`
- `Assets/GamePlay/Scripts/View/BuildPadPromptView.lua`
- `Assets/GamePlay/Scripts/View/BattleGateView.lua`
- `Assets/GamePlay/Scripts/View/ElementHUDView.lua`
- `Assets/GamePlay/Scripts/View/RewardPopupView.lua`

## First-Round Runtime Responsibilities

### ElementalTycoonSystem

- 负责首轮主路径状态编排
- 对外统一提供“当前目标提示”
- 监听经济、建造、战斗结果并更新主路径阶段

### ElementEconomySystem

- 维护基础元素数和基础货币
- 提供首轮 HUD 需要的核心数值读取接口
- 对外发送经济变化事件

### BuildPadSystem

- 管理 `ET_PrimaryExtractorPad`
- 维护未激活 / 已建造 / 可升级状态
- 校验建造与升级前置条件

### BattleLoopSystem

- 维护 `ET_BattleGate_Alpha` 的进入条件
- 在战斗完成后发出奖励回流事件

### ElementalTycoonModel

- 保存首轮主路径状态
- 保存建筑状态与关键经济数据的可持久层抽象

## Event Contract

首轮约定的事件流：

1. `EconomyChanged`
   - source: `ElementEconomySystem`
   - consumers: `ElementHUDView`, `ElementalTycoonSystem`
2. `BuildPadStateChanged`
   - source: `BuildPadSystem`
   - consumers: `BuildPadPromptView`, `ElementalTycoonSystem`
3. `BattleGateStateChanged`
   - source: `BattleLoopSystem`
   - consumers: `BattleGateView`, `ElementalTycoonSystem`
4. `BattleRewardGranted`
   - source: `BattleLoopSystem`
   - consumers: `RewardPopupView`, `ElementEconomySystem`, `ElementHUDView`
5. `ObjectiveChanged`
   - source: `ElementalTycoonSystem`
   - consumers: `ElementHUDView`

## Register Strategy

- `ElementalTycoonSystemRegister.lua` 使用全局生命周期函数：
  - `Awake`
  - `Start`
  - `Update`
  - `OnDestroy`
- `Awake` 只做实例创建与 `IOCContainer` 注册
- `Start` 只做依赖系统就绪后的监听和主路径启动
- 不在首轮里发明任何框架 fallback

## Rule Compliance Notes

本轮 Lua 交付默认要满足：

- `DVR-RULE-ENTRY-001`
- `DVR-RULE-ENTRY-002`
- `DVR-RULE-REGISTER-001`
- `DVR-RULE-EVENT-001`
- `DVR-RULE-EVENT-002`
- `DVR-RULE-NET-001`
- `DVR-RULE-NET-002`

### Explicit Non-Patterns

- 不在业务文件里补 `GetSys/GetMol` fallback
- 不在 `OnNetSpawned` 里直接假设网络已稳定
- 不在 `Start` 里假设本地 Actor / Player 一定已经可用
- 不把 HUD 文本写成孤立全局状态

## Handoff To Unity Configurer

Unity 配置下一步至少需要知道：

- 哪些对象必须挂哪类 View
- 哪些系统需要 manager 挂点
- HUDRoot 和 world-space anchors 分别消费哪些事件
- 战斗入口与建造位分别归谁驱动

## Exit Criteria

- contract 已不再需要为 Lua 边界补丁
- Unity Configurer 能根据本交付做对象和脚本绑定
- Review Checker 能基于本交付判断规则命中和偏差归属
