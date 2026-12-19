-- Instance: StarterPlayer.PlayerModule.InputSampler
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.InputSampler
-- Decompile time: 1.63 ms

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"))

require(script.Parent.Types)

local FlagUtil = CommonUtils.get("FlagUtil")
local v1 = FlagUtil.getUserFlag("UserPlayerScriptsCCLIntegrationD")
    or FlagUtil.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
local UserPlayerScriptsPlayerControlState2 = FlagUtil.getUserFlag("UserPlayerScriptsPlayerControlState2")

if not UserPlayerScriptsPlayerControlState2 then
    UserPlayerScriptsPlayerControlState2 = FlagUtil.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
end

local UserAbilitiesUserInterfaceB = FlagUtil.getUserFlag("UserAbilitiesUserInterfaceB")
local UserControlModuleDisabledUpdate = FlagUtil.getUserFlag("UserControlModuleDisabledUpdate")
local UserPlayerModuleEngineAPI = FlagUtil.getUserFlag("UserPlayerModuleEngineAPI")
local AvatarAbilitiesInterface_2 = require(((script.Parent:WaitForChild("ControlModule")):WaitForChild("AvatarAbilitiesInterface")))
local u77 = if not v1 then nil else AvatarAbilitiesInterface_2.get(Players.LocalPlayer)
local u80 = if not UserAbilitiesUserInterfaceB then "PlayerControlState" else "ControlState"
local u81 = {}
u81.__index = u81

function u81.new() -- Line: 53; upvalues: u81 (val)
    return (setmetatable(
        {
            controlData = {enabled = true, isJumping = false, worldMoveVector = Vector3.new(0, 0, 0)},
        },
        u81
    ))
end

function u81.Update(a1, a2)
    -- Line: 65
    -- upvalues: UserControlModuleDisabledUpdate (val), UserPlayerScriptsPlayerControlState2 (val)
    -- upvalues: UserPlayerModuleEngineAPI (val), UserAbilitiesUserInterfaceB (val), u80 (val), UserGameSettings (val)
    -- upvalues: Workspace (val), u77 (val)
    local v1

    if not UserControlModuleDisabledUpdate then
        return
    end

    local player = a2.engineInterface.player

    if not player then
        return
    end

    if not UserPlayerScriptsPlayerControlState2 then
        if a2.isServerAuthority then
            local InputContexts = player:FindFirstChild("InputContexts")

            if not InputContexts then
                return
            end

            local CharacterContext = InputContexts:FindFirstChild("CharacterContext")

            if not CharacterContext then
                return
            end

            local v2 = CharacterContext:FindFirstChild("RotationAction")

            if v2 then
                local RotationScriptableBinding = v2:FindFirstChild("RotationScriptableBinding")

                if RotationScriptableBinding then
                    RotationScriptableBinding:Fire(UserGameSettings.RotationType == Enum.RotationType.CameraRelative)
                end
            end
        end

        return
    end

    local character = if not UserPlayerModuleEngineAPI then
        player.Character
    else
        a2.engineInterface.character

    if not character then
        return
    end

    if not (if not UserAbilitiesUserInterfaceB then
        character:FindFirstChild(u80)
    else
        character:FindFirstChildOfClass(u80)) then
        return
    end

    local humanoid = if not UserPlayerModuleEngineAPI then
        character:FindFirstChildOfClass("Humanoid")
    else
        a2.engineInterface.humanoid

    if not humanoid then
        return
    end

    local v3 = UserGameSettings.RotationType == Enum.RotationType.CameraRelative
    local LookVector = Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.LookVector
        or Vector3.new(0, 0, 1)
    local v4 = Vector3.new(LookVector.X, 0, LookVector.Z)
    v4 = {
        RotateToLookDirection = v3,
        LookDirection = if not (0.001 < v4.Magnitude) then Vector3.new(0, 0, 1) else v4.Unit,
    }

    if a2.controlModule.enabled or a1.controlData.enabled then
        v4.Move = a2.controlModule.worldMoveVector

        if not u77 or not u77:isEnabled() then
            v4.Jump = a2.controlModule.isJumping
        end
    end

    a1.controlData.enabled = a2.controlModule.enabled
    a1.controlData.isJumping = a2.controlModule.isJumping
    a1.controlData.worldMoveVector = a2.controlModule.worldMoveVector

    v1:UpdateFields(v4)
end

return u81