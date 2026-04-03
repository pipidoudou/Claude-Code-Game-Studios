# Douyin VWorld Knowledge Source Policy

## Purpose

明确抖音虚拟世界相关知识在这个仓库中的可信度分层，避免把模型生成内容误沉淀为“硬规范”。

## Trust Levels

### L1: Official

定义：

- 抖音虚拟世界官方文档
- 本地官方文档镜像
- 官方框架/SDK 原始说明

示例来源：

- `/Users/_work/douyin-virtual-world-docs/...`

使用规则：

- 可以直接作为规范依据
- 可以进入 playbook、rules、skills、检查器

### L2: Derived From Official

定义：

- 基于官方文档提炼、整理、压缩后的仓库内文档
- 必须能明确回溯到 L1 官方来源

示例：

- `docs/douyin-vworld-codegen-playbook.md`
- `docs/unity-configuration-standard.md`
- `docs/douyin-vworld-project-scaffold-spec.md`

使用规则：

- 可以作为 AI 的主入口文档
- 进入前必须标明上游官方来源
- 若与官方文档冲突，以 L1 为准

### L3: AI-Generated Unverified

定义：

- Obsidian 中由模型生成的总结、猜测、经验笔记
- 没有找到官方依据的整理内容

使用规则：

- 只能作为线索，不可直接变成硬规则
- 不可直接写入 playbook、rules、自动检查器
- 需要先人工或官方文档验证，再提升到 L2

## Repository Rules

### What Can Become a Hard Rule

只有满足下面条件的知识，才能进入：

- `docs/douyin-vworld-codegen-playbook.md`
- `.claude/rules/*.md`
- `.claude/skills/*.md`
- `tools/*.sh` 中的自动检查逻辑

条件：

1. 能指向至少一个 L1 官方来源
2. 或者已经在仓库中以 L2 形式整理，并保留来源映射

### What Must Stay Soft

下面这些内容默认不能直接变成硬规则：

- “模型觉得应该这样”
- 仅来自 Obsidian AI 笔记的经验
- 没有出处的最佳实践
- 没有验证的时序结论

这些内容可以先进入：

- 候选笔记
- TODO 清单
- 待验证规则池

当前推荐统一放入：

- `docs/douyin-vworld-candidate-rules.md`

## Promotion Workflow

把一条知识从 Obsidian 笔记提升到仓库规范时，按这个流程：

1. 在 Obsidian 中标记它是 `unverified`
2. 先登记到 `docs/douyin-vworld-candidate-rules.md`
3. 找到对应官方来源
4. 确认表述没有超出官方原意
5. 先写入仓库内的 L2 文档
6. 如果它可程序化检查，再加入 rule 或 tool

## Review Rule

当修改下列文件时，review 必须检查来源是否足够：

- `docs/douyin-vworld-codegen-playbook.md`
- `docs/douyin-vworld-candidate-rules.md`
- `.claude/rules/lua-code.md`
- `.claude/skills/douyin-vworld-codegen/SKILL.md`
- `tools/check-douyin-vworld-project.sh`

## Default Behavior for Codex

在未确认来源时，默认行为应是：

- 说“这是候选经验，不是已确认规范”
- 不把它写成必须遵守的规则
- 优先去找官方依据
