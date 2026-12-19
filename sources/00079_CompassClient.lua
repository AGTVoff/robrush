-- Instance: Players.NebulaHub_041.PlayerScripts.CompassClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CompassClient
-- Decompile time: 4.46 ms

local TextLabel, v1
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local RobRushUI = require(ReplicatedStorage:WaitForChild("RobRushUI"))
local Hud = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Hud"))
local White = RobRushUI.palette.White
local Black = RobRushUI.palette.Black
local u38 = Instance.new("Frame")
u38.Name = "Compass"
u38.BackgroundTransparency = 1
u38.AnchorPoint = Vector2.new(0.5, 0)
u38.Position = UDim2.new(0.5, 0, 0, 23.7)
u38.Size = UDim2.fromOffset(503.4, 54)
u38.ZIndex = 3
u38.Parent = Hud.root
local v2 = Instance.new("Frame")
v2.BorderSizePixel = 0
v2.BackgroundColor3 = Black
v2.BackgroundTransparency = 0
v2.AnchorPoint = Vector2.new(0.5, 0.5)
v2.Position = UDim2.new(0.5, 0, 0, 36.5)
v2.Size = UDim2.fromOffset(503.4, 28.6)
v2.ZIndex = 3
v2.Parent = u38
local UIGradient = Instance.new("UIGradient")
UIGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0.8),
    (NumberSequenceKeypoint.new(1, 1)),
})
UIGradient.Parent = v2
local v3 = {}
local v4 = {3, 14, White, 0}
v3[1] = {5, 16, Black, 0.6}
v3[2] = v4

for i, j in v3 do
    v1 = Instance.new("Frame")
    v1.BorderSizePixel = 0
    v1.BackgroundColor3 = j[3]
    v1.BackgroundTransparency = j[4]
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.new(0.5, 0, 0, 10)
    v1.Size = UDim2.fromOffset(j[1], j[2])
    v1.ZIndex = 4
    v1.Parent = u38
end

local v5 = {
    [0] = "N",
    [45] = "NE",
    [90] = "E",
    [135] = "SE",
    [180] = "S",
    [225] = "SW",
    [270] = "W",
    [315] = "NW",
}
local u128 = {}

for k = 0, 345, 15 do
    TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = RobRushUI.fonts.A
    TextLabel.TextColor3 = White
    v4 = v5[k] or tostring(k)
    TextLabel.Text = v4
    TextLabel.TextSize = if k % 90 ~= 0 then if not v5[k] then 14 else 16 else 20
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Size = UDim2.fromOffset(62, 50)
    TextLabel.ZIndex = 4
    TextLabel.Parent = u38
    u128[k] = TextLabel
end

local LocalPlayer = Players.LocalPlayer
local u209 = require((script.Parent:WaitForChild("CityMapClient")):WaitForChild("MapData"))

local function makePin(a1, a2) -- Line: 66; upvalues: u209 (val), u38 (val)
    local v1 = u209.icons[a2]
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = a1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0)
    ImageLabel.Size = UDim2.fromOffset(22, 22)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = u209.atlas
    ImageLabel.ImageRectOffset = Vector2.new(v1[1], v1[2])
    ImageLabel.ImageRectSize = Vector2.new(v1[3], v1[4])
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.ZIndex = 5
    ImageLabel.Visible = false
    ImageLabel.Parent = u38

    return ImageLabel
end

local u215 = makePin("CityWaypoint", "waypoint")

;(LocalPlayer:GetAttributeChangedSignal("RRWaypointOwnerColor")):Connect(function()
    -- Line: 83
    -- upvalues: u209 (val), u215 (val), LocalPlayer (val)
    u209.styleWaypoint(u215, LocalPlayer:GetAttribute("RRWaypointOwnerColor"))
end)

u209.styleWaypoint(u215, LocalPlayer:GetAttribute("RRWaypointOwnerColor"))

local u232 = {}
local u233 = {}

