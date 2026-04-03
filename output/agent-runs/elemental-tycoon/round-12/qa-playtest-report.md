# Elemental Tycoon Round-12 QA 运行验证报告

## 目标

验证 `round-12` 的完整闭环是否成立：

- `ET_CombatArena_F`
- `ET_ElementalSentinel_F`
- `ET_BattleGate_Zeta`
- 官方 `Throw` 按钮战斗输入
- 战斗奖励回流与 HUD 目标推进

## 预期主路径

1. 先完成 `ET_BattleGate_Epsilon`
2. HUD 目标推进到战斗原型阶段
3. 玩家进入 `ET_CombatArena_F`
4. arena 激活后，`ET_ElementalSentinel_F` 进入可攻击态
5. 玩家按下 `Throw`，直到 sentinel 被击败
6. 玩家看到清晰的命中反馈和完成反馈
7. `ET_BattleGate_Zeta` 进入完成态或可领取态
8. 确认奖励弹窗、HUD 金币/元素增长，以及最终目标是否推进到 round-12 完成态

## 日志重点

应重点检查这些日志前缀：

- `[CombatPrototypeSystem]`
- `[CombatArenaView]`
- `[ElementalSentinelView]`
- `[ZetaBattleGateView]`
- `[ElementHUDView]`

## 回写

- 运行结果：
- 是否通过：
- 日志路径：
- 发现的问题：
