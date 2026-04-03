# Elemental Tycoon Round-10 QA 运行验证报告

## 目标

验证 `round-10` 的完整闭环是否成立：

- `ET_AttackUnlockPad_C`
- `ET_AttackTrialZone_C`
- `ET_BattleGate_Delta`
- 官方 `Throw` 按钮攻击输入
- 奖励回流与 HUD 目标推进

## 预期主路径

1. 先完成 `ET_BattleGate_Gamma`
2. HUD 目标推进到 `目标：激活元素攻击解锁器`
3. 玩家触碰 `ET_AttackUnlockPad_C`
4. 出现官方 `Throw` 按钮，且按钮文案不再为空
5. HUD 目标推进到 `目标：前往攻击试炼区`
6. 玩家进入 `ET_AttackTrialZone_C`
7. 玩家按下 `Throw` 按钮
8. 可见最小投射反馈，试炼区状态变为完成
9. HUD 目标推进到 `目标：前往 Delta 挑战入口`
10. 玩家进入 `ET_BattleGate_Delta`
11. 连续按下 `Throw` 按钮直到挑战完成
12. 出现奖励弹窗，HUD 金币/元素增加
13. HUD 目标推进到 `目标：元素攻击阶段已完成，等待下一轮内容`

## 核查点

### 输入与按钮

- `Throw` 按钮在解锁前不可见
- 解锁后 `Throw` 按钮可见
- 进入试炼区或 Delta 区时，`Throw` 按钮应变为可点击
- 按钮文案应随目标变化

### 视觉与反馈

- `ET_AttackUnlockPad_C` 的提示文字可读
- `ET_AttackTrialZone_C` 的提示文字朝向正确
- `ET_BattleGate_Delta` 的提示文字朝向正确
- 攻击时可见最小投射反馈
- Delta 完成时可见奖励弹窗

### 状态推进

- `ET_AttackUnlockPad_C`：`locked -> available -> built`
- `ET_AttackTrialZone_C`：`locked -> available -> completed`
- `ET_BattleGate_Delta`：`locked -> available -> completed`

## 日志重点

应重点检查这些日志前缀：

- `[ElementalAttackSystem]`
- `[AttackUnlockPadView]`
- `[AttackTrialZoneView]`
- `[DeltaBattleGateView]`
- `[ElementHUDView]`

## 回写

- 运行结果：玩家已可按预期完成 `ET_AttackUnlockPad_C -> ET_AttackTrialZone_C -> ET_BattleGate_Delta` 的完整路径；`Throw` 按钮在解锁后可见且可用，试炼命中、Delta 挑战完成、奖励回流与 HUD 目标推进均正常。
- 是否通过：通过
- 日志路径：本轮以实际运行验证为主，当前未额外登记新的日志文件路径
- 发现的问题：无阻塞问题
