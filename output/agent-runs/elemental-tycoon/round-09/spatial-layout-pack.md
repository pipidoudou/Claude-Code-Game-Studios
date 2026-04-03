# Elemental Tycoon Round-09 Spatial Layout Pack

## Purpose

这份工件把 `round-09` 暴露出来的空间问题正式收敛成布局方案。

目标不是只给一组临时坐标，而是冻结：

- 基地轮廓
- 玩家主路径
- 扩张区分层
- 后续 round 的预留方向

## Design Intent

当前旗舰样本应至少让玩家在空间上读出这 4 层关系：

1. `Base`
2. `Core Production`
3. `Expansion Frontier`
4. `Challenge Forward Path`

如果这些层关系读不出来，就还只是“功能对象摆在地上”，不是大亨型原型。

## Layout Principles

- 玩家出生后，视线前方应先看见基地核心和第一经营链，而不是直接看见所有后续内容
- 第一经营区应围绕基地核心形成一个小簇，而不是完全线性摊开
- 挑战入口应充当从“基地经营段”进入“扩张段”的门槛
- 扩张区 A / B 应表现为两个连续但可区分的空间带
- `ET_BattleGate_Gamma` 后方必须保留后续扩张 reserve，不允许把本轮内容顶到地面边缘

## Spatial Bands

| Band | Purpose | Intent |
|------|------|------|
| `Base Core` | 出生点、核心晶体、第一眼视觉焦点 | 让玩家知道这是自己的基地 |
| `Core Production` | 首轮采集器、精炼台 | 让经营对象围绕基地而不是散落 |
| `Alpha Gate Threshold` | 首战入口 | 作为从经营到挑战的空间门槛 |
| `Expansion A` | 第一扩张区与 Beta 挑战 | 形成第一段外扩 |
| `Expansion B` | 第二扩张区与催化节点 | 形成更远的 frontier 层 |
| `Forward Reserve` | round-10 以后预留 | 禁止当前轮占满 |

## Placement Plan

| Object | Position | Role In Space |
|------|------|------|
| `ET_PlayerSpawn` | `(-11.5, 0.0, -0.6)` | 出生在基地左后侧，进入场景先看基地 |
| `ET_CoreCrystal` | `(-9.2, 0.75, 0.2)` | 基地视觉中心 |
| `ET_PrimaryExtractorPad` | `(-6.2, 0.5, -1.8)` | 核心生产区左前 |
| `ET_RefineryPad_A` | `(-5.8, 0.35, 2.0)` | 核心生产区右前，与采集器形成小簇 |
| `ET_BattleGate_Alpha` | `(-0.8, 1.0, 0.1)` | 离开基地进入挑战/扩张段的门槛 |
| `ET_ExpansionZone_A` | `(4.4, 0.5, -1.0)` | 第一扩张区，偏左展开 |
| `ET_BattleGate_Beta` | `(8.8, 0.5, -0.8)` | 第一扩张段的挑战终点 |
| `ET_ExpansionZone_B` | `(14.0, 0.5, 1.1)` | 第二扩张区，偏右展开，体现进一步外扩 |
| `ET_CatalystPad_B` | `(17.2, 0.35, 2.4)` | frontier 经营节点，放在 B 区内部而非主线正中 |
| `ET_BattleGate_Gamma` | `(22.0, 0.5, 0.3)` | frontier 挑战前门 |

## Ground Coverage

- `Plane` 应覆盖 `x = -18` 到 `32`
- `Plane` 应覆盖 `z = -8` 到 `8`
- 当前可玩对象只使用前半段，后半段作为未来预留

## UI / Anchor Notes

- `ET_BuildPromptAnchor` 跟随 `ET_PrimaryExtractorPad`
- `ET_BattleGateLabelAnchor` 跟随 `ET_BattleGate_Alpha`
- 世界空间提示默认落在对象局部上方，但不得与相邻对象提示重叠

## Execution Rule

- `unity-configurer` 只能按本布局包实现坐标和区域关系
- 如果后续 round 想改宏观布局，必须先更新本工件及 contract
