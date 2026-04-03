# Elemental Tycoon Round-09 Producer Scope Frame

## Round Type

`playable stage pack`

## Goal

把 round-09 定义为：

`post-expansion frontier stage pack`

也就是在 round-08 的扩张后挑战基线之上，一次性推进下一段可玩阶段，而不是再拆成单对象修补。

## In Scope

### 1. Second Frontier Unlock

- 新增第二块扩张目标 `ET_ExpansionZone_B`
- 它应成为 round-08 奖励回流之后的下一笔明确资源消耗

### 2. Third Economy Node

- 新增第三个经营节点 `ET_CatalystPad_B`
- 该节点必须位于新扩张区内
- 它应让玩家感受到“解锁新区 -> 获得更高产出能力”的阶段进步

### 3. Frontier Challenge Follow-Up

- 新增一个与新扩张区绑定的挑战入口 `ET_BattleGate_Gamma`
- 它不需要重写战斗系统
- 但必须形成新的奖励回流闭环

### 4. Pack-Level UX Completeness

- HUD 目标推进
- 世界提示
- 新对象的占位视觉反馈
- 同轮 QA / validation / reconciliation

### 5. Spatial Layout Freeze

- 本轮不再接受“哪里有空位就把对象摆哪里”的场景推进方式
- round-09 必须补出当前旗舰样本的最小空间布局基线
- 后续 round 的对象扩张要建立在这个布局基线之上，而不是继续临场排布

## Out Of Scope

- 新资源类型
- 大规模战斗系统重写
- 高保真终版美术
- 多人或社交玩法
- 完整基地可视化重构

## Why This Pack

当前系统已经在 `round-08` 前证明：

- 首条经营闭环成立
- 双节点经济成立
- 第一块扩张区成立
- 扩张后挑战成立

下一轮如果继续做微切片，只会重复工件成本。

因此 round-09 应直接证明：

`系统能按一个完整阶段包扩展内容，而不是只会修一个点。`

## Exit Criteria

round-09 只有在下面整包成立时才算完成：

1. `ET_ExpansionZone_B` 可解锁
2. `ET_CatalystPad_B` 可激活并进入产出
3. `ET_BattleGate_Gamma` 可进入并完成奖励回流
4. HUD 目标能推进到新阶段完成态
5. 世界文字和交互壳沿用稳定模板，不重走旧试错
6. QA / validation / reconciliation 同轮完成
7. 当前 playable lane 与后续 reserve band 已被明确记录，后续 round 不再默认从地面边缘起对象

## Mandatory Reuse

本轮必须复用：

- [docs/flagship-speedup-package.md](/Users/_work/code/Claude-Code-Game-Studios/docs/flagship-speedup-package.md)
- [docs/douyin-vworld-stable-pattern-templates.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-stable-pattern-templates.md)

特别是：

- interactive prefab shell template
- world prompt text template
- objective refresh template
- minimum runtime debug pattern

## Handoff

- next role: `game-designer`
- next task: define the round-09 playable stage pack in the GDD and freeze pack-level progression
