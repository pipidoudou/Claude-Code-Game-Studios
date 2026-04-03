# Elemental Tycoon Lua-Unity Contract

## Purpose

这份契约定义 `elemental-tycoon` 首轮旗舰样本的统一事实来源。

它覆盖：

- 场景对象
- Lua 模块边界
- HUD / 世界空间 UI
- 轻战斗入口
- 首轮验证范围

## Source

- GDD: [design/gdd/elemental-tycoon.md](/Users/_work/code/Claude-Code-Game-Studios/design/gdd/elemental-tycoon.md)

## Flagship Role

`elemental-tycoon` 是当前分支的旗舰样本。

`coin-collection` 只继续承担：

- 平台规范 smoke test
- Unity MCP smoke test
- checker / artifact chain 快速回归样本

## Scene Contract

### Target Scene

- `Assets/Scenes/ElementalTycoon.unity`

### Required Root Objects

- `DouyinWorldRoot`
- `ET_BaseRoot`
- `ET_EconomyManagers`
- `ET_BuildPads`
- `ET_BattleGate`
- `ET_ExpansionZones`
- `ET_HUDRoot`

### Required Playable Objects

- `ET_PlayerSpawn`
- `ET_CoreCrystal`
- `ET_PrimaryExtractorPad`
- `ET_RefineryPad_A`
- `ET_BattleGate_Alpha`
- `ET_ExpansionZone_A`
- `ET_BattleGate_Beta`

### Required World-Space UI Anchors

- `ET_BuildPromptAnchor`
- `ET_RewardPopupAnchor`
- `ET_BattleGateLabelAnchor`

### Object Mapping

| Object | Responsibility | Primary Consumer |
|------|------|------|
| `ET_BaseRoot` | 基地核心容器 | `unity-configurer` |
| `ET_EconomyManagers` | 经济与跨系统 manager 挂点 | `lua-programmer` / `unity-configurer` |
| `ET_BuildPads` | 首轮建造位容器 | `unity-configurer` |
| `ET_BattleGate` | 首轮轻战斗入口容器 | `unity-configurer` |
| `ET_ExpansionZones` | 扩张区容器 | `unity-configurer` |
| `ET_HUDRoot` | HUD 主挂点 | `ui-art` / `unity-configurer` |
| `ET_PrimaryExtractorPad` | 第一类采集建筑位 | `BuildPadSystem` / `ExtractorPadView` |
| `ET_RefineryPad_A` | 第二经营节点 | `BuildPadSystem` / `RefineryPadView` |
| `ET_BattleGate_Alpha` | 第一类战斗入口 | `BattleLoopSystem` / `BattleGateView` |
| `ET_ExpansionZone_A` | 第一块扩张区 | `ElementalTycoonSystem` / `unity-configurer` |
| `ET_BattleGate_Beta` | 扩张区后的第一类新挑战入口 | `ElementalTycoonSystem` / `unity-configurer` |

## Lua Module Contract

### Package Root

- `Assets/GamePlay/Scripts/index.lua`
- `Assets/GamePlay/Scripts/Config/`
- `Assets/GamePlay/Scripts/Model/`
- `Assets/GamePlay/Scripts/System/`
- `Assets/GamePlay/Scripts/View/`

### First-Round Required Modules

#### Config

- `ElementalTycoonConfig`
- `ElementEconomyConfig`
- `BattleRewardConfig`

#### Model

- `ElementalTycoonModel`

#### System

- `ElementalTycoonSystem`
- `ElementalTycoonSystemRegister`
- `ElementEconomySystem`
- `BuildPadSystem`
- `BattleLoopSystem`

#### View

- `ExtractorPadView`
- `RefineryPadView`
- `ExpansionZoneView`
- `PostExpansionBattleGateView`
- `BuildPadPromptView`
- `BattleGateView`
- `ElementHUDView`
- `RewardPopupView`

### First-Round System Responsibilities

#### ElementalTycoonSystem

- 作为首轮跨系统编排入口
- 负责把经济、建造、战斗奖励回流串成主路径
- 在扩张切片中负责第一块扩张区的目标推进和状态编排
- 在 round-08 中负责扩张区后挑战入口的准入状态、奖励回流编排和目标推进

#### ElementEconomySystem

- 管基础元素资源
- 管基础货币或等价收益
- 对外提供 HUD 所需的核心数值

#### BuildPadSystem

