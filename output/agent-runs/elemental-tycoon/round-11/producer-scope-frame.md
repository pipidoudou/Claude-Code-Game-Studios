# Elemental Tycoon Round-11 Producer Scope Frame

## Scope Decision

把 round-11 定义为：

`attack-driven economy return stage pack`

也就是在 round-10 的稳定攻击能力基线之上，第一次让玩家把“主动攻击”重新转化为经营扩张收益，而不是把攻击能力停留在单独试炼和单独挑战上。

## In Scope

- 新增攻击充能对象 `ET_ChargeCrystal_D`
- 新增第四经营节点 `ET_OverdrivePad_D`
- 新增新挑战入口 `ET_BattleGate_Epsilon`
- 继续沿用 spatial-layout-first 与 stable template 规则

## Player Promise

本轮玩家应感知到：

1. Delta 之后还有新的可前进区域
2. 攻击不只是为了完成一个挑战，而是能推动新的经营节点开启
3. 新经营节点建成后，会反过来打开下一段挑战

## Why This Round

- round-10 已经证明官方 `Throw` 按钮与最小投射反馈可稳定工作
- 下一轮不该回头修攻击基线，而应证明攻击能力能服务 tycoon 主循环
- 这比直接上完整敌人系统更符合当前范围控制，也更适合作为近原型阶段的下一段

## Explicitly Deferred

- 完整敌人 AI
- 新资源类型
- 基地升级大回合
- 独立战斗 UI 重构

## Completion Bar

round-11 只有在下面整包成立时才算完成：

1. `ET_ChargeCrystal_D` 可进入并能通过 `Throw` 攻击充能完成
2. `ET_OverdrivePad_D` 因晶体充能完成而进入可激活
3. `ET_OverdrivePad_D` 激活后提供可见的经济回流增量
4. `ET_BattleGate_Epsilon` 因新经营节点建成而开放
5. 玩家完成 `ET_BattleGate_Epsilon` 后，HUD 与奖励都推进到新的完成态

## Scope Constraints

- round-11 必须继续按 playable stage pack 推进，不拆回微切片
- 只能复用现有攻击输入层，不另造输入系统
- 新对象必须复用稳定交互壳和世界文字模板
- 不修改官方框架或 SDK 文件

## Next Handoff

- next task: define round-11 attack-driven economy return stage-pack design and layout pack before contract freeze
