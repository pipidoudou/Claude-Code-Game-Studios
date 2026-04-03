# Elemental Tycoon Round-11 Spatial Layout Pack

## Purpose

这份工件冻结 `round-11` 的空间结构，确保“攻击驱动经营回流”不是又在 `Delta` 后面临时塞 3 个对象，而是形成一段有明显层次的回流带。

目标：

- 让玩家读出“先把攻击能力用在充能上，再把结果转成经营节点，最后进入新挑战”
- 让 `round-11` 从 `round-10` 的攻击区自然延续，而不是并排追加
- 保留 `round-12` 的继续扩张空间

## Design Intent

`round-11` 的空间感受应读出这 4 层关系：

1. `Delta Exit`
2. `Charge Crystal Threshold`
3. `Overdrive Node Lane`
4. `Epsilon Challenge Gate`

## Layout Principles

- `ET_ChargeCrystal_D` 应靠近 `Delta` 后的第一落点，让玩家立即知道攻击能力仍然有用途
- `ET_OverdrivePad_D` 必须和充能晶体拉开一段中距，形成“战斗行为 -> 经营回流”的中间层
- `ET_BattleGate_Epsilon` 必须作为最远端终点出现，形成新回流节点之后的正式检验
- 本轮继续保持单向前进主路径，但允许 `z` 方向轻微摆动
- `Epsilon` 后方必须继续保留下一轮预留带

## Spatial Bands

| Band | Purpose | Intent |
|------|------|------|
| `Delta Exit` | 承接 `round-10` 完成点 | 让玩家从攻击阶段自然过渡到回流阶段 |
| `Charge Crystal` | 攻击充能区 | 明确攻击正在重新服务经营 |
| `Overdrive Node` | 新经营节点区 | 给玩家可见的回流与基地强化反馈 |
| `Epsilon Threshold` | 新挑战入口 | 作为回流后新能力检验 |
| `Forward Reserve` | `round-12+` 预留 | 禁止当前轮吃满地面前沿 |

## Placement Plan

| Object | Position | Role In Space |
|------|------|------|
| `ET_BattleGate_Delta` | `(36.8, 0.5, 0.2)` | `round-10` 终点，作为 round-11 入口参照 |
| `ET_ChargeCrystal_D` | `(42.6, 0.7, -1.4)` | Delta 后第一阶段目标，强调“继续攻击” |
| `ET_OverdrivePad_D` | `(48.2, 0.5, 1.4)` | 回流经营节点，和晶体形成明显中段转换 |
| `ET_BattleGate_Epsilon` | `(54.4, 0.5, 0.1)` | round-11 远端挑战终点，回收主路径 |

## Ground Coverage

- `Plane` 应至少覆盖 `x = -18` 到 `64`
- `Plane` 应至少覆盖 `z = -8` 到 `8`
- `round-11` 结束后仍需保留 `x = 59` 到 `66` 的下一轮预留带

## UX / Readability Notes

- `ET_ChargeCrystal_D` 的世界提示应强调“攻击充能晶体”
- `ET_OverdrivePad_D` 的提示应强调“激活 Overdrive 节点”
- `ET_BattleGate_Epsilon` 的提示应强调“需 Overdrive 节点已建成”
- 这 3 个对象的世界文字不得在同一视线里互相压住

## Execution Rule

- `unity-configurer` 只能按本布局包实现 `round-11` 的宏观坐标关系
- 如果 `architect` 调整对象依赖链，可改状态关系，但不能绕过本布局工件直接临场摆放
- 如果 `round-11` 的实现发现空间不足，应先更新本工件和 contract，再改场景
