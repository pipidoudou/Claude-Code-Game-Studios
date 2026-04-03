# AI Game Developer MCP Tool 使用备忘

## Purpose

记录当前项目里已经验证过的 `ai-game-developer` MCP tool 正确用法，避免后续重复踩参数格式和调用顺序的问题。

这份文档只记录已经在当前会话中验证过的模式，不写未经验证的猜测。

## 已验证可用的调用顺序

推荐按这个顺序使用：

1. `scene-list-opened`
   - 确认当前实际打开的是哪个场景
2. `scene-get-data`
   - 读取根对象和场景基本状态
3. `assets-find`
   - 查 prefab、asset、scene 是否存在
4. `assets-prefab-instantiate`
   - 把 prefab 放入当前场景
5. `gameobject-find`
   - 重新定位刚放入场景的对象
6. `gameobject-component-get`
   - 读取组件字段，确认具体字段名和类型
7. `gameobject-component-modify`
   - 按真实字段名和真实类型写回
8. `scene-save`
   - 保存场景
9. `gameobject-component-get`
   - 回读验证写入结果

不要跳过第 6 步直接写。

如果是“先定位场景对象，再连续读组件/改组件”的场景，建议加一层：

1. `scene-get-data`
2. 从返回结果里拿 `Reference`
3. 把 `Reference` 原样作为 `gameObjectRef` 继续传给 `gameobject-find` / `gameobject-component-get` / `gameobject-component-modify`

不要把对象名直接塞给 `gameobject-find`。

## 已验证可用的工具

这次会话里确认可正常工作的工具：

- `scene-list-opened`
- `scene-get-data`
- `assets-find`
- `assets-prefab-instantiate`
- `gameobject-create`
- `gameobject-find`
- `gameobject-component-get`
- `gameobject-component-modify`
- `scene-save`
- `assets-refresh`
- `object-get-data`
- `object-modify`

## 关键参数格式

### 1. 当前 Codex Unity MCP 包装层优先传“原生结构化对象”，不要再传 JSON 字符串

当前这套 developer tool wrapper 下，下面这些参数应优先传原生 JSON 对象 / 数组：

- `gameObjectRef`
- `componentRef`
- `objectRef`
- `assetRef`
- `searchInFolders`

可用示例：

```json
{
  "gameObjectRef": {
    "instanceID": -99196
  }
}
```

```json
{
  "searchInFolders": [
    "Assets/GamePlay/Prefabs/ElementalTycoon"
  ]
}
```

说明：

- 优先直接复用 MCP 返回里的 `Reference`
- `gameObjectRef` / `componentRef` / `objectRef` / `assetRef` 都不要只传裸数字
- `searchInFolders` 在当前 wrapper 下是 `System.String[]`，必须传原生数组

错误示例 1：

```json
{
  "gameObjectRef": -99196
}
```

这会报：

- `Expected start of object token`

错误示例 2：

```json
{
  "searchInFolders": "Assets/GamePlay/Prefabs/ElementalTycoon"
}
```

这会报：

- `The JSON value could not be converted to System.String[]`

### 2. `assets-prefab-instantiate` 的向量参数要按工具当前接受的真实类型传值

如果当前工具声明接受结构化向量，就直接传原生对象：

```json
{
  "position": {
    "x": 0,
    "y": 0,
    "z": 0
  }
}
```

如果某个调用通道明确要求字符串化 JSON，再按该通道要求传，不要把旧 bridge 写法默认套到当前 wrapper。

### 3. `gameobject-component-modify.componentDiff` 不是普通对象字典

这是这次最容易报错的地方。

错误写法：

```json
{
  "fields": {
    "CustomScriptsPath": "Assets/GamePlay"
  }
}
```

这个会报：

- `Expected start of array, but got StartObject`

正确写法是 `fields` 传数组，每个字段显式写 `name`、`typeName`、`value`：

