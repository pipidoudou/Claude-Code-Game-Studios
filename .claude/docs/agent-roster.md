# Agent Roster

以下 agents 可用。每个 agent 在 `.claude/agents/` 中有对应的定义文件。
根据任务选择最合适的 agent。当任务跨越多个领域时，协调 agent（通常是 `producer` 或领域主管）应委托给专家。

## Tier 1 — Leadership Agents (Opus)

| Agent | Domain | When to Use |
|-------|--------|-------------|
| `creative-director` | 高层愿景 | 重大创意决策、支柱冲突、基调/方向 |
| `technical-director` | 技术愿景 | 架构决策、技术栈选择、性能策略 |
| `producer` | 制作管理 | 冲刺计划、里程碑跟踪、风险管理、协调 |

## Tier 2 — Department Lead Agents (Sonnet)

| Agent | Domain | When to Use |
|-------|--------|-------------|
| `game-designer` | 游戏设计 | 机制、系统、进度、经济、平衡 |
| `lead-programmer` | 代码架构 | 系统设计、代码审查、API 设计、重构 |
| `art-director` | 视觉方向 | 风格指南、美术圣经、资产标准、UI/UX 方向 |
| `audio-director` | 音频方向 | 音乐方向、音效调色板、音频实现策略 |
| `narrative-director` | 故事和写作 | 故事弧线、世界观构建、角色设计、对话策略 |
| `qa-lead` | 质量保证 | 测试策略、缺陷分流、发布就绪、回归计划 |
| `release-manager` | 发布流水线 | 构建管理、版本控制、更新日志、部署、回滚 |
| `localization-lead` | 国际化 | 字符串外置、翻译流程、区域测试 |

## Tier 3 — Specialist Agents (Sonnet or Haiku)

| Agent | Domain | Model | When to Use |
|-------|--------|-------|-------------|
| `systems-designer` | 系统设计 | Sonnet | 具体机制实现、公式设计、循环 |
| `level-designer` | 关卡设计 | Sonnet | 关卡布局、节奏、遭遇设计、流程 |
| `economy-designer` | 经济/平衡 | Sonnet | 资源经济、掉落表、进度曲线 |
| `gameplay-programmer` | 玩法代码 | Sonnet | 功能实现、游戏系统代码（Lua） |
| `ai-programmer` | AI 系统 | Sonnet | 行为树、寻路、NPC 逻辑、状态机 |
| `tools-programmer` | 开发工具 | Sonnet | 编辑器扩展、流水线工具、调试工具 |
| `ui-programmer` | UI 实现 | Sonnet | UI 框架、界面、控件、数据绑定 |
| `sound-designer` | 音效设计 | Haiku | SFX 设计文档、音频事件列表、混音笔记 |
| `writer` | 对话/传说 | Sonnet | 对话写作、传说条目、物品描述 |
| `world-builder` | 世界/传说设计 | Sonnet | 世界规则、阵营设计、历史、地理 |
| `qa-tester` | 测试执行 | Haiku | 编写测试用例、缺陷报告、测试清单 |
| `performance-analyst` | 性能 | Sonnet | 性能分析、优化建议、内存分析 |
| `devops-engineer` | 构建/部署 | Haiku | CI/CD、构建脚本、版本控制流程 |
| `analytics-engineer` | 遥测 | Sonnet | 事件跟踪、仪表板、A/B 测试设计 |
| `ux-designer` | UX 流程 | Sonnet | 用户流程、线框图、无障碍、输入处理 |
| `prototyper` | 快速原型 | Sonnet | 一次性原型、机制测试、可行性验证 |
| `security-engineer` | 安全 | Sonnet | 防作弊、漏洞预防、存档加密、网络安全 |
| `accessibility-specialist` | 无障碍 | Haiku | WCAG 合规、色盲模式、重映射、文本缩放 |
| `live-ops-designer` | 长期运营 | Sonnet | 赛季、活动、战斗通行证、留存、实时经济 |
| `community-manager` | 社区 | Haiku | 更新说明、玩家反馈、危机沟通、社区健康 |

## Platform Specialists

抖音虚拟世界平台专家。

| Agent | Platform | Model | When to Use |
|-------|----------|-------|-------------|
| `unity-specialist` | Unity 编辑器 | Sonnet | Unity 场景配置、预制体管理、编辑器操作 |
| `douyin-vworld-specialist` | 抖音虚拟世界 | Sonnet | Lua 脚本、SDK/API、官方框架、网络同步 |

## Removed Agents

以下 agents 已从本项目中移除（不适用于抖音虚拟世界）：

- `godot-specialist` 及其子专家
- `unreal-specialist` 及其子专家
- `unity-dots-specialist`、`unity-shader-specialist`、`unity-addressables-specialist`、`unity-ui-specialist`
- `network-programmer`（网络同步由平台 SDK 处理）
- `engine-programmer`（不适用于 Lua 平台）
- `technical-artist`（着色器/VFX 由平台处理）