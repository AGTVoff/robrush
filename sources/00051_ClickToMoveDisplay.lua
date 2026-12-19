-- Instance: StarterPlayer.PlayerModule.ControlModule.ClickToMoveDisplay
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.ControlModule.ClickToMoveDisplay
-- Decompile time: 8.29 ms

local v1 = {}
local u1 = "rbxasset://textures/ui/traildot.png"
local u2 = "rbxasset://textures/ui/waypoint.png"
local u3 = false
local u7 = UDim2.fromOffset(42, 50)
local u11 = Vector2.new(0, 0.5)
local u15 = Vector2.new(0, 1)
local u19 = Vector2.new(0, 0.5)
local u23 = Vector2.new(0.1, 0.5)
local u27 = Vector2.new(-0.1, 0.5)
local u31 = Vector2.new(1.5, 1.5)
local u33 = RaycastParams.new()
u33.FilterType = Enum.RaycastFilterType.Exclude
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

local function CreateWaypointTemplates()
    -- Line: 50
    -- upvalues: u31 (ref), u3 (ref), u1 (ref), u7 (val), u11 (val), u2 (ref), u19 (val)
    local Part = Instance.new("Part")
    Part.Size = Vector3.new(1, 1, 1)
    Part.Anchored = true
    Part.CanCollide = false
    Part.Name = "TrailDot"
    Part.Transparency = 1
    local ImageHandleAdornment = Instance.new("ImageHandleAdornment")
    ImageHandleAdornment.Name = "TrailDotImage"
    ImageHandleAdornment.Size = u31
    ImageHandleAdornment.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    ImageHandleAdornment.AlwaysOnTop = u3
    ImageHandleAdornment.Image = u1
    ImageHandleAdornment.Adornee = Part
    ImageHandleAdornment.Parent = Part
    local Part_2 = Instance.new("Part")
    Part_2.Size = Vector3.new(2, 2, 2)
    Part_2.Anchored = true
    Part_2.CanCollide = false
    Part_2.Name = "EndWaypoint"
    Part_2.Transparency = 1
    local ImageHandleAdornment_2 = Instance.new("ImageHandleAdornment")
    ImageHandleAdornment_2.Name = "TrailDotImage"
    ImageHandleAdornment_2.Size = u31
    ImageHandleAdornment_2.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    ImageHandleAdornment_2.AlwaysOnTop = u3
    ImageHandleAdornment_2.Image = u1
    ImageHandleAdornment_2.Adornee = Part_2
    ImageHandleAdornment_2.Parent = Part_2
    local BillboardGui = Instance.new("BillboardGui")
    BillboardGui.Name = "EndWaypointBillboard"
    BillboardGui.Size = u7
    BillboardGui.LightInfluence = 0
    BillboardGui.SizeOffset = u11
    BillboardGui.AlwaysOnTop = true
    BillboardGui.Adornee = Part_2
    BillboardGui.Parent = Part_2
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Image = u2
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.Parent = BillboardGui
    local Part_3 = Instance.new("Part")
    Part_3.Size = Vector3.new(2, 2, 2)
    Part_3.Anchored = true
    Part_3.CanCollide = false
    Part_3.Name = "FailureWaypoint"
    Part_3.Transparency = 1
    local v1 = Instance.new("ImageHandleAdornment")
    v1.Name = "TrailDotImage"
    v1.Size = u31
    v1.SizeRelativeOffset = Vector3.new(0, 0, -0.10000000149011612)
    v1.AlwaysOnTop = u3
    v1.Image = u1
    v1.Adornee = Part_3
    v1.Parent = Part_3
    v1 = Instance.new("BillboardGui")
    v1.Name = "FailureWaypointBillboard"
    v1.Size = u7
    v1.LightInfluence = 0
    v1.SizeOffset = u19
    v1.AlwaysOnTop = true
    v1.Adornee = Part_3
    v1.Parent = Part_3
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(0, 0, 0, 0)
    Frame.Position = UDim2.fromScale(0.5, 1)
    Frame.Parent = v1
    v1 = Instance.new("ImageLabel")
    v1.Image = u2
    v1.BackgroundTransparency = 1
    v1.Position = UDim2.fromOffset(-u7.X.Offset / 2, -u7.Y.Offset)
    v1.Size = u7
    v1.Parent = Frame

    return Part, Part_2, Part_3
