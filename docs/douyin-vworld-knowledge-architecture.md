# Douyin VWorld Knowledge Architecture

## Purpose

这份文档定义当前仓库里抖音虚拟世界规范的推荐组织方式。

目标不是继续累加零散规则，而是把规范收成一套更容易被 Agent 执行、被 checker 消费、被 orchestrator 派发的分层结构。

## Problem Statement

如果继续把所有经验都直接堆进统一手册，会出现几个问题：

- 规则越来越多，Agent 每次都要读很多内容
- 平台硬规范和 feature 样例经验混在一起
- 文档越来越厚，但高频错误仍可能重复出现
- Agent 容易选择性忽略规则，或者只记住最后新增的几条

因此当前仓库的知识体系应切成 4 层。

## Four-Layer Structure

### Layer 1: P0 Blocker Rule Pack

这是所有角色都必须优先经过的最小门禁。

特点：

- 数量少
- 只放最常导致直接崩溃或方向性误修的规则
- 默认先拦住入口、Loader、IOC、生命周期、事件系统、网络时序这些高风险点

推荐入口：

- [docs/douyin-vworld-p0-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-p0-rule-pack.md)

### Layer 2: Role-Based Rule Packs

不同角色不应每次读取同一整套规范，而应按职责加载最小规则切片。

例如：

- `lua-programmer`
- `unity-configurer`
- `review-checker`
- `architect / orchestrator`
- `ui-art`

推荐入口：

- [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)

### Layer 3: Feature-Local Contracts

像金币收集这样的玩法样例，其“对象名、UI 颜色、收集半径、Billboard 高度”这类规则，不应继续污染平台总手册。

它们应主要留在 feature 契约中，例如：

- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- [docs/archive/baselines/test-codex-01-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/archive/baselines/test-codex-01-lua-unity-contract.md)

原则：

- 平台稳定规则放全局
- feature 实现细节放局部契约

### Layer 4: Checker-Consumable Rule Catalog

文档不是最终执行面。

要真正降低 Agent 违规概率，需要把高价值规则编号化，交给：

- `review-checker`
- `validation-report`
- `reconciliation`
- `checker / gate`

统一编号入口：

- [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)

## Recommended Read Path

### For All Agent Work

1. 先读 `P0 Blocker Rule Pack`
2. 再读本角色对应的 `Role Rule Pack`
3. 如涉及具体玩法，再读对应 `Feature Contract`
4. 做 review / validation 时，用 `Rule Catalog` 输出 `violated_rules`

### For New Candidate Knowledge

发现新坑时，不要直接塞进全局规则。

顺序应是：

1. 先登记到 [docs/douyin-vworld-candidate-rules.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-candidate-rules.md)
2. 找官方依据
3. 写入相关 L2 文档
4. 只有适合复用时，再升级进：
   - `P0 Rule Pack`
   - `Role Rule Pack`
   - `Rule Catalog`

## Adoption Policy

### What Belongs In P0

只有满足下面条件，才进入 P0：

- 高频
- 一旦错了会直接阻断运行
- 适用于多个 feature
- 适合在生成前或 review 时提前拦住

### What Belongs In Role Packs

只要某条规则主要由单一角色负责，就优先放角色包。

例如：

- `CustomScriptsPath` 回读更偏 `unity-configurer`
- `EvtMsgSystem` listener 签名更偏 `lua-programmer`
- `root_cause` 分层更偏 `review-checker`

### What Belongs In Feature Contracts

下列内容默认放 feature-local：

- 对象名
- prefab 命名
- UI 样式
- 样例半径 / 高度 / 文案
- 特定玩法触发顺序

### What Belongs In Rule Catalog

适合被 checker 或 report 直接引用的规则，应进入目录并获得 `rule_id`。

## Success Criteria

如果这套结构有效，应该看到：

1. Agent 不需要每次读取所有规范
2. 高频错误先被 P0 和 checker 拦住
3. 样例经验不会继续淹没全局 playbook
4. `review-checker` 和 `orchestrator` 能直接引用 `rule_id`

## Relationship To Other Docs

- 统一规则手册见 [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
- P0 规则包见 [docs/douyin-vworld-p0-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-p0-rule-pack.md)
- 角色规则包见 [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)
- 候选经验池见 [docs/douyin-vworld-candidate-rules.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-candidate-rules.md)
- 可枚举规则目录见 [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-01` | `初始化抖音虚拟世界知识分层架构，明确 P0 / Role Packs / Feature Contracts / Rule Catalog 四层结构` | `Codex` |
