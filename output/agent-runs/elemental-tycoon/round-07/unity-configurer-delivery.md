# Round-07 Unity Configurer Delivery

## Scope

- wire the first expansion-zone slice into `SampleScene`

## Scene Changes

- created root container `ET_ExpansionZones`
- created `ET_ExpansionZones/ET_ExpansionZone_A`
- saved prefab asset at `Assets/GamePlay/Prefabs/ElementalTycoon/ET_ExpansionZone_A.prefab`

## Interaction Shell

- used the proven shell template from `ET_PrimaryExtractorPad`
- root components:
  - `MeshFilter`
  - `MeshRenderer`
  - `DouyinNetworkGuid`
  - `DouyinScript`
  - `Rigidbody`
  - `BoxCollider (isTrigger = true)`
- child:
  - `SolidCollider`
  - `BoxCollider (isTrigger = false)`

## Binding

- `DouyinScript.ScriptAsset -> Assets/GamePlay/Scripts/View/ExpansionZoneView.lua`
- `DouyinScript.scriptName -> ExpansionZoneView`

## MCP Readback

- `SampleScene` contains `ET_ExpansionZones`
- `ET_ExpansionZones` contains `ET_ExpansionZone_A`
- `ET_ExpansionZone_A` contains child `SolidCollider`
- prefab asset exists in `Assets/GamePlay/Prefabs/ElementalTycoon/ET_ExpansionZone_A.prefab`

## Pending Runtime Validation

- verify trigger enters on local actor/player
- verify spend and objective update
- verify unlock visual state in Douyin runtime
