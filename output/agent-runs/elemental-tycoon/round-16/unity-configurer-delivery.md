# Round 16 Unity Configurer Delivery

## Scene Context

- scene: `Assets/Scenes/ElementalTycoonRound13.unity`
- module: `module.netspawn_sync.v1`
- task_id: `et.r16.netspawn-sync.unity-wiring`

## Scene Wiring Summary

- 新增根对象：`ET_NetSyncProbe`
- 组件：
  - `DouyinNetworkGuid`
  - `DouyinScript`
  - `BoxCollider`（trigger）
  - `MeshRenderer`（高可见颜色）
- `DouyinScript` 关键字段：
  - `ScriptAsset` -> `Assets/GamePlay/Scripts/View/NetSyncProbeView.lua`
  - `scriptName` -> `NetSyncProbeView`
  - `IsNetworked` -> `true`

## Rule Check Mapping

- `DVR-RULE-SPAWN-001`: 运行时脚本使用已注册 key `NetworkBuff`
- `DVR-RULE-NET-001/002`: 网络 API 访问路径已植入 settled guard
- `DVR-RULE-SYNC-001/002`: 同步变量写入路径已植入 ownership guard

## Runtime Validation Notes

- 本轮以运行态探针表现为准：
  - 文本状态刷新
  - `N` 键 NetSpawn 回写
  - `T` 键 ownership 写保护
