-- Instance: Players.NebulaHub_041.PlayerScripts.CityMapClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CityMapClient
-- Decompile time: 54.33 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11

if not require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushPlace")).isCity then
    return
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local v12 = game:GetService("ContextActionService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local MapData = require(script:WaitForChild("MapData"))
local u1779 = Color3.fromRGB(24, 34, 37)
local u1781 = Color3.fromRGB(251, 249, 238)
local v13 = Color3.fromRGB(197, 251, 49)
local v14 = MapData.water or Color3.fromRGB(94, 168, 178)
local u1787 = Vector2.new(MapData.xMax - MapData.xMin, MapData.zMax - MapData.zMin)
local u1789 = Vector2.new(MapData.xMin, MapData.zMin)
local u1791 = Vector2.new(0.5, 0.5)
local zero = Vector2.zero

local function v15(a1, a2) -- Line: 20; upvalues: u1789 (val), u1787 (val)
    return ((Vector2.new(a1, a2)) - u1789) / u1787
end

local function at(a1) -- Line: 21
    return UDim2.fromScale(a1.X, a1.Y)
end

local function offset(a1) -- Line: 22
    return UDim2.fromOffset(a1.X, a1.Y)
end

local function inside(a1) -- Line: 23
    local v1 = false

    if 0 <= a1.X then
        v1 = false

        if 0 <= a1.Y then
            v1 = false

            if a1.X <= 1 then
                v1 = a1.Y <= 1
            end
        end
    end

    return v1
end

local function make(a1, a2, a3) -- Line: 25
    local v1 = Instance.new(a1)

    for i, j in a3 do
        v1[i] = j
    end

    v1.Parent = a2

    return v1
end

local function pane(a1, a2, a3) -- Line: 31
    local v1 = Instance.new("Frame")

    for i, j in {BorderSizePixel = 0, Name = a2, BackgroundColor3 = a3} do
        v1[i] = j
    end

    v1.Parent = a1

    return v1
end

local function v16(a1, a2, a3, a4) -- Line: 34; upvalues: u1781 (val)
    local v1 = {
        BackgroundTransparency = 1,
        Name = a2,
        Text = a3,
        TextSize = a4,
        Font = Enum.Font.GothamMedium,
        TextColor3 = u1781,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function v17(a1, a2, a3, a4, a5) -- Line: 38; upvalues: u1781 (val), u1779 (val)
    local v1 = {
        TextSize = 14,
        BorderSizePixel = 0,
        Name = a2,
        Text = a3,
        Font = Enum.Font.GothamBold,
        TextColor3 = u1781,
        BackgroundColor3 = u1779,
        Size = UDim2.fromOffset(a4, 36),
        LayoutOrder = a5,
    }
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {CornerRadius = UDim.new(0, 4)}
    local UICorner = Instance.new("UICorner")

    for k, n in v1 do
        UICorner[k] = n
    end

    UICorner.Parent = v2

    return v2
end

local function sprite(a1, a2, a3, a4, a5) -- Line: 44; upvalues: MapData (val), u1791 (val)
    local v1 = assert(MapData.icons[a3], "Missing map pictogram: " .. a3)
    local v2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Name = a2,
        Image = MapData.atlas,
        ImageRectOffset = Vector2.new(v1[1], v1[2]),
        ImageRectSize = Vector2.new(v1[3], v1[4]),
        ScaleType = Enum.ScaleType.Fit,
        AnchorPoint = u1791,
        Size = UDim2.fromOffset(a4, a4),
        ZIndex = a5 or 1,
    }
    local v3 = Instance.new("ImageLabel")

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = a1

    return v3
end

local v18 = {
    Name = "RRCityMap",
    DisplayOrder = 150,
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u1801 = Instance.new("ScreenGui")

for i, j in v18 do
    u1801[i] = j
end

u1801.Parent = PlayerGui
local u1803 = Instance.new("Frame")

for k, n in {Name = "CityMap", BorderSizePixel = 0, BackgroundColor3 = v14} do
    u1803[k] = n
end

u1803.Parent = u1801
u1803.Size = UDim2.fromScale(1, 1)
u1803.Visible = false
u1803.ClipsDescendants = true
local v19 = {
    Name = "MapSurface",
    Text = "",
    Modal = true,
    BackgroundTransparency = 1,
    AutoButtonColor = false,
    Selectable = false,
    Size = UDim2.fromScale(1, 1),
}
local u1805 = Instance.new("TextButton")

for m, i5 in v19 do
    u1805[m] = i5
end

u1805.Parent = u1803
local v20 = {
    Name = "Survey",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Image = MapData.image,
    ScaleType = Enum.ScaleType.Stretch,
    Size = UDim2.fromScale(1, 1),
}
local u1806 = Instance.new("ImageLabel")

for i6, i7 in v20 do
    u1806[i6] = i7
end

u1806.Parent = u1805
local v21 = {Name = "DetailTiles", BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1)}
v20 = Instance.new("Frame")

for i8, i9 in v21 do
    v20[i8] = i9
end

v20.Parent = u1806
local u1760 = {}
local v22 = nil
local v23 = nil

for i10, i11 in MapData.tiles.images, v22, v23 do
    v2 = {
        Visible = false,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Name = "Tile" .. i10,
        ScaleType = Enum.ScaleType.Stretch,
    }
    v1 = Instance.new("ImageLabel")

    for i12, i13 in v2 do
        v1[i12] = i13
    end

    v1.Parent = v20
    table.insert(
        u1760,
        {
            image = v1,
            asset = i11,
            col = (i10 - 1) % MapData.tiles.columns,
            row = math.floor((i10 - 1) / MapData.tiles.columns),
        }
    )
end

local u1721 = require(script:WaitForChild("InkRenderer")).new(v20, script:WaitForChild("MapInk"), 3072)
local u1670 = {}
v23 = nil
local v24 = nil

for i14, i15 in MapData.places, v23, v24 do
    v2, v3, v4, v5, v6, v7, v8 = table.unpack(i15)
    v9 = (Vector2.new(v4, v5) - u1789) / u1787
    v5 = sprite(u1806, v2, v3, 32, 3)
    v5.Position = UDim2.fromScale(v9.X, v9.Y)

    table.insert(
        u1670,
        {
            name = v2,
            icon = v3,
            detail = v7 or MapData.details[v3],
            coord = v9,
            mark = v5,
            minZoom = v6,
            height = v8,
        }
    )
end

local u257 = sprite(u1806, "Waypoint", "waypoint", 36, 8)
u257.AnchorPoint = Vector2.new(0.5, 1)
u257.Visible = false
local u270 = sprite(u1805, "WaypointAtEdge", "waypoint", 25, 9)
u270.Visible = false

;(LocalPlayer:GetAttributeChangedSignal("RRWaypointOwnerColor")):Connect(function()
    -- Line: 82
    -- upvalues: LocalPlayer (val), MapData (val), u257 (val), u270 (val)
    local Attribute = LocalPlayer:GetAttribute("RRWaypointOwnerColor")
    MapData.styleWaypoint(u257, Attribute)
    MapData.styleWaypoint(u270, Attribute)
end)

local v25 = LocalPlayer:GetAttribute("RRWaypointOwnerColor")
MapData.styleWaypoint(u257, v25)
MapData.styleWaypoint(u270, v25)

local u301 = TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)

local function makePinPulse(a1) -- Line: 90; upvalues: u301 (val)
    local v1 = Instance.new("UIScale")

    for i, j in {Scale = 1} do
        v1[i] = j
    end

    v1.Parent = a1

    return ((game:GetService("TweenService")):Create(
        v1,
        u301,
        {Scale = 1.2}
    )), v1
end

local u305, u306 = makePinPulse(u257)
local u313 = sprite(u1806, "PlayerHeading", "player", 25, 7)
u313.Visible = false
local u315 = {}
local u323 = v16(u1803, "CityTitle", "Looty Bay", 30)
u323.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic)
u323.Position = UDim2.fromOffset(21, 63)
u323.Size = UDim2.fromOffset(205, 38)
u323.TextStrokeColor3 = u1779
u323.TextStrokeTransparency = 0.27
local u344 = v16(u1803, "TitleKicker", "CITY", 12)
u344.Position = UDim2.fromOffset(23, 51)
u344.Size = UDim2.fromOffset(100, 16)
u344.TextStrokeTransparency = 0.32
v8 = {
    Name = "Controls",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -16, 0, 50),
    Size = UDim2.fromOffset(230, 36),
}
local u372 = Instance.new("Frame")

for i16, i17 in v8 do
    u372[i16] = i17
end

u372.Parent = u1803
v8 = {
    FillDirection = Enum.FillDirection.Horizontal,
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    Padding = UDim.new(0, 4),
}
v9 = Instance.new("UIListLayout")

for i18, i19 in v8 do
    v9[i18] = i19
end

v9.Parent = u372
local u415 = v17(u372, "ZoomOut", "−", 35, 1)
local u422 = v17(u372, "ZoomIn", "+", 35, 2)
local u429 = v17(u372, "LegendToggle", "Legend", 72, 3)
local u436 = v17(u372, "Close", "Close", 62, 4)
local v26 = {
    Name = "Legend",
    Visible = false,
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    BackgroundColor3 = u1779,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    CanvasSize = UDim2.fromOffset(0, #MapData.legend * 31 + 12),
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -16, 0, 92),
}
local u461 = Instance.new("ScrollingFrame")

for i20, i21 in v26 do
    u461[i20] = i21
end

u461.Parent = u1803
v26 = {CornerRadius = UDim.new(0, 5)}
local v27 = Instance.new("UICorner")

for i22, i23 in v26 do
    v27[i22] = i23
end

v27.Parent = u461

for i24, i25 in MapData.legend do
    v10 = 7 + (i24 - 1) * 31
    v11 = sprite(u461, i25[2], i25[1], 24)
    v11.Position = UDim2.fromOffset(22, v10 + 15)
    v11 = v16(u461, "Label", i25[2], 13)
    v11.Position = UDim2.fromOffset(44, v10)
    v11.Size = UDim2.fromOffset(134, 30)
end

local u510 = Instance.new("Frame")

