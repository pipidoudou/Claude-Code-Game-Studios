# Elemental Tycoon Round 06 Scope Frame

## Round Goal

round-06 的目标是把 `ET_RefineryPad_A` 接成最小可玩的第二经营节点：

1. 首个采集器升到 Lv2 后，精炼台解锁
2. 玩家前往 `ET_RefineryPad_A`
3. 玩家支付激活成本并启动精炼台
4. 精炼台加入更偏货币化的被动产出
5. 目标推进到“双节点运转”状态

## Producer Decision

本轮决定：

- `advance with ET_RefineryPad_A as the minimum viable second node`

原因：

- round-05 已解决自动经营节奏偏薄的问题
- 当前最主要的结构缺口就是“仍只有一个真实经营节点”
- `ET_RefineryPad_A` 已存在于场景中，适合作为最小第二节点切片

## In Scope

- `ET_RefineryPad_A` 解锁
- `ET_RefineryPad_A` 激活成本
- `ET_RefineryPad_A` 激活后的被动收益
- 第二节点的可见状态反馈

## Out Of Scope

- 第三经营节点
- 新战斗区
- 新资源类型
- 第二节点专属世界提示锚点

## Exit Criteria

- 精炼台可从 locked -> available -> built
- 玩家能完成第二节点激活
- 激活后总被动收益变高
- 目标推进到观察双节点持续产出
