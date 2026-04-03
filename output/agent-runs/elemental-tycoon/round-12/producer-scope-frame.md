# Elemental Tycoon Round-12 Producer Scope Frame

## Round Type

`combat prototype stage pack`

## Goal

把 round-12 定义为：

`first real combat entity stage pack`

也就是在 round-11 已经证明“攻击可以服务经营回流”的基础上，第一次把战斗目标从门、晶体、功能区推进到真实战斗实体。

## In Scope

### 1. Combat Arena

- 新增战斗入口区 `ET_CombatArena_F`
- 它负责表达战斗阶段开始与 arena 边界
- 它不能替代战斗实体本身

### 2. Real Combat Target

- 新增第一类真实战斗实体 `ET_ElementalSentinel_F`
- 它必须成为本轮的真正主目标
- 玩家必须通过 `Throw` 对其累计命中并完成击败

### 3. Zeta Completion

- 新增战斗终点 `ET_BattleGate_Zeta`
- 它必须建立在 `ET_ElementalSentinel_F` 已击败的前提上
- 它用于发放奖励并收口 round-12 的战斗阶段

### 4. Combat Feedback Upgrade

- 本轮必须加入比 round-10 / round-11 更明确的：
  - 命中反馈
  - 战斗状态反馈
  - 完成反馈

## Player Promise

本轮玩家应感知到：

1. 战斗对象第一次不再只是“功能门 / 功能晶体”
2. 自己正在击败一个真实目标，而不是只验证按钮是否生效
3. 战斗仍然服务大亨主循环，而不是与经营脱节

## Out Of Scope

- 完整敌人 AI
- 新资源类型
- 新经营节点
- 独立复杂战斗 HUD
- 场景终版美术

## Why This Pack

当前离 `near-production-prototype` 最大的差距，不再是经营节点不够多，而是：

- 战斗还更像验证桩
- 玩家还没有真正“在打一个敌对目标”的感受

所以 round-12 的价值是：

`先把战斗从“验证输入”提升到“可信的轻战斗原型”，再进入后续产品化体验阶段。`

## Exit Criteria

round-12 只有在下面整包成立时才算完成：

1. `ET_CombatArena_F` 可进入并能明确表达战斗开始
2. `ET_ElementalSentinel_F` 成为真实可攻击目标
3. 玩家通过 `Throw` 击败 `ET_ElementalSentinel_F`
4. 战斗命中、状态、完成反馈明显强于 round-10 / round-11
5. `ET_BattleGate_Zeta` 在战斗完成后收口奖励和目标推进
6. 奖励继续回流现有经济系统
7. QA 能把本轮描述为“轻战斗原型成立”，而不是“按钮验证通过”

## Mandatory Reuse

本轮必须复用：

- [docs/near-production-prototype-plan-v2.md](/Users/_work/code/Claude-Code-Game-Studios/docs/near-production-prototype-plan-v2.md)
- [docs/flagship-speedup-package.md](/Users/_work/code/Claude-Code-Game-Studios/docs/flagship-speedup-package.md)
- [docs/douyin-vworld-stable-pattern-templates.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-stable-pattern-templates.md)
- [output/agent-runs/elemental-tycoon/round-11/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/spatial-layout-pack.md)

## Handoff

- next role: `game-designer`
- next task: define round-12 combat-experience-pack and spatial-layout-pack before contract freeze
