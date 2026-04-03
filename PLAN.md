# 旗舰样本计划（修订版）：参考 `main` 结构的精简核心组游戏工作室

## Summary

在参考 `main` 分支后，这个项目的下一阶段目标应调整为：

`用一个接近上线原型级的抖音虚拟世界“元素大亨”游戏，验证 Codex 环境下的精简核心组游戏工作室，从设计、策划、架构、程序、Unity 配置、UI/美术辅助、QA 到主控收敛的完整闭环能力。`

关键结论：

- 继承 `main` 的组织理念，而不是复制它的 48 Agent 数量
- 采用“精简核心组”模型，不做全量通用工作室
- 但必须把 `main` 里最关键的组织资产带进来：
  - 分层协作
  - 跨域 handoff
  - 生产协调
  - 风险与范围管理
  - 结构化 workflow
- `coin-collection` 降级为 smoke test
- `elemental-tycoon` 升级为旗舰样本和主验证对象

## Studio Model

### 采用的组织结构

保留精简核心组，但显式引入 `main` 的“分层工作室”思想。

推荐核心角色固定为：

- `orchestrator`
- `producer`
- `game-designer`
- `architect`
- `lua-programmer`
- `unity-configurer`
- `ui-art`
- `technical-artist`
- `review-checker`
- `qa-tester`

这 10 个角色足以覆盖旗舰样本所需的完整链路，同时避免落回 `main` 那种过重协调成本。

### 角色分层

按 `main` 的方法做三层，但保持精简：

1. 协调层
   - `orchestrator`
   - `producer`

2. 设计与技术决策层
   - `game-designer`
   - `architect`

3. 执行与验证层
   - `lua-programmer`
   - `unity-configurer`
   - `ui-art`
   - `technical-artist`
   - `review-checker`
   - `qa-tester`

### 明确边界

- `orchestrator`：负责阶段识别、工件推进、状态写回，不直接吞掉实现
- `producer`：负责 scope、迭代顺序、handoff 组织、风险管理
- `game-designer`：负责玩法循环、成长节奏、系统目标
- `architect`：负责 contract、命名、对象关系、跨域变更传播
- `lua-programmer`：只实现 Lua 逻辑
- `unity-configurer`：只负责场景/Prefab/组件/挂载/配置
- `ui-art`：负责 UI 结构、世界空间 UI、HUD、视觉表达
- `technical-artist`：负责占位资产、反馈效果、资源替换策略
- `review-checker`：负责规则命中、root cause 分层、验证报告
- `qa-tester`：负责体验验证、回归矩阵、可玩性缺陷

## Game Plan

### 旗舰样本定义

新旗舰样本：`elemental-tycoon`

定位：
- 单人可闭环
- 接近上线原型
- 经营 + 轻战斗
- AI 占位资产优先

### 玩家主路径

第一版必须包含这条完整路径：

1. 进入世界
2. 完成开局引导
3. 建造第一类元素生产建筑
4. 获得第一轮资源产出
5. 用收益购买升级或新地块
6. 解锁第二层经济/生产能力
7. 进入第一类战斗或挑战区域
8. 获得战斗奖励
9. 奖励回流经营主循环
10. 持续形成“经营扩张 -> 战斗解锁 -> 更高产出”的节奏

### 第一版系统范围

必须包含：

- 开局引导系统
- 资源经济系统
- 建筑放置与升级系统
- 解锁与成长系统
- 轻战斗系统
- 奖励回流系统
- HUD 与世界空间 UI
- AI 占位美术与反馈
- 场景空间布局与阶段分区设计
- QA 回归路径
- 完整 validation / reconciliation / follow-up 链

不做：

- 多人强联网经营
- 社交/排行榜主玩法
- 大规模 live-ops
- 高保真终版美术
- 海量地图和内容

## Implementation Plan

### Phase 1: 从 `coin-collection` 迁移到旗舰样本主线

- 把路线图、当前阶段文档、能力模型从“最小样本优先”调整成“旗舰样本优先”
- `coin-collection` 重新定位为：
  - 平台规范 smoke test
  - Unity MCP smoke test
  - checker / artifact chain 快速回归样本
- 新增 `elemental-tycoon` 为一级 feature，成为主样本

