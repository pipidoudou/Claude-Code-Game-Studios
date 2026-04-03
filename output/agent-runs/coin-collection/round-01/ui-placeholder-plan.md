# Coin Collection Round 01 UI Placeholder Plan

## Task

- `task_id`: `coin.t4.ui-placeholder`
- `role`: `ui-art`
- `round`: `round-01`

## Phase 1 UI Goal

第一轮只提供可工作的头顶金币数占位方案，不追求最终视觉效果。

## Placeholder Spec

- UI 名称固定为 `CoinBillboard`
- 绑定脚本固定为 `CoinBillboardView`
- 数据来源固定为 `CoinChanged` 事件中的 `coinCount`
- 默认显示值为 `0`
- 文字内容格式先用 `Coins: <count>`
- 挂点位置为玩家头顶上方
- 必须面向摄像机

## Minimal Asset Strategy

- 先使用 Unity 世界空间文本或最小 World UI 占位
- 不阻塞 Lua 系统和场景接线
- Phase 2 再替换为正式 prefab、图标、动画和飘字
