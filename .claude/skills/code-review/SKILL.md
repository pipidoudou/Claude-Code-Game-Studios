---
name: code-review
description: "Performs an architectural and quality code review on a specified file or set of files. Checks for coding standard compliance, architectural pattern adherence, SOLID principles, testability, and performance concerns."
argument-hint: "[path-to-file-or-directory]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Bash
---

When this skill is invoked:

1. **Read the target file(s)** in full.

2. **Read the CLAUDE.md** for project coding standards.

3. **If the target is under `Assets/GamePlay/**/*.lua`**, read:
   - `docs/douyin-vworld-p0-rule-pack.md`
   - `docs/douyin-vworld-role-rule-packs.md`
   - `docs/douyin-vworld-codegen-playbook.md`
   - `.claude/rules/lua-code.md`
   - If the review is for a concrete feature, also read the relevant feature contract
   Then prioritize Douyin Virtual World specific risks over generic architecture advice.

4. **Identify the system category** (engine, gameplay, AI, networking, UI, tools)
   and apply category-specific standards.

5. **Evaluate against coding standards**:
   - [ ] Public methods and classes have doc comments
   - [ ] Cyclomatic complexity under 10 per method
   - [ ] No method exceeds 40 lines (excluding data declarations)
   - [ ] Dependencies are injected (no static singletons for game state)
   - [ ] Configuration values loaded from data files
   - [ ] Systems expose interfaces (not concrete class dependencies)

6. **Check architectural compliance**:
   - [ ] Correct dependency direction (engine <- gameplay, not reverse)
   - [ ] No circular dependencies between modules
   - [ ] Proper layer separation (UI does not own game state)
   - [ ] Events/signals used for cross-system communication
   - [ ] Consistent with established patterns in the codebase

7. **Check SOLID compliance**:
   - [ ] Single Responsibility: Each class has one reason to change
   - [ ] Open/Closed: Extendable without modification
   - [ ] Liskov Substitution: Subtypes substitutable for base types
   - [ ] Interface Segregation: No fat interfaces
   - [ ] Dependency Inversion: Depends on abstractions, not concretions

8. **Check for common game development issues**:
   - [ ] Frame-rate independence (delta time usage)
   - [ ] No allocations in hot paths (update loops)
   - [ ] Proper null/empty state handling
   - [ ] Thread safety where required
   - [ ] Resource cleanup (no leaks)

9. **For Douyin Virtual World Lua files, always explicitly check**:
   - [ ] `Start()` instead of `Awake/__init` for event binding
   - [ ] `OnDestroy()` listener cleanup
   - [ ] `EvtMsgSystem` callback signature uses `function(eventName, data)` or `function(eventName, ...)`
   - [ ] `EvtMsgSystem:Off(...)` includes explicit `eventName + listener`
   - [ ] `Register` lifecycle functions are global
   - [ ] `Register` defines `Update()` calling `OnUpdate()`
   - [ ] `index.lua` does not require Register scripts
   - [ ] `CustomScriptsPath` / loader assumptions are not inferred only from screenshots or symptom
   - [ ] `BaseSystem` / `BaseModelData` are loaded and inherited correctly
   - [ ] `GetSys()` / `GetMol()` null checks exist
   - [ ] `GetSys/GetMol nil` is classified as framework/loader/init issue before business logic
   - [ ] Player / Actor dependent logic does not assume `Start()` means local actor is ready
   - [ ] View listener registration guards against invalid runtime instances where needed
   - [ ] `@varSync` / ownership / `OnNetSpawned` usage is safe

10. **Output the review** in this format:

```
## Code Review: [File/System Name]

### Standards Compliance: [X/6 passing]
[List failures with line references]

### Architecture: [CLEAN / MINOR ISSUES / VIOLATIONS FOUND]
[List specific architectural concerns]

### SOLID: [COMPLIANT / ISSUES FOUND]
[List specific violations]

### Game-Specific Concerns
[List game development specific issues]

### Positive Observations
[What is done well -- always include this section]

### Required Changes
[Must-fix items before approval]

### Suggestions
[Nice-to-have improvements]

### Verdict: [APPROVED / APPROVED WITH SUGGESTIONS / CHANGES REQUIRED]
```

For Douyin Virtual World reviews, include `violated_rules` when the issue maps cleanly to:

- `DVR-RULE-ENTRY-*`
- `DVR-RULE-LOADER-*`
- `DVR-RULE-IOC-*`
- `DVR-RULE-LIFECYCLE-*`
- `DVR-RULE-EVENT-*`
- `DVR-RULE-RUNTIME-*`