- 管建造位的未激活 / 已建造 / 可升级状态
- 管建造与升级的前置条件检查
- 在扩展切片中负责首个采集器的第一次升级
- 在后续切片中负责首个采集器的持续自动产出节奏
- 在第二经营节点切片中负责 `ET_RefineryPad_A` 的解锁与激活

#### BattleLoopSystem

- 管第一类战斗入口状态
- 管战斗完成后的奖励回流

### View-to-Object Mapping

| View | Binds To | Data Source |
|------|------|------|
| `ElementHUDView` | `ET_HUDRoot` | `ElementEconomySystem` / `ElementalTycoonSystem` |
| `ExtractorPadView` | `ET_PrimaryExtractorPad` | `BuildPadSystem` |
| `RefineryPadView` | `ET_RefineryPad_A` | `BuildPadSystem` |
| `ExpansionZoneView` | `ET_ExpansionZone_A` | `ElementalTycoonSystem` |
| `PostExpansionBattleGateView` | `ET_BattleGate_Beta` | `ElementalTycoonSystem` |
| `BuildPadPromptView` | `ET_BuildPromptAnchor` | `BuildPadSystem` |
| `BattleGateView` | `ET_BattleGate_Alpha` / `ET_BattleGateLabelAnchor` | `BattleLoopSystem` |
| `RewardPopupView` | `ET_RewardPopupAnchor` | `BattleLoopSystem` / `ElementEconomySystem` |

### Round-08 Challenge Contract

对象：

- `ET_BattleGate_Beta`

状态：

- `locked`
- `available`
- `completed`

解锁前提：

- `ET_ExpansionZone_A` 已完成解锁

结果：

- 玩家可进入第二挑战入口
- 奖励继续回流现有 `currency / primary element` 经济系统
- 当前目标推进到下一阶段占位文案

约束：

- 本轮只允许一个新挑战入口
- 不引入第二套战斗系统
- 不引入新资源类型

### Interactive Prefab Shell Contract

对 `ET_PrimaryExtractorPad`、`ET_RefineryPad_A`、`ET_BattleGate_Alpha` 这类自动触碰对象，当前 feature contract 固定以下结构：

- root object:
  - `MeshFilter`
  - `MeshRenderer`
  - `DouyinNetworkGuid`
  - `DouyinScript`
  - `Rigidbody`
  - `BoxCollider (isTrigger = true)`
- child object:
  - `SolidCollider`
  - `BoxCollider (isTrigger = false)`

约束：

- root trigger 用于官方 `OnPlayerTriggerEnter / OnActorTriggerEnter`
- child `SolidCollider` 用于实体阻挡
- root trigger 不能被 `SolidCollider` 完全包在里面
- 不允许用 root scale pulse 驱动交互反馈
- 如果某个新交互对象不触发，优先与已跑通的 `ET_PrimaryExtractorPad` 做同壳 A/B

## Responsibility Boundaries

### Producer

- 管阶段目标
- 管范围和 blocker
- 不直接写代码或改场景

### Game Designer

- 定义经济、建筑、战斗主循环
- 不直接决定具体 Unity 组件接线

### Architect

- 定义命名、模块边界、契约变更传播

### Lua Programmer

- 实现 Lua 逻辑
- 不擅自改场景结构

### Unity Configurer

- 搭建对象、挂脚本、配组件、回读配置
- 不擅自扩玩法模块

### UI Art

- 负责 HUD 和世界空间 UI 的最小可读方案

### Technical Artist

- 负责 AI 占位资源、反馈效果和风格统一策略

### Review Checker

- 负责规则命中、root cause 分层、validation report

### QA Tester

- 负责主路径 playtest、回归矩阵和体验缺陷

## First-Round Gameplay Contract

### Economy

- 玩家进入场景后，能在 1 分钟内理解基础货币和基础元素资源的来源
- 玩家可激活第一类采集建筑并开始产出
- 基础资源可转化为建造或升级收益
- 升级后的首个采集器应体现持续自动产出，而不是只依赖一次性奖励

### Building

- 至少一个建造位可从“未激活 -> 已建造 -> 可升级”
- 玩家靠近或真实触碰首个建造位时，必须能触发首轮激活反馈或状态变化
- 建造和升级的前置条件可被 HUD 或世界空间 UI 读出来
- 第一轮扩展切片中，首次挑战奖励应足以驱动首个采集器升级到下一等级

