# Round 13 Architect Contract Delta Note

## Contract Delta Scope

本轮 contract delta 仅覆盖 `module.screen_hud_compliance.v1`：

- 固定屏幕 HUD 与 world-space 提示的语义边界
- 固定 Canvas / Canvas Scaler / 锚点与安全区约束
- 固定本轮输出字段与 reconciliation 字段要求

## No-Change Confirmation

未改动：

- gameplay 主循环契约
- 战斗实体对象边界
- 非 HUD 模块命名空间

## Rule Mapping Confirmation

- `DVR-RULE-UI-001`: 屏幕 HUD 采用 `Canvas + UGUI`
- `DVR-RULE-UI-002`: `Canvas Scaler` 与适配策略必须可回读
- `DVR-RULE-UI-003`: creator UI 层级与内容区避让必须可验证
- `DVR-RULE-SCENE-001`: 场景基础约束不破坏

## Handoff

- next: `ui-art`
- implementation follow-up: `unity-configurer`
