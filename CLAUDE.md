# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

---

# Claude Code Game Studios — Douyin Virtual World Edition

抖音虚拟世界开发框架，基于 33 个专业化 agents 协作。

## Technology Stack

- **Platform**: Douyin Virtual World (抖音虚拟世界)
- **Language**: Lua 5.3
- **Editor**: Unity 2021.3.14f1
- **SDK**: DouyinVCreateSDK
- **Framework**: DouyinGameplayLuaFramework
- **Version Control**: Git with trunk-based development

## Quick Start

- **开发抖音虚拟世界游戏**: 使用全局技能 `/douyin-vworld-dev`
- **头脑风暴游戏创意**: 运行 `/brainstorm`
- **设计游戏系统**: 运行 `/design-system [system-name]`
- **管理开发冲刺**: 运行 `/sprint-plan`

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
- **Tier 2 (Leads)**: `game-designer`, `lead-programmer`, `art-director`, `audio-director`, `narrative-director`, `qa-lead`, `release-manager`, `localization-lead`
- **Tier 3 (Specialists)**: 程序员、设计师、艺术家、测试人员等

**Platform Specialists**:
- `unity-specialist` — Unity 编辑器配置
- `douyin-vworld-specialist` — Lua/SDK/框架专家

详细列表见 `.claude/docs/agent-roster.md`。

## Common Skills

| Command | Purpose |
|---------|---------|
| `/douyin-vworld-dev` | 抖音虚拟世界开发（全局技能） |
| `/brainstorm` | 游戏创意头脑风暴 |
| `/design-system` | 系统设计文档编写 |
| `/design-review` | 设计文档审查 |
| `/code-review` | 代码质量审查 |
| `/sprint-plan` | 冲刺计划 |
| `/team-*` | 多 agent 协作工作流 |

所有 37 个技能见 `.claude/docs/skills-reference.md`。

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

详细协议见 `docs/COLLABORATIVE-DESIGN-PRINCIPLE.md`。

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