for i26, i27 in {Name = "Status", BorderSizePixel = 0, BackgroundColor3 = u1779} do
    u510[i26] = i27
end

u510.Parent = u1803
u510.AnchorPoint = Vector2.new(0, 1)
u510.Position = UDim2.fromScale(0, 1)
u510.Size = UDim2.new(1, 0, 0, 37)
local u543 = v16(u510, "MapHint", "", 13)
u543.Position = UDim2.fromOffset(16, 0)
u543.Size = UDim2.new(1, -142, 1, 0)
u543.TextTruncate = Enum.TextTruncate.AtEnd
local u562 = v17(u510, "ClearWaypoint", "Clear waypoint", 124, 1)
u562.AnchorPoint = Vector2.new(1, 0.5)
u562.Position = UDim2.new(1, -4, 0.5, 0)
u562.Visible = false
local u579 = Instance.new("Frame")

for i28, i29 in {Name = "LocationInfo", BorderSizePixel = 0, BackgroundColor3 = u1779} do
    u579[i28] = i29
end

u579.Parent = u1803
u579.Visible = false
u579.Active = true
u579.AnchorPoint = Vector2.new(0, 1)
u579.Position = UDim2.new(0, 16, 1, -47)
u579.Size = UDim2.fromOffset(278, 108)
local v28 = {CornerRadius = UDim.new(0, 5)}
v10 = Instance.new("UICorner")

for i30, i31 in v28 do
    v10[i30] = i31
end

v10.Parent = u579
v10 = {
    Name = "Icon",
    BackgroundTransparency = 1,
    Image = MapData.atlas,
    ScaleType = Enum.ScaleType.Fit,
    Position = UDim2.fromOffset(12, 12),
    Size = UDim2.fromOffset(36, 36),
}
local u643 = Instance.new("ImageLabel")

for i32, i33 in v10 do
    u643[i32] = i33
end

u643.Parent = u579
local u662 = v16(u579, "Name", "", 18)
u662.Font = Enum.Font.GothamBold
u662.Position = UDim2.fromOffset(59, 8)
u662.Size = UDim2.new(1, -69, 0, 28)
local u679 = v16(u579, "Details", "", 13)
u679.TextWrapped = true
u679.TextYAlignment = Enum.TextYAlignment.Top
u679.Position = UDim2.fromOffset(59, 37)
u679.Size = UDim2.new(1, -69, 0, 36)
local u699 = v17(u579, "SetWaypoint", "Set waypoint", 144, 1)
u699.Size = UDim2.new(1, -22, 0, 26)
u699.Position = UDim2.new(0, 11, 1, -34)
u699.BackgroundColor3 = v13
u699.TextColor3 = u1779
local u721 = v16(u1806, "LocationLabel", "", 13)
u721.AnchorPoint = Vector2.new(0.5, 0)
u721.Size = UDim2.fromOffset(140, 20)
u721.TextXAlignment = Enum.TextXAlignment.Center
u721.Font = Enum.Font.GothamBold
u721.TextStrokeColor3 = u1781
u721.TextStrokeTransparency = 0.22
u721.TextColor3 = u1779
u721.ZIndex = 4
u721.Visible = false
local u743 = v16(u1803, "GamepadCursor", "+", 28)
u743.AnchorPoint = u1791
u743.Position = UDim2.fromScale(u1791.X, u1791.Y)
u743.Size = UDim2.fromOffset(32, 32)
u743.TextXAlignment = Enum.TextXAlignment.Center
u743.TextStrokeTransparency = 0.05
u743.Visible = false
v16 = UserInputService.TouchEnabled

if v16 then
    if game.PlaceId == 134478737307892 then
        v16 = (game:GetService("ReplicatedStorage")):WaitForChild("LS_TouchInput")
    else
        v16 = false

        if game.PlaceId == 0 then
            v16 = game:GetService("RunService"):IsStudio()

            if v16 then
                v16 = false

                if workspace:GetAttribute("LSTouchRehearsal") == true then
                    v16 = (game:GetService("ReplicatedStorage")):WaitForChild("LS_TouchInput")
                end
            end
        end
    end
end

local u792 = v16

if u792 then
    u792 = require(v16)
end

local u793 = 1
local u794 = 32
local u795 = nil
local u796 = nil
local u797 = nil
local one = Vector2.one
local u803 = zero
local u804 = zero
local u805 = zero
local u806 = nil
local u807 = nil
local u808 = nil
local u809 = zero
local u810 = false

local function placeMapPin(a1, a2, a3) -- Line: 193; upvalues: u1803 (val), u805 (ref), u803 (ref), one (ref)
    a1.Visible = a3 ~= nil
    a2.Visible = false

    if not a3 then
        return
    end

    a1.Position = UDim2.fromScale(a3.X, a3.Y)

    if u1803.Visible and not (u805.X < 80) and not (u805.Y < 120) then
        local v1 = u803 + a3 * one
        local v2 = Vector2.new(19, 42)
        local v3 = u805 - Vector2.new(19, 55)

        if v2.X <= v1.X
            and v1.X <= v3.X
            and v2.Y <= v1.Y
            and v1.Y <= v3.Y then
            return
        end

        local v4 = (v2 + v3) / 2
        local v5 = (v3 - v2) / 2
        v3 = v1 - v4
        local v6 = v4
            + v3
                / math.max((math.abs(v3.X)) / v5.X, (math.abs(v3.Y)) / v5.Y)
        a2.Position = UDim2.fromOffset(v6.X, v6.Y)
        a2.Visible = true
        a1.Visible = false
    end
end

local u815 = {}
local u816 = {}

local function updatePinPosition()
    -- Line: 213
    -- upvalues: placeMapPin (val), u257 (val), u270 (val), u808 (ref), u815 (val), u1789 (val), u1787 (val), u816 (val)
    local Value, Value_2
    placeMapPin(u257, u270, u808)

    for i, j in u815 do
        Value_2 = i.Value
        placeMapPin(j.mark, j.edge, ((Vector2.new(Value_2.X, Value_2.Z)) - u1789) / u1787)
    end

    for k, n in u816 do
        Value = k.Value
        placeMapPin(n.mark, n.edge, ((Vector2.new(Value.X, Value.Z)) - u1789) / u1787)
    end
end

task.spawn(function()
    -- Line: 225
    -- upvalues: u816 (val), u1791 (val), u1806 (val), u1805 (val), u1781 (val), placeMapPin (val), u1789 (val)
    -- upvalues: u1787 (val)
    local RRPartyPeers = script.Parent:WaitForChild("RRPartyPeers")

    local function add(a1)
        -- Line: 227
        -- upvalues: u816 (upval), u1791 (upval), u1806 (upval), u1805 (upval), u1781 (upval), placeMapPin (upval)
        -- upvalues: u1789 (upval), u1787 (upval)
        if a1:IsA("Vector3Value") and not u816[a1] then
            local function dot(a1, a2, a3, a4) -- Line: 229; upvalues: u1791 (upval)
                local v1 = {
                    BorderSizePixel = 0,
                    Name = a2,
                    AnchorPoint = u1791,
                    Size = UDim2.fromOffset(a3, a3),
                    ZIndex = a4,
                }
                local v2 = Instance.new("Frame")

                for i, j in v1 do
                    v2[i] = j
                end

                v2.Parent = a1
                v1 = {CornerRadius = UDim.new(1, 0)}
                local UICorner = Instance.new("UICorner")

                for k, n in v1 do
                    UICorner[k] = n
                end

                UICorner.Parent = v2
                v1 = {Thickness = 2, Color = Color3.new(1, 1, 1)}
                local UIStroke = Instance.new("UIStroke")

                for m, i5 in v1 do
                    UIStroke[m] = i5
                end

                UIStroke.Parent = v2

                return v2
            end

            local u15 = dot(u1806, "PartyMember_" .. a1.Name, 14, 6)
            local u23 = dot(u1805, "PartyMemberAtEdge_" .. a1.Name, 12, 7)
            u816[a1] = {mark = u15, edge = u23}

            if a1:GetAttribute("Shape") == "car" then
                local UICorner

                for i, j in {u15, u23} do
                    UICorner = j:FindFirstChildOfClass("UICorner")
                    UICorner.CornerRadius = UDim.new(0, 3)
                end
            end

            local v1 = {
                Name = "Glyph",
                BackgroundTransparency = 1,
                TextSize = 14,
                Text = "",
                Size = UDim2.fromScale(1, 1),
                Font = Enum.Font.GothamBlack,
                TextColor3 = Color3.fromRGB(23, 21, 20),
                ZIndex = u15.ZIndex + 1,
            }
            local u68 = Instance.new("TextLabel")

            for k, n in v1 do
                u68[k] = n
            end

            u68.Parent = u15
            ;(a1:GetAttributeChangedSignal("Glyph")):Connect(function() -- Line: 244; upvalues: u68 (val), a1 (val)
                u68.Text = a1:GetAttribute("Glyph") or ""
            end)

            u68.Text = a1:GetAttribute("Glyph") or ""

            if a1:GetAttribute("Shape") == "diamond" then
                local UICorner_2, UIStroke

                for m, i5 in {u15, u23} do
                    i5.Rotation = 45
                    UICorner_2 = i5:FindFirstChildOfClass("UICorner")
                    UICorner_2.CornerRadius = UDim.new(0, 2)
                    UIStroke = i5:FindFirstChildOfClass("UIStroke")
                    UIStroke.Color = Color3.fromRGB(255, 200, 40)
                end
            end

            local function render()
                -- Line: 255
                -- upvalues: a1 (val), u1781 (upval), u15 (val), u23 (val), placeMapPin (upval), u1789 (upval)
                -- upvalues: u1787 (upval)
                local Attribute = a1:GetAttribute("Color") or u1781
                u15.BackgroundColor3 = Attribute
                u23.BackgroundColor3 = Attribute
                local Value = a1.Value

                placeMapPin(u15, u23, ((Vector2.new(Value.X, Value.Z)) - u1789) / u1787)
            end

            a1.Changed:Connect(render)
            ;(a1:GetAttributeChangedSignal("Color")):Connect(render)

            local Attribute = a1:GetAttribute("Color") or u1781
            u15.BackgroundColor3 = Attribute
            u23.BackgroundColor3 = Attribute
            local Value = a1.Value

            placeMapPin(u15, u23, ((Vector2.new(Value.X, Value.Z)) - u1789) / u1787)
        end
    end

    RRPartyPeers.ChildAdded:Connect(add)

    RRPartyPeers.ChildRemoved:Connect(function(a1) -- Line: 266; upvalues: u816 (upval)
        local v1 = u816[a1]

        if v1 then
            v1.mark:Destroy()
            v1.edge:Destroy()

            u816[a1] = nil
        end
    end)

    for i, j in RRPartyPeers:GetChildren() do
        add(j)
    end
end)