task.spawn(function() -- Line: 90; upvalues: u233 (val), White (val), u38 (val)
    local RRPartyPeers = script.Parent:WaitForChild("RRPartyPeers")

    local function add(a1) -- Line: 92; upvalues: u233 (upval), White (upval), u38 (upval)
        if a1:IsA("Vector3Value") and not u233[a1] and a1:GetAttribute("Shape") ~= "car" then
            local Frame = Instance.new("Frame")
            Frame.Name = "PartyMember_" .. a1.Name
            Frame.AnchorPoint = Vector2.new(0.5, 0)
            Frame.Size = UDim2.fromOffset(12, 12)
            Frame.BorderSizePixel = 0
            Frame.ZIndex = 5
            Frame.Visible = false
            local v1 = Instance.new("UICorner", Frame)
            v1.CornerRadius = UDim.new(1, 0)
            v1 = Instance.new("UIStroke", Frame)
            v1.Color = White
            v1.Thickness = 1.5
            Frame.Parent = u38

            if a1:GetAttribute("Shape") == "diamond" then
                Frame.Rotation = 45
                local UICorner = Frame:FindFirstChildOfClass("UICorner")
                UICorner.CornerRadius = UDim.new(0, 2)
                v1.Color = Color3.fromRGB(255, 200, 40)
            end

            local Attribute = a1:GetAttribute("Color") or White
            Frame.BackgroundColor3 = Attribute

            ;(a1:GetAttributeChangedSignal("Color")):Connect(function()
                -- Line: 109
                -- upvalues: Frame (val), a1 (val), White (upval)
                local Attribute = a1:GetAttribute("Color") or White
                Frame.BackgroundColor3 = Attribute
            end)

            u233[a1] = Frame
        end
    end

    RRPartyPeers.ChildAdded:Connect(add)

    RRPartyPeers.ChildRemoved:Connect(function(a1) -- Line: 115; upvalues: u233 (upval)
        local v1 = u233[a1]

        if v1 then
            v1:Destroy()

            u233[a1] = nil
        end
    end)

    for i, j in RRPartyPeers:GetChildren() do
        add(j)
    end
end)

task.spawn(function() -- Line: 121; upvalues: u232 (val), makePin (val), White (val)
    local RRWaypointPeers = script.Parent:WaitForChild("RRWaypointPeers")

    local function add(a1) -- Line: 123; upvalues: u232 (upval), makePin (upval), White (upval)
        if a1:IsA("Vector3Value") and not u232[a1] then
            local u12 = makePin("PartyWaypoint_" .. a1.Name, "landmark")
            local Attribute = a1:GetAttribute("Color") or White
            u12.ImageColor3 = Attribute

            ;(a1:GetAttributeChangedSignal("Color")):Connect(function()
                -- Line: 126
                -- upvalues: u12 (val), a1 (val), White (upval)
                local Attribute = a1:GetAttribute("Color") or White
                u12.ImageColor3 = Attribute
            end)

            u232[a1] = u12
        end
    end

    RRWaypointPeers.ChildAdded:Connect(add)

    RRWaypointPeers.ChildRemoved:Connect(function(a1) -- Line: 132; upvalues: u232 (upval)
        local v1 = u232[a1]

        if v1 then
            v1:Destroy()

            u232[a1] = nil
        end
    end)

    for i, j in RRWaypointPeers:GetChildren() do
        add(j)
    end
end)

local function updateWaypoint(a1, a2, a3, a4) -- Line: 139
    if a2 and a3 then
        local v1 = a2 - a3
        v1 = ((math.deg((math.atan2(v1.X, -v1.Y))) - a4 + 180) % 360 - 180)
            * 3.6444444444444444
        a1.Visible = (math.abs(v1)) <= 251.7

        if a1.Visible then
            a1.Position = UDim2.new(0.5, v1, 0, 44)
        end

        return
    end

    a1.Visible = false
end

RunService.RenderStepped:Connect(function()
    -- Line: 149
    -- upvalues: LocalPlayer (val), updateWaypoint (val), u215 (val), u232 (val), u233 (val), u128 (val)
    local Value, Value_2, v1, v2, v3
    local LookVector = workspace.CurrentCamera.CFrame.LookVector
    local v4 = math.deg((math.atan2(LookVector.X, -LookVector.Z))) % 360
    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local v5 = Character
        and Vector2.new(Character.Position.X, Character.Position.Z)

    updateWaypoint(u215, LocalPlayer:GetAttribute("RRCityWaypoint"), v5, v4)

    for i, j in u232 do
        Value_2 = i.Value
        v1 = Vector2.new(Value_2.X, Value_2.Z)

        updateWaypoint(j, v1, v5, v4)
    end

    for k, n in u233 do
        Value = k.Value
        v2 = Vector2.new(Value.X, Value.Z)

        updateWaypoint(n, v2, v5, v4)
    end

    for m, i5 in u128 do
        v3 = ((m - v4 + 180) % 360 - 180) * 3.6444444444444444
        v5 = math.abs(v3)

        if not (v5 > 251.7) then
            i5.Visible = true
            i5.Position = UDim2.new(0.5, v3, 0, 36.5)
            v1 = (v5 - 151.01999999999998) / 100.68
            i5.TextTransparency = math.clamp(v1, 0, 1)
        else
            i5.Visible = false
        end
    end
end)