关键产出：
- `design/gdd/elemental-tycoon.md`
- `docs/elemental-tycoon-lua-unity-contract.md`
- `docs/elemental-tycoon-artifact-index.md`

### Phase 2: 建立旗舰样本的工作室工件链

为 `elemental-tycoon` 建立完整 feature 工件链：

- 文档版 contract
- 文档版 task pack
- JSON task pack
- 文档版 validation report
- JSON validation report
- reconciliation 示例
- runboard
- dispatch pack
- runtime round-01 目录

任务包必须按“部门协作”组织，而不是只按技术块组织：

- `design.foundation`
- `economy.loop`
- `building.loop`
- `battle.loop`
- `ui.hud`
- `art.placeholder-pass`
- `integration.validation`
- `round.reconciliation`

每个任务必须带：

- `owner role`
- `depends_on`
- `must_follow_rules`
- `validation.source_rules`
- `must_not_change`
- `handoff_to`

### Phase 3: 引入 `producer` 作为生产协调代理

这是从 `main` 继承来的最重要补充。

`producer` 的职责：

- 管理旗舰样本的阶段顺序
- 控制 scope，不让“大亨”无限膨胀
- 维护阶段性目标：
  - prototype
  - playable
  - alpha-like
- 管理跨角色 handoff
- 维护风险列表和当前 blocker
- 规定每轮只推进有限子系统

`producer` 不做：
- 玩法拍板
- 技术架构拍板
- 直接改代码或场景

### Phase 4: 实现首轮“接近上线原型”的内容切片

按真实玩家体验顺序推进：

1. `game-designer` 固定游戏 pillars、经济与战斗关系
2. `game-designer + ui-art + technical-artist` 先产出空间布局意图、玩家动线、区域分层和占位视觉分区
3. `architect` 固定对象命名、系统边界、layout contract 与跨域约束
4. `lua-programmer` 实现经济和战斗主循环
5. `unity-configurer` 只能按已冻结的 layout contract 搭建基地、建筑位、资源节点、挑战区
6. `ui-art` 实现 HUD / 世界空间 UI / 引导提示
7. `technical-artist` 提供 AI 占位资源和反馈特效
8. `review-checker` 生成首轮 validation
9. `qa-tester` 输出真实 playtest 和回归报告
10. `orchestrator + producer` 生成下一轮 follow-up

### Phase 4A: Spatial Layout Pack

这是当前计划新增的硬前置阶段，用来修补已经暴露出的流程缺口。

目标：

- 在继续扩张玩法之前，先冻结旗舰样本的整体空间布局
- 让场景摆放从“工程性临时排布”升级成“玩法驱动空间设计”
- 让后续 round 按布局 contract 落对象，而不是由 `unity-configurer` 临场找空位

必须产出：

- `playable lane` 定义
- `base / core loop / expansion / challenge / reserve` 区段划分
- 玩家出生视线与主路径动线
- 关键对象密度、间距和未来预留区规则
- 对应的 `world composition contract`

职责分工：

- `game-designer`：定义空间体验目标、区域功能和玩家动线
- `ui-art`：定义视线焦点、文字可读性区和 HUD / 世界提示关系
- `technical-artist`：定义占位体量、轮廓层级和可替换边界
- `architect`：把布局方案冻结进 contract，并限制后续场景写入
- `unity-configurer`：只按布局 contract 实施，不自行决定宏观摆放

验收标准：

- 任一 round 新增对象都能先落到明确的布局带，而不是继续挤压已有内容
- `Plane`、对象间距、提示位置和预留区都能在 contract 中被回读与验证
- QA 能围绕“空间可读性 / 扩张感 / 动线自然性”明确提出结论

### Phase 5: 跑两轮真实工作室闭环

至少完成两轮真实 round。

Round 1：
- 从设计到实现到验证
- 主要目标：把主循环做出来

Round 2：
- 根据 validation / QA 结果收敛
- 主要目标：证明 Agent 能自我修复和提高完成度

这两轮里必须真实体现：

- `producer` 在控范围
- `architect` 在传播跨域变更

### Phase 6: 进入 Near-Production-Prototype 主计划

当 `Phase 1` 到 `Phase 5` 已经完成后，后续不再由 round scope 临场决定产品方向，而应切换到单独的主计划。

