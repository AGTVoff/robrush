-- Instance: StarterPlayer.PlayerModule.CameraModule.BaseCamera
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.CameraModule.BaseCamera
-- Decompile time: 7.39 ms

local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local ConnectionUtil = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("ConnectionUtil")
local u41 = require(script.Parent:WaitForChild("CameraUtils"))
local ZoomController = require(script.Parent:WaitForChild("ZoomController"))
local CameraToggleStateController = require(script.Parent:WaitForChild("CameraToggleStateController"))
local CameraInput = require(script.Parent:WaitForChild("CameraInput"))
local CameraUI = require(script.Parent:WaitForChild("CameraUI"))
local u89 = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraGamepadZoomAction")
local LocalPlayer = Players.LocalPlayer
local u92 = {}
u92.__index = u92

function u92.new()
    -- Line: 76
    -- upvalues: u92 (val), ConnectionUtil (val), LocalPlayer (val), u89 (val), UserGameSettings (val)
    local u3 = setmetatable(
        {},
        u92
    )
    u3._connections = ConnectionUtil.new()
    u3.gamepadZoomLevels = {0, 10, 20}
    u3.FIRST_PERSON_DISTANCE_THRESHOLD = 1
    u3.cameraType = nil
    u3.cameraMovementMode = nil
    u3.lastCameraTransform = nil
    u3.lastUserPanCamera = tick()
    u3.humanoidRootPart = nil
    u3.humanoidCache = {}
    u3.lastSubject = nil
    u3.lastSubjectPosition = Vector3.new(0, 5, 0)
    u3.lastSubjectCFrame = CFrame.new(u3.lastSubjectPosition)
    u3.currentSubjectDistance = math.clamp(12.5, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance)
    u3.inFirstPerson = false
    u3.inMouseLockedMode = false
    u3.resetCameraAngle = true
    u3.enabled = false
    u3.cameraChangedConn = nil
    u3.shouldUseVRRotation = false
    u3.VRRotationIntensityAvailable = false
    u3.lastVRRotationIntensityCheckTime = 0
    u3.lastVRRotationTime = 0
    u3.vrRotateKeyCooldown = {}
    u3.cameraTranslationConstraints = Vector3.new(1, 1, 1)
    u3.humanoidJumpOrigin = nil
    u3.trackingHumanoid = nil
    u3.cameraFrozen = false
    u3.subjectStateChangedConn = nil
    u3.gamepadZoomPressConnection = u89.Pressed:Connect(function() -- Line: 125; upvalues: u3 (val)
        u3:GamepadZoomPress()
    end)
    u3.mouseLockOffset = Vector3.new(0, 0, 0)

    UserGameSettings:SetCameraYInvertVisible()
    UserGameSettings:SetGamepadCameraSensitivityVisible()

    return u3
end

function u92.GetModuleName(a1) -- Line: 138
    return "BaseCamera"
end

local function onSelectedObjectChanged() -- Line: 142; upvalues: u89 (val), GuiService (val)
    u89.Enabled = not GuiService.SelectedObject
end

function u92:_setUpConfigurations() -- Line: 146; upvalues: LocalPlayer (val), GuiService (val), u89 (val)
    self._connections:trackConnection(
        "CHARACTER_ADDED",
        (LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 149; upvalues: self (val)
            self:OnCharacterAdded(a1)
        end))
    )

    self.humanoidRootPart = nil
    self._connections:trackConnection(
        "CAMERA_MODE_CHANGED",
        ((LocalPlayer:GetPropertyChangedSignal("CameraMode")):Connect(function() -- Line: 157; upvalues: self (val)
            self:OnPlayerCameraPropertyChange()
        end))
    )

    self._connections:trackConnection(
        "CAMERA_MIN_DISTANCE_CHANGED",
        ((LocalPlayer:GetPropertyChangedSignal("CameraMinZoomDistance")):Connect(function()
            -- Line: 163
            -- upvalues: self (val)
            self:OnPlayerCameraPropertyChange()
        end))
    )

    self._connections:trackConnection(
        "CAMERA_MAX_DISTANCE_CHANGED",
        ((LocalPlayer:GetPropertyChangedSignal("CameraMaxZoomDistance")):Connect(function()
            -- Line: 169
            -- upvalues: self (val)
            self:OnPlayerCameraPropertyChange()
        end))
    )

    self._connections:trackConnection(
        "SELECTION_MODE_CHANGED",
        ((GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
            -- Line: 175
            -- upvalues: u89 (upval), GuiService (upval)
            u89.Enabled = not GuiService.SelectedObject
        end))
    )

    self:OnPlayerCameraPropertyChange()
