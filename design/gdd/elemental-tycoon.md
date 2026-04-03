# Elemental Tycoon GDD

## Overview

`Elemental Tycoon` 是当前 Codex 版抖音虚拟世界开发系统的旗舰样本。

目标不是先做一个“看起来很大”的经营游戏，而是做一个：

- 单人可闭环
- 接近上线原型
- 能验证精简核心组游戏工作室协作能力
- 适合抖音虚拟世界 SDK 与 Lua/Unity 工作流落地

的经营 + 轻战斗原型。

## Player Fantasy

玩家进入一个元素基地，从最基础的元素开采开始，逐步：

- 建造
- 产出
- 升级
- 扩张
- 战斗
- 回流经营

形成“越来越像一个活着的元素工坊”的成长体验。

目标感受：

- `Competence`：我能让生产线更高效
- `Autonomy`：我能选择先扩经济还是先解锁战斗收益
- `Discovery`：新元素、新区域、新建筑逐步打开
- `Momentum`：每几分钟都有能看见的成长结果

## Core Pillars

### 1. Clear Growth Through Production

任何回合都应该让玩家感到：

- 资源在增长
- 建筑在变强
- 基地在变完整

### 2. Battle That Serves Economy

战斗不是独立游戏，而是经济循环的加速器和门槛系统。

玩家参与战斗是为了：

- 解锁新资源
- 获得稀有奖励
- 推进更高等级的经营循环

### 3. Readable Mobile-Friendly Feedback

所有系统都必须在移动端风格下保持：

- 目标清楚
- 路径清楚
- HUD 清楚
- 奖励反馈清楚

## First-Version Player Path

首版必须包含这条完整路径：

1. 进入元素基地
2. 看懂当前目标和 HUD
3. 获得或建造第一类元素采集设施
4. 开始自动获得基础元素资源
5. 用第一轮收益购买升级或第二个生产相关对象
6. 解锁新的经济能力或新区域
7. 进入第一类轻战斗或挑战区
8. 获得战斗奖励
9. 用奖励反哺经济系统
10. 形成“经营扩张 -> 战斗解锁 -> 更高产出”的循环

## System Map

### Economy Loop

- 基础元素资源产出
- 货币或等价价值结算
- 建筑成本与升级成本
- 资源 faucet / sink 平衡

### Building Loop

- 建造位
- 建筑解锁
- 建筑升级
- 产能提升可视化
- 第一块扩张区解锁

### Progression Loop

- 区域解锁
- 建筑层级解锁
- 战斗区准入条件
- 更高收益层开放

当前 round-07 的最小 progression 目标：

- 把“更多资源”转成“更大可用空间”

### Battle Loop

- 第一类敌人或挑战节点
- 战斗触发
- 胜利奖励
- 奖励回流经营系统

### UI / Feedback Loop

- HUD：核心货币、元素数、目标提示
- 世界空间 UI：建筑状态、可购买点、奖励提示
- 升级反馈、解锁反馈、战斗反馈

## First-Version Scope

### Must Have

- 开局引导系统
- 一条基础元素生产链
- 至少两级成长感
- 至少一类可进入的战斗/挑战
- 战斗奖励回流经营
- 基础 HUD
- 基础世界空间 UI
- AI 占位美术方案
- 至少一块可解锁扩张区

### Explicit Non-Goals

- 多人强联网经营
- 复杂排行榜或社交系统
- 最终商业级美术
- 大地图内容量
- 大量元素类型和复杂公式

## Content Slice For Round 01

Round 01 只做第一条可玩路径：

- 基地初始区
- 1 类基础元素
- 1 类采集建筑
- 1 类升级路径
- 1 个战斗挑战点
- 1 组奖励回流
- 1 套最小 HUD + 世界空间提示

## Round-Based Success Metrics

### Round 01

- 玩家能完成开局
- 经济主循环能跑通
- 第一类战斗能触发
- UI 能支撑理解
- 可形成第一份 validation / reconciliation