```json
{
  "fields": [
    {
      "name": "CustomScriptsPath",
      "typeName": "System.String",
      "value": "Assets/GamePlay"
    }
  ]
}
```

对象引用字段也一样，必须带真实类型名：

```json
{
  "fields": [
    {
      "name": "NetSpawnObjectAsset",
      "typeName": "DouyinNetSpawnObjectAsset",
      "value": {
        "instanceID": 29814,
        "assetPath": "Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset",
        "assetGuid": "9084e374727e32448b8c6408ba3569f0"
      }
    }
  ]
}
```

### 4. 先看工具签名，再决定是传单字符串还是数组

不要把历史 bridge 经验直接复用到当前 tool wrapper。

例如当前这套工具签名里：

- `gameobject-component-add.componentNames` 是单个 `string`
- `assets-find.searchInFolders` 是 `string[]`

结论：

- 组件类型名不要想当然包一层 JSON 数组字符串
- 文件夹列表不要想当然传单个字符串
- 先看当前 tool schema，再决定参数形态

### 5. `assets-find.searchInFolders` 要传原生数组

错误写法：

```json
"Assets/GamePlay/TestCodex01"
```

正确写法：

```json
["Assets/GamePlay/TestCodex01"]
```

这轮已验证：

- 在当前 Codex + Unity MCP 直连调用里，`searchInFolders` 目标类型是 `System.String[]`
- 直接传原生数组可通过
- 传单个字符串会报类型转换错误

### 5.1 `assets-get-data.assetRef` 不能传裸 `instanceID`

错误写法：

```json
29746
```

这会报：

- `Expected start of object token`

正确思路：

- 先用 `assets-find` 拿到完整资产引用对象
- 再把该结构化引用原样传给 `assets-get-data`

不要把 `instanceID` 当成完整 `assetRef`。

### 6. Lua 文件在 Unity 里会被识别成 `DouyinScriptAsset`

这次对 `CoinCollectionSystemRegister.lua`、`CoinTriggerView.lua`、`CoinBillboardView.lua` 的验证结果是：

- 不能按 `t:Script` 去搜
- 应直接按名字搜索
- 返回的 `assetType` 是 `DouyinScriptAsset`

可用示例：

```text
filter: "CoinBillboardView"
```

返回示例：

- `assetType = DouyinScriptAsset`
- `assetPath = Assets/GamePlay/TestCodex01/Views/CoinBillboardView.lua`

### 7. 新写入 Unity 项目外部文件后，先 `assets-refresh`

如果先在仓库外的 Unity 项目目录里生成了新 Lua 文件，Unity 不一定立刻索引到它们。

这次的正确顺序是：

1. 往 `TEST-Codex-01/Assets/GamePlay/...` 写文件
2. 调 `assets-refresh`
3. 再用 `assets-find` 查新脚本资源

### 8. 普通 Unity 组件优先用 `object-modify`

像下面这些普通 Unity 组件属性，这次验证用 `object-modify` 更顺：

- `SphereCollider.isTrigger`
- `TextMesh.text`
- `TextMesh.characterSize`
- `TextMesh.anchor`
- `TextMesh.alignment`

示例：

```json
{
  "props": [
    {
      "name": "isTrigger",
      "value": true
    }
  ]
}
```

### 8.1 某些复杂组件修改，优先改用 `script_execute`

这次已验证一个重要经验：

- `gameobject-component-modify` / `object-modify` 虽然理论上可写普通组件
- 但一旦遇到参数结构不清晰、枚举值格式不明确、或工具序列化持续报错
- 不要反复盲试 `componentDiff`

比如这次给 `Rigidbody` 同时写：

- `useGravity = false`
- `isKinematic = true`
- `constraints = FreezeAll`

用 `gameobject-component-modify` 连续报错：

- `Expected start of array, but got StartObject`

最后稳定做法是：

