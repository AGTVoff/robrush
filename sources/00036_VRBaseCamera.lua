-- Instance: StarterPlayer.PlayerModule.CameraModule.VRBaseCamera
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.CameraModule.VRBaseCamera
-- Decompile time: 4.90 ms

local VRService = game:GetService("VRService")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local ZoomController = require(script.Parent:WaitForChild("ZoomController"))
local u52 = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraGamepadResetAction")
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"))
local u64 = setmetatable(
    {},
    BaseCamera
)
u64.__index = u64

function u64.new() -- Line: 34; upvalues: BaseCamera (val), u64 (val), u52 (val)
    local v1 = BaseCamera.new()
    local u5 = setmetatable(v1, u64)
    u5.gamepadZoomLevels = {0, 7}
    u5.headScale = 1

    u5:SetCameraToSubjectDistance(7)

    u5.VRFadeResetTimer = 0
    u5.VREdgeBlurTimer = 0
    u5.needsReset = true
    u5.recentered = false
    u5.gamepadResetConnection = u52.Pressed:Connect(function() -- Line: 53; upvalues: u5 (val)
        u5:GamepadReset()
    end)

    u5:Reset()

    return u5
end

function u64:Reset() -- Line: 63
    self.stepRotateTimeout = 0
end

function u64.GetModuleName(a1) -- Line: 67
    return "VRBaseCamera"
end

function u64:GamepadZoomPress() -- Line: 71; upvalues: BaseCamera (val)
    BaseCamera.GamepadZoomPress(self)
    self:GamepadReset()
    self:ResetZoom()
end

function u64:GamepadReset() -- Line: 79
    self.stepRotateTimeout = 0
    self.needsReset = true
end

function u64:ResetZoom() -- Line: 84; upvalues: ZoomController (val)
    ZoomController.SetZoomParameters(self.currentSubjectDistance, 0)
    ZoomController.ReleaseSpring()
end

function u64.OnEnabledChanged(a1) -- Line: 89; upvalues: BaseCamera (val), u52 (val), VRService (val), Lighting (val)
    BaseCamera.OnEnabledChanged(a1)

    if a1.enabled then
        u52.Enabled = true
        a1.thirdPersonOptionChanged = (VRService:GetPropertyChangedSignal("ThirdPersonFollowCamEnabled")):Connect(function()
            -- Line: 97
            -- upvalues: a1 (val)
            a1:Reset()
        end)
        a1.vrRecentered = VRService.UserCFrameChanged:Connect(function(a1_2, a2) -- Line: 101; upvalues: a1 (val)
            if a1_2 == Enum.UserCFrame.Floor then
                a1.recentered = true
            end
        end)

        return
    end

    if a1.inFirstPerson then
        a1:GamepadZoomPress()
    end

    if a1.thirdPersonOptionChanged then
        a1.thirdPersonOptionChanged:Disconnect()

        a1.thirdPersonOptionChanged = nil
    end

    if a1.vrRecentered then
        a1.vrRecentered:Disconnect()

        a1.vrRecentered = nil
    end

    if a1.cameraHeadScaleChangedConn then
        a1.cameraHeadScaleChangedConn:Disconnect()

        a1.cameraHeadScaleChangedConn = nil
    end

    u52.Enabled = false
    local VRFade = Lighting:FindFirstChild("VRFade")

    if VRFade then
        VRFade.Brightness = 0
    end
end

function u64.OnCurrentCameraChanged(a1) -- Line: 138; upvalues: BaseCamera (val)
    BaseCamera.OnCurrentCameraChanged(a1)

    if a1.cameraHeadScaleChangedConn then
        a1.cameraHeadScaleChangedConn:Disconnect()

        a1.cameraHeadScaleChangedConn = nil
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        a1.cameraHeadScaleChangedConn = (CurrentCamera:GetPropertyChangedSignal("HeadScale")):Connect(function()
            -- Line: 150
            -- upvalues: a1 (val)
            a1:OnHeadScaleChanged()
        end)
        a1:OnHeadScaleChanged()
    end
end