### Round 02

- 基于 QA / review 结果收敛关键问题
- 降低节奏断档和信息不清
- 让主循环更稳、更清晰、更可持续

### Round 04

- 在不扩第二资源链的前提下补出第一次成长选择
- 让玩家能把首个采集器升级到更高等级
- 证明“奖励回流 -> 成长强化”不只是文案，而是可执行玩法

### Round 05

- 让升级后的采集器进入持续自动产出
- 证明经营节奏开始具备“基地自己运转”的感受
- 为后续第二生产对象接入提供更稳的经济基础

### Round 06

- 接入第二个经营节点 `ET_RefineryPad_A`
- 让玩家从单节点经营进入双节点经营
- 证明第二节点可以建立在已有经济与升级节奏之上，而不是另起炉灶

### Round 07

- 在双节点经营基线之上接出第一块可解锁扩张区
- 让玩家拥有新的资源消耗目标，而不是只继续堆叠被动产出
- 证明 tycoon 的成长感开始从“节点变多”推进到“空间扩张”

### Round 08

- 在已解锁扩张区中接出第一类新挑战入口
- 证明扩张区不是纯视觉延展，而是承载新玩法的真实区域
- 让挑战奖励继续回流到当前经济循环，而不是分叉出新资源体系

### Round 09

- 不再做单对象微切片，而是推进一个完整的 frontier stage pack
- 让玩家从“第一块扩张区已完成”推进到“第二块扩张区 + 第三经营节点 + 新挑战回流”
- 证明系统可以按一个完整可玩阶段包扩内容，而不是只会局部修补

### Round 10

- 在 round-09 的 frontier 阶段包之后，推进一个 `player elemental attack stage pack`
- 让玩家第一次具备明确的元素攻击能力，而不是只通过触碰节点推进
- 证明后续 round 可以从“经营与触碰交互”提升到“玩家主动战斗能力 + 更高阶挑战”

### Round 11

- 在 round-10 的攻击能力基线之上，推进一个 `attack-driven economy return stage pack`
- 让玩家证明“主动攻击”不仅能过挑战，还能重新推动经营节点开启
- 证明后续 round 可以把战斗能力继续回流到 tycoon 主循环，而不是把攻击单独隔离成支线

## Round-07 Expansion Slice

### Goal

round-07 只做第一块扩张区 `ET_ExpansionZone_A`：

- 默认锁定
- 玩家在双节点经营稳定后可支付成本解锁
- 解锁后场景中出现明显可见变化
- HUD 目标推进到扩张后的下一阶段

### Player Path Addition

追加到当前稳定路径之后：

1. 玩家完成首个采集器和精炼台的双节点经营
2. HUD 提示新的扩张目标
3. 玩家前往第一块待解锁扩张区
4. 玩家支付扩张成本
5. 扩张区解锁，场景状态变更
6. 目标推进到扩张后的下一阶段

### Expansion-Design Intent

第一块扩张区的作用不是立刻引入整套新内容，而是完成 3 件事：

- 证明资源有新的空间型 sink
- 让玩家看见基地真的在变大
- 为后续第三节点或第二挑战区预留明确容器

### Expansion Rules

- 扩张成本应高于单次节点激活成本，但不能高到打断当前节奏
- 扩张后必须有可见场景变化，而不能只是内部状态位变化
- 扩张区解锁后先不强制接入新的完整战斗系统
- 扩张区应成为后续一项新内容的承载位置，而不是一次性特效

## Round-08 Post-Expansion Challenge Slice

### Goal

round-08 只做扩张区后的第一类新挑战入口 `ET_BattleGate_Beta`：

- 只有在 `ET_ExpansionZone_A` 解锁后才可用
- 位置明确落在已解锁扩张区内
- 触发后给出一轮更高于首战的奖励回流
- 不引入新资源类型和完整战斗系统重写

### Player Path Addition

追加到 round-07 稳定路径之后：

