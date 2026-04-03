# Elemental Tycoon Round 05 Scope Frame

## Round Goal

round-05 的目标是在 round-04 已形成第一次升级选择的基础上，让基地开始表现出持续运转的经营节奏：

1. 首个采集器激活后可持续产出基础资源
2. 升级到 Lv2 后，持续产出效率明显提高
3. 玩家可以通过等待观察到资源自动增长
4. 世界提示和目标文案能表达“运转中”的状态

## Producer Decision

本轮决定：

- `advance with automatic economy pacing before second production object`

原因：

- round-04 的主要残留缺口已经明确为“自动经营节奏仍偏薄”
- 若现在直接接 `ET_RefineryPad_A`，会同时引入对象接线、玩法定义和验证范围扩张
- 先把自动产出补足，能让后续第二生产对象更像“扩展已有经营系统”，而不是勉强堆内容

## In Scope

- 首个采集器的持续自动产出
- Lv1 与 Lv2 的产出差异
- 与持续产出对应的目标 / 世界提示变化

## Out Of Scope

- `ET_RefineryPad_A` 玩法接入
- 第二资源链
- 新战斗内容
- 多采集器并行

## Exit Criteria

- 采集器激活后等待可看到资源自动增长
- 升级到 Lv2 后自动增长速度更高
- 当前目标与提示能够传达“持续运转”状态
