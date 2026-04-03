# Round-12 Unity Configurer Delivery

## Scope

- wire the combat prototype stage pack into `SampleScene`

## Scene Changes

- verified `ET_CombatArena_F`, `ET_ElementalSentinel_F`, and `ET_BattleGate_Zeta` exist under `ET_ExpansionZones`
- verified scene positions match the frozen layout pack:
  - `ET_CombatArena_F -> (61.2, 0.5, 0.0)`
  - `ET_ElementalSentinel_F -> (66.4, 0.8, 0.0)`
  - `ET_BattleGate_Zeta -> (71.0, 0.5, 0.0)`
- verified `Plane` scale remains compatible with the round-12 ground coverage contract

## Interaction Shell

- `ET_CombatArena_F`
  - root components: `MeshFilter`, `MeshRenderer`, `DouyinNetworkGuid`, `DouyinScript`, `Rigidbody`, `BoxCollider`
  - child: `SolidCollider`
- `ET_ElementalSentinel_F`
  - root components: `MeshFilter`, `MeshRenderer`, `DouyinNetworkGuid`, `DouyinScript`, `Rigidbody`, `BoxCollider`
  - child: `SolidCollider`
- `ET_BattleGate_Zeta`
  - root components: `MeshFilter`, `MeshRenderer`, `DouyinNetworkGuid`, `DouyinScript`, `Rigidbody`, `BoxCollider`
  - child: `SolidCollider`

## Binding

- `ET_CombatArena_F`
  - `DouyinScript.scriptName -> CombatArenaView`
  - `DouyinScript.ScriptAsset -> Assets/GamePlay/Scripts/View/CombatArenaView.lua`
- `ET_ElementalSentinel_F`
  - `DouyinScript.scriptName -> ElementalSentinelView`
  - `DouyinScript.ScriptAsset -> Assets/GamePlay/Scripts/View/ElementalSentinelView.lua`
- `ET_BattleGate_Zeta`
  - `DouyinScript.scriptName -> ZetaBattleGateView`
  - `DouyinScript.ScriptAsset -> Assets/GamePlay/Scripts/View/ZetaBattleGateView.lua`

## MCP Readback

- `scene-list-opened` confirms `SampleScene` is loaded
- `scene-get-data` confirms all 3 round-12 objects exist under `ET_ExpansionZones`
- `object-get-data` confirms each `DouyinScript` is enabled and bound to the expected Lua asset
- `object-get-data` confirms the three object positions match `spatial-layout-pack.md`

## Pending Runtime Validation

- verify `Epsilon -> CombatArena_F -> ElementalSentinel_F -> Zeta` full path in Douyin runtime
- verify `Throw` button text switches to the sentinel target when the player enters the sentinel engagement lane
- verify hit feedback, sentinel defeat feedback, and Zeta reward popup are visible and readable
