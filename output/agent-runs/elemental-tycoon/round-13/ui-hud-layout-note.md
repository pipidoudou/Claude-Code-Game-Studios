# Round 13 UI Art HUD Layout Note

## HUD Structure

- UI Root: `ET_HUDRoot`
- Rendering: `Canvas + UGUI`
- Adaptation: `Canvas Scaler`
- Anchor policy: top-left primary info cluster

## Information Hierarchy

1. 主状态：货币、关键资源、当前目标
2. 次状态：模块提示、阶段说明
3. 瞬时反馈：奖励变化、目标切换

## Separation Rule

- 屏幕 HUD：固定在 Canvas 层
- 世界空间提示：仅用于场景锚点提示，不承担屏幕 HUD 职责

## Readability Rule

- 文本对比度优先保证可读
- 行长与换行控制优先保证横竖屏安全区可见

## Handoff

- next: `unity-configurer` for scene wiring + readback
