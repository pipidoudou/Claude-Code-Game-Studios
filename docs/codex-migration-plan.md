# Codex Migration Plan

## Goal

把现有的 Douyin Virtual World 适配分支，从 “Claude Code 定制模板” 演进成 “Codex-first 的 AI 开发系统”。

## Current State

已经完成或正在形成的部分：

- 抖音虚拟世界平台约束文档
- 抖音虚拟世界角色拆分
- Lua / SDK / Unity 配置相关的专用 agent 定义
- 设计模板、配置模板、资产文档等领域资产

仍然强依赖 Claude 运行时的部分：

- `/command` 风格技能入口
- `AskUserQuestion` 交互假设
- 一些 README / quick start / hooks 文案中的 Claude Code 叙述
- 部分模型分层命名，如 Opus / Sonnet / Haiku

## Migration Principles

1. 保留领域知识，不盲目重写
2. 优先迁移用户最先接触到的入口文档
3. 把 “slash command” 改造成 “intent-driven workflow”
4. 把 “AskUserQuestion” 改造成 Codex 可执行的普通对话决策流
5. 优先沉淀系统开发能力，而不是某个单独游戏内容

## Phase Plan

### Phase 1: Entry Surface

- 更新 README、CLAUDE.md、quick-start
- 明确当前主分支和 Codex 运行方式
- 解释 `.claude/skills` 现在应如何使用

### Phase 2: Workflow Compatibility

- 盘点所有依赖 `AskUserQuestion` 的技能和 agent
- 为高频流程提供 Codex 兼容写法
- 收敛过时角色和命名

### Phase 3: System Productization

- 明确“AI 支持的抖音虚拟世界开发系统”范围
- 输出脚手架规范、目录规范、Lua 模块规范、Unity 配置规范
- 建立从设计到实现到联调的标准交付物

### Phase 4: Automation and Validation

- 调整 hooks 文案和适配逻辑
- 强化针对 Lua、文档、配置的验证规则
- 梳理哪些自动化在 Codex 中仍然值得保留

## Immediate Next Steps

- 继续清理高频文档中的 Claude 专属假设
- 明确 `douyin-vworld-architect`、`douyin-vworld-programmer`、`unity-configurer` 三个核心角色的 Codex 语境
- 选出 2 到 3 个最关键工作流，做成 Codex 友好的标准入口