end

function u92:OnCharacterAdded(a2) -- Line: 182
    local resetCameraAngle = self.resetCameraAngle or self:GetEnabled()
    self.resetCameraAngle = resetCameraAngle
    self.humanoidRootPart = nil
end

function u92.GetHumanoidRootPart(a1) -- Line: 189; upvalues: LocalPlayer (val)
    if not a1.humanoidRootPart and LocalPlayer.Character then
        local Humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            a1.humanoidRootPart = Humanoid.RootPart
        end
    end

    return a1.humanoidRootPart
end

function u92.GetSubjectCFrame(a1) -- Line: 201
    local lastSubjectCFrame = a1.lastSubjectCFrame
    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return lastSubjectCFrame
    end

    if CameraSubject:IsA("Humanoid") then
        local v1 = (CameraSubject:GetState()) == Enum.HumanoidStateType.Dead
        local CameraOffset = CameraSubject.CameraOffset

        if a1:GetIsMouseLocked() then
            CameraOffset = Vector3.new()
        end

        local RootPart = CameraSubject.RootPart

        if v1 and CameraSubject.Parent and CameraSubject.Parent:IsA("Model") then
            RootPart = CameraSubject.Parent:FindFirstChild("Head") or RootPart
        end

        if RootPart and RootPart:IsA("BasePart") then
            local v2

            if CameraSubject.RigType ~= Enum.HumanoidRigType.R15 then
                v2 = Vector3.new(0, 1.5, 0)
            elseif not CameraSubject.AutomaticScalingEnabled then
                v2 = Vector3.new(0, 2, 0)
            else
                v2 = Vector3.new(0, 1.5, 0)
                local RootPart_2 = CameraSubject.RootPart

                if RootPart == RootPart_2 then
                    v2 = v2 + Vector3.new(0, (RootPart_2.Size.Y - 2) / 2, 0)
                end
            end

            if v1 then
                v2 = Vector3.new(0, 0, 0)
            end

            lastSubjectCFrame = RootPart.CFrame * CFrame.new(v2 + CameraOffset)
        end
    elseif CameraSubject:IsA("BasePart") then
        lastSubjectCFrame = CameraSubject.CFrame
    elseif CameraSubject:IsA("Model") then
        lastSubjectCFrame = if not CameraSubject.PrimaryPart then
            CFrame.new()
        else
            CameraSubject:GetPrimaryPartCFrame()
    end

    if lastSubjectCFrame then
        a1.lastSubjectCFrame = lastSubjectCFrame
    end

    return lastSubjectCFrame
end

function u92.GetSubjectVelocity(a1) -- Line: 272
    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return (Vector3.new(0, 0, 0))
    end

    if CameraSubject:IsA("BasePart") then
        return CameraSubject.Velocity
    end

    if CameraSubject:IsA("Humanoid") then
        local RootPart = CameraSubject.RootPart

        if RootPart then
            return RootPart.Velocity
        end

        return (Vector3.new(0, 0, 0))
    end

    if CameraSubject:IsA("Model") then
        local PrimaryPart = CameraSubject.PrimaryPart

        if PrimaryPart then
            return PrimaryPart.Velocity
        end
    end

    return (Vector3.new(0, 0, 0))
end

function u92.GetSubjectRotVelocity(a1) -- Line: 299
    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return (Vector3.new(0, 0, 0))
    end

    if CameraSubject:IsA("BasePart") then
        return CameraSubject.RotVelocity
    end

    if CameraSubject:IsA("Humanoid") then
        local RootPart = CameraSubject.RootPart

        if RootPart then
            return RootPart.RotVelocity
        end

        return (Vector3.new(0, 0, 0))
    end

    if CameraSubject:IsA("Model") then
        local PrimaryPart = CameraSubject.PrimaryPart

        if PrimaryPart then
            return PrimaryPart.RotVelocity
        end
    end

    return (Vector3.new(0, 0, 0))
end

