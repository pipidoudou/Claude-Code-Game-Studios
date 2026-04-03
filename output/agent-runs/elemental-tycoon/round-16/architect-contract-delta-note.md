# Round 16 Architect Contract Delta Note

## Contract Delta Scope

本轮 contract delta 仅覆盖 `module.netspawn_sync.v1`：

- 网络 API 调用必须在 `isNetworkSettled` 后
- `@varSync` 写入必须在 ownership guard 后
- `NetSpawn` 必须使用已注册 key

## No-Change Confirmation

未改动：

- gameplay 状态机与战斗路径
- round-13/14/15 已收口模块
- SDK / 框架源码

## Rule Mapping Confirmation

- `DVR-RULE-SPAWN-001`: `NetSpawn("NetworkBuff")` 使用已注册 key
- `DVR-RULE-NET-001`: 不把 `OnNetSpawned` 当作网络完全就绪
- `DVR-RULE-NET-002`: 生命周期中网络 API 前先判 `isNetworkSettled`
- `DVR-RULE-SYNC-001`: `@varSync` 在 `OnNetSpawned` 后安全使用
- `DVR-RULE-SYNC-002`: `SetValue` 前强制 `HasOwnership` 检查

## Handoff

- next: `lua-programmer`
- implementation follow-up: `unity-configurer`
