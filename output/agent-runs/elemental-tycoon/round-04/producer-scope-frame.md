# Elemental Tycoon Round 04 Scope Frame

## Round Goal

round-04 的目标不是继续堆反馈 polish，而是在 round-03 已完成完整路径验证的基础上，补出第一条真实成长选择：

1. 玩家完成首个挑战
2. 奖励回流到经济系统
3. 玩家返回首个采集器
4. 玩家消耗奖励完成第一次升级
5. HUD / 世界提示 / 目标同步反映升级结果

## Producer Decision

本轮决定：

- `advance with scoped content expansion`

原因：

- round-03 已证明反馈增强和完整路径回归都成立
- 若继续只做 polish，收益开始递减
- GDD 中“第一轮收益购买升级或第二个生产相关对象”仍未真正落成
- 选择“首个采集器升级到 Lv2”比“立即接第二生产对象”更稳，跨域改动更小

## In Scope

- 首个采集器的第一次升级
- 升级资源消耗
- 升级后的 HUD / 目标 / 世界提示变化
- 升级后的额外产出感

## Out Of Scope

- 第二资源链
- `ET_RefineryPad_A` 的正式玩法接入
- 新战斗区
- 多建筑并行管理
- 终版美术升级反馈

## Risks

| Risk | Impact | Owner | Mitigation |
|------|------|------|------|
| 升级逻辑与原有激活逻辑混淆 | 破坏 round-02/03 已跑通交互 | `lua-programmer` | 保持升级只发生在 battle completed 之后 |
| 升级成本和回报不清 | 玩家看不懂为什么回到采集器 | `game-designer` / `ui-art` | 把升级成本明确写进世界提示 |
| scope 漂移到第二生产对象 | round-04 膨胀 | `producer` | 明确冻结 `ET_RefineryPad_A` 仍为后续切片 |

## Exit Criteria

- 首个采集器可升级到 Lv2
- 奖励能被真实消耗
- 目标文案能推进到升级完成
- 不破坏已验证的经营 -> 挑战 -> 奖励回流闭环