function u92.StepZoom(a1, a2)
    -- Line: 326
    -- upvalues: CameraInput (val), ZoomController (val)
    -- types: a1: table, a2: number?
    local currentSubjectDistance = a1.currentSubjectDistance
    local v1 = CameraInput.getZoomDelta(a2)
    local v2 = math.abs(v1)

    if v2 > 0 then
        v2 = if not (v1 > 0) then
            math.max((currentSubjectDistance + v1) / (1 - v1 * 0.5), 0.5)
        else
            math.max(currentSubjectDistance + v1 * (currentSubjectDistance * 0.5 + 1), a1.FIRST_PERSON_DISTANCE_THRESHOLD)

        if v2 < a1.FIRST_PERSON_DISTANCE_THRESHOLD then
            v2 = 0.5
        end

        a1:SetCameraToSubjectDistance(v2)
    end

    return ZoomController.GetZoomRadius()
end

function u92:GetSubjectPosition() -- Line: 351
    local lastSubjectPosition = self.lastSubjectPosition
    local CurrentCamera = game.Workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject

    if not CameraSubject then
        return nil
    end

    if CameraSubject:IsA("Humanoid") then
        local v1 = (CameraSubject:GetState()) == Enum.HumanoidStateType.Dead
        local CameraOffset = CameraSubject.CameraOffset

        if self:GetIsMouseLocked() then
            CameraOffset = Vector3.new()
        end

        local RootPart = CameraSubject.RootPart

        if v1 and CameraSubject.Parent and CameraSubject.Parent:IsA("Model") then
            RootPart = CameraSubject.Parent:FindFirstChild("Head") or RootPart
        end

        if RootPart and RootPart:IsA("BasePart") then
            local v2

            if CameraSubject.RigType ~= Enum.HumanoidRigType.R15 then
                v2 = Vector3.new(0, 1.5, 0)
            elseif not CameraSubject.AutomaticScalingEnabled then
                v2 = Vector3.new(0, 2, 0)
            else
                v2 = Vector3.new(0, 1.5, 0)

                if RootPart == CameraSubject.RootPart then
                    v2 = v2 + Vector3.new(0, CameraSubject.RootPart.Size.Y / 2 - 1, 0)
                end
            end

            if v1 then
                v2 = Vector3.new(0, 0, 0)
            end

            lastSubjectPosition = RootPart.CFrame.Position
                + RootPart.CFrame:vectorToWorldSpace(v2 + CameraOffset)
        end
    elseif CameraSubject:IsA("VehicleSeat") then
        lastSubjectPosition = CameraSubject.CFrame.Position
            + CameraSubject.CFrame:vectorToWorldSpace((Vector3.new(0, 5, 0)))
    elseif CameraSubject:IsA("SkateboardPlatform") then
        lastSubjectPosition = CameraSubject.CFrame.Position + Vector3.new(0, 5, 0)
    elseif CameraSubject:IsA("BasePart") then
        lastSubjectPosition = CameraSubject.CFrame.Position
    elseif CameraSubject:IsA("Model") then
        lastSubjectPosition = if not CameraSubject.PrimaryPart then
            CameraSubject:GetModelCFrame().Position
        else
            CameraSubject:GetPrimaryPartCFrame().Position
    end

    self.lastSubject = CameraSubject
    self.lastSubjectPosition = lastSubjectPosition

    return lastSubjectPosition
end

function u92:OnCurrentCameraChanged() -- Line: 429
    if self.cameraSubjectChangedConn then
        self.cameraSubjectChangedConn:Disconnect()

        self.cameraSubjectChangedConn = nil
    end

    local CurrentCamera = game.Workspace.CurrentCamera

    if CurrentCamera then
        self.cameraSubjectChangedConn = (CurrentCamera:GetPropertyChangedSignal("CameraSubject")):Connect(function()
            -- Line: 438
            -- upvalues: self (val)
            self:OnNewCameraSubject()
        end)
        self:OnNewCameraSubject()
    end
end

function u92:OnPlayerCameraPropertyChange() -- Line: 445
    self:SetCameraToSubjectDistance(self.currentSubjectDistance)
end

function u92.InputTranslationToCameraAngleChange(a1, a2, a3) -- Line: 450
    return a2 * a3
end

