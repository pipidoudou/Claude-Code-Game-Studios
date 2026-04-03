---
name: douyin-vworld-codegen
description: "Generate or review Douyin Virtual World Lua code using the unified official-doc playbook first, then the specific source docs only where needed."
argument-hint: "[task or target path]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, TodoWrite
---

# Douyin VWorld Codegen

## Purpose

这个 skill 解决一个核心问题：
官方文档很多、很散，但代码生成时真正需要的是一个稳定的、优先级明确的知识入口。

因此本 skill 的默认流程是：

1. 先读统一手册
2. 再按代码类型补读必要文档
3. 最后生成或审查代码

## Required Read Order

在任何代码生成或代码 review 前，按以下顺序读：

1. `docs/douyin-vworld-knowledge-source-policy.md`
2. `docs/douyin-vworld-p0-rule-pack.md`
3. `docs/douyin-vworld-role-rule-packs.md`
4. `docs/douyin-vworld-codegen-playbook.md`
5. `.claude/rules/lua-code.md`
6. 如果任务涉及具体类型或具体玩法，再补读：
   - Register / System / Model / View：`.claude/docs/templates/lua-module-template.md`
   - 项目结构：`docs/douyin-vworld-project-scaffold-spec.md`
   - Unity 配置：`docs/unity-configuration-standard.md`
   - 具体玩法：对应 feature contract
   - 复杂网络时序：`/Users/_work/vault/douyin-vworld/规范/时序依赖与解决方案.md`

## Generation Protocol

### For New Code

先明确代码类型：

- `index.lua`
- `System`
- `SystemRegister`
- `Model`
- `View`
- `DouyinScript` 网络对象

然后在生成前，逐项确认本手册中的 P0 项。

不要把 feature 局部经验直接当成平台通用规则。

### For Existing Code Review

优先检查：

1. 生命周期函数是否定义正确
2. `index.lua` 是否错误加载 Register
3. `Register` 是否包含 `Update()`
4. `EvtMsgSystem` 是否通过 IOC 获取
5. `GetSys()` / `GetMol()` 是否判空
6. 同步变量是否符合 `@varSync + HasOwnership + OnNetSpawned`

## Output Style

当生成代码时：

- 先说明将生成哪几类文件
- 简要说明关键风险点
- 再写代码

当做 review 时：

- 优先列阻断项
- 每条问题尽量对应到 playbook 中的某一条规则
- 明确指出属于哪一类：生命周期 / 注册 / IOC / 网络同步 / 时序 / 结构

## Codex Notes

- 不要试图一次性吞掉所有官方文档
- 优先使用 `P0 -> role pack -> playbook -> feature contract` 这条分层入口
- 只有在任务明显涉及特定 API 或复杂时序时，才补读原始文档
- 如果遇到手册未覆盖的新坑，先判断它是：
  - 平台高频阻断规则
  - 角色专属规则
  - 还是 feature 局部经验
- 如果一条知识没有官方依据，只能当作候选经验，不能直接写成硬规则