### Battle

- 至少一个轻战斗入口存在
- 玩家靠近或真实触碰首个战斗入口时，必须能触发状态反馈、挑战结算或明确的未解锁反馈
- 进入后可获得稀有奖励或经营加成
- 奖励可明确回流经济系统

### UI

- HUD 至少显示：
  - 货币
  - 基础元素数
  - 当前目标提示
- 世界空间 UI 至少支持：
  - 建造提示
  - 挑战入口提示
  - 奖励弹出

### UI Data Mapping

| UI Element | Source System | Required Timing |
|------|------|------|
| `currency` | `ElementEconomySystem` | 进入世界后尽快可见 |
| `primary element count` | `ElementEconomySystem` | 第一类采集建筑激活后持续刷新 |
| `current objective` | `ElementalTycoonSystem` | 开局与阶段切换时刷新 |
| `build prompt` | `BuildPadSystem` | 靠近建造位时刷新 |
| `battle gate prompt` | `BattleLoopSystem` | 满足门槛后刷新 |
| `reward popup` | `BattleLoopSystem` | 战斗完成后立刻显示 |
| `expansion objective` | `ElementalTycoonSystem` | 双节点经营完成后推进 |

### Interaction Contract

| Interactive Object | Expected Trigger | Required Result |
|------|------|------|
| `ET_PrimaryExtractorPad` | 玩家靠近或触碰对象本体 | `BuildPadSystem` 状态变化、建造提示变化、目标/HUD 可继续推进 |
| `ET_RefineryPad_A` | 玩家靠近或触碰对象本体 | `BuildPadSystem` 状态变化、精炼台提示变化、目标/HUD 可继续推进 |
| `ET_BattleGate_Alpha` | 玩家靠近或触碰入口对象 | `BattleLoopSystem` 状态变化或奖励反馈、挑战提示/HUD 可继续推进 |

### Expansion Contract

#### Expansion Object

- `ET_ExpansionZone_A`

#### Expected States

- `locked`
- `available`
- `unlocked`

#### Unlock Preconditions

- 首个采集器已升级到 `Lv2`
- `ET_RefineryPad_A` 已处于 `built`
- 玩家货币与元素数满足扩张成本

#### Required Result

- 玩家能支付扩张成本
- 扩张区会从锁定态切到已解锁态
- 场景中应有可见变化，不允许只有内部状态切换
- `ElementalTycoonSystem` 会把目标推进到扩张后的下一阶段

## Validation Contract

首轮验证至少应覆盖：

- 经济主循环是否跑通
- 建筑位是否能进入建造 / 升级状态
- 战斗入口是否可触发
- 实体触碰或靠近后是否真的引发系统状态变化
- 奖励是否回流经营系统
- HUD 是否同步刷新
- 世界空间 UI 是否可读
- QA 是否能指出 blocker、节奏断档和信息不清

### Validation Ownership

| Validation Area | Primary Owner | Secondary Owner |
|------|------|------|
| Lua 结构与规则 | `review-checker` | `lua-programmer` |
| 场景对象与挂载 | `unity-configurer` | `review-checker` |
| HUD / 世界空间 UI 可读性 | `ui-art` | `qa-tester` |
| 占位资源与反馈一致性 | `technical-artist` | `qa-tester` |
| 主路径体验 | `qa-tester` | `producer` |

## Global Rule Pack

当前旗舰样本默认共享下面这些 `must_follow_rules`：

- `DVR-RULE-ENTRY-001`
- `DVR-RULE-ENTRY-002`
- `DVR-RULE-LOADER-001`
- `DVR-RULE-LIFECYCLE-001`
- `DVR-RULE-EVENT-001`
- `DVR-RULE-EVENT-002`
- `DVR-RULE-NET-001`
- `DVR-RULE-NET-002`
- `DVR-RULE-SCENE-001`
- `DVR-RULE-REGISTER-001`

## Out Of Scope For Round 01

- 多人同步经营
- 复杂地块编辑
- 多元素生产链并行
- 复杂敌人 AI
- 高保真终版美术

## Acceptance Criteria

- 设计、Lua、Unity、UI、技术美术、QA、review、reconciliation 都可从这份契约找到自己的边界
- 命名和对象关系稳定可回读
- 首轮 task pack 可直接由本契约派生
- 首轮实现角色不需要再猜测“哪个对象归谁、哪个 UI 读哪个系统”
