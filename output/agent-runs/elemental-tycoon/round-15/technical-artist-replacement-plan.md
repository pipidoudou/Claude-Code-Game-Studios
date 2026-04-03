# Round 15 Technical Artist Replacement Plan

## Target Replacement Set

- `ET_ExpansionZones/ET_CombatArena_F`
- `ET_ExpansionZones/ET_ElementalSentinel_F`

## Replacement Boundary

- 不改 root 名称与 transform 层级角色
- 统一创建或复用 `ArtPlaceholderSlot`
- 所有占位网格均挂在 `ArtPlaceholderSlot` 下

## Visual Intent

- Arena：平台底座 + 两个信标（红/绿对比）
- Sentinel：主体 + 核心 + 环形结构（蓝/金对比）
- 使用简化几何体（cube/capsule/cylinder/sphere）表达可见差异

## Reusable Pattern Output

- `pattern.art-placeholder-replacement-safety`
- `pattern.art-slot-child-only-replacement`