1. 玩家完成扩张区解锁
2. HUD 提示新的挑战目标
3. 玩家前往扩张区内的第二挑战入口
4. 玩家触发第二挑战入口
5. 获得一轮强化当前经济循环的奖励
6. 目标推进到下一阶段占位文案

### Design Intent

第二挑战入口的作用不是提供复杂战斗，而是完成 3 件事：

- 证明扩张区具有真实玩法承载能力
- 证明挑战内容可以跟随空间扩张继续推进
- 为后续第三节点或更高阶战斗内容保留自然入口

### Reward Intent

round-08 的奖励必须满足：

- 仍然回流现有 `currency / primary element` 经济系统
- 奖励强度高于首个挑战入口
- 不应绕开当前经营循环，直接跳过后续成长节奏

### Challenge Rules

- 新挑战入口必须是扩张区内对象，不允许只是状态切换
- 目标提示必须在扩张区解锁后明确刷新
- 奖励反馈必须在 HUD 或世界空间 UI 中可读
- 本轮不做完整敌人系统，不做第二套战斗 UI

## Round-09 Frontier Stage Pack

### Goal

round-09 不再只做一个对象，而是一次性推进下面这组阶段包内容：

- 第二块扩张区 `ET_ExpansionZone_B`
- 第三个经营节点 `ET_CatalystPad_B`
- 新挑战入口 `ET_BattleGate_Gamma`

### Player Path Addition

追加到 round-08 稳定路径之后：

1. 玩家完成扩张区后的第一类挑战
2. HUD 提示新的 frontier 扩张目标
3. 玩家解锁 `ET_ExpansionZone_B`
4. 玩家在新区域中激活 `ET_CatalystPad_B`
5. 第三经营节点开始提供更高层次的产出
6. 玩家前往 `ET_BattleGate_Gamma`
7. 完成新挑战并获得奖励
8. 奖励回流到当前经营系统
9. HUD 目标推进到新的阶段完成态

### Design Intent

这个阶段包的目的不是单纯“继续加一个对象”，而是完成 3 件事：

- 证明扩张后的内容可以形成第二段完整节奏
- 让玩家感受到“新空间 -> 新节点 -> 新挑战 -> 新回流”的完整阶段推进
- 证明 Agent 工作室后续 round 可以围绕一个完整可玩阶段包组织，而不是继续被微切片拖慢

### Pack Rules

- `ET_ExpansionZone_B` 必须是新的明确资源 sink
- `ET_CatalystPad_B` 必须位于第二扩张区内
- `ET_BattleGate_Gamma` 必须建立在新区域已开启的前提上
- 奖励仍然回流现有经济系统，不引入新资源类型
- HUD / 世界提示必须覆盖整条阶段包路径

### UX Rules

- 所有新对象必须复用当前稳定交互壳模板
- 所有世界空间提示必须复用稳定文字模板
- 目标推进必须继续由总状态刷新逻辑驱动，不能回到事件局部覆盖

## Round-10 Player Elemental Attack Stage Pack

### Goal

round-10 应推进下面这组阶段包内容：

- 玩家攻击能力解锁器 `ET_AttackUnlockPad_C`
- 攻击试炼区 `ET_AttackTrialZone_C`
- 新挑战入口 `ET_BattleGate_Delta`

### Player Path Addition

追加到 round-09 稳定路径之后：

1. 玩家完成 `ET_BattleGate_Gamma`
2. HUD 提示解锁玩家元素攻击能力
3. 玩家前往并激活 `ET_AttackUnlockPad_C`
4. 玩家获得第一种可用的元素攻击
5. HUD 提示前往 `ET_AttackTrialZone_C`
6. 玩家在试炼区确认攻击能力真实可用
7. 玩家前往 `ET_BattleGate_Delta`
8. 使用新攻击能力完成新挑战并获得奖励
9. 奖励继续回流经营系统，并把目标推进到下一阶段占位态

### Design Intent

这个阶段包要完成 3 件事：

