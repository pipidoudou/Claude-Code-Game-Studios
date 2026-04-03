# Elemental Tycoon Round-12 Spatial Layout Pack

## Purpose

这份工件冻结 `round-12` 的战斗原型空间结构，确保真实战斗实体不是临时塞在 `Epsilon` 后面，而是形成一段新的战斗体验带。

## Design Intent

`round-12` 的空间感受应读出这 4 层关系：

1. `Epsilon Exit`
2. `Combat Arena Threshold`
3. `Sentinel Engagement Lane`
4. `Zeta Completion Gate`

## Layout Principles

- `ET_CombatArena_F` 应作为 `round-11` 完成后的下一段自然入口
- `ET_ElementalSentinel_F` 必须位于 arena 内部核心位置，而不是贴边摆放
- `ET_BattleGate_Zeta` 必须位于 sentinel 后方，作为战斗完成终点
- 本轮不得把对象继续挤在 `Epsilon` 附近临界边缘
- `Zeta` 后方必须继续保留产品化阶段预留带

## Spatial Bands

| Band | Purpose | Intent |
|------|------|------|
| `Epsilon Exit` | 承接 round-11 完成点 | 从回流阶段过渡到真实战斗阶段 |
| `Combat Arena` | 战斗入口与边界 | 宣布一场真正战斗开始 |
| `Sentinel Core` | 战斗实体核心区 | 让玩家聚焦真正主目标 |
| `Zeta Completion` | 战斗完成终点 | 收口奖励和阶段完成 |
| `Product Reserve` | round-13+ 预留 | 禁止当前轮吃满地面前沿 |

## Placement Plan

| Object | Position | Role In Space |
|------|------|------|
| `ET_BattleGate_Epsilon` | `(54.4, 0.5, 0.1)` | round-11 终点，作为 round-12 入口参照 |
| `ET_CombatArena_F` | `(61.2, 0.5, 0.0)` | 宣布战斗开始的 arena 门槛 |
| `ET_ElementalSentinel_F` | `(66.4, 0.8, 0.0)` | arena 内核心主目标 |
| `ET_BattleGate_Zeta` | `(71.0, 0.5, 0.0)` | 战斗完成终点 |

## Ground Coverage

- `Plane` 应至少覆盖 `x = -18` 到 `84`
- `Plane` 应至少覆盖 `z = -8` 到 `8`
- `round-12` 结束后仍需保留 `x = 73` 到 `84` 的产品化预留带

## UX / Readability Notes

- `ET_CombatArena_F` 应优先强调“进入战斗原型区”
- `ET_ElementalSentinel_F` 应优先强调“击败元素哨兵”
- `ET_BattleGate_Zeta` 应优先强调“战斗完成 / 奖励领取”
- 3 个对象的世界提示不能在同一视线里互相压住

## Execution Rule

- `unity-configurer` 只能按本布局包实现 `round-12` 的宏观关系
- 如果战斗体验需要局部调尺寸或提示高度，可以改局部参数，但不能绕过本布局工件改宏观摆位