function u92:GamepadZoomPress() -- Line: 456; upvalues: LocalPlayer (val)
    local CameraMinZoomDistance
    local CameraToSubjectDistance = self:GetCameraToSubjectDistance()
    local CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance

    for i = #self.gamepadZoomLevels, 1, -1 do
        CameraMinZoomDistance = self.gamepadZoomLevels[i]

        if not (CameraMaxZoomDistance < CameraMinZoomDistance) then
            if CameraMinZoomDistance < LocalPlayer.CameraMinZoomDistance then
                CameraMinZoomDistance = LocalPlayer.CameraMinZoomDistance

                if CameraMaxZoomDistance == CameraMinZoomDistance then
                    break
                end
            end

            if CameraMinZoomDistance + (CameraMaxZoomDistance - CameraMinZoomDistance) / 2
                < CameraToSubjectDistance then
                self:SetCameraToSubjectDistance(CameraMinZoomDistance)
                return
            end

            CameraMaxZoomDistance = CameraMinZoomDistance
        end
    end

    self:SetCameraToSubjectDistance(self.gamepadZoomLevels[#self.gamepadZoomLevels])
end

function u92.Enable(a1, a2) -- Line: 493; types: a1: table, a2: boolean
    if a1.enabled ~= a2 then
        a1.enabled = a2
        a1:OnEnabledChanged()
    end
end

function u92:OnEnabledChanged() -- Line: 501; upvalues: CameraInput (val), u89 (val), LocalPlayer (val)
    if not self.enabled then
        self._connections:disconnectAll()
        CameraInput.setInputEnabled(false)

        u89.Enabled = false
        self:Cleanup()

        return
    end

    self:_setUpConfigurations()
    CameraInput.setInputEnabled(true)

    u89.Enabled = true

    if LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
        self.currentSubjectDistance = 0.5

        if not self.inFirstPerson then
            self:EnterFirstPerson()
        end
    end

    if self.cameraChangedConn then
        self.cameraChangedConn:Disconnect()

        self.cameraChangedConn = nil
    end

    self.cameraChangedConn = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
        -- Line: 520
        -- upvalues: self (val)
        self:OnCurrentCameraChanged()
    end)
    self:OnCurrentCameraChanged()
end

function u92:GetEnabled() -- Line: 535
    return self.enabled
end

function u92:Cleanup() -- Line: 539; upvalues: u41 (val)
    if self.subjectStateChangedConn then
        self.subjectStateChangedConn:Disconnect()

        self.subjectStateChangedConn = nil
    end

    if self.cameraChangedConn then
        self.cameraChangedConn:Disconnect()

        self.cameraChangedConn = nil
    end

    self.lastCameraTransform = nil
    self.lastSubjectCFrame = nil

    u41.restoreMouseBehavior()
end

function u92:UpdateMouseBehavior()
    -- Line: 556
    -- upvalues: UserGameSettings (val), CameraUI (val), CameraInput (val), CameraToggleStateController (val), u41 (val)
    local v1 = UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove

    if self.isCameraToggle and not v1 then
        CameraUI.setCameraModeToastEnabled(true)
        CameraInput.enableCameraToggleInput()
        CameraToggleStateController(self.inFirstPerson)

        return
    end

    CameraUI.setCameraModeToastEnabled(false)
    CameraInput.disableCameraToggleInput()

    if not self.inFirstPerson and not self.inMouseLockedMode then
        u41.restoreRotationType()

        if CameraInput.getPanActivated() then
            u41.setMouseBehaviorOverride(Enum.MouseBehavior.LockCurrentPosition)
            return
        end

        u41.restoreMouseBehavior()

        return
    end

    u41.setRotationTypeOverride(Enum.RotationType.CameraRelative)
    u41.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter)
end

function u92.UpdateForDistancePropertyChange(a1) -- Line: 584
    a1:SetCameraToSubjectDistance(a1.currentSubjectDistance)
end

function u92:SetCameraToSubjectDistance(a2)
    -- Line: 590
    -- upvalues: LocalPlayer (val), ZoomController (val)
    -- types: self: table, a2: number
    local currentSubjectDistance = self.currentSubjectDistance

    if LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
        local v1 = math.clamp(a2, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance)

        if not (v1 < 1) then
            self.currentSubjectDistance = v1

            if self.inFirstPerson then
                self:LeaveFirstPerson()
            end
        else
            self.currentSubjectDistance = 0.5

            if not self.inFirstPerson then
                self:EnterFirstPerson()
            end
        end
    else
        self.currentSubjectDistance = 0.5

        if not self.inFirstPerson then
            self:EnterFirstPerson()
        end
    end

    ZoomController.SetZoomParameters(self.currentSubjectDistance, (math.sign(a2 - currentSubjectDistance)))

    return self.currentSubjectDistance
end

function u92.SetCameraType(a1, a2) -- Line: 628
    a1.cameraType = a2
end

