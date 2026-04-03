# Directory Structure

```text
/
├── CLAUDE.md                           # Repository guidance for AI-assisted development
├── .claude/                            # Roles, workflow specs, hooks, rules, docs, templates
├── Assets/
│   ├── DouyinVCreateSDK/               # 平台 SDK（只读）
│   ├── GamePlay/
│   │   ├── index.lua                   # Lua 入口（固定位置）
│   │   ├── DouyinGameplayLuaFramework/ # 官方框架（只读）
│   │   └── <GameName>/                 # 项目自定义逻辑
│   │       ├── Systems/                # 系统层
│   │       ├── Model/                  # 数据层
│   │       ├── Views/                  # 视图层
│   │       ├── Config/                 # 配置层
│   │       └── Prefabs/                # 预制体和对象脚本
├── ProjectSettings/                    # Unity 编辑器配置
├── design/
│   ├── gdd/                            # 系统设计文档
│   ├── art/                            # 美术规格
│   └── audio/                          # 音频规格
├── docs/
│   ├── douyin-vworld-reference/        # 平台约束和版本说明
│   ├── codex-workflow-entrypoints.md   # Codex 自然语言工作流入口
│   └── codex-migration-plan.md         # Codex 迁移计划
├── tools/                              # 脚手架、检查器、流水线工具
├── tests/                              # 测试与联调资产
└── production/
    ├── session-state/                  # 会话状态
    ├── session-logs/                   # 会话日志
    ├── tasks/                          # 任务拆解
    └── sprints/                        # 冲刺计划
```

## Notes

- 这是抖音虚拟世界项目结构，不再以通用 `src/` 目录为主
- `Assets/GamePlay/index.lua`、`Assets/DouyinVCreateSDK/`、`Assets/GamePlay/DouyinGameplayLuaFramework/` 是关键约定路径
- 系统仓库本身应同时沉淀文档模板、Lua 模板、Unity 配置规范和验证规则
