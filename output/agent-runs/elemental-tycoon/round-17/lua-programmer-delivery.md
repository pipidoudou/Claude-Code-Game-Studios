# Round 17 Lua Programmer Delivery

## Delivered

- 新增 `/Users/_work/unity_workspace/TEST-Codex-01/Assets/GamePlay/Scripts/View/ResourceCollectionProbeView.lua`
- 更新 `/Users/_work/unity_workspace/TEST-Codex-01/Assets/GamePlay/Scripts/View/index.lua`
  - 新增 `require "ResourceCollectionProbeView"`

## Behavior

- 进入 `ET_ResourceProbe` 触发范围后，按 `E` 触发一次采集。
- 每次采集调用 `ElementEconomySystem:AddCurrency/AddPrimaryElement`。
- 监听 `ElementEconomyConfig.economyEventName` 更新文本中的 `currency/element`。
- `OnDestroy()` 显式 `Off(ElementEconomyConfig.economyEventName, listener)`。

## Rule Coverage

- `DVR-RULE-EVENT-001`: listener 使用 `function(eventName, data)`。
- `DVR-RULE-EVENT-002`: 显式 `Off(eventName, listener)`。
- `DVR-RULE-RUNTIME-008`: 保留 `Awake/Start/Trigger/Collect` 关键日志。

## Runtime Checkpoint

- 头顶文本持续显示：`InRange/Collect/Currency/Element`。
- `E` 键后文本回写 `collect success`，并反映最新资源快照。
