# Elemental Tycoon Round-10 Spatial Layout Pack

## Purpose

这份工件冻结 `round-10` 的空间结构，确保“玩家获得元素攻击能力”不是仅靠新增 3 个对象堆出来，而是形成一个可读的能力成长段。

目标：

- 让玩家在空间上感到自己离开 `frontier B` 后，进入了新的“能力试炼带”
- 把攻击解锁、攻击试炼、Delta 挑战组织成一段连续但分层明确的前进路径
- 保留 `round-11` 继续扩张的预留区，不把当前实现顶到最远边

## Design Intent

`round-10` 的空间感受应读出这 4 层关系：

1. `Gamma Completion Edge`
2. `Attack Unlock Threshold`
3. `Attack Trial Lane`
4. `Delta Challenge Gate`

如果玩家看起来只是又走到 3 个并排的新节点，那这一轮仍然只是工程扩张，不是玩法升级。

## Layout Principles

- `ET_AttackUnlockPad_C` 应靠近 `Gamma` 之后的第一脚落点，让玩家完成 frontier 后立即看到能力成长目标
- `ET_AttackTrialZone_C` 不应与解锁器重叠，必须给玩家留下“先获得能力，再试用能力”的中段空间
- `ET_BattleGate_Delta` 必须作为远端终点出现，形成“能力验证后再进入挑战”的空间门槛
- 这一轮应保持单向前进主路径，但允许 `z` 方向轻微摆动，避免再次退化成机械直线串
- `Delta` 后方必须继续保留下一轮预留带

## Spatial Bands

| Band | Purpose | Intent |
|------|------|------|
| `Gamma Exit` | 承接 `round-09` 完成点 | 让玩家从上一轮自然过渡到新能力段 |
| `Attack Unlock` | 攻击能力激活区 | 明确这是玩家能力升级，而非基地升级 |
| `Attack Trial` | 攻击能力验证区 | 给出可视和操作验证空间 |
| `Delta Threshold` | 新挑战入口 | 作为新能力的首次正式检验 |
| `Forward Reserve` | `round-11+` 预留 | 禁止当前轮吃满地面前沿 |

## Placement Plan

| Object | Position | Role In Space |
|------|------|------|
| `ET_BattleGate_Gamma` | `(22.0, 0.5, 0.3)` | `round-09` 终点，作为 round-10 入口参照 |
| `ET_AttackUnlockPad_C` | `(26.6, 0.5, -1.3)` | Gamma 后第一阶段目标，偏左形成新能力门槛 |
| `ET_AttackTrialZone_C` | `(31.2, 0.5, 1.5)` | 攻击试炼区，偏右形成明显的验证带 |
| `ET_BattleGate_Delta` | `(36.8, 0.5, 0.2)` | round-10 的挑战终点，回收主路径 |

## Ground Coverage

- `Plane` 应至少覆盖 `x = -18` 到 `46`
- `Plane` 应至少覆盖 `z = -8` 到 `8`
- `round-10` 结束后仍需保留 `x = 40` 到 `46` 的下一轮预留带

## UX / Readability Notes

- `ET_AttackUnlockPad_C` 的世界提示应强调“获得攻击能力”
- `ET_AttackTrialZone_C` 的提示应强调“在此验证攻击”
- `ET_BattleGate_Delta` 的提示应强调“需攻击能力已解锁”
- 这 3 个对象的世界文字不得在同一视线里互相压住

## Execution Rule

- `unity-configurer` 只能按本布局包实现 `round-10` 的宏观坐标关系
- 如果 `architect` 调整对象依赖链，可改状态关系，但不能绕过本布局工件直接临场摆放
- 如果 `round-10` 的实现发现空间不足，应先更新本工件和 contract，再改场景
