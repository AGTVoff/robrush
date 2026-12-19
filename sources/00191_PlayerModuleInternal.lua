-- Instance: StarterPlayer.PlayerModule.PlayerModuleInternal
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.PlayerModuleInternal
-- Decompile time: 1.73 ms

local RunService = game:GetService("RunService")
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"))

require(script.Parent.Types)

local CharacterUtil = CommonUtils.get("CharacterUtil")
local ConnectionUtil = CommonUtils.get("ConnectionUtil")
local EventBus = CommonUtils.get("EventBus")
local u33 = CommonUtils.get("FlagUtil").getUserFlag("UserPlayerModuleEngineAPI")
local Parent = require(script.Parent)
local CameraModule = require(script.Parent:WaitForChild("CameraModule"))
local ControlModule = require(script.Parent:WaitForChild("ControlModule"))
local EngineInterface = require(script.Parent:WaitForChild("EngineInterface"))
local InputSampler = require(script.Parent:WaitForChild("InputSampler"))
local ServerAuthority = require(script.Parent:WaitForChild("ServerAuthority"))
local u79 = {}
u79.__index = u79

function u79.new()
    -- Line: 51
    -- upvalues: Parent (val), ConnectionUtil (val), EventBus (val), InputSampler (val), u79 (val)
    return (setmetatable(
        {
            data = {
                isServerAuthority = false,
                playerModule = Parent,
                controlModule = {
                    isJumping = false,
                    enabled = true,
                    moveVector = Vector2.new(),
                    worldMoveVector = Vector3.new(),
                    actions = {},
                },
                engineInterface = {characterChanged = false},
                connectionUtil = ConnectionUtil.new(),
                eventBus = EventBus.new(),
            },
            inputSampler = InputSampler.new(),
        },
        u79
    ))
end

function u79.start(a1)
    -- Line: 78
    -- upvalues: CharacterUtil (val), u33 (val), EngineInterface (val), ServerAuthority (val), ControlModule (val)
    -- upvalues: RunService (val), CameraModule (val)
    a1.data.connectionUtil:trackConnection(
        "ONLOCALPLAYER",
        (CharacterUtil.onLocalPlayer(function(a1_2)
            -- Line: 82
            -- upvalues: u33 (upval), EngineInterface (upval), a1 (val), ServerAuthority (upval), ControlModule (upval)
            -- upvalues: RunService (upval), CameraModule (upval), CharacterUtil (upval)
            if u33 then
                EngineInterface.update(a1.data)
                ServerAuthority.initialize(a1.data)
                ControlModule:initialize(a1.data)

                RunService:BindToRenderStep(
                    "PLAYERMODULE_RENDERSTEPPED_INPUT",
                    Enum.RenderPriority.Input.Value,
                    function(a1_2) -- Line: 92; upvalues: EngineInterface (upval), a1 (upval), ControlModule (upval)
                        EngineInterface.update(a1.data)
                        ControlModule:Update(a1.data, a1_2)
                    end
                )

                RunService:BindToRenderStep(
                    "PLAYERMODULE_RENDERSTEPPED_CAMERA",
                    Enum.RenderPriority.Camera.Value,
                    function(a1_2) -- Line: 102; upvalues: CameraModule (upval), a1 (upval), EngineInterface (upval)
                        CameraModule:Update(a1.data, a1_2)
                        a1.inputSampler:Update(a1.data)
                        EngineInterface.cleanDirty(a1.data)
                    end
                )

                return
            end

            a1.data.engineInterface.player = a1_2
            ServerAuthority.initialize(a1.data)
            ControlModule:initialize(a1.data)

            RunService:BindToRenderStep(
                "PLAYERMODULE_RENDERSTEPPED_INPUT",
                Enum.RenderPriority.Input.Value,
                function(a1_2) -- Line: 118; upvalues: a1 (upval), CharacterUtil (upval), ControlModule (upval)
                    a1.data.engineInterface.character = CharacterUtil.getCharacter()

                    if not a1.data.engineInterface.character then
                        return
                    end

                    ControlModule:Update(a1.data, a1_2)
                end
            )

            a1.data.connectionUtil:trackBoundFunction(
                "PLAYERMODULE_RENDERSTEPPED_INPUT",
                function() -- Line: 127; upvalues: RunService (upval)
                    RunService:UnbindFromRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT")
                end
            )

            RunService:BindToRenderStep(
                "PLAYERMODULE_RENDERSTEPPED_CAMERA",
                Enum.RenderPriority.Camera.Value,
                function(a1_2) -- Line: 135; upvalues: CameraModule (upval), a1 (upval)
                    CameraModule:Update(a1.data, a1_2)
                    a1.inputSampler:Update(a1.data)
                end
            )

            a1.data.connectionUtil:trackBoundFunction(
                "PLAYERMODULE_RENDERSTEPPED_CAMERA",
                function() -- Line: 140; upvalues: RunService (upval)
                    RunService:UnbindFromRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA")
                end
            )
        end))
    )
end

if not u33 then
    function u79.stop(a1) -- Line: 149
        a1.data.connectionUtil:disconnectAll()
    end
end

return u79