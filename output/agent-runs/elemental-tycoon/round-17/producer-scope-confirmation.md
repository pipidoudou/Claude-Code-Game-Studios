# Round 17 Producer Scope Confirmation

- scope status: `confirmed`
- simulation_module_id: `module.resource_collection.v1`
- module_type: `gameplay`
- workflow_mode: `master_planned`

## Confirmation

- 本轮范围仅覆盖 `ET_ResourceProbe` 资源采集探针闭环。
- 不改现有经济主链与战斗主链，仅通过已有 `ElementEconomySystem` 做增量采集写入。
- 运行态验证口径固定为：触发范围、按键采集、数值变化、事件回流、主路径无回归。
