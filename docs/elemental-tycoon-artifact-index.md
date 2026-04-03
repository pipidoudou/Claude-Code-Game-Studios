# Elemental Tycoon Artifact Index

## Purpose

这份文档明确 `elemental-tycoon` 作为旗舰样本时，各层工件之间的关系。

## Artifact Layers

### 0. Master Planning Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/elemental-tycoon-module-capability-map.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-module-capability-map.md) | 模块能力地图（覆盖不同开发类型与规则风险） | yes |
| [docs/elemental-tycoon-simulation-master-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-simulation-master-contract.md) | 模块化仿真统一主契约 | yes |
| [docs/elemental-tycoon-producer-execution-sequence.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-producer-execution-sequence.md) | producer 执行序列与风险清单 | yes |
| [docs/elemental-tycoon-orchestrator-module-dispatch-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-orchestrator-module-dispatch-template.md) | orchestrator 模块派发模板与 gate 模板 | yes |

### 1. Requirement Layer

| File | Role | Source Of Truth |
|------|------|------|
| [design/gdd/elemental-tycoon.md](/Users/_work/code/Claude-Code-Game-Studios/design/gdd/elemental-tycoon.md) | 旗舰样本 GDD | yes |

### 2. Contract Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/elemental-tycoon-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-lua-unity-contract.md) | Lua、Unity、UI、验证边界统一契约 | yes |

### 3. Human-Readable Task Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/elemental-tycoon-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-agent-task-pack.md) | 旗舰样本任务包 | yes |
| [docs/elemental-tycoon-agent-dispatch-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-agent-dispatch-pack.md) | 可直接派发给各角色的简报 | yes |
| [docs/elemental-tycoon-orchestrator-runboard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-orchestrator-runboard.md) | 主控最短运行看板 | yes |

### 4. Structured Example Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/examples/elemental-tycoon-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/elemental-tycoon-task-pack-example.json) | task pack 样例 | no |
| [docs/examples/elemental-tycoon-validation-report-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/elemental-tycoon-validation-report-example.json) | validation 样例 | no |
| [docs/examples/elemental-tycoon-reconciliation-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/elemental-tycoon-reconciliation-example.json) | reconciliation 样例 | no |

### 5. Runtime Artifact Layer