end

local u58, u59, u60 = CreateWaypointTemplates()

local function getTrailDotParent() -- Line: 134; upvalues: Workspace (val)
    local CurrentCamera = Workspace.CurrentCamera
    local ClickToMoveDisplay = CurrentCamera:FindFirstChild("ClickToMoveDisplay")

    if not ClickToMoveDisplay then
        ClickToMoveDisplay = Instance.new("Model")
        ClickToMoveDisplay.Name = "ClickToMoveDisplay"
        ClickToMoveDisplay.Parent = CurrentCamera
    end

    return ClickToMoveDisplay
end

local function placePathWaypoint(a1, a2)
    -- Line: 145
    -- upvalues: u33 (val), Workspace (val), LocalPlayer (val)
    -- types: a2: vector
    local v1 = {Workspace.CurrentCamera, LocalPlayer.Character}
    u33.FilterDescendantsInstances = v1
    local v2 = Workspace:Raycast(a2 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), u33)

    if v2 then
        a1.CFrame = CFrame.lookAlong(v2.Position, v2.Normal)
        local CurrentCamera = Workspace.CurrentCamera
        v1 = CurrentCamera:FindFirstChild("ClickToMoveDisplay")

        if not v1 then
            v1 = Instance.new("Model")
            v1.Name = "ClickToMoveDisplay"
            v1.Parent = CurrentCamera
        end

        a1.Parent = v1
    end
end

local u63 = {}
u63.__index = u63

function u63:Destroy() -- Line: 158
    self.DisplayModel:Destroy()
end

function u63.NewDisplayModel(a1, a2) -- Line: 162; upvalues: u58 (ref), placePathWaypoint (val)
    local v1 = u58:Clone()
    placePathWaypoint(v1, a2)

    return v1
end

function u63.new(a1, a2) -- Line: 168; upvalues: u63 (val)
    local v1 = setmetatable(
        {},
        u63
    )
    v1.DisplayModel = v1:NewDisplayModel(a1)
    v1.ClosestWayPoint = a2

    return v1
end

local u67 = {}
u67.__index = u67

function u67:Destroy() -- Line: 180
    self.Destroyed = true
    self.Tween:Cancel()
    self.DisplayModel:Destroy()
end

function u67.NewDisplayModel(a1, a2) -- Line: 186; upvalues: u59 (ref), placePathWaypoint (val)
    local v1 = u59:Clone()
    placePathWaypoint(v1, a2)

    return v1
end

function u67:CreateTween() -- Line: 192; upvalues: TweenService (val), u15 (val)
    local v1 = TweenService:Create(
        self.DisplayModel.EndWaypointBillboard,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, true),
        {SizeOffset = u15}
    )
    v1:Play()

    return v1
end

function u67:TweenInFrom(a2) -- Line: 203; upvalues: TweenService (val); types: self: table, a2: vector
    local v1 = a2 - self.DisplayModel.Position
    self.DisplayModel.EndWaypointBillboard.StudsOffset = Vector3.new(0, v1.Y, 0)
    local v2 = TweenService:Create(
        self.DisplayModel.EndWaypointBillboard,
        TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
        {StudsOffset = Vector3.new(0, 0, 0)}
    )

    v2:Play()

    return v2
end

function u67.new(a1, a2, a3) -- Line: 214; upvalues: u67 (val); types: a1: vector, a2: number?, a3: vector?
    local u6 = setmetatable(
        {},
        u67
    )
    u6.DisplayModel = u6:NewDisplayModel(a1)
    u6.Destroyed = false

    if not a3 or not (5 < (a3 - a1).Magnitude) then
        u6.Tween = u6:CreateTween()
    else
        u6.Tween = u6:TweenInFrom(a3)
        coroutine.wrap(function() -- Line: 221; upvalues: u6 (val)
            u6.Tween.Completed:Wait()

            if not u6.Destroyed then
                u6.Tween = u6:CreateTween()
            end
        end)()
    end

    u6.ClosestWayPoint = a2

    return u6
end

local u73 = {}
u73.__index = u73

function u73:Hide() -- Line: 238
    self.DisplayModel.Parent = nil
end

function u73:Destroy() -- Line: 242
    self.DisplayModel:Destroy()
end

