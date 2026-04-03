# Round 17 Unity Configurer Delivery

## Scene Wiring

- scene: `Assets/Scenes/ElementalTycoonRound13.unity`
- 新增 root object: `ET_ResourceProbe`
- transform:
  - `localPosition = (6.0, 0.6, 0.0)`
  - `localScale = (1.6, 1.2, 1.6)`
- collider:
  - `BoxCollider.isTrigger = true`
  - `BoxCollider.size = (2.4, 2.0, 2.4)`
- components:
  - `DouyinNetworkGuid`
  - `DouyinScript`

## Script Binding Evidence

- `DouyinScript.ScriptAsset` -> `ResourceCollectionProbeView.lua` (instanceID `78174`)
- `scriptName = ResourceCollectionProbeView`
- `IsNetworked = false`（本模块无 `@varSync`，不启用网络同步写路径）

## Scene Baseline Evidence

- root objects 回读包含且仅包含一个 `DouyinWorldRoot`
- 增量新增 `ET_ResourceProbe`，未改已有 root 结构
