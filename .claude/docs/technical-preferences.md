# Technical Preferences

<!-- Project-specific standards and conventions for Douyin Virtual World development. -->
<!-- All agents reference this file for project-specific standards and conventions. -->

## Platform & Language

- **Platform**: Douyin Virtual World (抖音虚拟世界)
- **Language**: Lua 5.3
- **Editor**: Unity 2021.3.14f1
- **SDK**: DouyinVCreateSDK
- **Framework**: DouyinGameplayLuaFramework

## Naming Conventions

### Lua Files
- **Classes**: PascalCase (e.g., `PlayerManager.lua`, `CoinSystem.lua`)
- **Variables**: camelCase (e.g., `local playerCount`, `local coinBalance`)
- **Functions**: camelCase (e.g., `function self:getPlayerCount()`)
- **Constants**: SCREAMING_SNAKE_CASE (e.g., `MAX_PLAYERS`, `DEFAULT_SPEED`)
- **Private methods**: _camelCase (e.g., `function self:_internalMethod()`)

### Unity Assets
- **Prefabs**: PascalCase (e.g., `PlayerPrefab.prefab`)
- **Scenes**: PascalCase (e.g., `MainMenu.unity`)
- **Materials**: PascalCase (e.g., `GroundMaterial.mat`)

## Performance Budgets

- **Target Framerate**: 30-60 FPS (mobile)
- **Network Objects**: Minimize synchronized objects
- **Memory**: Mobile-optimized
- **Package Size**: Keep minimal

## Project Structure

```
Assets/GamePlay/
├── index.lua                         # Entry point (required)
├── DouyinGameplayLuaFramework/       # Official framework (do not modify)
└── YourGame/                         # Custom game modules
    ├── Views/                        # View layer scripts
    ├── Systems/                      # System layer scripts
    ├── Model/                        # Data models
    └── Prefabs/                      # Prefabs
```

## Testing

- **Framework**: Manual testing in Douyin Virtual World client
- **Required Tests**: Gameplay logic, network sync, UI interactions
- **Debug Tools**: Use SDK-provided debugging tools

## Forbidden Patterns

- **Never** modify `DouyinGameplayLuaFramework/` code
- **Never** use C# for game logic
- **Never** use `actor.isLocal` for ownership check (use `self:HasOwnership()`)
- **Never** listen to events in `Awake` (use `Start`)
- **Never** put `index.lua` in subdirectory (must be in `Assets/GamePlay/`)

## Allowed Libraries / Addons

- DouyinVCreateSDK (official)
- DouyinGameplayLuaFramework (official)
- Custom modules in `Assets/GamePlay/YourGame/`

## Architecture Decisions Log

<!-- Quick reference linking to full ADRs in docs/architecture/ -->
- [No ADRs yet — use /architecture-decision to create one]

## Key References

- Global Skill: `~/.claude/skills/douyin-vworld-dev/SKILL.md`
- Platform Constraints: `docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md`