1. 先用 `gameobject-component-add` 补组件
2. 再用 `script_execute` 直接调用 Unity C# API 完成复杂属性写入
3. 最后 `scene-save` 或 `EditorSceneManager.SaveOpenScenes()` 持久化

适合优先切 `script_execute` 的场景：

- prefab 壳结构要和已知可工作对象做 A/B 收敛
- 需要精确复制 `Collider / Rigidbody / Transform` 组合
- 需要同时改 prefab 本体和场景实例

### 8.2 交互 prefab 的排查要同时看 prefab 本体和 scene 实例

这轮已验证一个高频坑：

- prefab 本体已经改对
- scene instance 仍可能带旧 override 或旧结构

所以对交互类对象至少要做两次回读：

1. prefab 资产本体
2. scene 里的 connected 实例

不要只验证其中一层。

### 8.3 当某个交互对象不触发时，优先做“同壳 A/B”

如果：

- `Awake` 正常
- `OnSetRunContext` 正常
- 状态变更事件也正常
- 但始终没有 `OnPlayerTriggerEnter / OnActorTriggerEnter`

优先判定为 prefab 交互壳问题，而不是业务系统问题。

这轮对 `ET_RefineryPad_A` 的稳定修复方式是：

1. 以已跑通的 `ET_PrimaryExtractorPad` 为壳模板
2. 对齐 root 组件顺序
3. 对齐 `DouyinNetworkGuid / DouyinScript / Rigidbody / 根 Collider / 子 SolidCollider`
4. 仅保留脚本和材质差异

这比继续猜 Lua 逻辑更有效。

- `Rigidbody`
- 复杂 `Collider`
- 需要枚举值的属性
- 需要一次性改多个关联对象

### 9. `DouyinScript.ScriptAsset` 绑定可直接用 `instanceID`

这次给 `CoinCollectionManagers` 和 `CoinBillboard` 绑定脚本时，已验证下面这种写法可用：

```json
{
  "fields": [
    {
      "name": "ScriptAsset",
      "value": {
        "instanceID": 30028
      }
    }
  ]
}
```

也就是说，给 `DouyinScript` 绑 Lua 脚本时，不一定要补全 `assetPath` 和 `assetGuid`，最小可用值是 `instanceID`。

### 10. `gameobject-set-parent` 的参数形态也要以当前 wrapper 为准

旧桥接写法里可能会把对象引用序列化成 JSON 字符串。

当前 wrapper 下，应优先尝试原生结构化引用：

```json
{
  "gameObjectRefs": [
    {
      "path": "CoinBillboard"
    }
  ],
  "parentGameObjectRef": {
    "path": "SamplePlayer"
  },
  "worldPositionStays": false
}
```

如果工具签名或返回错误明确要求别的形态，再按该通道修正，不要混用历史样例。

### 11. `DouyinScriptLoader.CustomScriptsPath` 不能只靠 Inspector 肉眼判断

这次联调里实际出现过：

- Inspector 看起来像是 `Custom Scripts Folder = None`
- 但 MCP 回读组件字段与场景文件 override 已经有：
  - `CustomScripts = Assets/GamePlay`
  - `CustomScriptsPath = Assets/GamePlay`

结论：

- Agent 不要只凭截图判断 `CustomScriptsPath` 没配好
- 应优先：
  1. `gameobject-component-get` 回读 `DouyinScriptLoader`
  2. 必要时再检查场景保存后的 override

### 12. 运行时脚本实例数不一定等于场景绑定数

这次 `CoinBillboardView.lua` 的场景绑定经 MCP 回读确认只有一份，但运行时日志仍出现了多个 `Awake/Start` 痕迹。

因此：

- 如果日志显示同一个脚本有多个实例在执行，不要先怀疑场景一定绑重了
- 先用 MCP 回读场景里的 `DouyinScript.ScriptAsset`
- 再结合运行时日志判断是否需要在项目 View 中做“有效实例才允许注册监听”的保护

