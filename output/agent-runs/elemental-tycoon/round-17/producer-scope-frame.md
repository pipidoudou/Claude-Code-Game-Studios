# Elemental Tycoon Round 17 Producer Scope Frame

## Round Identity

- feature: `elemental-tycoon`
- round: `round-17`
- simulation_module_id: `module.resource_collection.v1`
- module_type: `gameplay`
- workflow_mode: `master_planned`

## Round Goal

完成“资源采集”最小可运行演练：通过单一交互对象形成“进入触发范围 -> 按键采集 -> 资源数值变化 -> 事件回流可观测”的闭环，并保持主玩法链不受影响。

## In Scope

- 新增 `ET_ResourceProbe` 探针对象
- 接入 `ResourceCollectionProbeView.lua`
- 在运行态提供 `E` 键采集检查点
- 采集后回写 `currency/primaryElement` 并通过事件监听更新状态文本
- 输出待用户运行验证的 QA 清单

## Out Of Scope

- 重构现有经济系统
- 新增战斗或关卡推进逻辑
- 修改 SDK / 框架源码
- 扩展联网同步逻辑

## Must Follow Rules

- `DVR-RULE-EVENT-001`
- `DVR-RULE-EVENT-002`
- `DVR-RULE-RUNTIME-008`
- `DVR-RULE-SCENE-001`

## Risk Register

- Risk: 事件监听签名错误导致数据解析错位
  - Control: listener 统一使用 `function(eventName, data)`
- Risk: listener 未显式 Off 导致重复监听
  - Control: `OnDestroy()` 显式 `Off(eventName, listener)`
- Risk: 交互无响应难定位
  - Control: 保留生命周期 / 触发入口 / 系统调用结果最小日志
- Risk: 场景基础对象被误修改
  - Control: 仅增量新增 `ET_ResourceProbe`，不改 `DouyinWorldRoot`

## Dispatch Owner Order

1. `producer`
2. `architect`
3. `lua-programmer`
4. `unity-configurer`
5. `review-checker`
6. `qa-tester`
7. `orchestrator`