- 让玩家第一次从“触碰解锁”跨到“主动释放元素攻击”
- 让后续战斗入口不再只是移动到点，而是真正依赖玩家能力成长
- 证明后续 stage pack 可以在不引入新资源类型的前提下提升战斗层次感

### Pack Rules

- `ET_AttackUnlockPad_C` 必须让玩家获得真实可调用的元素攻击能力，而不是只改文案
- `ET_AttackTrialZone_C` 必须用于验证玩家攻击能力可用，不允许只是状态切换占位
- `ET_BattleGate_Delta` 必须建立在玩家已获得攻击能力的前提上
- 奖励仍然回流现有经济系统，不引入新资源类型
- HUD / 世界提示必须覆盖“获得攻击能力 -> 试炼 -> 挑战”的完整路径

## Round-11 Attack-Driven Economy Return Stage Pack

### Goal

round-11 应推进下面这组阶段包内容：

- 攻击充能晶体 `ET_ChargeCrystal_D`
- 新经营节点 `ET_OverdrivePad_D`
- 新挑战入口 `ET_BattleGate_Epsilon`

### Player Path Addition

追加到 round-10 稳定路径之后：

1. 玩家完成 `ET_BattleGate_Delta`
2. HUD 提示前往新的攻击充能目标
3. 玩家在 `ET_ChargeCrystal_D` 用 `Throw` 进行充能
4. 充能完成后，`ET_OverdrivePad_D` 进入可激活
5. 玩家激活新经营节点并看到经济增量反馈
6. HUD 提示前往 `ET_BattleGate_Epsilon`
7. 玩家在新挑战入口继续使用攻击能力完成挑战
8. 奖励继续回流现有经济系统
9. HUD 推进到新的阶段完成态

### Design Intent

这个阶段包要完成 3 件事：

- 让玩家确认主动攻击已经成为经营循环的一部分，而不是一次性试炼能力
- 让新的经营节点不再只依赖“触碰前置”，而是依赖真实玩法能力
- 证明后续 round 可以继续把战斗能力和经济扩张捆在一起推进

### Pack Rules

- `ET_ChargeCrystal_D` 必须通过 `Throw` 输入完成，不允许退回单纯触碰完成
- `ET_OverdrivePad_D` 必须建立在晶体充能完成的前提上
- `ET_BattleGate_Epsilon` 必须建立在新经营节点已激活的前提上
- 奖励仍然回流现有经济系统，不引入新资源类型
- HUD / 世界提示必须覆盖“攻击充能 -> 经营节点 -> 新挑战”的完整路径

## Round-12 Combat Prototype Stage Pack

### Goal

round-12 应推进下面这组阶段包内容：

- 战斗入口区 `ET_CombatArena_F`
- 第一类真实战斗实体 `ET_ElementalSentinel_F`
- 战斗完成终点 `ET_BattleGate_Zeta`

### Player Path Addition

追加到 round-11 稳定路径之后：

1. 玩家完成 `ET_BattleGate_Epsilon`
2. HUD 提示前往新的战斗原型区
3. 玩家进入 `ET_CombatArena_F`
4. arena 激活后，`ET_ElementalSentinel_F` 进入可攻击状态
5. 玩家通过 `Throw` 对真实战斗实体持续命中
6. 玩家看到更明确的命中反馈、战斗状态反馈和完成反馈
7. `ET_ElementalSentinel_F` 被击败后，`ET_BattleGate_Zeta` 进入完成态或可领取态
8. 玩家获得战斗奖励，奖励继续回流现有经济系统
9. HUD 推进到新的阶段完成态

### Design Intent

这个阶段包要完成 3 件事：

- 让战斗目标第一次从“门 / 晶体 / 区域”升级为“真实战斗实体”
- 让玩家读出战斗具有目标、过程和结果，而不是只验证输入是否生效
- 证明后续原型可以在不重写现有输入层的前提下，向更可信的轻战斗推进

### Pack Rules

