#!/usr/bin/env bash
set -eu

TARGET_DIR="."
GAME_NAME="YourGame"
SYSTEM_NAME=""

usage() {
  echo "Usage: bash tools/generate-douyin-lua-module.sh --system <SystemName> [--game <GameName>] [--target <ProjectRoot>]"
  echo
  echo "Example:"
  echo "  bash tools/generate-douyin-lua-module.sh --system PlayerBase --game MyWorld --target /path/to/project"
}

while [ $# -gt 0 ]; do
  case "$1" in
    --system)
      SYSTEM_NAME="${2:-}"
      shift 2
      ;;
    --game)
      GAME_NAME="${2:-}"
      shift 2
      ;;
    --target)
      TARGET_DIR="${2:-.}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [ -z "$SYSTEM_NAME" ]; then
  echo "Missing required argument: --system <SystemName>" >&2
  usage >&2
  exit 2
fi

BASE_DIR="${TARGET_DIR%/}/Assets/GamePlay/${GAME_NAME}"
SYSTEMS_DIR="$BASE_DIR/Systems"
MODELS_DIR="$BASE_DIR/Model"
VIEWS_DIR="$BASE_DIR/Views"
CONFIG_DIR="$BASE_DIR/Config"
PREFABS_DIR="$BASE_DIR/Prefabs"
MATERIALS_DIR="$BASE_DIR/Materials"
EFFECTS_DIR="$BASE_DIR/Effects"

SYSTEM_FILE="$SYSTEMS_DIR/${SYSTEM_NAME}System.lua"
REGISTER_FILE="$SYSTEMS_DIR/${SYSTEM_NAME}SystemRegister.lua"
MODEL_FILE="$MODELS_DIR/${SYSTEM_NAME}Model.lua"
VIEW_FILE="$VIEWS_DIR/${SYSTEM_NAME}View.lua"

mkdir -p "$SYSTEMS_DIR" "$MODELS_DIR" "$VIEWS_DIR" "$CONFIG_DIR" "$PREFABS_DIR" "$MATERIALS_DIR" "$EFFECTS_DIR"

if [ -e "$SYSTEM_FILE" ] || [ -e "$REGISTER_FILE" ] || [ -e "$MODEL_FILE" ] || [ -e "$VIEW_FILE" ]; then
  echo "One or more target files already exist. Refusing to overwrite." >&2
  exit 1
fi

cat > "$SYSTEM_FILE" <<EOF
require "DouyinGameplayLuaFramework.Scripts.Core.Framework.BaseSystem"

${SYSTEM_NAME}System = BaseClass:DefineClass("${SYSTEM_NAME}System", BaseSystem)

function ${SYSTEM_NAME}System:__init()
    BaseSystem.__init(self)
    self.name = "${SYSTEM_NAME}System"
end

function ${SYSTEM_NAME}System:__delete()
    BaseSystem.__delete(self)
end

function ${SYSTEM_NAME}System:Start()
end

function ${SYSTEM_NAME}System:OnUpdate(deltaTime)
end

function ${SYSTEM_NAME}System:OnDestroy()
end

return ${SYSTEM_NAME}System
EOF

cat > "$REGISTER_FILE" <<EOF
require "${GAME_NAME}.Systems.${SYSTEM_NAME}System"

local system = nil

function Awake()
    system = ${SYSTEM_NAME}System.New()
    IOCContainer:RegisterSystem("${SYSTEM_NAME}System", system)
    print("[${SYSTEM_NAME}SystemRegister] System registered")
end

function Start()
    local system = GetSys("${SYSTEM_NAME}System")
    if system and system.Start then
        system:Start()
    end
end

function Update()
    local system = GetSys("${SYSTEM_NAME}System")
    if system and system.OnUpdate then
        system:OnUpdate(CS.UnityEngine.Time.deltaTime)
    end
end

function OnDestroy()
    local system = GetSys("${SYSTEM_NAME}System")
    if system and system.OnDestroy then
        system:OnDestroy()
    end
    IOCContainer:RemoveSystem("${SYSTEM_NAME}System")
    if system and system.Delete then
        system:Delete()
    end
    system = nil
    print("[${SYSTEM_NAME}SystemRegister] System unregistered")
end
EOF

cat > "$MODEL_FILE" <<EOF
require "DouyinGameplayLuaFramework.Scripts.Model.BaseModelData"

${SYSTEM_NAME}Model = BaseClass:DefineClass("${SYSTEM_NAME}Model", BaseModelData)

function ${SYSTEM_NAME}Model:__init()
    BaseModelData.__init(self)
    self._modelName = "${SYSTEM_NAME}Model"
    self.data = {}
end

function ${SYSTEM_NAME}Model:__delete()
    BaseModelData.__delete(self)
end

function ${SYSTEM_NAME}Model:GetData()
    return self.data
end

function ${SYSTEM_NAME}Model:SetValue(key, value)
    self.data[key] = value
end

return ${SYSTEM_NAME}Model
EOF

cat > "$VIEW_FILE" <<EOF
${SYSTEM_NAME}View = BaseClass:DefineClass("${SYSTEM_NAME}View")

function ${SYSTEM_NAME}View:__init()
    self._listeners = {}
end

function ${SYSTEM_NAME}View:Start()
    local evtMsgSystem = GetSys("EvtMsgSystem")
    if evtMsgSystem then
        local listener = evtMsgSystem:On("On${SYSTEM_NAME}Changed", function(data)
            self:Refresh(data)
        end)
        table.insert(self._listeners, listener)
    end
end

function ${SYSTEM_NAME}View:Refresh(data)
end

function ${SYSTEM_NAME}View:OnDestroy()
    local evtMsgSystem = GetSys("EvtMsgSystem")
    if evtMsgSystem then
        for _, listener in ipairs(self._listeners) do
            evtMsgSystem:Off(listener)
        end
    end
    self._listeners = {}
end

return ${SYSTEM_NAME}View
EOF

echo "Generated Lua module skeleton:"
echo "  $SYSTEM_FILE"
echo "  $REGISTER_FILE"
echo "  $MODEL_FILE"
echo "  $VIEW_FILE"
echo
echo "Remember to update Assets/GamePlay/index.lua to require:"
echo "  ${GAME_NAME}.Systems.${SYSTEM_NAME}System"
echo "  ${GAME_NAME}.Model.${SYSTEM_NAME}Model"
echo "  ${GAME_NAME}.Views.${SYSTEM_NAME}View"
echo
echo "Created support directories:"
echo "  $PREFABS_DIR"
echo "  $MATERIALS_DIR"
echo "  $EFFECTS_DIR"