function u92.GetCameraType(a1) -- Line: 633
    return a1.cameraType
end

function u92.SetCameraMovementMode(a1, a2) -- Line: 638
    a1.cameraMovementMode = a2
end

function u92.GetCameraMovementMode(a1) -- Line: 642
    return a1.cameraMovementMode
end

function u92.SetIsMouseLocked(a1, a2) -- Line: 646; types: a1: table, a2: boolean
    a1.inMouseLockedMode = a2
end

function u92:GetIsMouseLocked() -- Line: 650
    return self.inMouseLockedMode
end

function u92.SetMouseLockOffset(a1, a2) -- Line: 654
    a1.mouseLockOffset = a2
end

function u92.GetMouseLockOffset(a1) -- Line: 658
    return a1.mouseLockOffset
end

function u92.InFirstPerson(a1) -- Line: 662
    return a1.inFirstPerson
end

function u92:EnterFirstPerson() -- Line: 666
    self.inFirstPerson = true
    self:UpdateMouseBehavior()
end

function u92:LeaveFirstPerson() -- Line: 671
    self.inFirstPerson = false
    self:UpdateMouseBehavior()
end

function u92:GetCameraToSubjectDistance() -- Line: 677
    return self.currentSubjectDistance
end

function u92.GetMeasuredDistanceToFocus(a1) -- Line: 684
    local CurrentCamera = game.Workspace.CurrentCamera

    if CurrentCamera then
        return (CurrentCamera.CoordinateFrame.Position - CurrentCamera.Focus.Position).magnitude
    end

    return nil
end

function u92.GetCameraLookVector(a1) -- Line: 692
    return game.Workspace.CurrentCamera
        and game.Workspace.CurrentCamera.CFrame.LookVector
        or Vector3.new(0, 0, 1)
end

function u92:CalculateNewLookCFrameFromArg(a2, a3) -- Line: 696; types: self: table, a2: vector?, a3: userdata
    local CameraLookVector = a2 or self:GetCameraLookVector()
    local v1 = math.asin(CameraLookVector.Y)
    v1 = Vector2.new(a3.X, (math.clamp(a3.Y, v1 + -1.3962634015954636, v1 + 1.3962634015954636)))
    local v2 = CFrame.new(Vector3.new(0, 0, 0), CameraLookVector)

    return CFrame.Angles(0, -v1.X, 0) * v2 * CFrame.Angles(-v1.Y, 0, 0)
end

function u92.CalculateNewLookVectorFromArg(a1, a2, a3) -- Line: 708; types: a1: table, a2: vector?, a3: userdata
    return a1:CalculateNewLookCFrameFromArg(a2, a3).LookVector
end

function u92.CalculateNewLookVectorVRFromArg(a1, a2) -- Line: 713; types: a1: table, a2: userdata
    local unit = ((a1:GetSubjectPosition() - game.Workspace.CurrentCamera.CFrame.Position) * Vector3.new(1, 0, 1)).unit
    local v1 = Vector2.new(a2.X, 0)
    local v2 = CFrame.new(Vector3.new(0, 0, 0), unit)

    return ((CFrame.Angles(0, -v1.X, 0) * v2 * CFrame.Angles(-v1.Y, 0, 0)).LookVector * Vector3.new(1, 0, 1)).unit
end

function u92.GetHumanoid(a1) -- Line: 727; upvalues: LocalPlayer (val)
    local Character = LocalPlayer and LocalPlayer.Character

    if not Character then
        return nil
    end

    local v1 = a1.humanoidCache[LocalPlayer]

    if v1 and v1.Parent == Character then
        return v1
    end

    a1.humanoidCache[LocalPlayer] = nil
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        a1.humanoidCache[LocalPlayer] = Humanoid
    end

    return Humanoid
end

function u92:OnNewCameraSubject() -- Line: 745
    if self.subjectStateChangedConn then
        self.subjectStateChangedConn:Disconnect()

        self.subjectStateChangedConn = nil
    end
end

function u92.IsInFirstPerson(a1) -- Line: 752
    return a1.inFirstPerson
end

function u92.Update(a1, a2) -- Line: 756
    error("BaseCamera:Update() This is a virtual function that should never be getting called.", 2)
end

function u92.GetCameraHeight(a1) -- Line: 760; upvalues: VRService (val)
    if VRService.VREnabled and not a1.inFirstPerson then
        return 0.25881904510252074 * a1.currentSubjectDistance
    end

    return 0
end

return u92