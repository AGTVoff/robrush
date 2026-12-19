-- Instance: StarterPlayer.PlayerModule.CameraModule.CameraInput
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.CameraModule.CameraInput
-- Decompile time: 4.28 ms

local UserInputService = game:GetService("UserInputService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local GuiService = game:GetService("GuiService")
local FlagUtil = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local v1 = FlagUtil.getUserFlag("UserPSTextboxResetCameraInput")
local UserPlayerScriptsSupportTVRemoteKeycodes = FlagUtil.getUserFlag("UserPlayerScriptsSupportTVRemoteKeycodes")
local CameraContext = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext")
local u51 = CameraContext:WaitForChild("CameraRotationAction")
local CameraZoomAction = CameraContext:WaitForChild("CameraZoomAction")
local GamepadBinding = u51:WaitForChild("GamepadBinding")
local MicroGamepadBinding = if not UserPlayerScriptsSupportTVRemoteKeycodes then
    nil
else
    u51:WaitForChild("MicroGamepadBinding")
local MouseBinding = u51:WaitForChild("MouseBinding")
local TrackpadBinding = u51:WaitForChild("TrackpadBinding")
local CameraToggleAction = CameraContext:WaitForChild("CameraToggleAction")
local CameraPanActiveAction = CameraContext:WaitForChild("CameraPanActiveAction")
local u83 = 1

local function updateCameraYInvert() -- Line: 35; upvalues: UserGameSettings (val), u83 (ref), u51 (val)
    local Vector2Scale
    local CameraYInvertValue = UserGameSettings:GetCameraYInvertValue()

    if CameraYInvertValue == u83 then
        return
    end

    u83 = CameraYInvertValue

    for i, j in u51:GetChildren() do
        if j:IsA("InputBinding") then
            Vector2Scale = j.Vector2Scale
            j.Vector2Scale = Vector2.new(Vector2Scale.X, -Vector2Scale.Y)
        end
    end
end

;(UserGameSettings:GetPropertyChangedSignal("GamepadCameraSensitivity")):Connect(function()
    -- Line: 49
    -- upvalues: GamepadBinding (val), UserGameSettings (val), UserPlayerScriptsSupportTVRemoteKeycodes (val)
    -- upvalues: MicroGamepadBinding (val)
    GamepadBinding.Scale = UserGameSettings.GamepadCameraSensitivity

    if UserPlayerScriptsSupportTVRemoteKeycodes and MicroGamepadBinding then
        MicroGamepadBinding.Scale = UserGameSettings.GamepadCameraSensitivity
    end
end)

GamepadBinding.Scale = UserGameSettings.GamepadCameraSensitivity

if UserPlayerScriptsSupportTVRemoteKeycodes and MicroGamepadBinding then
    MicroGamepadBinding.Scale = UserGameSettings.GamepadCameraSensitivity
end

;(UserGameSettings:GetPropertyChangedSignal("MouseSensitivity")):Connect(function()
    -- Line: 56
    -- upvalues: UserGameSettings (val), MouseBinding (val), TrackpadBinding (val)
    local MouseSensitivity = UserGameSettings.MouseSensitivity
    MouseBinding.Scale = MouseSensitivity
    TrackpadBinding.Scale = MouseSensitivity
end)

local MouseSensitivity = UserGameSettings.MouseSensitivity
MouseBinding.Scale = MouseSensitivity
TrackpadBinding.Scale = MouseSensitivity

updateCameraYInvert()

local function adjustTouchPitchSensitivity(a1) -- Line: 72; types: a1: userdata
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return a1
    end

    local v1 = CurrentCamera.CFrame:ToEulerAnglesYXZ()

    if 0 <= a1.Y * v1 then
        return a1
    end

    v1 = (1 - ((math.abs(v1)) * 2 / 3.141592653589793) ^ 0.75) * 0.75 + 0.25

    return Vector2.new(1, v1) * a1
end

local v2 = {}
local u119 = 0

local function resetPanInputCount() -- Line: 111; upvalues: u119 (ref)
    u119 = 0
end

function v2.getRotationActivated() -- Line: 115; upvalues: u119 (ref), u51 (val)
    local v1 = true

    if not (u119 > 0) then
        v1 = 0 < u51:GetState().Magnitude
    end

    return v1
end

function v2.getPanActivated() -- Line: 120; upvalues: u119 (ref)
    return u119 > 0
end

function v2.getRotation(a1)
    -- Line: 124
    -- upvalues: updateCameraYInvert (val), u51 (val), UserInputService (val), adjustTouchPitchSensitivity (val)
    updateCameraYInvert()

    local v1 = u51:GetState() * a1

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        v1 = adjustTouchPitchSensitivity(v1)
    end

    return v1
end

function v2.getZoomDelta(a1) -- Line: 133; upvalues: CameraZoomAction (val)
    return CameraZoomAction:GetState() * a1
end

CameraPanActiveAction.Pressed:Connect(function() -- Line: 103; upvalues: u119 (ref)
    u119 = math.max(0, u119 + 1)
end)

CameraPanActiveAction.Released:Connect(function() -- Line: 107; upvalues: u119 (ref)
    u119 = math.max(0, u119 - 1)
end)

local u143 = false

function v2.setInputEnabled(a1)
    -- Line: 144
    -- upvalues: u143 (ref), u119 (ref), CameraZoomAction (val), u51 (val), CameraPanActiveAction (val)
    if u143 == a1 then
        return
    end

    u119 = 0

    if a1 then
        CameraZoomAction.Enabled = true
        u51.Enabled = true
        CameraPanActiveAction.Enabled = true

        return
    end

    CameraZoomAction.Enabled = false
    u51.Enabled = false
    CameraPanActiveAction.Enabled = false
end

function v2.getInputEnabled() -- Line: 165; upvalues: u143 (ref)
    return u143
end

UserInputService.WindowFocused:Connect(resetPanInputCount)
UserInputService.WindowFocusReleased:Connect(resetPanInputCount)
GuiService.MenuOpened:Connect(resetPanInputCount)

if v1 then
    UserInputService.TextBoxFocusReleased:Connect(resetPanInputCount)
end

local u170 = false
local u171 = false
local u172 = 0

function v2.getHoldPan() -- Line: 184; upvalues: u170 (ref)
    return u170
end

function v2.getTogglePan() -- Line: 188; upvalues: u171 (ref)
    return u171
end

function v2.getPanning() -- Line: 192; upvalues: u171 (ref), u170 (ref)
    return u171 or u170
end

function v2.setTogglePan(a1) -- Line: 196; upvalues: u171 (ref); types: a1: boolean
    u171 = a1
end

local u178 = false

CameraToggleAction.Pressed:Connect(function() -- Line: 202; upvalues: u170 (ref), u172 (ref)
    u170 = true
    u172 = tick()
end)

CameraToggleAction.Released:Connect(function()
    -- Line: 207
    -- upvalues: u170 (ref), u172 (ref), u171 (ref), UserInputService (val)
    u170 = false

    if tick() - u172 < 0.3 then
        if u171 or UserInputService:GetMouseDelta().Magnitude < 2 then
            u171 = not u171
        end
    end
end)

function v2.enableCameraToggleInput()
    -- Line: 214
    -- upvalues: u178 (ref), u170 (ref), u171 (ref), CameraToggleAction (val)
    if u178 then
        return
    end

    u178 = true
    u170 = false
    u171 = false
    CameraToggleAction.Enabled = true
end

function v2.disableCameraToggleInput() -- Line: 226; upvalues: u178 (ref), CameraToggleAction (val)
    if not u178 then
        return
    end

    u178 = false
    CameraToggleAction.Enabled = false
end

return v2