### 13. 先确认“工具问题”还是“运行时问题”

这次 `elemental-tycoon` 的一个误区是：

- 场景对象、脚本绑定、HUD 文本节点都已经通过 MCP 回读存在
- 但运行时依然表现为“触碰无反应、HUD 不刷新”

最后确认并不是 Unity MCP 接线继续失败，而是运行时链路有两类问题：

1. 事件系统实例漂移
   - 自定义系统先拿到了一个 `EvtMsgSystem`
   - 框架随后又通过 `EvtMsgSystemRegister` 覆盖了 IOC 中的 `EvtMsgSystem`
   - 结果早先注册的监听挂在旧实例上
2. 玩法物体缺少触发所需的基础物理组件
   - `Coin_001` 有 `Rigidbody`
   - `ET_PrimaryExtractorPad` / `ET_BattleGate_Alpha` 初始没有

因此后续 Agent 的排查顺序应固定为：

1. 用 MCP 确认对象存在、脚本已绑、组件在场
2. 对比同项目里已经跑通的样例对象组件差异
3. 再看运行时日志是否出现“框架后置注册覆盖自定义系统依赖”的迹象
4. 最后才决定是继续改场景，还是回到 Lua 运行时自恢复

### 14. `script_execute` 适合做“Unity 事实校正”

这次已验证 `script_execute` 适合作为 Unity MCP 的补充，而不是绕过规范：

- 作用：
  - 用 Unity 官方 API 精确设置组件状态
  - 用于工具参数格式不稳定时的校正
  - 用于一次性保存场景
- 不适合：
  - 绕过 contract 随意造对象
  - 跳过回读验证

推荐模式：

1. 先用 `scene-get-data` / `gameobject-find` 拿事实
2. 用 `script_execute` 做最小必要修正
3. 立刻再用 `gameobject-component-get` / `scene-get-data` 回读验证

### 15. 遇到运行时事件系统，不能默认“注册一次就永远有效”

当前项目已验证：

- 抖音虚拟世界框架里的系统注册顺序可能晚于自定义玩法系统
- 如果 View / System 依赖 `GetSys("EvtMsgSystem")` 注册监听
- 不能默认 `Start()` 里绑定一次就足够

后续涉及事件订阅的 Agent 要优先检查：

- 当前系统是否缓存了 `EvtMsgSystem` 实例
- `OnUpdate()` 是否需要轻量检测 `GetSys("EvtMsgSystem")` 是否变化
- 如果变化，是否应自动 `Off` 旧实例并重绑到新实例

这条不是 Unity MCP 参数规范，但它直接影响“用 MCP 看起来全都配对了，为什么运行时还是没反应”的判断质量。

## 当前项目里已验证成功的实际写入

### 设置 `DouyinScriptLoader.CustomScriptsPath`

对象：

- `DouyinWorldRoot`
- 组件：`DouyinScriptLoader`

成功写法：

```json
{
  "fields": [
    {
      "name": "CustomScriptsPath",
      "typeName": "System.String",
      "value": "Assets/GamePlay"
    }
  ]
}
```

### 设置 `DouyinWorldRoot.NetSpawnObjectAsset`

对象：

- `DouyinWorldRoot`
- 组件：`DouyinWorldRoot`

成功写法：

```json
{
  "fields": [
    {
      "name": "NetSpawnObjectAsset",
      "typeName": "DouyinNetSpawnObjectAsset",
      "value": {
        "instanceID": 29814,
        "assetPath": "Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset",
        "assetGuid": "9084e374727e32448b8c6408ba3569f0"
      }
    }
  ]
}
```

## 当前项目里已验证成功的资源路径

- `DouyinWorldRoot.prefab`
  - `Assets/DouyinVCreateSDK/World/Examples/DouyinWorldRoot/DouyinWorldRoot.prefab`
