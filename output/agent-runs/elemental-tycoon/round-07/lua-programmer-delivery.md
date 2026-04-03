# Round-07 Lua Programmer Delivery

## Scope

- implement first expansion-zone unlock logic without adding a third production node

## Changed Unity Lua Files

- `Assets/GamePlay/Scripts/Config/ElementalTycoonConfig.lua`
- `Assets/GamePlay/Scripts/Config/ElementEconomyConfig.lua`
- `Assets/GamePlay/Scripts/Model/ElementalTycoonModel.lua`
- `Assets/GamePlay/Scripts/System/ElementalTycoonSystem.lua`
- `Assets/GamePlay/Scripts/View/index.lua`
- `Assets/GamePlay/Scripts/View/ExpansionZoneView.lua`

## Delivery

- added expansion-zone state event and object id
- added expansion objective strings
- added expansion unlock cost: `40 currency / 20 primary element`
- added model persistence for `locked / available / unlocked`
- added orchestrator-side unlock flow in `ElementalTycoonSystem`
- added `ExpansionZoneView` with minimum debug logs and official trigger/collision entry points

## Runtime Expectations

- when extractor is `Lv2` and refinery is `built`, `ET_ExpansionZone_A` becomes `available`
- approaching the zone spends expansion cost and flips state to `unlocked`
- objective advances to `目标：扩张区已解锁，等待下一轮内容`

## Constraints Kept

- no SDK/framework edits
- no third production node
- no new resource type
