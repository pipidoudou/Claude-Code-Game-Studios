---
name: scene-config-review
description: "Review a Douyin Virtual World Unity scene configuration plan, checklist, or project setup against the official scene wiring baseline."
argument-hint: "[target doc, notes, or project path]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Bash
---

# Scene Config Review

## Purpose

这个 skill 用来审查抖音虚拟世界项目的 Unity 场景配置是否达到了“可联调”的最低标准。

它适用于三类输入：

- Unity 配置说明文档
- 人工记录的场景检查笔记
- 一个具体项目路径（检查可自动确认的文件层信号，并列出仍需人工在 Unity 中确认的项）

## Required Read Order

执行前至少按顺序读取：

1. `docs/douyin-vworld-knowledge-source-policy.md`
2. `docs/unity-configuration-standard.md`
3. `docs/unity-scene-config-checklist.md`

如需核对更具体的官方依据，再按需读取：

- `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`
- `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/12_网络对象的注册，实现一个动态创建.md`
- `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/DouyinWorldRoot组件.md`
- `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/04-Lua-Scripting_Lua脚本与API/自定义 Module Script.md`

## Review Focus

优先检查这些高风险项：

1. `DouyinWorldRoot` 是否存在且配置语义正确
2. `游戏框架.prefab` 是否已接入场景
3. `Custom Scripts Folder` 是否指向 `Assets/GamePlay`
4. `Assets/GamePlay/index.lua` 是否存在且符合入口规范
5. `NetSpawnObjects.asset` 是否存在、是否应绑定到 `DouyinWorldRoot`
6. `NetSpawn("PrefabName", ...)` 的 key 与 prefab 注册/命名是否一致
7. 网络对象 prefab 是否需要 `Douyin Object Sync`
8. 场景是否存在基础地面
9. `OnNetSpawned()` / `NetSpawn` 时序风险是否已有对应防护

## Output Rules

输出时把结果分成三层：

### 1. Blockers

先列阻断项。典型阻断项包括：

- 缺失 `DouyinWorldRoot`
- 缺失 `游戏框架.prefab`
- 缺失 `Assets/GamePlay/index.lua`
- `Custom Scripts Folder` 未指向 `Assets/GamePlay`
- 需要动态创建的网络对象没有注册入口
- 没有基础地面

### 2. Concerns

再列高风险但未必立即阻断的问题，例如：

- `NetSpawnObjects.asset` 文件存在，但文档未说明是否已绑定到场景
- prefab 名称与 `NetSpawn` key 的对应关系未明确
- 网络对象时序防护不足

### 3. Manual Checks

最后列出当前无法仅靠仓库文件确认、必须去 Unity Inspector / Hierarchy 核对的项。

## Suggested Verdicts

- `PASS`: 没有阻断项，且高风险项说明充分
- `CONCERNS`: 没有明显阻断，但仍有若干高风险配置点待确认
- `FAIL`: 存在阻断项，当前不适合继续功能联调

## Output Template

```markdown
## Scene Config Review

### Blockers
- [阻断项]

### Concerns
- [高风险但未完全阻断的问题]

### Manual Checks
- [需要在 Unity 里手工确认的项]

### Verdict
- PASS / CONCERNS / FAIL
```

## Codex Notes

- 如果输入是项目路径，不要假装已经看到了 Unity Hierarchy
- 对文件系统能确认的项，直接说明“已确认”
- 对场景内才能确认的项，明确写“需要在 Unity 中手工确认”
- 如果问题来自候选经验而非官方规则，不要写成阻断项
