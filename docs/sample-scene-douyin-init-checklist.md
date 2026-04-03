# SampleScene 抖音初始化操作清单

## 目标

把当前打开的 `SampleScene` 配成抖音虚拟世界最小可用初始化状态。

## 前提

- 当前打开场景是 `Assets/Scenes/SampleScene.unity`
- `ai-game-developer` MCP 已连通
- 以下资源存在：
  - `Assets/DouyinVCreateSDK/World/Examples/DouyinWorldRoot/DouyinWorldRoot.prefab`
  - `Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab`
  - `Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset`

## 标准步骤

1. 确认当前场景
   - 调 `scene-list-opened`
   - 确认当前场景是 `SampleScene`

2. 实例化 `DouyinWorldRoot`
   - 调 `assets-prefab-instantiate`
   - `prefabAssetPath = Assets/DouyinVCreateSDK/World/Examples/DouyinWorldRoot/DouyinWorldRoot.prefab`
   - `gameObjectPath = DouyinWorldRoot`

3. 实例化 `游戏框架`
   - 调 `assets-prefab-instantiate`
   - `prefabAssetPath = Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab`
   - `gameObjectPath = 游戏框架`

4. 创建地面
   - 调 `gameobject-create`
   - `name = Plane`
   - `primitiveType = Plane`

5. 读取 `DouyinWorldRoot` 组件
   - 调 `gameobject-find`
   - 拿到 `DouyinScriptLoader` 和 `DouyinWorldRoot` 组件 `instanceID`

6. 设置脚本目录
   - 调 `gameobject-component-modify`
   - 目标组件：`DouyinScriptLoader`
   - 设置 `CustomScriptsPath = Assets/GamePlay`

7. 设置网络生成配置
   - 调 `gameobject-component-modify`
   - 目标组件：`DouyinWorldRoot`
   - 设置 `NetSpawnObjectAsset = Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset`

8. 保存场景
   - 调 `scene-save`

9. 回读验证
   - 调 `gameobject-component-get`
   - 确认：
     - `CustomScriptsPath = Assets/GamePlay`
     - `NetSpawnObjectAsset` 已绑定

## 成功标准

- 场景内存在：
  - `DouyinWorldRoot`
  - `游戏框架`
  - `Plane`
- `DouyinScriptLoader.CustomScriptsPath = Assets/GamePlay`
- `DouyinWorldRoot.NetSpawnObjectAsset` 不为空

## 备注

- 写入前先读组件，不要猜字段名
- `componentDiff.fields` 必须传数组
- 修改完成后一定回读，不要只看工具返回的 `Success`
