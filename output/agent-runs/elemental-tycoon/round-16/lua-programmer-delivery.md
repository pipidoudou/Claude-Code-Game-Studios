# Round 16 Lua Programmer Delivery

## Script Delivery

- file: `Assets/GamePlay/Scripts/View/NetSyncProbeView.lua`
- index wiring: `Assets/GamePlay/Scripts/View/index.lua` 已加入 `require "NetSyncProbeView"`

## Rule-Oriented Implementation

- `DVR-RULE-NET-002`
  - `Update()` 中所有网络 API 前先 `DouyinNetService.isNetworkSettled`
- `DVR-RULE-NET-001`
  - `OnNetSpawned()` 仅做网络状态分流与 callback 挂载，不直接假设网络已稳定
- `DVR-RULE-SYNC-001`
  - 使用 `---@varSync syncTick:int=0`，并在网络稳定后读写
- `DVR-RULE-SYNC-002`
  - `T` 键写同步变量前强制 `self:HasOwnership()`
- `DVR-RULE-SPAWN-001`
  - `N` 键触发 `NetSpawn("NetworkBuff", ...)`，key 对齐注册配置

## Runtime Observable Points

- 头顶文本持续显示：`Spawned/Settled/Owner/Tick/LastSpawnResult`
- `N` 键：尝试动态 NetSpawn，文本回写成功/失败
- `T` 键：仅主权侧推进 `syncTick`
