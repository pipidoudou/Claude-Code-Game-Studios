# Elemental Tycoon Simulation Master Contract

## Purpose

这份文档定义模块化仿真模式下的统一主契约。

定位：

- 作为 Stage A 的架构冻结产物
- 约束后续所有模块 round 的命名、边界、规则映射和禁改项
- 与 [docs/elemental-tycoon-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-lua-unity-contract.md) 并行：
  - 原 contract 负责具体对象和实现边界
  - 本 contract 负责模块化执行协议

## Required Metadata Contract

后续所有 task-pack / validation-report / reconciliation 都必须包含：

- `simulation_module_id`
- `module_type`
- `rule_focus`
- `workflow_mode = master_planned`
- `reusable_pattern_output`

额外要求：

- 同一 round 只允许一个 `simulation_module_id`
- `module_type` 只能取：`gameplay / ui / unity_network / art_pipeline`

## Naming Contract

- 模块标识：`module.<domain>.<topic>.v<version>`
- 任务标识：`et.<round>.<module_short>.<action>`
- 模式标识：`pattern.<domain>.<topic>`

示例：

- `module.screen_hud_compliance.v1`
- `et.r13.hud.anchor-fix`
- `pattern.canvas-hud-compliance`

## Cross-Domain Boundary Contract

### game-designer

- 负责模块目标、玩家路径、非目标
- 不直接改 Lua / Unity

### architect

- 负责模块字段完整性、边界冻结、规则映射
- 不直接承担具体实现

### lua-programmer

- 只改 Lua 逻辑
- 不绕过官方框架入口，不发明 fallback

### unity-configurer

- 只做场景、对象、组件、挂载、配置
- MCP 回读优先于 Inspector 肉眼判断

### ui-art

- 屏幕 HUD 必须按 `Canvas + UGUI + Canvas Scaler`
- 世界提示与屏幕 HUD 语义要分离

### technical-artist

- 占位替换必须保持命名和挂点兼容
- 不以高保真终版产出为当前目标

### review-checker / qa-tester

- 必须输出可追溯规则命中和 root-cause 结论
- 不允许仅输出 symptom 文本

### orchestrator / producer

- 只允许按模块 round 推进
- 不允许在 round 中重写主路线

## Must-Not-Change Contract

所有模块 round 统一禁改：

- SDK 和框架源码
- 未冻结的主路线方向
- 其他模块的对象命名空间

## Rule-Mapping Contract

每个模块必须至少提供：

- 1 组 `rule_focus`（不少于 3 条 `rule_id`）
- 1 条 blocker 规则
- 1 条运行态或可读性规则

若模块涉及多人或动态对象，必须覆盖：

- `DVR-RULE-SPAWN-001`
- `DVR-RULE-NET-001`
- `DVR-RULE-NET-002`
- `DVR-RULE-SYNC-001`
- `DVR-RULE-SYNC-002`

若模块涉及屏幕 HUD，必须覆盖：

- `DVR-RULE-UI-001`
- `DVR-RULE-UI-002`
- `DVR-RULE-UI-003`

## Handoff Contract

模块轮次必须固定输出：

1. execution artifact
2. validation artifact
3. QA artifact
4. reconciliation artifact

若任一缺失：

- `next_module_dispatch_ready = false`
- 当前 round 不可进入 completed

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `初始化模块化仿真统一主契约` | `Codex` |
