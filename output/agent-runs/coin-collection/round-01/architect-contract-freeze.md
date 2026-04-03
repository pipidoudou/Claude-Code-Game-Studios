# Coin Collection Round 01 Architect Contract Freeze

## Task

- `task_id`: `coin.t1.contract-freeze`
- `role`: `architect`
- `round`: `round-01`

## Decision Summary

本轮 `architect` 已确认 `Coin Collection Phase 1` 的最小闭环边界，并冻结当前执行口径：

- 目标场景固定为 `Assets/Scenes/SampleScene.unity`
- 首轮只实现单金币样本 `Coin_001`
- 系统注册容器固定为 `CoinCollectionManagers`
- Lua 模块名固定为：
  - `CoinCollectionSystem`
  - `CoinCollectionModel`
  - `CoinCollectionSystemRegister`
  - `CoinTriggerView`
  - `CoinBillboardView`
- 事件名固定为 `CoinChanged`
- 第一轮不引入 `NetSpawn` 作为硬要求
- 第一轮 UI 只要求可工作的头顶金币数占位表现

## Validation Check

本次冻结确认当前契约已经同时覆盖：

- Scene
- Lua
- UI
- Validation

因此满足 `coin.t1.contract-freeze` 的 blocking validation。

## Handoff

本次冻结完成后，允许继续派发：

- `coin.t2.lua-scaffold`
- `coin.t3.unity-scene-wiring`
- `coin.t4.ui-placeholder`

## Notes

后续如果出现下面这些变化，应回到 reconciliation，而不是直接修改实现：

- 关键对象名变更
- 模块边界变更
- 事件名变更
- Phase 1 范围扩大