function u73.NewDisplayModel(a1, a2)
    -- Line: 246
    -- upvalues: u60 (ref), placePathWaypoint (val), u33 (val), Workspace (val), LocalPlayer (val)
    local v1 = u60:Clone()
    placePathWaypoint(v1, a2)

    local v2 = {Workspace.CurrentCamera, LocalPlayer.Character}
    u33.FilterDescendantsInstances = v2
    local v3 = Workspace:Raycast(a2 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), u33)

    if v3 then
        v1.CFrame = CFrame.lookAlong(v3.Position, v3.Normal)
        local CurrentCamera = Workspace.CurrentCamera
        v2 = CurrentCamera:FindFirstChild("ClickToMoveDisplay")

        if not v2 then
            v2 = Instance.new("Model")
            v2.Name = "ClickToMoveDisplay"
            v2.Parent = CurrentCamera
        end

        v1.Parent = v2
    end

    return v1
end

function u73:RunFailureTween() -- Line: 259; upvalues: TweenService (val), u23 (val), u27 (val), u19 (val)
    wait(0.125)

    local v1 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    local v2 = TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard,
        v1,
        {SizeOffset = u23}
    )

    v2:Play()

    TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard.Frame,
        v1,
        {Rotation = 10}
    ):Play()

    v2.Completed:wait()

    local v3 = TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard,
        TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true),
        {SizeOffset = u27}
    )
    v3:Play()

    v1 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true)
    TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard.Frame.ImageLabel,
        v1,
        {ImageColor3 = Color3.new(0.75, 0.75, 0.75)}
    ):Play()

    TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard.Frame,
        v1,
        {Rotation = -10}
    ):Play()

    v3.Completed:wait()

    v1 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
    v3 = TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard,
        v1,
        {SizeOffset = u19}
    )

    v3:Play()

    TweenService:Create(
        self.DisplayModel.FailureWaypointBillboard.Frame,
        v1,
        {Rotation = 0}
    ):Play()

    v3.Completed:wait()
    wait(0.125)
end

function u73.new(a1) -- Line: 330; upvalues: u73 (val)
    local v1 = setmetatable(
        {},
        u73
    )
    v1.DisplayModel = v1:NewDisplayModel(a1)

    return v1
end

local Animation = Instance.new("Animation")
Animation.AnimationId = "rbxassetid://2874840706"
local u83 = nil

local function getFailureAnimationTrack(a1) -- Line: 344; upvalues: u83 (ref), Animation (val)
    if a1 == nil then
        return u83
    end

    u83 = a1:LoadAnimation(Animation)
    assert(u83, "")

    u83.Priority = Enum.AnimationPriority.Action
    u83.Looped = false

    return u83
end

local function findPlayerHumanoid() -- Line: 355; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character

    if Character then
        return Character:FindFirstChildOfClass("Humanoid")
    end
end

