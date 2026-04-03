# Codex Workflow Entrypoints

## Purpose

把原先偏 `/command` 的使用方式，改写成适合 Codex 的自然语言入口。

## 3 Core Workflows

### 1. Start / Onboarding

适用场景：

- 还不确定从哪个工作流开始
- 仓库已有一些内容，但不知道下一步该做什么

推荐说法：

- “盘点这个仓库当前状态，并告诉我下一步最合理的工作流”
- “我现在适合先 brainstorm、做系统设计，还是继续已有实现？”

预期输出：

- 当前状态判断
- 建议的下一步
- 2 到 4 个可选路径

### 2. Map Systems

适用场景：

- 已经有游戏概念、平台能力概念、或系统目标
- 需要拆出模块、依赖、优先级和设计顺序

推荐说法：

- “把这个抖音虚拟世界概念拆成系统，并建立依赖关系”
- “把这套开发系统拆成能力地图和实施顺序”
- “基于现有文档生成或更新 systems index”

预期输出：

- 系统枚举
- 依赖图
- 优先级
- 推荐设计顺序

### 3. Design System

适用场景：

- 已经选中了一个系统，需要产出 GDD / 架构说明
- 需要把系统进一步落成 Lua、Unity、配置和测试的可执行设计

推荐说法：

- “帮我设计 [system-name]，按章节推进”
- “基于当前文档补全 [system-name] 的 GDD”
- “把 [system-name] 设计成可交付给 Lua 实现和 Unity 配置的规范”

预期输出：

- 系统文档草案
- 关键方案选项
- 可写入的章节内容
- 后续实现拆分建议

## Decision Pattern for Codex

在 Codex 中统一采用这个决策模式：

1. 先说明上下文和当前判断
2. 给出 2 到 4 个选项
3. 明确推荐一个选项
4. 让用户在普通对话里直接回复
5. 确认后再写文档或改文件

## System-Level Usage

因为这个仓库本身是在开发“抖音虚拟世界 AI 开发系统”，所以上面 3 条工作流不仅能用于具体游戏，也能用于：

- 拆解脚手架能力
- 设计 Lua 模板
- 设计 Unity 配置规范
- 设计验证规则和工作流模板

## Rule-Aware Entry Pattern

当工作流涉及抖音虚拟世界规范时，当前推荐默认入口是：

1. 先过 [docs/douyin-vworld-p0-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-p0-rule-pack.md)
2. 再按角色读 [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)
3. 如涉及具体玩法，再进入对应 feature contract
4. 做 review / validation / reconciliation 时，再引用 [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)

这比“先把完整 playbook 全读一遍”更适合 Codex 环境里的高频协作。

## Unity Debug Entry Pattern

当任务是 Unity / prefab / scene 运行态调试时，当前推荐入口顺序是：

1. 先读 [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)
2. 再读 [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)
3. 涉及多次结构调整时，必须同步遵守 [docs/unity-debug-versioning-protocol.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-debug-versioning-protocol.md)
4. 实际运行工件写入 [docs/runtime-artifact-convention.md](/Users/_work/code/Claude-Code-Game-Studios/docs/runtime-artifact-convention.md) 约定的位置

## Flagship-Sample Entry Pattern

当前分支已经不再把 `coin-collection` 作为主样本。

默认建议入口应按下面顺序判断：

1. 如果用户只是在验证平台规范、Unity MCP、checker、最小运行链：
   使用 `coin-collection` smoke test 工作流
2. 如果用户要验证“Codex 版抖音虚拟世界游戏工作室”的真实能力：
   默认切到 `elemental-tycoon`
3. 如果用户要做范围控制、阶段规划、跨角色 handoff：
   先进入 `producer + orchestrator` 协调工作流
4. 如果用户要做系统设计、contract、跨域实现边界：
   再进入 `game-designer + architect` 工作流

当前推荐的自然语言入口示例：

- “基于 elemental-tycoon 继续推进下一轮工作室闭环”
- “先以 producer 视角帮我判断当前旗舰样本该推进哪个子系统”
- “把 elemental-tycoon 的首轮设计和实现工件补齐”
- “先用 coin-collection 跑一次 smoke test，再回到旗舰样本”

## Speed-Up Entry Pattern

当任务目标是“提升后续开发速度和首次生成正确率”时，当前推荐入口顺序是：

1. 先读 [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
2. 再读 [docs/douyin-vworld-stable-pattern-templates.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-stable-pattern-templates.md)
3. 如需继续扩样本，再回到 feature contract、task pack 和 validation 模板

默认建议：

- 先模板化
- 再扩玩法
- 最后才进入具体实现与 QA