function u64:OnHeadScaleChanged() -- Line: 157
    local HeadScale = workspace.CurrentCamera.HeadScale

    for i, j in self.gamepadZoomLevels do
        self.gamepadZoomLevels[i] = j * HeadScale / self.headScale
    end

    self:SetCameraToSubjectDistance(self:GetCameraToSubjectDistance() * HeadScale / self.headScale)

    self.headScale = HeadScale
end

function u64.GetVRFocus(a1, a2, a3) -- Line: 172
    local v1 = a1.lastCameraFocus or a2
    a1.cameraTranslationConstraints = Vector3.new(a1.cameraTranslationConstraints.x, math.min(1, a1.cameraTranslationConstraints.y + a3), a1.cameraTranslationConstraints.z)

    return (CFrame.new((Vector3.new(a2.x, v1.y, a2.z)):Lerp(a2 + (Vector3.new(0, a1:GetCameraHeight(), 0)), a1.cameraTranslationConstraints.y)))
end

function u64:StartFadeFromBlack() -- Line: 191; upvalues: UserGameSettings (val), Lighting (val)
    if UserGameSettings.VignetteEnabled == false then
        return
    end

    local VRFade = Lighting:FindFirstChild("VRFade")

    if not VRFade then
        VRFade = Instance.new("ColorCorrectionEffect")
        VRFade.Name = "VRFade"
        VRFade.Parent = Lighting
    end

    VRFade.Brightness = -1
    self.VRFadeResetTimer = 0.1
end

function u64.UpdateFadeFromBlack(a1, a2) -- Line: 206; upvalues: Lighting (val); types: a1: table, a2: number
    local VRFade = Lighting:FindFirstChild("VRFade")

    if not (0 < a1.VRFadeResetTimer) then
        if VRFade then
            VRFade.Brightness = 0
        end

        return
    end

    a1.VRFadeResetTimer = math.max(a1.VRFadeResetTimer - a2, 0)

    if VRFade and VRFade.Brightness < 0 then
        VRFade.Brightness = math.min(VRFade.Brightness + a2 * 10, 0)
    end
end

function u64.StartVREdgeBlur(a1, a2, a3)
    -- Line: 221
    -- upvalues: UserGameSettings (val), RunService (val), VRService (val)
    if not a3 and UserGameSettings.VignetteEnabled == false then
        return
    end

    local u16 = workspace.CurrentCamera:FindFirstChild("VRBlurPart")

    if not u16 then
        u16 = Instance.new("Part")
        u16.Name = "VRBlurPart"
        u16.Parent = workspace.CurrentCamera
        u16.CanTouch = false
        u16.CanCollide = false
        u16.CanQuery = false
        u16.Anchored = true
        u16.Size = Vector3.new(0.4399999976158142, 0.4699999988079071, 1)
        u16.Transparency = 1
        u16.CastShadow = false

        RunService.RenderStepped:Connect(function(a1) -- Line: 241; upvalues: VRService (upval), u16 (ref)
            local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
            local v1 = workspace.CurrentCamera.CFrame
                * ((CFrame.new(UserCFrame.Position * workspace.CurrentCamera.HeadScale))
                    * (UserCFrame - UserCFrame.Position))
            u16.CFrame = v1 * CFrame.Angles(0, 3.141592653589793, 0)
                + v1.LookVector * (1.05 * workspace.CurrentCamera.HeadScale)
            u16.Size = Vector3.new(0.4399999976158142, 0.4699999988079071, 1)
                * workspace.CurrentCamera.HeadScale
        end)
    end

    local VRBlurScreen = a2.PlayerGui:FindFirstChild("VRBlurScreen")
    local v1 = nil

    if VRBlurScreen then
        v1 = VRBlurScreen:FindFirstChild("VRBlur")
    end

    if not v1 then
        if not VRBlurScreen then
            VRBlurScreen = Instance.new("SurfaceGui")
        end

        VRBlurScreen.Name = "VRBlurScreen"
        VRBlurScreen.Parent = a2.PlayerGui
        VRBlurScreen.Adornee = u16
        v1 = Instance.new("ImageLabel")
        v1.Name = "VRBlur"
        v1.Parent = VRBlurScreen
        v1.Image = "rbxasset://textures/ui/VR/edgeBlur.png"
        v1.AnchorPoint = Vector2.new(0.5, 0.5)
        v1.Position = UDim2.fromScale(0.5, 0.5)
        v1.Size = UDim2.fromScale(workspace.CurrentCamera.ViewportSize.X * 2.3 / 512, workspace.CurrentCamera.ViewportSize.Y * 2.3 / 512)
        v1.BackgroundTransparency = 1
        v1.Active = true
        v1.ScaleType = Enum.ScaleType.Stretch
    end

    v1.Visible = true
    v1.ImageTransparency = 0
    a1.VREdgeBlurTimer = 0.14
