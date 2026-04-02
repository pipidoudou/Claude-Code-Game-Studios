# Tools

## check-douyin-vworld-project.sh

检查一个目录是否符合抖音虚拟世界项目的基础脚手架规范。

### Usage

```bash
bash ./tools/check-douyin-vworld-project.sh
bash ./tools/check-douyin-vworld-project.sh /path/to/project
bash ./tools/check-douyin-vworld-project.sh --mode system
bash ./tools/check-douyin-vworld-project.sh --mode project /path/to/project
```

### What It Checks

- `CLAUDE.md` 和 `.claude/settings.json`
- Unity 关键目录是否存在
- `Assets/GamePlay/index.lua` 是否在固定位置
- SDK 和官方框架目录是否存在
- 是否检测到自定义游戏模块及其子目录
- 平台参考文档和基础设计文档
- 生产管理目录
- Lua 文件是否已经落地
- 轻量检查 `OnNetSpawned()` 中是否直接使用高风险网络 API 且缺少 `DouyinNetService.isNetworkSettled` / `OnNetworkSettled` 保护
- 当检测到真实框架资源已导入时，检查 `游戏框架.prefab` 与 `NetSpawnObjects.asset` 是否存在于官方约定路径
- 交互类 `View.lua` 是否保留最小调试日志，至少覆盖 `Awake/Start`、触发入口、状态快照、系统调用结果
- 在 system 模式下，检查 `douyin-vworld-codegen-playbook.md` 是否定义 generation-time hard constraints 和角色 checklist
- 在 system 模式下，检查 `elemental-tycoon` contract 是否显式声明 interactive prefab shell
- 在 system 模式下，检查 Unity 结构调试是否通过 `runtime-artifact-convention` 和 `unity-debug-versioning-protocol` 要求 `snapshots/` 与单变量实验

### Modes

- `auto`: 自动识别是“系统仓库”还是“具体项目”
- `system`: 检查当前目录是否具备 Codex 抖音虚拟世界开发系统所需资产
- `project`: 检查当前目录是否符合抖音虚拟世界项目脚手架规范

### Exit Codes

- `0`: 没有阻断性问题
- `1`: 存在阻断性缺失
- `2`: 传入路径无效

### Notes

- 这是项目结构检查器，不负责校验 Lua 代码内容是否符合所有平台规范
- 当前 Lua 内容检查仍是启发式的，优先拦截高风险时序误用、缺失的最小调试日志和明显缺失的前置约束，不等同于完整语义分析
- 后续可以继续扩展为更完整的健康检查器和 CI 校验脚本
- 若调试器里出现 `GetSys` / `GetMol` 为 `nil`，先参考 [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md) 排查框架初始化链

## generate-douyin-lua-module.sh

生成抖音虚拟世界项目的 Lua 模块骨架，默认输出 `System / SystemRegister / Model / View` 四类文件。

### Usage

```bash
bash ./tools/generate-douyin-lua-module.sh --system PlayerBase
bash ./tools/generate-douyin-lua-module.sh --system PlayerBase --game MyWorld --target /path/to/project
```

### Output

- `Assets/GamePlay/<GameName>/Systems/<SystemName>System.lua`
- `Assets/GamePlay/<GameName>/Systems/<SystemName>SystemRegister.lua`
- `Assets/GamePlay/<GameName>/Model/<SystemName>Model.lua`
- `Assets/GamePlay/<GameName>/Views/<SystemName>View.lua`

### Notes

- 默认不会覆盖已存在文件
- 会自动补齐 `Systems / Model / Views / Config / Prefabs / Materials / Effects` 目录
- 适合作为新系统的最小骨架生成器

## generate-douyin-vworld-project.sh

生成一个最小可用的抖音虚拟世界项目脚手架。

### Usage

```bash
bash ./tools/generate-douyin-vworld-project.sh --target /path/to/project
bash ./tools/generate-douyin-vworld-project.sh --target /path/to/project --game BrawlArena --system Lobby
```

### Output

- 关键目录结构
- `CLAUDE.md`
- `.claude/settings.json`
- `ProjectSettings/ProjectVersion.txt`
- `docs/douyin-vworld-reference/*`
- `design/gdd/game-concept.md`
- `Assets/GamePlay/index.lua`
- 可选初始 Lua 模块

### Notes

- 不会往 SDK 和官方框架目录写入伪造文件
- 生成后仍需要手动放入真实 SDK 和官方框架
- 适合作为新项目初始化器

## orchestrate-feature-round.sh

根据当前 feature round 的运行工件，计算当前阶段、gate 结果和下一跳动作。

### Usage

```bash
bash ./tools/orchestrate-feature-round.sh elemental-tycoon round-06
bash ./tools/orchestrate-feature-round.sh elemental-tycoon round-06 --write
```

### What It Does

- 检查 task pack / validation report / artifact chain 对齐情况
- 推断当前 round 的 phase
- 输出下一步应派发给哪个角色
- 若 task pack 顶层提供 `unity_project_path`，额外运行 `check-douyin-vworld-project.sh --mode project`
- 在 `--write` 模式下，把 gate 结果写回 `status.json` 和 `run-log.md`

### Notes

- `unity_project_path` 是推荐的 top-level task pack 字段
- 当 `project_rule_gate` 为 `failed` 时，当前 round 应视为 blocked，而不是继续派发
