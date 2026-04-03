# Available Skills (Workflow Specs)

这些文件最初是为 Claude 风格的 `/命令` 工作流编写的。
在当前 Codex 分支中，应把它们视为“工作流说明”和“提示词模板”，而不是运行时保证存在的 slash command。

与抖音虚拟世界相关的技能，在生成或审查硬规则前应先遵守：

- `docs/douyin-vworld-knowledge-source-policy.md`
- `docs/douyin-vworld-codegen-playbook.md`
- `docs/douyin-vworld-candidate-rules.md`

## Douyin Virtual World 开发

| Command | Purpose |
|---------|---------|
| `/douyin-vworld-dev` | 抖音虚拟世界开发（全局技能）— Lua 脚本、Unity 配置、SDK/API |
| `/douyin-vworld-codegen` | 基于统一官方文档手册生成或审查抖音虚拟世界 Lua 代码 |

## 设计与规划

| Command | Purpose |
|---------|---------|
| `/start` | 首次上手 — 询问你的状态，引导到正确的工作流 |
| `/brainstorm` | 游戏创意头脑风暴（使用 MDA、SDT、Bartle 等专业方法）|
| `/map-systems` | 将游戏概念分解为系统，映射依赖关系，优先设计顺序 |
| `/design-system` | 逐章节 GDD 编写，支持交叉引用和增量写作 |
| `/design-review` | 审查游戏设计文档的完整性和一致性 |
| `/code-review` | 文件或变更集的架构代码审查 |
| `/architecture-decision` | 创建架构决策记录 (ADR) |

## 制作管理

| Command | Purpose |
|---------|---------|
| `/sprint-plan` | 生成或更新冲刺计划 |
| `/milestone-review` | 审查里程碑进度并生成状态报告 |
| `/estimate` | 生成结构化工作量估算，包含复杂度和风险分析 |
| `/retrospective` | 运行结构化冲刺或里程碑回顾 |
| `/scope-check` | 分析功能或冲刺范围与原计划的差异，标记范围蔓延 |
| `/gate-check` | 验证开发阶段之间的推进就绪状态 (PASS/CONCERNS/FAIL) |
| `/project-stage-detect` | 自动分析项目状态，检测阶段，识别差距，推荐下一步 |

## 质量保证

| Command | Purpose |
|---------|---------|
| `/bug-report` | 创建结构化缺陷报告 |
| `/scene-config-review` | 按抖音虚拟世界官方场景接线基线审查 Unity 配置方案、检查记录或项目准备度 |
| `/playtest-report` | 生成结构化试玩报告模板 |
| `/balance-check` | 分析游戏平衡数据并标记异常值 |
| `/tech-debt` | 扫描、跟踪、优先级排序和报告技术债务 |
| `/perf-profile` | 结构化性能分析，识别瓶颈并提供优化建议 |
| `/localize` | 本地化工作流：扫描硬编码字符串、提取、验证翻译 |

## 发布管理

| Command | Purpose |
|---------|---------|
| `/release-checklist` | 生成并验证当前构建的发布前检查清单 |
| `/launch-checklist` | 跨部门完整发布就绪验证 |
| `/changelog` | 从 git 提交和冲刺数据自动生成更新日志 |
| `/patch-notes` | 从 git 历史和内部数据生成面向玩家的更新说明 |
| `/hotfix` | 紧急修复工作流，带审计跟踪，绕过正常冲刺流程 |

## 团队协调

| Command | Purpose |
|---------|---------|
| `/team-combat` | 协调战斗团队：game-designer + gameplay-programmer + ai-programmer + sound-designer + qa-tester |
| `/team-narrative` | 协调叙事团队：narrative-director + writer + world-builder + level-designer |
| `/team-ui` | 协调 UI 团队：ux-designer + ui-programmer + art-director |
| `/team-release` | 协调发布团队：release-manager + qa-lead + devops-engineer + producer |
| `/team-polish` | 协调打磨团队：performance-analyst + sound-designer + qa-tester |
| `/team-audio` | 协调音频团队：audio-director + sound-designer + gameplay-programmer |
| `/team-level` | 协调关卡团队：level-designer + narrative-director + world-builder + art-director + systems-designer + qa-tester |

## 其他

| Command | Purpose |
|---------|---------|
| `/onboard` | 为新贡献者或 agent 生成上下文引导 |
| `/prototype` | 搭建一次性原型以测试机制或技术方案 |
| `/asset-audit` | 审计资产命名、大小和流水线合规性 |
| `/reverse-document` | 从现有实现生成设计或架构文档（从代码逆向）|