- `游戏框架.prefab`
  - `Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab`
- `NetSpawnObjects.asset`
  - `Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset`

## 常见坑

### 1. 先写后读，容易写错字段

正确做法：

- 先 `gameobject-component-get`
- 看到真实字段名和 `typeName`
- 再 `gameobject-component-modify`

### 2. `gameobject-find` 找不到对象，不代表工具坏了

这次的实际情况是：

- `SampleScene` 里一开始就没有 `DouyinWorldRoot`
- 所以直接查会返回 `Not found GameObject with name 'DouyinWorldRoot'`

这时应该先实例化 prefab，而不是重试查询。

### 3. `scene-save` 返回空文本不代表失败

这次 `scene-save` 的返回是空字符串，但之后回读组件字段能看到值已经落下去，所以它在当前环境里可以把空结果视为“调用成功但无额外输出”。

### 4. 深序列化输出很大

`gameobject-component-get` 在 `deepSerialization=true` 时可能返回很长的数据，例如 `_scriptData` 的完整字节数组。

建议：

- 第一次定位字段时可以开 `deepSerialization`
- 后续普通检查优先关掉，避免上下文被大字段淹没

### 5. `DouyinScript` 绑定正确，不等于运行时只有一个有效实例

这次 `CoinBillboardView` 的重复监听问题最终不是通过“删场景重复对象”解决的，而是通过：

- 先确认场景里只有一份绑定
- 再在项目脚本里只让拿到有效 `self.gameObject + TextMesh` 的实例注册监听

所以 Agent 以后遇到类似问题时，排查顺序应是：

1. 先回读场景绑定
2. 再读运行时日志
3. 最后才决定是否需要项目侧运行时防重

## 推荐实践

- 用 `assets-find` 先确认资源路径，不要凭记忆写 asset path
- 用 `assets-prefab-instantiate` 后，立刻用返回的 `instanceID` 继续后续操作
- 修改前先读组件
- 修改后立刻回读组件
- 写入完成后调用 `scene-save`
- 新文件写入 Unity 项目后先 `assets-refresh`

## 本次可复用的最小配置套路

适用于“把当前场景补成抖音虚拟世界最小初始化状态”：

1. `assets-find` 找到：
   - `DouyinWorldRoot.prefab`
   - `游戏框架.prefab`
   - `NetSpawnObjects.asset`
2. `assets-prefab-instantiate`
   - 实例化 `DouyinWorldRoot`
   - 实例化 `游戏框架`
3. `gameobject-create`
   - 创建 `Plane`
4. `gameobject-component-get`
   - 读取 `DouyinScriptLoader`
   - 读取 `DouyinWorldRoot`
5. `gameobject-component-modify`
   - 设置 `CustomScriptsPath = Assets/GamePlay`
   - 设置 `NetSpawnObjectAsset = NetSpawnObjects.asset`
6. `scene-save`
7. 回读验证

## 本轮新增可复用套路

适用于“给场景对象绑定 Lua 脚本并补一个最小 UI 占位对象”：

1. `gameobject-create`
   - 创建目标对象，例如 `CoinBillboard`
2. `gameobject-component-add`
   - 用数组格式添加 `DouyinScript`
   - 需要文本占位时再加 `UnityEngine.TextMesh`
3. `assets-refresh`
   - 确保新 Lua 文件已被 Unity 索引
4. `assets-find`
   - 直接按脚本名搜索，拿到 `DouyinScriptAsset.instanceID`
5. `gameobject-component-modify`
   - 给 `DouyinScript.ScriptAsset` 赋值
6. `object-modify`
   - 配普通组件属性，例如 `TextMesh.text` 或 `Collider.isTrigger`
7. `gameobject-set-parent`
   - 把 UI 占位对象挂到玩家对象下
8. `scene-save`
9. `object-get-data` / `gameobject-find`
   - 回读 `scriptName`、文本内容、Collider 状态
