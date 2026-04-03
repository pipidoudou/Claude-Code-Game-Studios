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
| `douyin-vworld-architect` | 抖音虚拟世界架构师 | 架构设计、任务分解、代码审查、平台规范 |
| `art-director` | 视觉方向 | 风格指南、美术圣经、资产标准、UI/UX 方向 |
| `audio-director` | 音频方向 | 音乐方向、音效调色板、音频实现策略 |
| `narrative-director` | 故事和写作 | 故事弧线、世界观构建、角色设计、对话策略 |
| `qa-lead` | 质量保证 | 测试策略、缺陷分流、发布就绪、回归计划 |
| `release-manager` | 发布流水线 | 构建管理、版本控制、更新日志、部署、回滚 |
| `localization-lead` | 国际化 | 字符串外置、翻译流程、区域测试 |

## Tier 3 — Specialist Agents (Sonnet or Haiku)

### 抖音虚拟世界开发团队

| Agent | Domain | Model | When to Use |
|-------|--------|-------|-------------|
| `douyin-vworld-programmer` | 核心程序员 | Sonnet | 系统骨架搭建、游戏逻辑实现、Lua 代码 |
| `ui-programmer` | UI 实现 | Sonnet | UI 框架、界面、控件、数据绑定 |
| `unity-configurer` | Unity 配置 | Sonnet | 场景配置、预制体管理、脚本绑定 |

### 设计与策划

| Agent | Domain | Model | When to Use |
|-------|--------|-------|-------------|
| `systems-designer` | 系统设计 | Sonnet | 具体机制实现、公式设计、循环 |
| `level-designer` | 关卡设计 | Sonnet | 关卡布局、节奏、遭遇设计、流程 |
| `economy-designer` | 经济/平衡 | Sonnet | 资源经济、掉落表、进度曲线 |
| `sound-designer` | 音效设计 | Haiku | SFX 设计文档、音频事件列表、混音笔记 |
| `writer` | 对话/传说 | Sonnet | 对话写作、传说条目、物品描述 |
| `world-builder` | 世界/传说设计 | Sonnet | 世界规则、阵营设计、历史、地理 |
| `ux-designer` | UX 流程 | Sonnet | 用户流程、线框图、无障碍、输入处理 |

### 测试与运营

| Agent | Domain | Model | When to Use |
|-------|--------|-------|-------------|
| `qa-tester` | 测试执行 | Haiku | 编写测试用例、缺陷报告、测试清单 |
| `performance-analyst` | 性能 | Sonnet | 性能分析、优化建议、内存分析 |
| `devops-engineer` | 构建/部署 | Haiku | CI/CD、构建脚本、版本控制流程 |
| `analytics-engineer` | 遥测 | Sonnet | 事件跟踪、仪表板、A/B 测试设计 |
| `security-engineer` | 安全 | Sonnet | 防作弊、漏洞预防、存档加密、网络安全 |
| `accessibility-specialist` | 无障碍 | Haiku | WCAG 合规、色盲模式、重映射、文本缩放 |
| `live-ops-designer` | 长期运营 | Sonnet | 赛季、活动、战斗通行证、留存、实时经济 |
| `community-manager` | 社区 | Haiku | 更新说明、玩家反馈、危机沟通、社区健康 |
| `prototyper` | 快速原型 | Sonnet | 一次性原型、机制测试、可行性验证 |

## Platform Specialists

| Agent | Platform | Model | When to Use |
|-------|----------|-------|-------------|
| `unity-specialist` | Unity 编辑器 | Sonnet | Unity 编辑器操作、预制体管理 |

> **注意**：
> - `douyin-vworld-architect` 是抖音虚拟世界平台架构师
> - `douyin-vworld-programmer` 是核心程序员，负责所有 Lua 代码实现
> - `unity-configurer` 负责 Unity 场景配置和脚本绑定
> - 已移除不适用于抖音虚拟世界的角色：`gameplay-programmer`、`ai-programmer`、`tools-programmer`、`engine-programmer`、`network-programmer`