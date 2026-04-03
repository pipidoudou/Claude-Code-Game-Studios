# Main 分支 Agent Studio 设计原则提炼

## Purpose

这份文档用于提炼 `main` 分支里“模拟完整游戏工作室”的核心设计理念，并判断哪些适合继承到当前分支的抖音虚拟世界自动化开发系统中。

目标不是回退到通用游戏模板，而是从原始设计中抽出真正对当前系统有帮助的方法论。

当前文档只服务于当前分支：

- 当前分支：`codex-douyin-vworld-system`
- 参考来源：`main`
- 结论落点：当前分支后续的 Agent、工作流、任务包、验证体系设计

## Studied Sources

- [README.md](git:/Users/_work/code/Claude-Code-Game-Studios?ref=main#README.md)
- [agent-roster.md](git:/Users/_work/code/Claude-Code-Game-Studios?ref=main#.claude/docs/agent-roster.md)
- [agent-coordination-map.md](git:/Users/_work/code/Claude-Code-Game-Studios?ref=main#.claude/docs/agent-coordination-map.md)
- [quick-start.md](git:/Users/_work/code/Claude-Code-Game-Studios?ref=main#.claude/docs/quick-start.md)
- [producer.md](git:/Users/_work/code/Claude-Code-Game-Studios?ref=main#.claude/agents/producer.md)
- [game-designer.md](git:/Users/_work/code/Claude-Code-Game-Studios?ref=main#.claude/agents/game-designer.md)
- [lead-programmer.md](git:/Users/_work/code/Claude-Code-Game-Studios?ref=main#.claude/agents/lead-programmer.md)
- [leadership-agent-protocol.md](git:/Users/_work/code/Claude-Code-Game-Studios?ref=main#.claude/docs/templates/collaborative-protocols/leadership-agent-protocol.md)

## What Main Was Optimizing For

`main` 分支的原始目标不是“某一个 Agent 很强”，而是“把 AI 组织成一个完整游戏工作室”。

它重点优化了这些能力：

- 角色分层
- 跨部门协作
- 任务委派与升级路径
- 标准工作流
- 安全边界与人工决策权

这说明 `main` 的真正资产不是 agent 数量，而是组织设计。

## Principles Worth Keeping

## 1. 分层组织，而不是单 Agent 包打天下

`main` 把角色分成：

- 导演层
- 部门负责人层
- 专家执行层

这背后的原则是：

- 方向决策和具体实现应该分离
- 任务拆解和领域执行应该分离
- 不是所有角色都能直接跨域改东西

对当前分支的启发：

- 我们也应该保留“协调者 / 设计者 / 执行者 / 验证者”分层
- 但不需要保留完整通用游戏工作室的全部角色
- 应收缩成抖音虚拟世界专用最小组织

建议映射：

| Main 思想 | 当前分支建议角色 |
|------|------|
| Director / Producer | `orchestrator` |
| Game Designer / Lead | `game-designer`、`architect` |
| Specialist Programmer | `lua-programmer`、`unity-configurer`、`ui-art` |
| QA / Review | `review-checker`、`unity-inspector` |

## 2. 协调协议比角色清单更重要

`main` 最有价值的部分之一，是明确了：

- 谁可以委派给谁
- 谁只能咨询不能拍板
- 冲突往哪一级升级
- 跨部门变化由谁传播

这对当前分支尤其重要，因为我们这里的主要漂移风险就是：

- Lua 模块名变了，Unity 还挂旧路径
- 场景对象改名了，UI 或脚本还在找旧名字
- 资源路径改了，契约和检查器还没同步

因此当前分支必须继承下面这条原则：

`任何跨 Lua / Unity / UI / 资源 的变化，都必须有一个明确的协调角色负责传播和回写。`

当前建议由：

- `architect` 负责契约变更
- `orchestrator` 负责任务重新派发

## 3. 工作流是一级资产

`main` 不是只有 agent，还定义了：

- 新功能流程
- Bug 修复流程
- 平衡调整流程
- Sprint 流程
- Release 流程
- Prototype 流程

这说明它把“流程”当成产品的一部分。

对当前分支的启发是：

- 我们不应该只积累知识库和规则
- 必须把 `GDD -> 契约 -> 任务包 -> 执行 -> 验证 -> 回灌` 固化成标准流程

也就是说：

- 契约不是附属文档
- 任务包不是临时笔记
- 验证不是最后补的动作

它们都应该是系统的一等工件

## 4. 入口能力应该按阶段组织

`main` 的 `/start`、`/map-systems`、`/design-system`、`/team-ui` 这类入口，本质上是在做：

- 识别用户当前阶段
- 把用户送到正确工作流

这个思想很值得继承。

当前分支后续应该保留的，不一定是 slash command 形式，而是这些阶段入口能力：

- 从 GDD 生成契约
- 从契约生成 Agent 任务包
- 从项目状态生成验证报告
- 从验证结果生成下一轮修正任务

换句话说，我们应该做的是“工作流入口”，不是“命令列表”。

## 5. 人始终保留高层决策权

`main` 的大量协议都强调：

- 先分析
- 给选项
- 说明 trade-off
- 最终由用户决定

这个理念本身是对的，尤其适用于：

- 范围取舍
- 命名稳定性
- 架构变更
- 是否引入新依赖

对当前分支的适配方式应该是：

- 低风险执行自动推进
- 高影响选择才升级给用户

也就是：

- 不是每一步都要停下来问
- 但也不能让 Agent 在架构和范围问题上自行漂移

## Principles To Adapt, Not Copy Directly

## 1. 角色数量必须大幅收缩

`main` 面向的是通用完整游戏工作室，所以角色很多。

当前分支不需要原样保留这些角色数量。

原因：

- 抖音虚拟世界小游戏的体量更小
- 当前最关键的依赖链是 `设计 -> Lua -> Unity -> 验证`
- 过多角色会增加协调成本，而不是提高自动化率

当前优先保留的角色应当只有少数核心位。

## 2. 原版交互模式过重

`main` 建立在 Claude 风格的人机协作上，所以大量依赖：

- 先问问题
- 多轮确认
- 明确批准后再写

这对高自动化系统来说太重。

当前分支应该改成：

- 有契约时优先自动执行
- 只有遇到高代价分岔时才升级为用户决策

## 3. Slash Command 不是目标

`main` 中很多能力绑定在 `/command` 形式上。

当前分支真正应继承的是：

- 阶段识别
- 任务组织
- 文档模板
- 验证机制

而不是命令前缀本身。

## What Current Branch Should Inherit As System Rules

后续当前分支可以明确采用这些系统规则：

1. 任何实现前，先有契约
2. 任何多 Agent 协作前，先有任务包
3. 任何跨域命名变更，先改契约，再改实现
4. 任何完成声明前，先经过 checker 或 MCP 回读
5. 任何高影响取舍，由用户拍板
6. 主控 Agent 负责组织，不默认亲自实现全部内容

## Recommended Minimal Studio Model For This Branch

当前分支建议收敛成下面这套最小工作室模型：

| Role | Responsibility |
|------|------|
| `orchestrator` | 识别阶段、组织任务包、跟踪依赖、推动回合 |
| `game-designer` | 把玩法需求收敛成规则和体验目标 |
| `architect` | 维护 Lua-Unity 契约、命名规则、变更传播 |
| `lua-programmer` | 按契约实现 Lua 模块 |
| `unity-configurer` | 按契约配置场景、Prefab、脚本挂载 |
| `ui-art` | 提供 UI / 动画 / 视觉资源与命名交付 |
| `review-checker` | 静态检查、一致性检查、误报回收 |
| `unity-inspector` | 使用 MCP 回读 Unity 场景与组件状态 |

这套模型已经足以覆盖当前最重要的自动化链路。

## Immediate Implications

基于这次对 `main` 的复盘，当前分支后续最值得推进的是：

1. 把 `orchestrator` 定义补完整
2. 把 Agent 任务包做成结构化 schema
3. 把验证报告做成结构化 schema
4. 让 checker 与 MCP 回读都能产出可被 `architect` 消费的偏差报告

## Conclusion

`main` 最值得继承的，不是“更多 agent”，而是下面这套组织理念：

- 分层
- 协议
- 工作流
- 变更传播
- 人类保留高层决策权

当前分支应该把这些理念压缩成更小、更专用、更自动化的抖音虚拟世界开发系统，而不是复制一个完整通用游戏工作室。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `提炼 main 分支可继承的 Agent Studio 设计原则` | `Codex` |