task.spawn(function()
    -- Line: 272
    -- upvalues: u815 (val), sprite (val), u1806 (val), u1805 (val), makePinPulse (val), u1803 (val), u1781 (val)
    -- upvalues: placeMapPin (val), u1789 (val), u1787 (val)
    local RRWaypointPeers = script.Parent:WaitForChild("RRWaypointPeers")

    local function add(a1)
        -- Line: 274
        -- upvalues: u815 (upval), sprite (upval), u1806 (upval), u1805 (upval), makePinPulse (upval), u1803 (upval)
        -- upvalues: u1781 (upval), placeMapPin (upval), u1789 (upval), u1787 (upval)
        if a1:IsA("Vector3Value") and not u815[a1] then
            local u15 = sprite(u1806, "PartyWaypoint_" .. a1.Name, "landmark", 34, 6)
            u15.AnchorPoint = Vector2.new(0.5, 1)
            local u28 = sprite(u1805, "PartyWaypointAtEdge_" .. a1.Name, "landmark", 24, 7)
            local v1, v2 = makePinPulse(u15)
            u815[a1] = {mark = u15, edge = u28, pulse = v1, scale = v2}

            if u1803.Visible then
                v1:Play()
            end

            local function render()
                -- Line: 283
                -- upvalues: a1 (val), u1781 (upval), u15 (val), u28 (val), placeMapPin (upval), u1789 (upval)
                -- upvalues: u1787 (upval)
                local Attribute = a1:GetAttribute("Color") or u1781
                u15.ImageColor3 = Attribute
                u28.ImageColor3 = Attribute
                local Value = a1.Value

                placeMapPin(u15, u28, ((Vector2.new(Value.X, Value.Z)) - u1789) / u1787)
            end

            a1.Changed:Connect(render)
            ;(a1:GetAttributeChangedSignal("Color")):Connect(render)

            v2 = a1:GetAttribute("Color") or u1781
            u15.ImageColor3 = v2
            u28.ImageColor3 = v2
            local Value = a1.Value

            placeMapPin(u15, u28, ((Vector2.new(Value.X, Value.Z)) - u1789) / u1787)
        end
    end

    RRWaypointPeers.ChildAdded:Connect(add)

    RRWaypointPeers.ChildRemoved:Connect(function(a1) -- Line: 294; upvalues: u815 (upval)
        local v1 = u815[a1]

        if v1 then
            v1.pulse:Destroy()
            v1.mark:Destroy()
            v1.edge:Destroy()

            u815[a1] = nil
        end
    end)

    for i, j in RRWaypointPeers:GetChildren() do
        add(j)
    end
end)

local function v29(a1) -- Line: 301; upvalues: u807 (ref), u806 (ref), u721 (val), u794 (ref)
    local v1 = u806 or a1
    local Visible = false

    if v1 ~= nil then
        Visible = v1.mark.Visible
    end

    u721.Visible = Visible

    if u721.Visible then
        u721.Text = v1.name
        local coord = v1.coord
        u721.Position = (UDim2.fromScale(coord.X, coord.Y))
            + UDim2.fromOffset(0, u794 * 0.51)
    end
end

local function v30() -- Line: 310; upvalues: u806 (ref), u808 (ref), u1787 (val)
    return u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05
end

local function updateInfo()
    -- Line: 313
    -- upvalues: u579 (val), u806 (ref), MapData (val), u643 (val), u662 (val), u679 (val), u699 (val), u808 (ref)
    -- upvalues: u1787 (val), u562 (val), u810 (ref), u543 (val), u792 (val), u805 (ref), u807 (ref), u721 (val)
    -- upvalues: u794 (ref)
    u579.Visible = u806 ~= nil

    if u806 then
        local v1 = MapData.icons[u806.icon]
        u643.ImageRectOffset = Vector2.new(v1[1], v1[2])
        u643.ImageRectSize = Vector2.new(v1[3], v1[4])
        u662.Text = u806.name
        u679.Text = u806.detail or ""
        u699.Text = if not (u806
            and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05) then
            "Set waypoint"
        else
            "Remove waypoint"
    end

    u562.Visible = u808 ~= nil

    if u810 then
        u543.Text = "A  Place / remove waypoint     •     LT / RT  Zoom     •     B  Close"
    elseif not u792 then
        if not (u805.X < 700) then
            u543.Text = "M   Close       •       Click to mark       •       Drag to pan       •       Scroll to zoom"
        else
            u543.Text = "M   Close    •    Scroll to zoom"
        end
    elseif u792.active() then
        u543.Text = "Tap to mark   ·   Pinch to zoom"
    elseif not (u805.X < 700) then
        u543.Text = "M   Close       •       Click to mark       •       Drag to pan       •       Scroll to zoom"
    else
        u543.Text = "M   Close    •    Scroll to zoom"
    end

    u807 = u807
    local v2 = u806 or u807
    local Visible = false

    if v2 ~= nil then
        Visible = v2.mark.Visible
    end

    u721.Visible = Visible

    if u721.Visible then
        u721.Text = v2.name
        local coord = v2.coord
        u721.Position = (UDim2.fromScale(coord.X, coord.Y))
            + UDim2.fromOffset(0, u794 * 0.51)
    end
end

local function setPin(a1)
    -- Line: 335
    -- upvalues: u808 (ref), u1789 (val), u1787 (val), u806 (ref), LocalPlayer (val), updatePinPosition (val)
    -- upvalues: updateInfo (val)
    u808 = a1
    local v1 = a1 and u1789 + a1 * u1787 or nil
    local v2 = u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05
    local height = v2 and u806.height or nil

    if v1 and not height then
        local LootyMap = workspace:FindFirstChild("LootyMap")
        local v3 = RaycastParams.new()
        v3.FilterType = Enum.RaycastFilterType.Include
        v3.FilterDescendantsInstances = LootyMap and {LootyMap, workspace.Terrain}
            or {workspace.Terrain}
        v3.RespectCanCollide = true
        v2 = workspace:Raycast(Vector3.new(v1.X, 2048, v1.Y), Vector3.new(0, -4096, 0), v3)
        height = v2 and v2.Position.Y or nil
    end

    LocalPlayer:SetAttribute("RRCityWaypointHeight", height)
    LocalPlayer:SetAttribute("RRCityWaypoint", v1)
    updatePinPosition()
    updateInfo()
end

local function v31()
    -- Line: 355
    -- upvalues: LocalPlayer (val), u1789 (val), u1787 (val), u808 (ref), u1803 (val), u305 (val), u306 (val)
    -- upvalues: updatePinPosition (val), updateInfo (val)
    local v1
    local Attribute = LocalPlayer:GetAttribute("RRCityWaypoint")
    local v2 = typeof(Attribute) == "Vector2"
        and ((Vector2.new(Attribute.X, Attribute.Y)) - u1789) / u1787
        or nil

    if not v2 then
        v1 = nil
    else
        local v3 = false

        if 0 <= v2.X then
            v3 = false

            if 0 <= v2.Y then
                v3 = false

                if v2.X <= 1 then
                    v3 = v2.Y <= 1
                end
            end
        end

        v1 = v3 and v2 or nil
    end

    if not v1 or not u1803.Visible then
        u305:Cancel()

        u306.Scale = 1
    else
        u305:Play()
    end

    updatePinPosition()
    updateInfo()
end

;(LocalPlayer:GetAttributeChangedSignal("RRCityWaypoint")):Connect(v31)
v31()

local function nearest(a1) -- Line: 373; upvalues: u794 (ref), u1670 (val), u803 (ref), one (ref)
    local Magnitude
    local v1 = nil
    local v2 = math.max(15, u794 * 0.57)

    for i, j in u1670 do
        if j.mark.Visible then
            Magnitude = (u803 + j.coord * one - a1).Magnitude

            if Magnitude < v2 then
                v1 = j
                v2 = Magnitude
            end
        end
    end

    return v1
end

local function updateTiles()
    -- Line: 384
    -- upvalues: u1803 (val), one (ref), u1760 (val), MapData (val), u803 (ref), u805 (ref), u1721 (val)
    local columns, image, rows, v1, v2, v3, v4, v5, v6, v7
    local Visible = u1803.Visible and 1024 < one.X
    local v8 = nil
    local v9 = nil

    for i, j in u1760, v8, v9 do
        image = j.image
        columns = MapData.tiles.columns
        rows = MapData.tiles.rows
        v7 = math.round(j.col * one.X / columns)
        v1 = math.round(j.row * one.Y / rows)
        v2 = math.round((j.col + 1) * one.X / columns)
        v5 = math.round((j.row + 1) * one.Y / rows)
        v6 = if image.Image == "" then 24 else 96
        v3 = Visible

        if v3 then
            v3 = false
            v4 = u803.X + v2

            if -v6 <= v4 then
                v3 = false
                v4 = u803.Y + v5

                if -v6 <= v4 then
                    v3 = false

                    if u803.X + v7 <= u805.X + v6 then
                        v3 = u803.Y + v1 <= u805.Y + v6
                    end
                end
            end
        end

        if v3 then
            image.Position = UDim2.fromOffset(v7, v1)
            image.Size = UDim2.fromOffset(v2 - v7, v5 - v1)

            if image.Image ~= j.asset then
                image.Image = j.asset
            end
        elseif image.Image ~= "" then
            image.Image = ""
        end

        image.Visible = v3
    end

    if u1803.Visible then
        u1721:update(one, u803, u805)
        return
    end

    u1721:hide()
end

