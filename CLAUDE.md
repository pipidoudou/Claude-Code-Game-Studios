# CLAUDE.md

This file captures repository guidance for AI-assisted development in this repository.

---

# Codex Douyin VWorld Dev System

这是一个面向抖音虚拟世界的 AI 开发系统仓库，不是某个具体游戏项目。
目标是沉淀一套可复用的开发方法、工作流、角色分工、模板和代码规范。

## Technology Stack

- **Platform**: Douyin Virtual World (抖音虚拟世界)
- **Language**: Lua 5.3
- **Editor**: Unity 2021.3.14f1
- **SDK**: DouyinVCreateSDK
- **Framework**: DouyinGameplayLuaFramework
- **Version Control**: Git with trunk-based development

## Current Runtime

- 当前主工作分支：`codex-douyin-vworld-system`
- 当前运行时：Codex
- `.claude/` 目录中的 agents、skills、hooks 仍然保留，作为领域知识和工作流素材继续演进
- 带有 Claude Code / AskUserQuestion 假设的内容，需要在此分支逐步迁移

## Project Structure

```
Assets/GamePlay/
├── index.lua                         # 项目入口脚本（必须在此位置）
├── DouyinGameplayLuaFramework/       # 官方框架（禁止修改）
└── YourGame/                         # 自定义游戏模块
    ├── Views/                        # 视图层脚本
    ├── Systems/                      # 系统层脚本
    ├── Model/                        # 数据模型
    └── Prefabs/                      # 预制体
```

## Agent Hierarchy

Agents 分为三个层级：

- **Tier 1 (Directors)**: `creative-director`, `technical-director`, `producer`
- **Tier 2 (Leads)**: `game-designer`, `douyin-vworld-architect`, `art-director`, `audio-director`, `narrative-director`, `qa-lead`, `release-manager`, `localization-lead`
- **Tier 3 (Specialists)**: 程序员、设计师、艺术家、测试人员等

**Platform Specialists**:
- `unity-configurer` — Unity 编辑器配置、场景和预制体接线
- `douyin-vworld-programmer` — Lua/SDK/框架实现专家

详细列表见 `.claude/docs/agent-roster.md`。

## Recommended Work Modes

- 让 AI 帮你输出一个系统设计草案
- 让 AI 把系统拆成 Lua 实现任务和 Unity 配置任务
- 让 AI 审查目录结构、规则、模板或技能定义
- 让 AI 直接修改这套开发系统本身

历史技能清单见 `.claude/docs/skills-reference.md`，但在 Codex 中应把它们理解为“可复用工作流说明”，而不是必须依赖 `/命令` 入口。

## Path-Scoped Rules

`.claude/rules/` 中的规则根据文件路径自动执行：

| Path | Key Rules |
|------|-----------|
| `Assets/GamePlay/**/*.lua` | 遵循框架规范、IOC 容器、主权检查 |
| `src/gameplay/**` | 数据驱动、delta time、无 UI 引用 |
| `src/ui/**` | 无游戏状态所有权、本地化就绪 |
| `design/gdd/**` | 8 个必需章节、公式格式 |
| `prototypes/**` | 放宽标准、需要 README |

详细规则见 `.claude/docs/rules-reference.md`。

## Platform Constraints

### 玩家形象
- 所有玩家以"小火人"形象活动
- 小火人由两个抖音用户合养
- 设计需考虑可爱、社交属性

### 视觉风格
- 移动端友好：像素风、低多边形、卡通风格
- 性能预算：移动端 30-60 FPS
- 屏幕适配：竖屏/横屏兼容

### 玩法设计
- 多人在线互动为核心
- 社交属性：合养、送礼、互动
- 支持长时间沉浸体验、UGC玩法、自由探索
- 触控操作：虚拟摇杆、点击、滑动

### 技术约束
- 仅使用 Lua 脚本
- 网络同步使用平台 SDK
- 资源限制：移动端内存、包体大小
- 禁止修改 SDK 和框架代码

### 变现模式
- 平台虚拟货币
- 礼物系统
- 无需自己实现支付

## Collaboration Protocol

**用户驱动的协作，而非自主执行。**
每个任务遵循：**问题 → 选项 → 决策 → 草稿 → 批准**

- 提出解决方案前先问澄清性问题
- 提供 2-4 个选项及权衡分析
- 写入文件前获取明确批准："我可以写入 [path] 吗？"
- 未经用户指示不得提交

在 Codex 中，交互协议仍然保持相同原则，但决策捕获优先使用普通对话和明确选项，而不是依赖 `AskUserQuestion`。

## Coding Standards

@.claude/docs/coding-standards.md

## Context Management

@.claude/docs/context-management.md

## Hooks

自动化验证在会话生命周期、提交、推送、文件写入时运行。
见 `.claude/docs/hooks-reference.md` 了解活跃的 hooks。

## Templates

设计文档、架构决策记录、冲刺计划等模板位于
`.claude/docs/templates/`。创建新文档时使用相应模板。

## References

- **全局技能**: `~/.claude/skills/douyin-vworld-dev/SKILL.md`
- **本地文档**: `docs/douyin-vworld-reference/`
- **迁移说明**: `docs/codex-migration-plan.md`