end

function u64.UpdateEdgeBlur(a1, a2, a3) -- Line: 295
    local VRBlurScreen = a2.PlayerGui:FindFirstChild("VRBlurScreen")
    local v1 = nil

    if VRBlurScreen then
        v1 = VRBlurScreen:FindFirstChild("VRBlur")
    end

    if v1 then
        if 0 < a1.VREdgeBlurTimer then
            a1.VREdgeBlurTimer = a1.VREdgeBlurTimer - a3
            v1.ImageTransparency = 1
                - math.clamp(a1.VREdgeBlurTimer, 0.01, 0.14) * 7.142857142857142

            return
        end

        v1.Visible = false
    end
end

function u64:GetCameraHeight() -- Line: 315
    if not self.inFirstPerson then
        return 0.25881904510252074 * self.currentSubjectDistance
    end

    return 0
end

function u64.GetSubjectCFrame(a1) -- Line: 322; upvalues: BaseCamera (val)
    local lastSubjectCFrame = BaseCamera.GetSubjectCFrame(a1)
    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return lastSubjectCFrame
    end

    if CameraSubject:IsA("Humanoid")
        and (CameraSubject:GetState()) == Enum.HumanoidStateType.Dead
        and CameraSubject == a1.lastSubject then
        lastSubjectCFrame = a1.lastSubjectCFrame
    end

    if lastSubjectCFrame then
        a1.lastSubjectCFrame = lastSubjectCFrame
    end

    return lastSubjectCFrame
end

function u64.GetSubjectPosition(a1) -- Line: 348; upvalues: BaseCamera (val)
    local lastSubjectPosition = BaseCamera.GetSubjectPosition(a1)
    local CurrentCamera = game.Workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return nil
    end

    if not CameraSubject:IsA("Humanoid") then
        if CameraSubject:IsA("VehicleSeat") then
            lastSubjectPosition = CameraSubject.CFrame.Position
                + CameraSubject.CFrame:vectorToWorldSpace((Vector3.new(0, 4, 0)))
        end
    elseif (CameraSubject:GetState()) == Enum.HumanoidStateType.Dead
        and CameraSubject == a1.lastSubject then
        lastSubjectPosition = a1.lastSubjectPosition
    end

    a1.lastSubjectPosition = lastSubjectPosition

    return lastSubjectPosition
end

function u64.getRotation(a1, a2) -- Line: 377; upvalues: CameraInput (val), UserGameSettings (val)
    local v1 = CameraInput.getRotation(a2)
    local v2 = 0

    if UserGameSettings.VRSmoothRotationEnabled then
        return v1.X
    end

    if not (0.03 < (math.abs(v1.X))) then
        if (math.abs(v1.X)) < 0.02 then
            a1.stepRotateTimeout = 0
        end

        return v2
    end

    if 0 < a1.stepRotateTimeout then
        a1.stepRotateTimeout = a1.stepRotateTimeout - a2
    end

    if not (a1.stepRotateTimeout <= 0) then
        return v2
    end

    v2 = 1

    if v1.X < 0 then
        v2 = -1
    end

    v2 = v2 * 0.5235987755982988
    a1:StartFadeFromBlack()

    a1.stepRotateTimeout = 0.25

    return v2
end

function u64.HandleSubjectDistance(a1, a2) -- Line: 411
    if a2 and a2.IsInFirstPerson and a2:IsInFirstPerson() then
        a1:SetCameraToSubjectDistance(0)
    end
end

return u64