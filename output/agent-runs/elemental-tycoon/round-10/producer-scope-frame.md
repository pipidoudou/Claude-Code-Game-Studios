# Elemental Tycoon Round-10 Producer Scope Frame

## Round Type

`playable stage pack`

## Goal

把 round-10 定义为：

`player elemental attack stage pack`

也就是在 round-09 的 frontier 稳定基线之上，第一次让玩家获得真实的元素攻击能力，并用这项能力打开下一段挑战内容。

## In Scope

### 1. Attack Unlock

- 新增攻击能力解锁器 `ET_AttackUnlockPad_C`
- 它必须真实赋予玩家元素攻击，而不是只更新 HUD 或文案

### 2. Attack Trial

- 新增试炼区 `ET_AttackTrialZone_C`
- 它必须让玩家确认攻击能力真实可用，而不是只做状态占位

### 3. Delta Challenge

- 新增挑战入口 `ET_BattleGate_Delta`
- 它必须建立在玩家已获得攻击能力的前提上
- 它不需要重写完整战斗系统，但必须形成新的阶段终点和奖励回流

### 4. Pack-Level Spatial Proof

- round-10 必须继续遵守 spatial-layout-first 规则
- 先冻结布局工件，再允许 `unity-configurer` 接场景

## Out Of Scope

- 新资源类型
- 完整基地重美术改造
- 复杂战斗系统重写
- 多人玩法
- 大地图分区系统

## Why This Pack

round-09 已证明：

- 第二段 frontier 扩张能成立
- spatial layout 可以被纳入正式工件链

round-10 应继续证明：

`系统不只是会向前平推节点，还能把玩家能力本身升级成新的玩法维度。`

## Exit Criteria

round-10 只有在下面整包成立时才算完成：

1. `ET_AttackUnlockPad_C` 可激活
2. 玩家获得并能触发元素攻击
3. `ET_AttackTrialZone_C` 可验证攻击能力生效
4. `ET_BattleGate_Delta` 可进入并完成奖励回流
5. HUD 目标能覆盖“获得攻击 -> 试炼 -> 挑战”的完整节奏
5. 本轮布局先于场景接线
6. QA / validation / reconciliation 同轮完成

## Mandatory Reuse

本轮必须复用：

- [docs/flagship-speedup-package.md](/Users/_work/code/Claude-Code-Game-Studios/docs/flagship-speedup-package.md)
- [docs/douyin-vworld-stable-pattern-templates.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-stable-pattern-templates.md)
- [output/agent-runs/elemental-tycoon/round-09/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-09/spatial-layout-pack.md)

## Handoff

- next role: `game-designer`
- next task: define round-10 player-attack stage-pack design and layout pack before contract freeze