- `ET_CombatArena_F` 只负责战斗阶段激活与战斗边界表达，不允许直接替代战斗实体本身
- `ET_ElementalSentinel_F` 必须是本轮真正的主目标
- `ET_BattleGate_Zeta` 必须建立在 `ET_ElementalSentinel_F` 已击败的前提上
- 仍然复用官方 `Throw` 按钮，不引入新输入系统
- 奖励仍然回流现有经济系统，不引入新资源类型
- HUD / 世界提示必须覆盖“进入 arena -> 击败实体 -> 完成领取”的完整路径
- 本轮不做完整敌人 AI，只做足够像产品原型的轻战斗实体

## Scene Layout Baseline

### Purpose

从 round-09 开始，场景布局不再允许“对象沿当前剩余空位继续堆叠”。

需要固定一条可以持续扩张的主路径，避免每一轮都因为 `Plane` 边缘、文字重叠、trigger 互相压近而返工。

### Layout Rules

- 当前可玩主路径固定为单向前进带，主要沿世界 `X` 轴展开
- 主交互带的 `Z` 坐标应保持在同一可读范围内，避免玩家来回横跳找对象
- 每个阶段对象之间必须保留肉眼可读的间距，不能让提示文字和交互壳互相覆盖
- `Plane` 必须显式预留下一轮内容空间，不能只覆盖当前已实现对象
- 后续新 round 的对象优先落到预留带，而不是回头挤压已完成段

### Current Stage Bands

- 基地区：`x = -12` 到 `-6`
- 首轮经营区：`x = -8` 到 `-2`
- 首战过渡区：`x = -1` 到 `3`
- 扩张区 A：`x = 4` 到 `10`
- frontier 区 B：`x = 12` 到 `23`
- 攻击区 C：`x = 24` 到 `39`
- 回流区 D：`x = 40` 到 `58`
- 战斗原型区 F：`x = 59` 到 `72`
- 产品化预留区：`x = 73` 到 `84`

### Current Placement Intent

- `ET_PlayerSpawn` 应位于基地前侧，确保玩家开局正前方就是第一经营链
- `ET_PrimaryExtractorPad`、`ET_RefineryPad_A`、`ET_BattleGate_Alpha` 组成首轮闭环
- `ET_ExpansionZone_A` 与 `ET_BattleGate_Beta` 形成第一扩张段
- `ET_ExpansionZone_B`、`ET_CatalystPad_B`、`ET_BattleGate_Gamma` 组成当前 frontier 阶段包
- `ET_AttackUnlockPad_C`、`ET_AttackTrialZone_C`、`ET_BattleGate_Delta` 组成攻击能力段
- `ET_ChargeCrystal_D`、`ET_OverdrivePad_D`、`ET_BattleGate_Epsilon` 组成攻击经营回流段
- `ET_CombatArena_F`、`ET_ElementalSentinel_F`、`ET_BattleGate_Zeta` 组成第一类真实战斗原型段
- 场景与视觉产品化阶段不应直接插入当前战斗带内部，而应使用新的产品化预留区继续推进

## Department Handoff Notes

### For Producer

- 控范围，不允许在第一轮就加多元素、多地图、多敌人
- 优先保证一条完整路径，而不是铺内容

### For Architect

- 先固化对象命名、模块边界、Lua / Unity / UI 契约
- 明确哪些变化需要回写 contract

### For Lua Programmer

- 优先实现经济、建筑、战斗的最小闭环
- 不要抢做场景布置和 UI 视觉决策

### For Unity Configurer

- 先保证基地、建筑位、挑战点和 HUD 挂接能回读验证

### For UI Art / Technical Artist

- 第一轮优先可读性和风格统一，不追求终版质量

### For QA Tester

- 必须围绕完整玩家路径做 playtest，而不是只测单点功能

## Acceptance Criteria

- 旗舰样本定位清晰，不再与 `coin-collection` 混淆
- 任意执行角色都能从本 GDD 理解当前主路径和非目标
- 后续 contract / task pack / validation / reconciliation 可以直接以本文件为上游来源