| File | Role | Source Of Truth |
|------|------|------|
| [output/agent-runs/elemental-tycoon/round-01/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-01/task-pack.json) | 首轮运行态任务包 | yes |
| [output/agent-runs/elemental-tycoon/round-01/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-01/validation-report.json) | 首轮运行态验证报告 | yes |
| [output/agent-runs/elemental-tycoon/round-01/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-01/reconciliation.json) | 首轮运行态收敛结果 | yes |
| [output/agent-runs/elemental-tycoon/round-01/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-01/status.json) | 首轮状态摘要 | yes |
| [output/agent-runs/elemental-tycoon/round-01/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-01/run-log.md) | 首轮运行记录 | yes |
| [output/agent-runs/elemental-tycoon/round-02/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-02/task-pack.json) | 第二轮运行态任务包，承接 round-01 reconciliation 的 3 条 follow-up task | yes |
| [output/agent-runs/elemental-tycoon/round-02/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-02/validation-report.json) | 第二轮运行态验证报告，已确认首个经营交互闭环通过 | yes |
| [output/agent-runs/elemental-tycoon/round-02/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-02/reconciliation.json) | 第二轮运行态收敛结果，已推进到 round-03 | yes |
| [output/agent-runs/elemental-tycoon/round-02/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-02/status.json) | 第二轮状态摘要，当前已完成 | yes |
| [output/agent-runs/elemental-tycoon/round-02/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-02/run-log.md) | 第二轮运行记录 | yes |
| [output/agent-runs/elemental-tycoon/round-03/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-03/task-pack.json) | 第三轮运行态任务包，聚焦反馈 pass 与完整路径回归 | yes |
| [output/agent-runs/elemental-tycoon/round-03/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-03/validation-report.json) | 第三轮运行态验证报告，占位为待 QA 回写状态 | yes |
| [output/agent-runs/elemental-tycoon/round-03/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-03/reconciliation.json) | 第三轮运行态收敛结果，占位为待 round-03 完整验证后回写 | yes |
| [output/agent-runs/elemental-tycoon/round-03/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-03/status.json) | 第三轮状态摘要，当前等待完整路径 QA | yes |
| [output/agent-runs/elemental-tycoon/round-03/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-03/run-log.md) | 第三轮运行记录 | yes |
| [output/agent-runs/elemental-tycoon/round-04/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-04/task-pack.json) | 第四轮运行态任务包，聚焦第一次成长选择 | yes |
| [output/agent-runs/elemental-tycoon/round-04/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-04/status.json) | 第四轮状态摘要，当前等待升级闭环 QA | yes |
| [output/agent-runs/elemental-tycoon/round-04/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-04/run-log.md) | 第四轮运行记录 | yes |
| [output/agent-runs/elemental-tycoon/round-05/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-05/task-pack.json) | 第五轮运行态任务包，聚焦持续自动产出节奏 | yes |
| [output/agent-runs/elemental-tycoon/round-05/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-05/status.json) | 第五轮状态摘要，当前等待自动产出 QA | yes |
| [output/agent-runs/elemental-tycoon/round-05/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-05/run-log.md) | 第五轮运行记录 | yes |
| [output/agent-runs/elemental-tycoon/round-06/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-06/task-pack.json) | 第六轮运行态任务包，聚焦第二经营节点 ET_RefineryPad_A | yes |
| [output/agent-runs/elemental-tycoon/round-06/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-06/status.json) | 第六轮状态摘要，当前等待第二节点 QA | yes |
| [output/agent-runs/elemental-tycoon/round-06/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-06/run-log.md) | 第六轮运行记录 | yes |
| [output/agent-runs/elemental-tycoon/round-09/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-09/spatial-layout-pack.md) | 第九轮空间布局包，冻结基地分区、主路径和预留带 | yes |
| [output/agent-runs/elemental-tycoon/round-09/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-09/task-pack.json) | 第九轮运行态任务包，当前已补入 layout-freeze 前置 | yes |
| [output/agent-runs/elemental-tycoon/round-09/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-09/status.json) | 第九轮状态摘要，当前等待 runtime playtest | yes |
| [output/agent-runs/elemental-tycoon/round-09/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-09/run-log.md) | 第九轮运行记录，含空间布局修正说明 | yes |
| [output/agent-runs/elemental-tycoon/round-09/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-09/validation-report.json) | 第九轮验证报告，占位为待 runtime QA 回写状态 | yes |
| [output/agent-runs/elemental-tycoon/round-09/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-09/qa-playtest-report.md) | 第九轮 QA 运行态检查清单与回写入口 | yes |
| [output/agent-runs/elemental-tycoon/round-10/producer-scope-frame.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/producer-scope-frame.md) | 第十轮 producer scope frame | yes |
| [output/agent-runs/elemental-tycoon/round-10/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/task-pack.json) | 第十轮运行态任务包，聚焦玩家元素攻击阶段包 | yes |
| [output/agent-runs/elemental-tycoon/round-10/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/status.json) | 第十轮状态摘要，当前已完成并可开启下一轮 | yes |
| [output/agent-runs/elemental-tycoon/round-10/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/run-log.md) | 第十轮运行记录，含 QA 收口与主控 closure | yes |
| [output/agent-runs/elemental-tycoon/round-10/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/spatial-layout-pack.md) | 第十轮空间布局包，冻结攻击解锁、试炼与 Delta 挑战带 | yes |
| [output/agent-runs/elemental-tycoon/round-10/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/qa-playtest-report.md) | 第十轮 QA 运行验证报告，已回写通过结果 | yes |
| [output/agent-runs/elemental-tycoon/round-10/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/validation-report.json) | 第十轮验证报告，状态为 pass | yes |
| [output/agent-runs/elemental-tycoon/round-10/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-10/reconciliation.json) | 第十轮收敛工件，决策为 advance_round | yes |
| [output/agent-runs/elemental-tycoon/round-11/producer-scope-frame.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/producer-scope-frame.md) | 第十一轮 producer scope frame | yes |
| [output/agent-runs/elemental-tycoon/round-11/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/task-pack.json) | 第十一轮运行态任务包，聚焦攻击驱动经营回流阶段包 | yes |
| [output/agent-runs/elemental-tycoon/round-11/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/status.json) | 第十一轮状态摘要，当前等待 runtime QA | yes |
| [output/agent-runs/elemental-tycoon/round-11/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/run-log.md) | 第十一轮运行记录，含设计、contract、Lua、Unity 接线进展 | yes |
| [output/agent-runs/elemental-tycoon/round-11/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/spatial-layout-pack.md) | 第十一轮空间布局包，冻结充能晶体、Overdrive、Epsilon 与预留带 | yes |
| [output/agent-runs/elemental-tycoon/round-11/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/qa-playtest-report.md) | 第十一轮 QA 运行验证报告，等待 runtime 回写 | yes |
| [output/agent-runs/elemental-tycoon/round-11/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/validation-report.json) | 第十一轮验证报告，占位为待执行状态 | yes |
| [output/agent-runs/elemental-tycoon/round-11/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-11/reconciliation.json) | 第十一轮收敛工件，占位为待执行状态 | yes |