local function fit() -- Line: 409; upvalues: u805 (ref), u1789 (val), u1787 (val)
    local v1 = if not (520 <= u805.Y) then 44 else 69
    local v2 = Vector2.new(u805.X - 18, (math.max(60, u805.Y - v1 - 41)))

    return (math.min(v2.X / 6100, v2.Y / 3140)), (Vector2.new(u805.X / 2, v1 + v2.Y / 2)),
        ((Vector2.new(0, -74)) - u1789) / u1787
end

local function layout()
    -- Line: 416
    -- upvalues: u805 (ref), u1803 (val), fit (val), u1787 (val), u793 (ref), one (ref), u804 (ref), u803 (ref)
    -- upvalues: u1806 (val), u461 (val), MapData (val), u323 (val), u344 (val), u372 (val), u792 (val), u795 (ref)
    -- upvalues: u796 (ref), u794 (ref), u1670 (val), u797 (ref), u313 (val), u807 (ref), u806 (ref), u721 (val)
    -- upvalues: updatePinPosition (val), updateTiles (val)
    u805 = u1803.AbsoluteSize

    if not (u805.X < 1) and not (u805.Y < 1) then
        local Visible, coord, v1
        local v2, v3, v4 = fit()
        local v5 = u1787 * (v2 * u793)
        one = Vector2.new(math.round(v5.X), (math.round(v5.Y)))
        v5 = v3 - v4 * one + u804
        local new_2 = Vector2.new
        local X_2 = one.X
        local v6 = u805.X <= X_2 and math.clamp(v5.X, u805.X - one.X, 0)
            or v3.X - v4.X * one.X
        local Y_2 = one.Y
        u803 = new_2(v6, u805.Y <= Y_2 and math.clamp(v5.Y, u805.Y - one.Y, 0) or v3.Y - v4.Y * one.Y)
        u804 = u803 - v3 + v4 * one
        u803 = Vector2.new(math.round(u803.X), (math.round(u803.Y)))
        local v7 = u803
        u1806.Position = UDim2.fromOffset(v7.X, v7.Y)
        v7 = one
        u1806.Size = UDim2.fromOffset(v7.X, v7.Y)
        u461.Size = UDim2.fromOffset(184, (math.max(60, (math.min(#MapData.legend * 31 + 12, u805.Y - 139)))))
        u323.TextSize = if not (u805.X < 550) then 30 else 24
        u323.Position = UDim2.fromOffset(if not (u805.X < 550) then 21 else 12, 63)
        u344.Position = UDim2.fromOffset(if not (u805.X < 550) then 23 else 14, 51)

        if not (u805.X < 500) then
            u372.Position = UDim2.new(1, -16, 0, 50)
        else
            u372.Position = UDim2.new(1, -8, 0, 12)
        end

        v5 = u792 and u792.active()

        if v5 and 500 <= u805.X then
            u372.Position = UDim2.new(1, -8, 0, 8)
            u323.Position = UDim2.fromOffset(12, 20)
            u344.Position = UDim2.fromOffset(14, 8)
        end

        local Position = u372.Position
        local fromOffset_4 = UDim2.fromOffset
        u461.Position = Position + fromOffset_4(0, if not v5 then 42 else 49)

        if u795 ~= one then
            v6 = u793
            u795 = one
            u796 = v6
            v5 = {}
            u794 = math.round((math.clamp(math.min(u805.X / 33, u805.Y / 21), 25, 42)) * (math.clamp((u793 - 1) * 0.05 + 0.96, 0.96, 1.16)))
            v6 = nil
            v7 = nil

            for i, j in u1670, v6, v7 do
                v1 = u793 + 0.001
                v4 = j.minZoom <= v1
                v3 = j.coord * one

                if v4 then
                    for k, n in v5 do
                        v2 = v3 - n

                        if (math.abs(v2.X)) < u794 * 0.84
                            and (math.abs(v2.Y)) < u794 * 0.79 then
                            v4 = false
                            break
                        end
                    end
                end

                j.mark.Visible = v4

                if u797 ~= u794 then
                    j.mark.Size = UDim2.fromOffset(u794, u794)
                end

                if v4 then
                    table.insert(v5, v3)
                end
            end

            u797 = u794
            u313.Size = UDim2.fromOffset(u794 * 0.8, u794 * 0.8)
            u807 = nil
            v5 = u806 or u807
            Visible = false

            if v5 ~= nil then
                Visible = v5.mark.Visible
            end

            u721.Visible = Visible

            if u721.Visible then
                u721.Text = v5.name
                coord = v5.coord
                u721.Position = (UDim2.fromScale(coord.X, coord.Y))
                    + UDim2.fromOffset(0, u794 * 0.51)
            end
        elseif u796 ~= u793 then
            v6 = u793
            u795 = one
            u796 = v6
            v5 = {}
            u794 = math.round((math.clamp(math.min(u805.X / 33, u805.Y / 21), 25, 42)) * (math.clamp((u793 - 1) * 0.05 + 0.96, 0.96, 1.16)))
            v6 = nil
            v7 = nil

            for m, i5 in u1670, v6, v7 do
                v1 = u793 + 0.001
                v4 = i5.minZoom <= v1
                v3 = i5.coord * one

                if v4 then
                    for i6, i7 in v5 do
                        v2 = v3 - i7

                        if (math.abs(v2.X)) < u794 * 0.84
                            and (math.abs(v2.Y)) < u794 * 0.79 then
                            v4 = false
                            break
                        end
                    end
                end

                i5.mark.Visible = v4

                if u797 ~= u794 then
                    i5.mark.Size = UDim2.fromOffset(u794, u794)
                end

                if v4 then
                    table.insert(v5, v3)
                end
            end

            u797 = u794
            u313.Size = UDim2.fromOffset(u794 * 0.8, u794 * 0.8)
            u807 = nil
            v5 = u806 or u807
            Visible = false

            if v5 ~= nil then
                Visible = v5.mark.Visible
            end

            u721.Visible = Visible

            if u721.Visible then
                u721.Text = v5.name
                coord = v5.coord
                u721.Position = (UDim2.fromScale(coord.X, coord.Y))
                    + UDim2.fromOffset(0, u794 * 0.51)
            end
        end

        updatePinPosition()
        updateTiles()
    end
end

local function zoomAt(a1, a2)
    -- Line: 472
    -- upvalues: fit (val), u793 (ref), u803 (ref), one (ref), u1787 (val), u804 (ref), layout (val)
    local v1, v2, v3 = fit()
    local v4 = math.clamp(u793 * a1, 1, (math.max(6, 0.82 / v1)))

    if (math.abs(u793 - v4)) < 0.0001 then
        return
    end

    local v5 = (a2 - u803) / one
    v4 = u1787 * (v1 * v4)
    u804 = a2 - v2 + (v3 - v5) * v4

    layout()
end

local function selectAt(a1)
    -- Line: 483
    -- upvalues: u270 (val), u808 (ref), u804 (ref), u805 (ref), u803 (ref), one (ref), layout (val), u257 (val)
    -- upvalues: u806 (ref), u1787 (val), LocalPlayer (val), updatePinPosition (val), updateInfo (val), nearest (val)
    -- upvalues: setPin (val)
    local v1, v2, v3

    if u270.Visible
        and u808
        and (a1 - Vector2.new(u270.Position.X.Offset, u270.Position.Y.Offset)).Magnitude
            < 17 then
        u804 = u804 + (u805 / 2 - (u803 + u808 * one))
        layout()

        return
    end

    if u808 and u257.Visible then
        v1 = u803 + u808 * one
        local Y = u257.AbsoluteSize.Y

        if not ((a1 - (v1 - Vector2.new(0, Y * 0.62))).Magnitude < Y * 0.34)
            and not ((a1 - v1).Magnitude <= 6) then
            v1 = nearest(a1)

            if v1 then
                u806 = v1

                if not u806 then
                    return
                end

                setPin(not (u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05) and u806.coord or nil)

                return
            end

            v2 = (a1 - u803) / one
            v3 = false

            if 0 <= v2.X then
                v3 = false

                if 0 <= v2.Y then
                    v3 = false

                    if v2.X <= 1 then
                        v3 = v2.Y <= 1
                    end
                end
            end

            if v3 then
                u806 = nil
                setPin(v2)
            end

            return
        end

        u808 = nil
        LocalPlayer:SetAttribute("RRCityWaypointHeight", u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05 and u806.height or nil)
        LocalPlayer:SetAttribute("RRCityWaypoint", nil)
        updatePinPosition()
        updateInfo()

        return
    end

    v1 = nearest(a1)

    if v1 then
        u806 = v1

        if not u806 then
            return
        end

        setPin(not (u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05) and u806.coord or nil)

        return
    end

    v2 = (a1 - u803) / one
    v3 = false

    if 0 <= v2.X then
        v3 = false

        if 0 <= v2.Y then
            v3 = false

            if v2.X <= 1 then
                v3 = v2.Y <= 1
            end
        end
    end

    if v3 then
        u806 = nil
        setPin(v2)
    end
end

local function updateSelf()
    -- Line: 514
    -- upvalues: LocalPlayer (val), u313 (val), u1789 (val), u1787 (val), MapData (val)
    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

    if not Character then
        u313.Visible = false
        return
    end

    local v1 = ((Vector2.new(Character.Position.X, Character.Position.Z)) - u1789)
        / u1787
    local v2 = false

    if 0 <= v1.X then
        v2 = false

        if 0 <= v1.Y then
            v2 = false

            if v1.X <= 1 then
                v2 = v1.Y <= 1
            end
        end
    end

    u313.Visible = v2
    u313.Position = UDim2.fromScale(v1.X, v1.Y)
    local LookVector = Character.CFrame.LookVector
    u313.Rotation = (math.deg((math.atan2(LookVector.X, -LookVector.Z))))
        + (MapData.headingCorrection or 0)
end

local function updateWanted()
    -- Line: 523
    -- upvalues: Players (val), LocalPlayer (val), u1789 (val), u1787 (val), u315 (val), sprite (val), u1806 (val)
    local Attribute, v1, v2
    local v3 = {}

    for i, j in Players:GetPlayers() do
        Attribute = j:GetAttribute("RRLastSeen")

        if j ~= LocalPlayer then
            v1 = j:GetAttribute("RRWanted") or 0

            if v1 >= 3 and typeof(Attribute) == "Vector3" then
                v1 = ((Vector2.new(Attribute.X, Attribute.Z)) - u1789) / u1787
                v2 = false

                if 0 <= v1.X then
                    v2 = false

                    if 0 <= v1.Y then
                        v2 = false

                        if v1.X <= 1 then
                            v2 = v1.Y <= 1
                        end
                    end
                end

                if v2 then
                    v3[j] = true
                    v2 = u315[j] or sprite(u1806, "MostWanted_" .. j.UserId, "wanted", 32, 6)
                    v2.Position = UDim2.fromScale(v1.X, v1.Y)
                    u315[j] = v2
                end
            end
        end
    end

    for k, n in u315 do
        if not v3[k] then
            n:Destroy()

            u315[k] = nil
        end
    end
end

local u968 = {}

local function updateCopCars()
    -- Line: 545
    -- upvalues: LocalPlayer (val), u1789 (val), u1787 (val), u968 (val), u1806 (val), u1791 (val)
    local RRCopCars = (game:GetService("ReplicatedStorage")):FindFirstChild("RRCopCars")
    local v1 = {}

    if RRCopCars and LocalPlayer:GetAttribute("RRRole") == "Police" then
        local UICorner, UIStroke, v2, v3, v4

        for i, j in RRCopCars:GetChildren() do
            v3 = ((Vector2.new(j.Value.X, j.Value.Z)) - u1789) / u1787
            v4 = false

            if 0 <= v3.X then
                v4 = false

                if 0 <= v3.Y then
                    v4 = false

                    if v3.X <= 1 then
                        v4 = v3.Y <= 1
                    end
                end
            end

            if v4 then
                v1[j] = true
                v4 = u968[j]

                if not v4 then
                    v2 = {
                        BorderSizePixel = 0,
                        ZIndex = 5,
                        Name = "CopCar_" .. j.Name,
                        AnchorPoint = u1791,
                        Size = UDim2.fromOffset(14, 14),
                        BackgroundColor3 = Color3.fromRGB(58, 120, 235),
                    }
                    v4 = Instance.new("Frame")

                    for k, n in v2 do
                        v4[k] = n
                    end

                    v4.Parent = u1806
                    v2 = {CornerRadius = UDim.new(1, 0)}
                    UICorner = Instance.new("UICorner")

                    for m, i5 in v2 do
                        UICorner[m] = i5
                    end

                    UICorner.Parent = v4
                    v2 = {Thickness = 2, Color = Color3.new(1, 1, 1)}
                    UIStroke = Instance.new("UIStroke")

                    for i6, i7 in v2 do
                        UIStroke[i6] = i7
                    end

                    UIStroke.Parent = v4
                    u968[j] = v4
                end

                v4.Position = UDim2.fromScale(v3.X, v3.Y)
            end
        end
    end

    for i8, i9 in u968 do
        if not v1[i8] then
            i9:Destroy()

            u968[i8] = nil
        end
    end
end

local u970 = nil
local u971 = nil
local u972 = nil
local u973 = nil
local u974 = {}
local u975 = nil
local u976 = nil
local u977 = nil

local function anotherModal() -- Line: 574; upvalues: PlayerGui (val), u1805 (val)
    local Parent

    for i, j in PlayerGui:GetDescendants() do
        if j:IsA("GuiButton") and j.Modal and j ~= u1805 then
            Parent = j

            while Parent do
                if Parent == PlayerGui then
                    break
                end

                if Parent:IsA("GuiObject") and not Parent.Visible then
                    break
                end

                if Parent:IsA("LayerCollector") and not Parent.Enabled then
                    break
                end

                Parent = Parent.Parent
            end

            if Parent == PlayerGui then
                return true
            end
        end
    end

    return false
end

local setOpen = nil
local v32 = Instance.new("BindableEvent")
v32.Name = "RRShowOnMap"

v32.Event:Connect(function() -- Line: 591; upvalues: setOpen (ref)
    task.defer(function() -- Line: 591; upvalues: setOpen (upval)
        setOpen(true)
    end)
end)

v32.Parent = script

function setOpen(a1)
    -- Line: 594
    -- upvalues: u1803 (val), LocalPlayer (val), GuiService (val), UserInputService (val), anotherModal (val)
    -- upvalues: u808 (ref), u305 (val), u306 (val), u815 (val), u810 (ref), u743 (val), layout (val), updateSelf (val)
    -- upvalues: updateWanted (val), updateCopCars (val), updateInfo (val), u977 (ref), RunService (val), u809 (ref)
    -- upvalues: u804 (ref), u805 (ref), nearest (val), u807 (ref), u806 (ref), u721 (val), u794 (ref), u461 (val)
    -- upvalues: u970 (ref), u974 (val), u976 (ref), u975 (ref), zero (val), updateTiles (val)
    local Visible, coord, u75, u76, v1, v2

    if a1 == u1803.Visible then
        return
    end

    if not a1 then
        u1803.Visible = a1

        if not a1 or not u808 then
            u305:Cancel()

            u306.Scale = 1
        else
            u305:Play()
        end

        for k, n in u815 do
            if not a1 then
                n.pulse:Cancel()

                n.scale.Scale = 1
            else
                n.pulse:Play()
            end
        end

        LocalPlayer:SetAttribute("RRCityMapOpen", a1 or nil)

        if a1 then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = true
            u810 = UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad"
            u743.Visible = u810

            layout()
            updateSelf()
            updateWanted()
            updateCopCars()
            updateInfo()

            u75 = 0
            u76 = 0
            u977 = RunService.Heartbeat:Connect(function(a1)
                -- Line: 610
                -- upvalues: u75 (ref), u76 (ref), updateSelf (upval), updateWanted (upval), updateCopCars (upval)
                -- upvalues: u810 (upval), u809 (upval), u804 (upval), u805 (upval), layout (upval), nearest (upval)
                -- upvalues: u807 (upval), u806 (upval), u721 (upval), u794 (upval)
                u75 = u75 + a1
                u76 = u76 + a1

                if u75 >= 0.05 then
                    updateSelf()

                    u75 = 0
                end

                if u76 >= 0.5 then
                    updateWanted()
                    updateCopCars()

                    u76 = 0
                end

                if u810 and 0.13 < u809.Magnitude then
                    u804 = u804
                        - Vector2.new(u809.X, -u809.Y) * a1
                            * math.min(u805.X, u805.Y)
                            * 0.8
                    layout()

                    u807 = nearest(u805 / 2)
                    local v1 = u806 or u807
                    local v2 = u721
                    local Visible = false

                    if v1 ~= nil then
                        Visible = v1.mark.Visible
                    end

                    v2.Visible = Visible

                    if u721.Visible then
                        u721.Text = v1.name
                        v2 = u721
                        local coord = v1.coord
                        v2.Position = (UDim2.fromScale(coord.X, coord.Y))
                            + UDim2.fromOffset(0, u794 * 0.51)
                    end
                end
            end)

            return
        end

        if u977 then
            u977:Disconnect()

            u977 = nil
        end

        u461.Visible = false
        u806 = nil
        u807 = nil
        v1 = u806 or u807
        v2 = u721
        Visible = false

        if v1 ~= nil then
            Visible = v1.mark.Visible
        end

        v2.Visible = Visible

        if u721.Visible then
            u721.Text = v1.name
            v2 = u721
            coord = v1.coord
            v2.Position = (UDim2.fromScale(coord.X, coord.Y))
                + UDim2.fromOffset(0, u794 * 0.51)
        end

        u970 = nil
        table.clear(u974)

        u976 = nil
        u975 = nil
        u809 = zero

        updateTiles()

        return
    end

    if not LocalPlayer:GetAttribute("RRMenuOpen")
        and not GuiService.MenuIsOpen
        and not UserInputService:GetFocusedTextBox()
        and not anotherModal() then
        u1803.Visible = a1

        if not a1 or not u808 then
            u305:Cancel()

            u306.Scale = 1
        else
            u305:Play()
        end

        for i, j in u815 do
            if not a1 then
                j.pulse:Cancel()

                j.scale.Scale = 1
            else
                j.pulse:Play()
            end
        end

        LocalPlayer:SetAttribute("RRCityMapOpen", a1 or nil)

        if a1 then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = true
            u810 = UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad"
            u743.Visible = u810

            layout()
            updateSelf()
            updateWanted()
            updateCopCars()
            updateInfo()

            u75 = 0
            u76 = 0
            u977 = RunService.Heartbeat:Connect(function(a1)
                -- Line: 610
                -- upvalues: u75 (ref), u76 (ref), updateSelf (upval), updateWanted (upval), updateCopCars (upval)
                -- upvalues: u810 (upval), u809 (upval), u804 (upval), u805 (upval), layout (upval), nearest (upval)
                -- upvalues: u807 (upval), u806 (upval), u721 (upval), u794 (upval)
                u75 = u75 + a1
                u76 = u76 + a1

                if u75 >= 0.05 then
                    updateSelf()

                    u75 = 0
                end

                if u76 >= 0.5 then
                    updateWanted()
                    updateCopCars()

                    u76 = 0
                end

                if u810 and 0.13 < u809.Magnitude then
                    u804 = u804
                        - Vector2.new(u809.X, -u809.Y) * a1
                            * math.min(u805.X, u805.Y)
                            * 0.8
                    layout()

                    u807 = nearest(u805 / 2)
                    local v1 = u806 or u807
                    local v2 = u721
                    local Visible = false

                    if v1 ~= nil then
                        Visible = v1.mark.Visible
                    end

                    v2.Visible = Visible

                    if u721.Visible then
                        u721.Text = v1.name
                        v2 = u721
                        local coord = v1.coord
                        v2.Position = (UDim2.fromScale(coord.X, coord.Y))
                            + UDim2.fromOffset(0, u794 * 0.51)
                    end
                end
            end)

            return
        end

        if u977 then
            u977:Disconnect()

            u977 = nil
        end

        u461.Visible = false
        u806 = nil
        u807 = nil
        v1 = u806 or u807
        v2 = u721
        Visible = false

        if v1 ~= nil then
            Visible = v1.mark.Visible
        end

        v2.Visible = Visible

        if u721.Visible then
            u721.Text = v1.name
            v2 = u721
            coord = v1.coord
            v2.Position = (UDim2.fromScale(coord.X, coord.Y))
                + UDim2.fromOffset(0, u794 * 0.51)
        end

        u970 = nil
        table.clear(u974)

        u976 = nil
        u975 = nil
        u809 = zero

        updateTiles()
    end
end

function v32(a1) -- Line: 626; upvalues: u1803 (val)
    return (Vector2.new(a1.Position.X, a1.Position.Y)) - u1803.AbsolutePosition
end

local function v33(a1, a2) -- Line: 629; upvalues: u1803 (val)
    if not a1.Visible then
        return false
    end

    local v1 = a2 - (a1.AbsolutePosition - u1803.AbsolutePosition)
    local v2 = false

    if 0 <= v1.X then
        v2 = false

        if 0 <= v1.Y then
            v2 = false

            if v1.X <= a1.AbsoluteSize.X then
                v2 = v1.Y <= a1.AbsoluteSize.Y
            end
        end
    end

    return v2
end

local function v34(a1) -- Line: 634; upvalues: u510 (val), u1803 (val), u579 (val), u461 (val), u372 (val)
    local v1, v2

    if u510.Visible then
        v2 = a1 - (u510.AbsolutePosition - u1803.AbsolutePosition)
        v1 = false

        if 0 <= v2.X then
            v1 = false

            if 0 <= v2.Y then
                v1 = false

                if v2.X <= u510.AbsoluteSize.X then
                    v1 = v2.Y <= u510.AbsoluteSize.Y
                end
            end
        end
    else
        v1 = false
    end

    if not v1 then
        if u579.Visible then
            v2 = a1 - (u579.AbsolutePosition - u1803.AbsolutePosition)
            v1 = false

            if 0 <= v2.X then
                v1 = false

                if 0 <= v2.Y then
                    v1 = false

                    if v2.X <= u579.AbsoluteSize.X then
                        v1 = v2.Y <= u579.AbsoluteSize.Y
                    end
                end
            end
        else
            v1 = false
        end

        if not v1 then
            if u461.Visible then
                v2 = a1 - (u461.AbsolutePosition - u1803.AbsolutePosition)
                v1 = false

                if 0 <= v2.X then
                    v1 = false

                    if 0 <= v2.Y then
                        v1 = false

                        if v2.X <= u461.AbsoluteSize.X then
                            v1 = v2.Y <= u461.AbsoluteSize.Y
                        end
                    end
                end
            else
                v1 = false
            end

            if not v1 then
                if not u372.Visible then
                    return false
                end

                v2 = a1 - (u372.AbsolutePosition - u1803.AbsolutePosition)
                v1 = false

                if 0 <= v2.X then
                    v1 = false

                    if 0 <= v2.Y then
                        v1 = false

                        if v2.X <= u372.AbsoluteSize.X then
                            v1 = v2.Y <= u372.AbsoluteSize.Y
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function touchPair() -- Line: 637; upvalues: u974 (val)
    local v1 = nil
    local v2 = nil

    for i, j in u974 do
        if v1 then
            v2 = j
            break
        else
            v1 = j
        end
    end

    if v1 and v2 then
        return (math.max(5, (v2 - v1).Magnitude)), (v1 + v2) / 2
    end
end

u1805.InputBegan:Connect(function(a1)
    -- Line: 644
    -- upvalues: u1803 (val), u510 (val), u579 (val), u461 (val), u372 (val), u806 (ref), u808 (ref), u1787 (val)
    -- upvalues: LocalPlayer (val), updatePinPosition (val), updateInfo (val), u974 (val), touchPair (val), u975 (ref)
    -- upvalues: u976 (ref), u973 (ref), u970 (ref), u971 (ref), u972 (ref), u804 (ref)
    local v1, v2
    local UserInputType = a1.UserInputType
    local v3 = (Vector2.new(a1.Position.X, a1.Position.Y))
        - u1803.AbsolutePosition

    if u510.Visible then
        v2 = v3 - (u510.AbsolutePosition - u1803.AbsolutePosition)
        v1 = false

        if 0 <= v2.X then
            v1 = false

            if 0 <= v2.Y then
                v1 = false

                if v2.X <= u510.AbsoluteSize.X then
                    v1 = v2.Y <= u510.AbsoluteSize.Y
                end
            end
        end
    else
        v1 = false
    end

    if not v1 then
        if u579.Visible then
            v2 = v3 - (u579.AbsolutePosition - u1803.AbsolutePosition)
            v1 = false

            if 0 <= v2.X then
                v1 = false

                if 0 <= v2.Y then
                    v1 = false

                    if v2.X <= u579.AbsoluteSize.X then
                        v1 = v2.Y <= u579.AbsoluteSize.Y
                    end
                end
            end
        else
            v1 = false
        end

        if not v1 then
            if u461.Visible then
                v2 = v3 - (u461.AbsolutePosition - u1803.AbsolutePosition)
                v1 = false

                if 0 <= v2.X then
                    v1 = false

                    if 0 <= v2.Y then
                        v1 = false

                        if v2.X <= u461.AbsoluteSize.X then
                            v1 = v2.Y <= u461.AbsoluteSize.Y
                        end
                    end
                end
            else
                v1 = false
            end

            if not v1 then
                if u372.Visible then
                    v2 = v3 - (u372.AbsolutePosition - u1803.AbsolutePosition)
                    v1 = false

                    if 0 <= v2.X then
                        v1 = false

                        if 0 <= v2.Y then
                            v1 = false

                            if v2.X <= u372.AbsoluteSize.X then
                                v1 = v2.Y <= u372.AbsoluteSize.Y
                            end
                        end
                    end
                else
                    v1 = false
                end
            end
        end
    end

    if v1 then
        return
    end

    if UserInputType == Enum.UserInputType.MouseButton2 then
        u806 = nil
        u808 = nil

        LocalPlayer:SetAttribute("RRCityWaypointHeight", u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05 and u806.height or nil)
        LocalPlayer:SetAttribute("RRCityWaypoint", nil)
        updatePinPosition()
        updateInfo()

        return
    end

    if UserInputType ~= Enum.UserInputType.MouseButton1
        and UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    if UserInputType == Enum.UserInputType.Touch then
        local v4
        u974[a1] = v3
        v1, v4 = touchPair()

        if v1 then
            u975 = v1
            u976 = v4
            u973 = true
            u970 = nil

            return
        end
    end

    if not u970 then
        u970 = a1
        u971 = v3
        u972 = u804
        u973 = false
    end
end)

UserInputService.InputChanged:Connect(function(a1)
    -- Line: 657
    -- upvalues: u1803 (val), u510 (val), u579 (val), u461 (val), u372 (val), fit (val), u793 (ref), u803 (ref)
    -- upvalues: one (ref), u1787 (val), u804 (ref), layout (val), u974 (val), touchPair (val), u975 (ref), u976 (ref)
    -- upvalues: u970 (ref), u807 (ref), u806 (ref), u721 (val), u794 (ref), nearest (val), u971 (ref), u973 (ref)
    -- upvalues: u972 (ref)
    local v1, v2, v3, v4, v5, v6

    if not u1803.Visible then
        return
    end

    local UserInputType = a1.UserInputType
    local v7 = (Vector2.new(a1.Position.X, a1.Position.Y))
        - u1803.AbsolutePosition

    if UserInputType == Enum.UserInputType.MouseWheel then
        if u510.Visible then
            v3 = v7 - (u510.AbsolutePosition - u1803.AbsolutePosition)
            v1 = false

            if 0 <= v3.X then
                v1 = false

                if 0 <= v3.Y then
                    v1 = false

                    if v3.X <= u510.AbsoluteSize.X then
                        v1 = v3.Y <= u510.AbsoluteSize.Y
                    end
                end
            end
        else
            v1 = false
        end

        if not v1 then
            if u579.Visible then
                v3 = v7 - (u579.AbsolutePosition - u1803.AbsolutePosition)
                v1 = false

                if 0 <= v3.X then
                    v1 = false

                    if 0 <= v3.Y then
                        v1 = false

                        if v3.X <= u579.AbsoluteSize.X then
                            v1 = v3.Y <= u579.AbsoluteSize.Y
                        end
                    end
                end
            else
                v1 = false
            end

            if not v1 then
                if u461.Visible then
                    v3 = v7 - (u461.AbsolutePosition - u1803.AbsolutePosition)
                    v1 = false

                    if 0 <= v3.X then
                        v1 = false

                        if 0 <= v3.Y then
                            v1 = false

                            if v3.X <= u461.AbsoluteSize.X then
                                v1 = v3.Y <= u461.AbsoluteSize.Y
                            end
                        end
                    end
                else
                    v1 = false
                end

                if not v1 then
                    if u372.Visible then
                        v3 = v7 - (u372.AbsolutePosition - u1803.AbsolutePosition)
                        v1 = false

                        if 0 <= v3.X then
                            v1 = false

                            if 0 <= v3.Y then
                                v1 = false

                                if v3.X <= u372.AbsoluteSize.X then
                                    v1 = v3.Y <= u372.AbsoluteSize.Y
                                end
                            end
                        end
                    else
                        v1 = false
                    end
                end
            end
        end

        if not v1 then
            v1 = 1.26 ^ a1.Position.Z
            v2, v3, v4 = fit()
            v5 = math.clamp(u793 * v1, 1, (math.max(6, 0.82 / v2)))

            if (math.abs(u793 - v5)) < 0.0001 then
                return
            end

            v6 = (v7 - u803) / one
            v5 = u1787 * (v2 * v5)
            u804 = v7 - v3 + (v4 - v6) * v5

            layout()
        end

        return
    end

    if UserInputType == Enum.UserInputType.Touch and u974[a1] then
        u974[a1] = v7
        v1, v2 = touchPair()

        if v1 and u975 then
            local v8
            v3 = v1 / u975
            v4 = u976
            v5, v6, v8 = fit()
            local v9 = math.clamp(u793 * v3, 1, (math.max(6, 0.82 / v5)))
            local v10 = math.abs(u793 - v9)

            if not (v10 < 0.0001) then
                v10 = (v4 - u803) / one
                v9 = u1787 * (v5 * v9)
                u804 = v4 - v6 + (v8 - v10) * v9

                layout()
            end

            u804 = u804 + (v2 - u976)
            layout()

            u975 = v1
            u976 = v2

            return
        end
    end

    if u970 then
        local Visible_3, coord_3, v11

        if a1 ~= u970 then
            if UserInputType == Enum.UserInputType.MouseMovement
                and u970.UserInputType == Enum.UserInputType.MouseButton1 then
                v11 = v7 - u971

                if 5 <= v11.Magnitude then
                    u973 = true
                end

                if u973 then
                    u804 = u972 + v11
                    layout()

                    u807 = nil
                    v7 = u806 or u807
                    Visible_3 = false

                    if v7 ~= nil then
                        Visible_3 = v7.mark.Visible
                    end

                    u721.Visible = Visible_3

                    if u721.Visible then
                        u721.Text = v7.name
                        coord_3 = v7.coord
                        u721.Position = (UDim2.fromScale(coord_3.X, coord_3.Y))
                            + UDim2.fromOffset(0, u794 * 0.51)
                    end
                end

                return
            end

            return
        end

        v11 = v7 - u971

        if 5 <= v11.Magnitude then
            u973 = true
        end

        if u973 then
            u804 = u972 + v11
            layout()

            u807 = nil
            v7 = u806 or u807
            Visible_3 = false

            if v7 ~= nil then
                Visible_3 = v7.mark.Visible
            end

            u721.Visible = Visible_3

            if u721.Visible then
                u721.Text = v7.name
                coord_3 = v7.coord
                u721.Position = (UDim2.fromScale(coord_3.X, coord_3.Y))
                    + UDim2.fromOffset(0, u794 * 0.51)
            end
        end

        return
    end

    if UserInputType == Enum.UserInputType.MouseMovement then
        if u510.Visible then
            v3 = v7 - (u510.AbsolutePosition - u1803.AbsolutePosition)
            v1 = false

            if 0 <= v3.X then
                v1 = false

                if 0 <= v3.Y then
                    v1 = false

                    if v3.X <= u510.AbsoluteSize.X then
                        v1 = v3.Y <= u510.AbsoluteSize.Y
                    end
                end
            end
        else
            v1 = false
        end

        if not v1 then
            if u579.Visible then
                v3 = v7 - (u579.AbsolutePosition - u1803.AbsolutePosition)
                v1 = false

                if 0 <= v3.X then
                    v1 = false

                    if 0 <= v3.Y then
                        v1 = false

                        if v3.X <= u579.AbsoluteSize.X then
                            v1 = v3.Y <= u579.AbsoluteSize.Y
                        end
                    end
                end
            else
                v1 = false
            end

            if not v1 then
                if u461.Visible then
                    v3 = v7 - (u461.AbsolutePosition - u1803.AbsolutePosition)
                    v1 = false

                    if 0 <= v3.X then
                        v1 = false

                        if 0 <= v3.Y then
                            v1 = false

                            if v3.X <= u461.AbsoluteSize.X then
                                v1 = v3.Y <= u461.AbsoluteSize.Y
                            end
                        end
                    end
                else
                    v1 = false
                end

                if not v1 then
                    if u372.Visible then
                        v3 = v7 - (u372.AbsolutePosition - u1803.AbsolutePosition)
                        v1 = false

                        if 0 <= v3.X then
                            v1 = false

                            if 0 <= v3.Y then
                                v1 = false

                                if v3.X <= u372.AbsoluteSize.X then
                                    v1 = v3.Y <= u372.AbsoluteSize.Y
                                end
                            end
                        end
                    else
                        v1 = false
                    end
                end
            end
        end

        if not v1 then
            u807 = nearest(v7)
            v2 = u806 or u807
            local Visible_2 = false

            if v2 ~= nil then
                Visible_2 = v2.mark.Visible
            end

            u721.Visible = Visible_2

            if u721.Visible then
                u721.Text = v2.name
                local coord_2 = v2.coord
                u721.Position = (UDim2.fromScale(coord_2.X, coord_2.Y))
                    + UDim2.fromOffset(0, u794 * 0.51)
            end
        else
            u807 = nil
            v1 = u806 or u807
            local Visible = false

            if v1 ~= nil then
                Visible = v1.mark.Visible
            end

            u721.Visible = Visible

            if u721.Visible then
                u721.Text = v1.name
                local coord = v1.coord
                u721.Position = (UDim2.fromScale(coord.X, coord.Y))
                    + UDim2.fromOffset(0, u794 * 0.51)
            end
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 686
    -- upvalues: u974 (val), u975 (ref), u976 (ref), touchPair (val), u970 (ref), u971 (ref), u972 (ref), u804 (ref)
    -- upvalues: u973 (ref), u1803 (val), u510 (val), u579 (val), u461 (val), u372 (val), selectAt (val)
    local v1, v2

    if u974[a1] then
        u974[a1] = nil

        if u975 then
            v1, v2 = touchPair()
            u976 = v2

            if not v1 then
                for i, j in u974 do
                    u970 = i
                    u971 = j
                    u972 = u804
                    u973 = true

                    return
                end
            end

            return
        end
    end

    if u970 == a1 then
        v1 = (Vector2.new(a1.Position.X, a1.Position.Y))
            - u1803.AbsolutePosition

        if not u973 and u1803.Visible then
            local v3

            if u510.Visible then
                v3 = v1 - (u510.AbsolutePosition - u1803.AbsolutePosition)
                v2 = false

                if 0 <= v3.X then
                    v2 = false

                    if 0 <= v3.Y then
                        v2 = false

                        if v3.X <= u510.AbsoluteSize.X then
                            v2 = v3.Y <= u510.AbsoluteSize.Y
                        end
                    end
                end
            else
                v2 = false
            end

            if not v2 then
                if u579.Visible then
                    v3 = v1 - (u579.AbsolutePosition - u1803.AbsolutePosition)
                    v2 = false

                    if 0 <= v3.X then
                        v2 = false

                        if 0 <= v3.Y then
                            v2 = false

                            if v3.X <= u579.AbsoluteSize.X then
                                v2 = v3.Y <= u579.AbsoluteSize.Y
                            end
                        end
                    end
                else
                    v2 = false
                end

                if not v2 then
                    if u461.Visible then
                        v3 = v1 - (u461.AbsolutePosition - u1803.AbsolutePosition)
                        v2 = false

                        if 0 <= v3.X then
                            v2 = false

                            if 0 <= v3.Y then
                                v2 = false

                                if v3.X <= u461.AbsoluteSize.X then
                                    v2 = v3.Y <= u461.AbsoluteSize.Y
                                end
                            end
                        end
                    else
                        v2 = false
                    end

                    if not v2 then
                        if u372.Visible then
                            v3 = v1 - (u372.AbsolutePosition - u1803.AbsolutePosition)
                            v2 = false

                            if 0 <= v3.X then
                                v2 = false

                                if 0 <= v3.Y then
                                    v2 = false

                                    if v3.X <= u372.AbsoluteSize.X then
                                        v2 = v3.Y <= u372.AbsoluteSize.Y
                                    end
                                end
                            end
                        else
                            v2 = false
                        end
                    end
                end
            end

            if not v2 then
                selectAt(v1)
            end
        end

        u970 = nil
    end
end)

UserInputService.LastInputTypeChanged:Connect(function(a1)
    -- Line: 703
    -- upvalues: u1803 (val), u810 (ref), u743 (val), u809 (ref), zero (val), updateInfo (val)
    if not u1803.Visible then
        return
    end

    local v1 = a1.Name:sub(1, 7) == "Gamepad"

    if u810 ~= v1 then
        u810 = v1
        u743.Visible = v1
        u809 = zero

        updateInfo()
    end
end)

local v35 = Enum.KeyCode.M
local Escape = Enum.KeyCode.Escape
local Equals = Enum.KeyCode.Equals
local Minus = Enum.KeyCode.Minus
local KeypadPlus = Enum.KeyCode.KeypadPlus
local KeypadMinus = Enum.KeyCode.KeypadMinus
local Return = Enum.KeyCode.Return
local Tab = Enum.KeyCode.Tab
local G = Enum.KeyCode.G
local E = Enum.KeyCode.E
local B = Enum.KeyCode.B
local L = Enum.KeyCode.L
local O = Enum.KeyCode.O
local R = Enum.KeyCode.R
local One = Enum.KeyCode.One
local Two = Enum.KeyCode.Two
local ButtonSelect = Enum.KeyCode.ButtonSelect
local ButtonB = Enum.KeyCode.ButtonB
local ButtonA = Enum.KeyCode.ButtonA
local ButtonY = Enum.KeyCode.ButtonY
local Thumbstick1 = Enum.KeyCode.Thumbstick1
local ButtonL2 = Enum.KeyCode.ButtonL2
local ButtonR2 = Enum.KeyCode.ButtonR2

v12:BindActionAtPriority(
    "RRCityNavigation",
    function(a1, a2, a3)
        -- Line: 708
        -- upvalues: u1803 (val), UserInputService (val), GuiService (val), LocalPlayer (val), u809 (ref), zero (val)
        -- upvalues: setOpen (ref), u461 (val), selectAt (val), u805 (ref), u806 (ref), setPin (val), u808 (ref)
        -- upvalues: u1787 (val), fit (val), u793 (ref), u803 (ref), one (ref), u804 (ref), layout (val)
        local v1, v2, v3, v4, v5, v6
        local KeyCode = a3.KeyCode
        local v7 = true

        if KeyCode ~= Enum.KeyCode.M then
            v7 = KeyCode == Enum.KeyCode.ButtonSelect
        end

        if not u1803.Visible and not v7 then
            return Enum.ContextActionResult.Pass
        end

        if u1803.Visible then
            if KeyCode == Enum.KeyCode.Thumbstick1 then
                u809 = not (a2 ~= Enum.UserInputState.End) and zero
                    or Vector2.new(a3.Position.X, a3.Position.Y)
            elseif a2 == Enum.UserInputState.Begin then
                if v7 then
                    setOpen(not u1803.Visible)
                elseif KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
                    setOpen(false)
                elseif KeyCode == Enum.KeyCode.ButtonY then
                    u461.Visible = not u461.Visible
                elseif KeyCode == Enum.KeyCode.ButtonA then
                    selectAt(u805 / 2)
                elseif KeyCode ~= Enum.KeyCode.Return then
                    if KeyCode == Enum.KeyCode.Equals
                        or KeyCode == Enum.KeyCode.KeypadPlus
                        or KeyCode == Enum.KeyCode.ButtonR2 then
                        v2 = u805 / 2
                        v3, v4, v5 = fit()
                        v6 = math.clamp(u793 * 1.3, 1, (math.max(6, 0.82 / v3)))
                        v1 = math.abs(u793 - v6)

                        if not (v1 < 0.0001) then
                            v1 = (v2 - u803) / one
                            v6 = u1787 * (v3 * v6)
                            u804 = v2 - v4 + (v5 - v1) * v6

                            layout()
                        end
                    elseif KeyCode == Enum.KeyCode.Minus
                        or KeyCode == Enum.KeyCode.KeypadMinus
                        or KeyCode == Enum.KeyCode.ButtonL2 then
                        v2 = u805 / 2
                        v3, v4, v5 = fit()
                        v6 = math.clamp(u793 * 0.7692307692307692, 1, (math.max(6, 0.82 / v3)))
                        v1 = math.abs(u793 - v6)

                        if not (v1 < 0.0001) then
                            v1 = (v2 - u803) / one
                            v6 = u1787 * (v3 * v6)
                            u804 = v2 - v4 + (v5 - v1) * v6

                            layout()
                        end
                    end
                elseif u806 then
                    setPin(not (u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05) and u806.coord or nil)
                end
            end

            return Enum.ContextActionResult.Sink
        end

        if not UserInputService:GetFocusedTextBox()
            and not GuiService.MenuIsOpen
            and not LocalPlayer:GetAttribute("RRMenuOpen") then
            if KeyCode == Enum.KeyCode.Thumbstick1 then
                u809 = not (a2 ~= Enum.UserInputState.End) and zero
                    or Vector2.new(a3.Position.X, a3.Position.Y)
            elseif a2 == Enum.UserInputState.Begin then
                if v7 then
                    setOpen(not u1803.Visible)
                elseif KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
                    setOpen(false)
                elseif KeyCode == Enum.KeyCode.ButtonY then
                    u461.Visible = not u461.Visible
                elseif KeyCode == Enum.KeyCode.ButtonA then
                    selectAt(u805 / 2)
                elseif KeyCode ~= Enum.KeyCode.Return then
                    if KeyCode == Enum.KeyCode.Equals
                        or KeyCode == Enum.KeyCode.KeypadPlus
                        or KeyCode == Enum.KeyCode.ButtonR2 then
                        v2 = u805 / 2
                        v3, v4, v5 = fit()
                        v6 = math.clamp(u793 * 1.3, 1, (math.max(6, 0.82 / v3)))
                        v1 = math.abs(u793 - v6)

                        if not (v1 < 0.0001) then
                            v1 = (v2 - u803) / one
                            v6 = u1787 * (v3 * v6)
                            u804 = v2 - v4 + (v5 - v1) * v6

                            layout()
                        end
                    elseif KeyCode == Enum.KeyCode.Minus
                        or KeyCode == Enum.KeyCode.KeypadMinus
                        or KeyCode == Enum.KeyCode.ButtonL2 then
                        v2 = u805 / 2
                        v3, v4, v5 = fit()
                        v6 = math.clamp(u793 * 0.7692307692307692, 1, (math.max(6, 0.82 / v3)))
                        v1 = math.abs(u793 - v6)

                        if not (v1 < 0.0001) then
                            v1 = (v2 - u803) / one
                            v6 = u1787 * (v3 * v6)
                            u804 = v2 - v4 + (v5 - v1) * v6

                            layout()
                        end
                    end
                elseif u806 then
                    setPin(not (u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05) and u806.coord or nil)
                end
            end

            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end,
    false,
    4000,
    v35,
    Escape,
    Equals,
    Minus,
    KeypadPlus,
    KeypadMinus,
    Return,
    Tab,
    G,
    E,
    B,
    L,
    O,
    R,
    One,
    Two,
    ButtonSelect,
    ButtonB,
    ButtonA,
    ButtonY,
    Thumbstick1,
    ButtonL2,
    ButtonR2
)

u429.Activated:Connect(function() -- Line: 731; upvalues: u461 (val)
    u461.Visible = not u461.Visible
end)

u436.Activated:Connect(function() -- Line: 732; upvalues: setOpen (ref)
    setOpen(false)
end)

u422.Activated:Connect(function()
    -- Line: 733
    -- upvalues: u805 (ref), fit (val), u793 (ref), u803 (ref), one (ref), u1787 (val), u804 (ref), layout (val)
    local v1 = u805 / 2
    local v2, v3, v4 = fit()
    local v5 = math.clamp(u793 * 1.3, 1, (math.max(6, 0.82 / v2)))

    if (math.abs(u793 - v5)) < 0.0001 then
        return
    end

    local v6 = (v1 - u803) / one
    v5 = u1787 * (v2 * v5)
    u804 = v1 - v3 + (v4 - v6) * v5

    layout()
end)

u415.Activated:Connect(function()
    -- Line: 734
    -- upvalues: u805 (ref), fit (val), u793 (ref), u803 (ref), one (ref), u1787 (val), u804 (ref), layout (val)
    local v1 = u805 / 2
    local v2, v3, v4 = fit()
    local v5 = math.clamp(u793 * 0.7692307692307692, 1, (math.max(6, 0.82 / v2)))

    if (math.abs(u793 - v5)) < 0.0001 then
        return
    end

    local v6 = (v1 - u803) / one
    v5 = u1787 * (v2 * v5)
    u804 = v1 - v3 + (v4 - v6) * v5

    layout()
end)

u699.Activated:Connect(function() -- Line: 370; upvalues: u806 (ref), setPin (val), u808 (ref), u1787 (val)
    if u806 then
        setPin(not (u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05) and u806.coord or nil)
    end
end)

u562.Activated:Connect(function()
    -- Line: 736
    -- upvalues: u808 (ref), u806 (ref), u1787 (val), LocalPlayer (val), updatePinPosition (val), updateInfo (val)
    u808 = nil
    LocalPlayer:SetAttribute("RRCityWaypointHeight", u806 and u808 and ((u806.coord - u808) * u1787).Magnitude < 0.05 and u806.height or nil)
    LocalPlayer:SetAttribute("RRCityWaypoint", nil)
    updatePinPosition()
    updateInfo()
end)

if u792 then
    u792.Map.Event:Connect(function() -- Line: 738; upvalues: u792 (val), setOpen (ref)
        if u792.active() then
            setOpen(true)
        end
    end)

    local v36 = {
        Name = "RRCityMapBackdrop",
        ResetOnSpawn = false,
        Enabled = false,
        DisplayOrder = u1801.DisplayOrder - 1,
        ScreenInsets = Enum.ScreenInsets.None,
        SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
    }
    local u1136 = Instance.new("ScreenGui")

    for i34, i35 in v36 do
        u1136[i34] = i35
    end

    u1136.Parent = PlayerGui
    v36 = Instance.new("Frame")

    for i36, i37 in {Name = "Water", BorderSizePixel = 0, BackgroundColor3 = v14} do
        v36[i36] = i37
    end

    v36.Parent = u1136
    v36.Size = UDim2.fromScale(1, 1)

    ;(u1803:GetPropertyChangedSignal("Visible")):Connect(function()
        -- Line: 742
        -- upvalues: u1136 (val), u792 (val), u1803 (val)
        local Visible = u792.active() and u1803.Visible
        u1136.Enabled = Visible
    end)

    function v36()
        -- Line: 744
        -- upvalues: u792 (val), u1801 (val), u1136 (val), u1803 (val), u415 (val), u422 (val), u429 (val), u436 (val)
        -- upvalues: u562 (val), u372 (val), u510 (val), u579 (val), u699 (val), layout (val), updateInfo (val)
        local v1 = u792.active()
        u1801.ScreenInsets = v1 and Enum.ScreenInsets.CoreUISafeInsets
            or Enum.ScreenInsets.None
        local Visible = u792.active() and u1803.Visible
        u1136.Enabled = Visible
        local v2 = if not v1 then 36 else 44
        local v3 = {{u415, 35}, {u422, 35}, {u429, 72}, {u436, 62}, {u562, 124}}
        local v4 = nil
        local v5 = nil

        for i, j in v3, v4, v5 do
            j[1].Size = UDim2.fromOffset(v1 and math.max(44, j[2]) or j[2], v2)
        end

        u372.Size = UDim2.fromOffset(if not v1 then 230 else 234, v2)
        u510.Size = UDim2.new(1, 0, 0, if not v1 then 37 else 46)
        u579.Size = UDim2.fromOffset(278, if not v1 then 108 else 128)
        u579.Position = UDim2.new(0, 16, 1, if not v1 then -47 else -52)
        u699.Size = UDim2.new(1, -22, 0, if not v1 then 26 else 44)
        u699.Position = UDim2.new(0, 11, 1, if not v1 then -34 else -51)

        if u1803.Visible then
            layout()
            updateInfo()
        end
    end

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v36)
    v36()
end

;(u1803:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
    -- Line: 763
    -- upvalues: u1803 (val), layout (val), updateInfo (val)
    if u1803.Visible then
        layout()
        updateInfo()
    end
end)

require(script:WaitForChild("Minimap"))(
    MapData,
    sprite,
    function() -- Line: 764; upvalues: setOpen (ref)
        setOpen(true)
    end
)

GuiService.MenuOpened:Connect(function() -- Line: 765; upvalues: setOpen (ref)
    setOpen(false)
end)

;(LocalPlayer:GetAttributeChangedSignal("RRMenuOpen")):Connect(function()
    -- Line: 766
    -- upvalues: LocalPlayer (val), setOpen (ref)
    if LocalPlayer:GetAttribute("RRMenuOpen") then
        setOpen(false)
    end
end)

LocalPlayer.CharacterRemoving:Connect(function() -- Line: 767; upvalues: setOpen (ref)
    setOpen(false)
end)