# Round 17 Architect Contract Delta Note

## Module

- simulation_module_id: `module.resource_collection.v1`
- module_type: `gameplay`
- workflow_mode: `master_planned`

## Delta Boundary

- 新增对象：`ET_ResourceProbe`
- 新增脚本：`ResourceCollectionProbeView.lua`
- 不改系统注册结构，不改框架入口，不改现有玩法对象命名

## Rule Mapping

- `DVR-RULE-EVENT-001`
  - 事件监听器参数必须使用 `eventName + data`
- `DVR-RULE-EVENT-002`
  - listener 必须在销毁时显式 `Off(eventName, listener)`
- `DVR-RULE-RUNTIME-008`
  - 保留交互路径最小诊断日志（Awake/Start/Trigger/Collect）
- `DVR-RULE-SCENE-001`
  - 场景基础对象不变，仅做增量对象接入

## Reusable Pattern Candidates

- `pattern.resource-collect-event-bridge`
- `pattern.listener-lifecycle-explicit-off`
