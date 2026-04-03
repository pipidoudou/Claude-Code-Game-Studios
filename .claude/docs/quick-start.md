# Game Studio Agent Architecture — Quick Start Guide

## What Is This?

这是一个专为抖音虚拟世界开发设计的 AI 协作架构。当前主运行时是 Codex，仓库里保留的 `.claude` 资产主要作为角色定义、流程模板和领域知识来源继续使用。

## How to Use

### 1. Understand the Hierarchy

有三个层级的 agents：

- **Tier 1**: 做出高层决策的总监
  - `creative-director` — 愿景和创意冲突解决
  - `technical-director` — 架构和技术决策
  - `producer` — 排期、协调和风险管理

- **Tier 2**: 拥有自己领域的部门主管
  - `game-designer`, `douyin-vworld-architect`, `art-director`, `audio-director`,
    `narrative-director`, `qa-lead`, `release-manager`, `localization-lead`

- **Tier 3**: 在自己领域内执行的专家
  - 设计师、程序员、艺术家、作家、测试人员、工程师

- **Platform Specialists**: 平台专家
  - `unity-configurer` — Unity 编辑器配置
  - `douyin-vworld-programmer` — Lua/SDK/框架专家

### 2. Pick the Right Agent for the Job

问自己："在真实工作室中，哪个部门会处理这个？"

| 我需要... | 使用这个 agent |
|-----------|----------------|
| 设计新机制 | `game-designer` |
| 编写游戏代码 | `gameplay-programmer` |
| 编写对话 | `writer` |
| 计划下一个冲刺 | `producer` |
| 审查代码质量 | `douyin-vworld-architect` |
| 编写测试用例 | `qa-tester` |
| 设计关卡 | `level-designer` |
| 修复性能问题 | `performance-analyst` |
| 设置 CI/CD | `devops-engineer` |
| 设计掉落表 | `economy-designer` |
| 解决创意冲突 | `creative-director` |
| 做出架构决策 | `technical-director` |
| 管理发布 | `release-manager` |
| 准备翻译字符串 | `localization-lead` |
| 快速测试机制想法 | `prototyper` |
| 审查安全问题 | `security-engineer` |
| 检查无障碍合规 | `accessibility-specialist` |
| Unity 编辑器配置 | `unity-configurer` |
| Lua/SDK/框架问题 | `douyin-vworld-programmer` |
| 规划直播活动和赛季 | `live-ops-designer` |
| 为玩家编写更新说明 | `community-manager` |
| 头脑风暴游戏创意 | 使用 `/brainstorm` 技能 |

### 3. Use Workflow Intents for Common Tasks

| 目标 | 在 Codex 里怎么说 |
|------|------------------|
| 启动抖音虚拟世界开发 | “帮我从平台约束出发推进这个系统” |
| 头脑风暴 | “帮我 brainstorm 一个适合抖音虚拟世界的平台玩法” |
| 系统设计 | “帮我设计 [system-name] 的 GDD / 架构文档” |
| 代码审查 | “review 这批 Lua / 配置改动” |
| 冲刺计划 | “按当前设计文档生成 sprint plan” |
| 系统分解 | “把这个玩法拆成系统和依赖关系” |

### 4. Follow the Coordination Rules

1. 工作沿层级向下流动：总监 → 主管 → 专家
2. 冲突沿层级向上升级
3. 跨部门工作由 `producer` 协调
4. Agents 不修改其领域外的文件（除非有委托）
5. 所有决策都要文档化

## First Steps for a Douyin Virtual World Project

### Path A: "我有一个游戏想法"

1. **头脑风暴** — 直接描述你的玩法目标或平台方向
2. **设计文档** — 委托给 `game-designer`，考虑"小火人"形象和平台约束
3. **系统分解** — 让 AI 输出系统依赖和模块边界
4. **逐系统设计** — 按系统名继续展开设计
5. **规划冲刺** — 让 AI 基于当前文档生成 sprint plan
6. 开始开发

### Path B: "我已有设计文档"

1. **检查项目状态** — 让 AI 盘点已有文档、规则和代码
2. **验证阶段就绪** — 让 AI 做 gate check
3. **规划冲刺** — 让 AI 基于现状生成 sprint plan
4. 开始开发

### Path C: "我需要调试/修复问题"

1. 直接描述问题、涉及的文件和期望结果
2. 描述问题，agent 会帮助分析并修复

## Platform Constraints

设计游戏时，必须考虑以下平台约束：

### 玩家形象
- 所有玩家以"小火人"形象活动
- 小火人由两个抖音用户合养
- 设计需考虑可爱、社交属性

### 玩法设计
- 多人在线互动为核心
- 支持长时间沉浸体验、UGC玩法、自由探索
- 触控操作

### 技术约束
- 仅使用 Lua 脚本
- 网络同步使用平台 SDK
- 禁止修改 SDK 和框架代码

详细约束见 `docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md`。

## File Structure Reference

```
CLAUDE.md                          -- 主配置文件
.claude/
  agents/                          -- 33 个 agent 定义
  skills/                          -- 37 个技能定义
  hooks/                           -- 8 个 hook 脚本
  rules/                           -- 路径特定规则
  docs/
    quick-start.md                 -- 本文件
    technical-preferences.md       -- 项目特定标准
    templates/                     -- 文档模板
docs/
  douyin-vworld-reference/         -- 抖音虚拟世界参考文档
  collaborative-design-principle.md -- 协作设计原则
Assets/GamePlay/                   -- 游戏代码目录（Lua 脚本）
```