主计划文件：

- [docs/near-production-prototype-plan-v2.md](/Users/_work/code/Claude-Code-Game-Studios/docs/near-production-prototype-plan-v2.md)

后续固定顺序：

1. 战斗原型化
2. 产品化体验：场景与视觉
3. 产品化体验：新手体验和信息设计
4. Agent 自主交付能力贯穿每一步

约束：

- round 只能执行主计划中的阶段包
- 不能再承担主产品路线设计
- 经营升级不再作为主投入方向，除非服务于上述 3 条主线
- `review-checker` 在做根因分层
- `qa-tester` 不只是补充说明，而是真正影响下一轮任务
- `orchestrator` 不只是看状态，而是真正选择下一个角色和任务

## Key Interfaces / Artifact Changes

### 新增主 feature

新增：
- `elemental-tycoon`

保留：
- `coin-collection` 作为 smoke test

### 新增或升级的核心工件

至少新增：

- `design/gdd/elemental-tycoon.md`
- `docs/elemental-tycoon-lua-unity-contract.md`
- `docs/elemental-tycoon-agent-task-pack.md`
- `docs/examples/elemental-tycoon-task-pack-example.json`
- `docs/elemental-tycoon-validation-report.md`
- `docs/examples/elemental-tycoon-validation-report-example.json`
- `docs/examples/elemental-tycoon-reconciliation-example.json`
- `output/agent-runs/elemental-tycoon/round-01/...`

### Agent / skill / workflow 更新

需要新增或升级：

- `producer` 的 Codex 版角色定义
- `game-designer` 的抖音虚拟世界旗舰样本工作流
- `game-designer / ui-art / technical-artist` 的空间布局协作入口
- `qa-tester` 的 feature 级 playtest / regression 输出模板
- 与 UI、技术美术相关的 team workflow 入口
- `orchestrator` 与 `producer` 的协作协议

### Runtime Artifact 约束

继续沿用现有结构，但扩展到旗舰样本：

- `task-pack.json`
  - `must_follow_rules`
- `validation-report.json`
  - `root_cause`
  - `violated_rules`
- `reconciliation.json`
  - `source_root_cause_level`
  - `source_rules`
  - `root_cause_applied`

## Test Plan

### 1. 组织闭环测试

验证以下问题都能通过 artifacts 回答：

- 当前是谁在做什么
- 谁在等待谁
- 哪个 blocker 属于谁
- 当前 scope 是否失控
- 下一轮由谁接手

### 2. 平台规范测试

旗舰样本的 Lua/Unity 配置必须继续受现有规则系统约束：

- `P0 rule pack`
- `role rule packs`
- `rule catalog`
- `check-douyin-vworld-project.sh`
- validation / reconciliation 的规则传播链

### 3. 游戏体验测试

QA 要至少覆盖：

- 开局引导
- 出生视线与主路径可读性
- 第一资源链
- 第一建筑升级
- 第一地块扩展
- 第一战斗触发
- 区域分层与扩张感
- 奖励回流
- UI/HUD 状态变化
- 占位资产可读性
- 卡流程、资源断档、反馈不足、信息不清等问题

### 4. Agent 能力验收

要明确证明：

- `game-designer` 能产出可执行系统设计
- `game-designer / ui-art / technical-artist` 能先产出可执行空间布局，而不是等 Unity 摆完再补解释
- `producer` 能控范围和风险
- `architect` 能处理跨 Lua / Unity / UI 变更传播
- `lua-programmer` 和 `unity-configurer` 能独立交付
- `review-checker` 能在复杂玩法下仍做正确根因分层
- `qa-tester` 能推动下一轮修复
- `orchestrator` 能驱动至少两轮真实收敛

## Assumptions

- 旗舰样本采用精简核心组，而不是完整复制 `main` 的 48 Agent 工作室。
- 但必须显式引入 `main` 的组织方法：分层、handoff、scope/risk、workflow。
- `producer` 是这次从 `main` 里最重要的新增角色。
- `coin-collection` 不删除，但只承担 smoke test 职责。
- 第一阶段仍然避免多人强联网经营，把复杂度集中在“单人完整经营+轻战斗+完整工作室流程”。
- 若旗舰样本两轮闭环没跑通，不启动第二个大型样本。
