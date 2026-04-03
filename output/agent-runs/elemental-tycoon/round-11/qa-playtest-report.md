# Elemental Tycoon Round-11 QA 运行验证报告

## 目标

验证 `round-11` 的完整闭环是否成立：

- `ET_ChargeCrystal_D`
- `ET_OverdrivePad_D`
- `ET_BattleGate_Epsilon`
- 官方 `Throw` 按钮攻击输入
- 奖励回流与 HUD 目标推进

## 预期主路径

1. 先完成 `ET_BattleGate_Delta`
2. HUD 目标推进到 `目标：前往充能晶体`
3. 玩家进入 `ET_ChargeCrystal_D`
4. 玩家按下 `Throw` 按钮，直到晶体充能完成
5. HUD 目标推进到 `目标：激活 Overdrive 节点`
6. 玩家触碰 `ET_OverdrivePad_D`
7. 新经营节点激活，并出现可见经济增量反馈
8. HUD 目标推进到 `目标：前往 Epsilon 挑战入口`
9. 玩家进入 `ET_BattleGate_Epsilon`
10. 玩家按下 `Throw` 按钮直到挑战完成
11. 出现奖励弹窗，HUD 金币/元素增加
12. HUD 目标推进到 `目标：攻击经营回流阶段已完成，等待下一轮内容`

## 日志重点

应重点检查这些日志前缀：

- `[ElementalAttackSystem]`
- `[BuildPadSystem]`
- `[ChargeCrystalView]`
- `[OverdrivePadView]`
- `[EpsilonBattleGateView]`
- `[ElementHUDView]`

## 回写

- 运行结果：通过
- 是否通过：是
- 日志路径：
  - `/Users/tiger/Downloads/ProximaLog_2026-04-03_19-38-48.log`
- 发现的问题：
  - 初次运行中，HUD 已推进到 `目标：前往充能晶体`，但进入 `ET_ChargeCrystal_D` 后 `Throw` 按钮未激活。
  - 根因已定位为运行态交互区摆位偏离已验证攻击区带，导致玩家视觉上接近目标，但未稳定进入 trigger。
  - 已修正 `ET_ChargeCrystal_D` 的场景位置，并在 `ChargeCrystalView.lua` 中补入最小 trigger 诊断日志。
  - 修正后用户复测通过，`Throw` 按钮可激活，`ET_ChargeCrystal_D -> ET_OverdrivePad_D -> ET_BattleGate_Epsilon` 全链路成立。