local function createTrailDots(a1, a2) -- Line: 362; upvalues: u63 (val), u67 (val); types: a1: table, a2: vector
    local v1, v2
    local v3 = {}
    local v4 = 1
    local v5 = #a1 - 1

    for i = 1, v5 do
        v1 = (a1[i].Position - a1[#a1].Position).Magnitude < 3
        v2 = false

        if i % 2 == 0 then
            v2 = not v1
        end

        if v2 then
            v3[v4] = (u63.new(a1[i].Position, i))
            v4 = v4 + 1
        end
    end

    table.insert(v3, (u67.new(a1[#a1].Position, #a1, a2)))

    v5 = {}
    v4 = 1

    for j = #v3, 1, -1 do
        v5[v4] = v3[j]
        v4 = v4 + 1
    end

    return v5
end

local function getTrailDotScale(a1, a2) -- Line: 387; types: a1: number, a2: userdata
    return a2 * (math.clamp(a1 - 10, 0, 90) / 90 * 1.5 + 1)
end

local u88 = 0

function v1.CreatePathDisplay(a1, a2)
    -- Line: 396
    -- upvalues: u88 (ref), createTrailDots (val), RunService (val), Workspace (val), u31 (ref)
    u88 = u88 + 1
    local u7 = createTrailDots(a1, a2)

    local function removePathBeforePoint(a1) -- Line: 400; upvalues: u7 (val)
        local v1

        for i = #u7, 1, -1 do
            v1 = u7[i]

            if not (v1.ClosestWayPoint <= a1) then
                break
            end

            v1:Destroy()

            u7[i] = nil
        end
    end

    local u11 = "ClickToMoveResizeTrail" .. u88

    RunService:BindToRenderStep(
        u11,
        Enum.RenderPriority.Camera.Value - 1,
        function() -- Line: 414; upvalues: u7 (val), RunService (upval), u11 (val), Workspace (upval), u31 (upval)
            local Magnitude, TrailDotImage

            if #u7 == 0 then
                RunService:UnbindFromRenderStep(u11)
                return
            end

            local Position = Workspace.CurrentCamera.CFrame.Position
            local v1 = #u7

            for i = 1, v1 do
                TrailDotImage = u7[i].DisplayModel:FindFirstChild("TrailDotImage")

                if TrailDotImage then
                    Magnitude = (u7[i].DisplayModel.Position - Position).Magnitude
                    TrailDotImage.Size = u31 * (math.clamp(Magnitude - 10, 0, 90) / 90 * 1.5 + 1)
                end
            end
        end
    )

    return function() -- Line: 430; upvalues: removePathBeforePoint (val), a1 (val)
        removePathBeforePoint(#a1)
    end, removePathBeforePoint
end

local u90 = nil

function v1.DisplayFailureWaypoint(a1) -- Line: 438; upvalues: u90 (ref), u73 (val)
    if u90 then
        u90:Hide()
    end

    local u10 = u73.new(a1)
    u90 = u10

    coroutine.wrap(function() -- Line: 444; upvalues: u10 (ref)
        u10:RunFailureTween()
        u10:Destroy()

        u10 = nil
    end)()
end

function v1.CreateEndWaypoint(a1) -- Line: 451; upvalues: u67 (val)
    return u67.new(a1)
end

function v1.PlayFailureAnimation() -- Line: 455; upvalues: LocalPlayer (val), u83 (ref), Animation (val)
    local Character = LocalPlayer.Character
    local v1 = if not Character then nil else Character:FindFirstChildOfClass("Humanoid")

    if v1 then
        if v1 ~= nil then
            u83 = v1:LoadAnimation(Animation)
            assert(u83, "")

            u83.Priority = Enum.AnimationPriority.Action
            u83.Looped = false
        end

        u83:Play()
    end
end

function v1.CancelFailureAnimation() -- Line: 463; upvalues: u83 (ref)
    if u83 ~= nil and u83.IsPlaying then
        u83:Stop()
    end
end

function v1.SetWaypointTexture(a1)
    -- Line: 469
    -- upvalues: u1 (ref), u58 (ref), u59 (ref), u60 (ref), CreateWaypointTemplates (val)
    u1 = a1
    local v1, v2, v3 = CreateWaypointTemplates()
    u58 = v1
    u59 = v2
    u60 = v3
end

function v1.GetWaypointTexture() -- Line: 474; upvalues: u1 (ref)
    return u1
end

function v1.SetWaypointRadius(a1)
    -- Line: 478
    -- upvalues: u31 (ref), u58 (ref), u59 (ref), u60 (ref), CreateWaypointTemplates (val)
    u31 = Vector2.new(a1, a1)
    local v1, v2, v3 = CreateWaypointTemplates()
    u58 = v1
    u59 = v2
    u60 = v3
end

function v1.GetWaypointRadius() -- Line: 483; upvalues: u31 (ref)
    return u31.X
end

function v1.SetEndWaypointTexture(a1)
    -- Line: 487
    -- upvalues: u2 (ref), u58 (ref), u59 (ref), u60 (ref), CreateWaypointTemplates (val)
    u2 = a1
    local v1, v2, v3 = CreateWaypointTemplates()
    u58 = v1
    u59 = v2
    u60 = v3
end

function v1.GetEndWaypointTexture() -- Line: 492; upvalues: u2 (ref)
    return u2
end

function v1.SetWaypointsAlwaysOnTop(a1)
    -- Line: 496
    -- upvalues: u3 (ref), u58 (ref), u59 (ref), u60 (ref), CreateWaypointTemplates (val)
    u3 = a1
    local v1, v2, v3 = CreateWaypointTemplates()
    u58 = v1
    u59 = v2
    u60 = v3
end

function v1.GetWaypointsAlwaysOnTop() -- Line: 501; upvalues: u3 (ref)
    return u3
end

return v1