| [output/agent-runs/elemental-tycoon/round-12/producer-scope-frame.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/producer-scope-frame.md) | 第十二轮 producer scope frame，定义 combat prototype stage pack | yes |
| [output/agent-runs/elemental-tycoon/round-12/combat-experience-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/combat-experience-pack.md) | 第十二轮战斗体验包，冻结 arena / sentinel / zeta 的体验目标 | yes |
| [output/agent-runs/elemental-tycoon/round-12/spatial-layout-pack.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/spatial-layout-pack.md) | 第十二轮空间布局包，冻结战斗原型区与产品化预留带 | yes |
| [output/agent-runs/elemental-tycoon/round-12/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/task-pack.json) | 第十二轮运行态任务包，聚焦第一类真实战斗实体阶段包 | yes |
| [output/agent-runs/elemental-tycoon/round-12/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/status.json) | 第十二轮状态摘要，Lua 与 Unity 已完成，当前等待 runtime QA | yes |
| [output/agent-runs/elemental-tycoon/round-12/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/run-log.md) | 第十二轮运行记录，含战斗原型阶段包冻结与 Unity 接线进展 | yes |
| [output/agent-runs/elemental-tycoon/round-12/unity-configurer-delivery.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/unity-configurer-delivery.md) | 第十二轮 Unity 交付记录，包含对象摆位、壳结构与脚本绑定回读 | yes |
| [output/agent-runs/elemental-tycoon/round-12/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/qa-playtest-report.md) | 第十二轮 QA 运行验证报告，占位为待 runtime 回写状态 | yes |
| [output/agent-runs/elemental-tycoon/round-12/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/validation-report.json) | 第十二轮验证报告，占位为待执行状态 | yes |
| [output/agent-runs/elemental-tycoon/round-12/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-12/reconciliation.json) | 第十二轮收敛工件，占位为待执行状态 | yes |
| [output/agent-runs/elemental-tycoon/round-13/producer-scope-frame.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/producer-scope-frame.md) | 第十三轮 producer scope frame（模块仿真模式） | yes |
| [output/agent-runs/elemental-tycoon/round-13/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/task-pack.json) | 第十三轮任务包，聚焦 HUD 合规模块 | yes |
| [output/agent-runs/elemental-tycoon/round-13/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/status.json) | 第十三轮状态摘要，等待 producer 首次派发 | yes |
| [output/agent-runs/elemental-tycoon/round-13/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/run-log.md) | 第十三轮运行记录（模块仿真首轮） | yes |
| [output/agent-runs/elemental-tycoon/round-13/unity-configurer-delivery.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/unity-configurer-delivery.md) | 第十三轮 Unity 交付记录，包含 Canvas/Scaler/UGUI 回读证据 | yes |
| [output/agent-runs/elemental-tycoon/round-13/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/validation-report.json) | 第十三轮验证报告，状态为 concerns（无阻断） | yes |
| [output/agent-runs/elemental-tycoon/round-13/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/qa-playtest-report.md) | 第十三轮 QA 报告，HUD 可读性基线通过 | yes |
| [output/agent-runs/elemental-tycoon/round-13/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-13/reconciliation.json) | 第十三轮收敛工件，决策为 advance_module | yes |
| [output/agent-runs/elemental-tycoon/round-14/producer-scope-frame.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-14/producer-scope-frame.md) | 第十四轮 producer scope frame，冻结 world-space 可读性模块范围 | yes |
| [output/agent-runs/elemental-tycoon/round-14/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-14/task-pack.json) | 第十四轮任务包，聚焦 world-space 提示可读性与 root/visual 分层 | yes |
| [output/agent-runs/elemental-tycoon/round-14/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-14/status.json) | 第十四轮状态摘要，当前已完成并可开启下一模块 | yes |
| [output/agent-runs/elemental-tycoon/round-14/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-14/run-log.md) | 第十四轮运行记录，含 world-space 提示接线与规则命中结果 | yes |
| [output/agent-runs/elemental-tycoon/round-14/unity-configurer-delivery.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-14/unity-configurer-delivery.md) | 第十四轮 Unity 交付记录，包含 WorldPrompt 回读证据 | yes |
| [output/agent-runs/elemental-tycoon/round-14/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-14/validation-report.json) | 第十四轮验证报告，状态为 concerns（无阻断） | yes |
| [output/agent-runs/elemental-tycoon/round-14/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-14/qa-playtest-report.md) | 第十四轮 QA 报告，world-space 可读性基线通过 | yes |
| [output/agent-runs/elemental-tycoon/round-14/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-14/reconciliation.json) | 第十四轮收敛工件，决策为 advance_module | yes |
| [output/agent-runs/elemental-tycoon/round-15/producer-scope-frame.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-15/producer-scope-frame.md) | 第十五轮 producer scope frame，冻结占位替换边界与运行验收口径 | yes |
| [output/agent-runs/elemental-tycoon/round-15/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-15/task-pack.json) | 第十五轮任务包，聚焦美术占位替换模块 | yes |
| [output/agent-runs/elemental-tycoon/round-15/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-15/status.json) | 第十五轮状态摘要，运行态已通过并完成收口 | yes |
| [output/agent-runs/elemental-tycoon/round-15/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-15/run-log.md) | 第十五轮运行记录，含占位替换落地与运行态通过回写 | yes |
| [output/agent-runs/elemental-tycoon/round-15/unity-configurer-delivery.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-15/unity-configurer-delivery.md) | 第十五轮 Unity 交付记录，包含 ArtPlaceholderSlot 回读证据 | yes |
| [output/agent-runs/elemental-tycoon/round-15/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-15/validation-report.json) | 第十五轮验证报告，运行态确认后状态为 pass | yes |
| [output/agent-runs/elemental-tycoon/round-15/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-15/qa-playtest-report.md) | 第十五轮 QA 报告，运行态验证通过 | yes |
| [output/agent-runs/elemental-tycoon/round-15/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-15/reconciliation.json) | 第十五轮收敛工件，决策为 advance_module | yes |
| [output/agent-runs/elemental-tycoon/round-16/producer-scope-frame.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-16/producer-scope-frame.md) | 第十六轮 producer scope frame，冻结 netspawn/sync 模块范围 | yes |
| [output/agent-runs/elemental-tycoon/round-16/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-16/task-pack.json) | 第十六轮任务包，聚焦动态对象与网络同步模块 | yes |
| [output/agent-runs/elemental-tycoon/round-16/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-16/status.json) | 第十六轮状态摘要，运行态已通过并完成收口 | yes |
| [output/agent-runs/elemental-tycoon/round-16/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-16/run-log.md) | 第十六轮运行记录，含 NetSyncProbe 场景接线与规则命中结果 | yes |
| [output/agent-runs/elemental-tycoon/round-16/unity-configurer-delivery.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-16/unity-configurer-delivery.md) | 第十六轮 Unity 交付记录，包含 ET_NetSyncProbe 与脚本绑定回读 | yes |
| [output/agent-runs/elemental-tycoon/round-16/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-16/validation-report.json) | 第十六轮验证报告，状态为 pass | yes |
| [output/agent-runs/elemental-tycoon/round-16/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-16/qa-playtest-report.md) | 第十六轮 QA 报告，等待运行态回写 | yes |
| [output/agent-runs/elemental-tycoon/round-16/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-16/reconciliation.json) | 第十六轮收敛工件，决策为 advance_module | yes |
| [output/agent-runs/elemental-tycoon/round-17/producer-scope-frame.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-17/producer-scope-frame.md) | 第十七轮 producer scope frame，冻结资源采集探针范围 | yes |
| [output/agent-runs/elemental-tycoon/round-17/task-pack.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-17/task-pack.json) | 第十七轮任务包，聚焦资源采集闭环模块 | yes |
| [output/agent-runs/elemental-tycoon/round-17/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-17/status.json) | 第十七轮状态摘要，当前等待 runtime 验证回写 | yes |
| [output/agent-runs/elemental-tycoon/round-17/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-17/run-log.md) | 第十七轮运行记录，含 ET_ResourceProbe 接线与规则命中结果 | yes |
| [output/agent-runs/elemental-tycoon/round-17/unity-configurer-delivery.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-17/unity-configurer-delivery.md) | 第十七轮 Unity 交付记录，包含触发器与脚本绑定回读 | yes |
| [output/agent-runs/elemental-tycoon/round-17/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-17/validation-report.json) | 第十七轮验证报告，状态为 concerns（待 runtime） | yes |
| [output/agent-runs/elemental-tycoon/round-17/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-17/qa-playtest-report.md) | 第十七轮 QA 报告，等待运行态回写 | yes |
| [output/agent-runs/elemental-tycoon/round-17/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-17/reconciliation.json) | 第十七轮收敛工件，决策为 await_runtime_validation | yes |

## Source-Of-Truth Policy

针对 `elemental-tycoon`，当前建议遵循下面的判定顺序：

1. 模块范围、类型、规则覆盖有疑问：
   先看 module capability map 和 simulation master contract
2. 玩法目标有疑问：
   先看 GDD
3. 命名、对象、边界有疑问：
   先看 contract
4. 谁做什么、交给谁有疑问：
   先看 task pack 和 dispatch pack
5. 主控现在该派谁有疑问：
   先看 runboard 和 runtime `status.json`
6. 结构字段怎么表示有疑问：
   看 schema

## Relationship To Coin Collection

`coin-collection` 继续保留，但只承担：

- 平台规范 smoke test
- Unity MCP smoke test
- checker / orchestrator 快速回归

不再承担旗舰样本叙事。
