-- Instance: Players.NebulaHub_041.PlayerScripts.PartyClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.PartyClient
-- Decompile time: 26.53 ms

local v1, v2, v3, v4, v5, v6
local Players = game:GetService("Players")
local v7 = game:GetService("ReplicatedStorage")
local v8 = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local RobRushParty = v7:WaitForChild("RobRushParty")
local RR_Pad = require(v7:WaitForChild("RR_Pad"))
local Menus = require((v7:WaitForChild("RobRushCharacter")):WaitForChild("Menus"))
local u50 = Color3.fromRGB(22, 24, 28)
local u718 = Color3.fromRGB(38, 41, 47)
local u2230 = Color3.fromRGB(255, 255, 255)
local u65 = Color3.fromRGB(150, 154, 162)
local u70 = Color3.fromRGB(200, 245, 60)
local u75 = Color3.fromRGB(235, 87, 87)
local u739 = {}
local v9 = Color3.fromRGB(227, 117, 255)
local v10 = Color3.fromRGB(255, 150, 53)
u739[1] = v9
u739[2] = v10
u739[3] = Color3.fromRGB(117, 255, 218)
local u95 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u765 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)

local function v11(a1, a2, a3) -- Line: 36
    local v1 = Instance.new(a1)

    for i, j in a3 do
        v1[i] = j
    end

    v1.Parent = a2

    return v1
end

local function v12(a1, a2) -- Line: 42
    local v1 = {CornerRadius = UDim.new(0, a2 or 6)}
    local UICorner = Instance.new("UICorner")

    for i, j in v1 do
        UICorner[i] = j
    end

    UICorner.Parent = a1
end

local function label(a1, a2, a3, a4, a5, a6) -- Line: 43; upvalues: u765 (val), u2230 (val)
    local v1 = {
        BackgroundTransparency = 1,
        Text = a2,
        TextSize = a3,
        FontFace = a4 or u765,
        TextColor3 = a5 or u2230,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    for k, n in a6 or {} do
        v2[k] = n
    end

    return v2
end

local function button(a1, a2, a3, a4, a5) -- Line: 49; upvalues: u95 (val), u2230 (val), u718 (val)
    local v1 = {
        TextSize = 13,
        AutoButtonColor = true,
        BorderSizePixel = 0,
        Text = a2,
        FontFace = u95,
        TextColor3 = a5 or u2230,
        BackgroundColor3 = a4 or u718,
        Size = UDim2.fromOffset(a3, 28),
    }
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {CornerRadius = UDim.new(0, 5)}
    local UICorner = Instance.new("UICorner")

    for k, n in v1 do
        UICorner[k] = n
    end

    UICorner.Parent = v2

    return v2
end

local function v13(a1) -- Line: 56
    pcall(function() -- Line: 57; upvalues: a1 (val)
        a1.SelectionGroup = true
        a1.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
        a1.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
        a1.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
        a1.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
    end)
end

local function face(a1) -- Line: 66
    return ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(a1)
end

local function big() -- Line: 68; upvalues: UserInputService (val)
    local PreferredInput = UserInputService.PreferredInput
    local v1 = true

    if PreferredInput ~= Enum.PreferredInput.Touch then
        v1 = PreferredInput == Enum.PreferredInput.Gamepad
    end

    return v1
end

local v14 = LocalPlayer:WaitForChild("PlayerGui")
local v15 = {
    Name = "RRParty",
    ResetOnSpawn = false,
    DisplayOrder = 40,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u2243 = Instance.new("ScreenGui")

for i, j in v15 do
    u2243[i] = j
end

u2243.Parent = v14
v15 = {
    Name = "PartyButton",
    Text = "+",
    TextSize = 26,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    Selectable = false,
    FontFace = u95,
    TextColor3 = u70,
    BackgroundColor3 = u50,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -10, 0, 6),
    Size = UDim2.fromOffset(34, 34),
}
local u2251 = Instance.new("TextButton")

for k, n in v15 do
    u2251[k] = n
end

u2251.Parent = u2243
v15 = {CornerRadius = UDim.new(0, 6)}
local v16 = Instance.new("UICorner")

for m, i5 in v15 do
    v16[m] = i5
end

v16.Parent = u2251
local u2259 = label(
    u2243,
    "HOLD RS",
    10,
    u95,
    u65,
    {
        Name = "PadHint",
        BackgroundTransparency = 0.1,
        Visible = false,
        BackgroundColor3 = u50,
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromOffset(62, 20),
        TextXAlignment = Enum.TextXAlignment.Center,
    }
)
v16 = {CornerRadius = UDim.new(0, 5)}
local v17 = Instance.new("UICorner")

for i6, i7 in v16 do
    v17[i6] = i7
end

v17.Parent = u2259
v17 = {
    Name = "Members",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(10, 6),
    Size = UDim2.fromOffset(176, 200),
}
local u2267 = Instance.new("Frame")

for i8, i9 in v17 do
    u2267[i8] = i9
end

u2267.Parent = u2243
v17 = {
    Padding = UDim.new(0, 4),
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    SortOrder = Enum.SortOrder.LayoutOrder,
}
local v18 = Instance.new("UIListLayout")

for i10, i11 in v17 do
    v18[i10] = i11
end

v18.Parent = u2267
v18 = {
    Name = "Shade",
    Text = "",
    Modal = true,
    AutoButtonColor = false,
    BackgroundTransparency = 0.55,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 10,
    Selectable = false,
    BackgroundColor3 = Color3.new(0, 0, 0),
    Position = UDim2.new(0, 0, 0, -120),
    Size = UDim2.new(1, 0, 1, 120),
}
local u2275 = Instance.new("TextButton")

for i12, i13 in v18 do
    u2275[i12] = i13
end

u2275.Parent = u2243
local v19 = {
    Name = "PartyManager",
    BorderSizePixel = 0,
    ZIndex = 11,
    BackgroundColor3 = u50,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 60),
    Size = UDim2.fromOffset(440, 430),
}
local u2282 = Instance.new("Frame")

for i14, i15 in v19 do
    u2282[i14] = i15
end

u2282.Parent = u2275
v19 = {CornerRadius = UDim.new(0, 8)}
local v20 = Instance.new("UICorner")

for i16, i17 in v19 do
    v20[i16] = i17
end

v20.Parent = u2282
pcall(function() -- Line: 57; upvalues: u2282 (val)
    u2282.SelectionGroup = true
    u2282.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
    u2282.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
    u2282.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
    u2282.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
end)

local u2290 = Instance.new("UIScale")

for i18, i19 in {} do
    u2290[i18] = i19
end

u2290.Parent = u2282
v20 = {
    Text = "",
    BackgroundTransparency = 1,
    ZIndex = 11,
    AutoButtonColor = false,
    Selectable = false,
    Size = UDim2.fromScale(1, 1),
}
local v21 = Instance.new("TextButton")

for i20, i21 in v20 do
    v21[i20] = i21
end

v21.Parent = u2282
label(
    u2282,
    "Party Management",
    18,
    u95,
    u2230,
    {
        ZIndex = 12,
        Position = UDim2.fromOffset(18, 12),
        Size = UDim2.new(1, -170, 0, 26),
    }
)

local u2298 = button(u2282, "X", 28, u718)
u2298.AnchorPoint = Vector2.new(1, 0)
u2298.Position = UDim2.new(1, -12, 0, 8)
u2298.ZIndex = 12
local u2306 = button(u2282, "Leave", 90, u718, u75)
u2306.AnchorPoint = Vector2.new(1, 0)
u2306.ZIndex = 12
local v22 = {
    Name = "Body",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ZIndex = 12,
    Selectable = false,
    Position = UDim2.fromOffset(0, 46),
    Size = UDim2.new(1, 0, 1, -54),
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}
local u749 = Instance.new("ScrollingFrame")

for i22, i23 in v22 do
    u749[i22] = i23
end

u749.Parent = u2282
local v23 = {ZIndex = 12, Position = UDim2.fromOffset(18, 0), Size = UDim2.fromOffset(200, 18)}

label(u749, "Players:", 13, u765, u65, v23)

local u501 = {}

for i24 = 1, 3 do
    v2 = {BorderSizePixel = 0, ZIndex = 12, Name = "Player" .. i24, BackgroundColor3 = u718}
    v1 = Instance.new("Frame")

    for i25, i26 in v2 do
        v1[i25] = i26
    end

    v1.Parent = u749
    v2 = {CornerRadius = UDim.new(0, 6)}
    v23 = Instance.new("UICorner")

    for i27, i28 in v2 do
        v23[i27] = i28
    end

    v23.Parent = v1
    v23 = {
        Name = "Face",
        BorderSizePixel = 0,
        ZIndex = 13,
        BackgroundColor3 = u50,
        Size = UDim2.fromOffset(46, 46),
    }
    v2 = Instance.new("ImageLabel")

    for i29, i30 in v23 do
        v2[i29] = i30
    end

    v2.Parent = v1
    v23 = {CornerRadius = UDim.new(0, 23)}
    v3 = Instance.new("UICorner")

    for i31, i32 in v23 do
        v3[i31] = i32
    end

    v3.Parent = v2
    v3 = {Thickness = 2, Color = u739[i24]}
    v23 = Instance.new("UIStroke")

    for i33, i34 in v3 do
        v23[i33] = i34
    end

    v23.Parent = v2
    v3 = label(
        v1,
        "Empty",
        14,
        u95,
        u65,
        {
            ZIndex = 13,
            Position = UDim2.fromOffset(66, 0),
            Size = UDim2.new(1, -262, 1, 0),
        }
    )
    v4 = label(
        v1,
        "",
        11,
        u95,
        u70,
        {
            ZIndex = 13,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -196, 0, 0),
            TextXAlignment = Enum.TextXAlignment.Right,
        }
    )
    v5 = button(v1, "Make Leader", 100, u50)
    v5.ZIndex = 13
    v6 = button(v1, "Kick", 70, u50, u75)
    v6.ZIndex = 13
    u501[i24] = {
        row = v1,
        dot = v2,
        ring = v23,
        name = v3,
        tag = v4,
        b1 = v5,
        b2 = v6,
    }
end

local u774 = label(
    u749,
    "Invite To Party",
    13,
    u765,
    u65,
    {ZIndex = 12, Size = UDim2.fromOffset(200, 18)}
)
local v24 = {
    Name = "Server",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 12,
    Size = UDim2.new(1, -36, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
}
local u786 = Instance.new("Frame")

for i35, i36 in v24 do
    u786[i35] = i36
end

u786.Parent = u749
v24 = {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.Name}
v1 = Instance.new("UIListLayout")

for i37, i38 in v24 do
    v1[i37] = i38
end

v1.Parent = u786
local u836 = label(
    u786,
    "Nobody else is in this server",
    13,
    u765,
    u65,
    {Name = "~", ZIndex = 12, Size = UDim2.new(1, 0, 0, 30)}
)
local u845 = button(u749, "", 300, u718)
u845.Name = "AutoMask"
u845.ZIndex = 12
u845.TextXAlignment = Enum.TextXAlignment.Left
u845.TextTruncate = Enum.TextTruncate.AtEnd

u845.Activated:Connect(function() -- Line: 136; upvalues: RobRushParty (val), LocalPlayer (val)
    RobRushParty:FireServer("autoCrim", LocalPlayer:GetAttribute("RRAutoCrim") ~= true)
end)

;(LocalPlayer:GetAttributeChangedSignal("RRAutoCrim")):Connect(function()
    -- Line: 131
    -- upvalues: LocalPlayer (val), u845 (val), u70 (val), u2230 (val)
    local v1
    u845.Text = "   Auto-accept masking up with the party:  "
        .. (if not (LocalPlayer:GetAttribute("RRAutoCrim") == true) then "OFF" else "ON")
    u845.TextColor3 = v1 and u70 or u2230
end)

u845.Text = "   Auto-accept masking up with the party:  "
    .. (if not (LocalPlayer:GetAttribute("RRAutoCrim") == true) then "OFF" else "ON")
u845.TextColor3 = v23 and u70 or u2230
v23 = {
    Name = "Confirm",
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 20,
    BackgroundColor3 = u50,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 60),
    Size = UDim2.fromOffset(360, 150),
}
local u917 = Instance.new("Frame")

for i39, i40 in v23 do
    u917[i39] = i40
end

u917.Parent = u2275
v23 = {CornerRadius = UDim.new(0, 8)}
v3 = Instance.new("UICorner")

for i41, i42 in v23 do
    v3[i41] = i42
end

v3.Parent = u917
pcall(function() -- Line: 57; upvalues: u917 (val)
    u917.SelectionGroup = true
    u917.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
    u917.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
    u917.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
    u917.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
end)

v13 = Instance.new("UIStroke")

for i43, i44 in {Thickness = 2, Color = u718} do
    v13[i43] = i44
end

v13.Parent = u917
local u975 = Instance.new("UIScale")

for i45, i46 in {} do
    u975[i45] = i46
end

u975.Parent = u917
label(
    u917,
    "Confirm",
    17,
    u95,
    u2230,
    {
        ZIndex = 21,
        Position = UDim2.fromOffset(18, 12),
        Size = UDim2.new(1, -36, 0, 24),
    }
)

local u1029 = label(
    u917,
    "",
    14,
    u765,
    u2230,
    {
        TextWrapped = true,
        ZIndex = 21,
        Position = UDim2.fromOffset(18, 42),
        Size = UDim2.new(1, -36, 0, 46),
        TextTruncate = Enum.TextTruncate.None,
        TextYAlignment = Enum.TextYAlignment.Top,
    }
)
v4 = button(u917, "Yes", 110, u70, u50)
v4.Size = UDim2.fromOffset(110, 38)
v4.Position = UDim2.new(0.5, -118, 1, -50)
v4.ZIndex = 21
local u1057 = button(u917, "No", 110, u718)
u1057.Size = UDim2.fromOffset(110, 38)
u1057.Position = UDim2.new(0.5, 8, 1, -50)
u1057.ZIndex = 21
local v25 = {
    Name = "Invite",
    BackgroundTransparency = 0.05,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 30,
    BackgroundColor3 = u50,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -10, 0, 46),
    Size = UDim2.fromOffset(330, 98),
}
local u1087 = Instance.new("Frame")

for i47, i48 in v25 do
    u1087[i47] = i48
end

u1087.Parent = u2243
v25 = {CornerRadius = UDim.new(0, 8)}
local v26 = Instance.new("UICorner")

for i49, i50 in v25 do
    v26[i49] = i50
end

v26.Parent = u1087
v25 = {MaxSize = Vector2.new(330, 98)}
v26 = Instance.new("UISizeConstraint")

for i51, i52 in v25 do
    v26[i51] = i52
end

v26.Parent = u1087
local u1161 = label(
    u1087,
    "",
    15,
    u765,
    u2230,
    {
        RichText = true,
        TextWrapped = true,
        ZIndex = 31,
        Position = UDim2.fromOffset(16, 6),
        Size = UDim2.new(1, -32, 0, 38),
        TextTruncate = Enum.TextTruncate.None,
    }
)
local u1171 = button(u1087, "Accept", 120, u70, u50)
u1171.Size = UDim2.fromOffset(120, 38)
u1171.Position = UDim2.new(0.5, -128, 0, 50)
u1171.ZIndex = 31
local v27 = button(u1087, "Decline", 120, u718)
v27.Size = UDim2.fromOffset(120, 38)
v27.Position = UDim2.new(0.5, 8, 0, 50)
v27.ZIndex = 31
local v28 = {
    BorderSizePixel = 0,
    ZIndex = 31,
    BackgroundColor3 = u70,
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 0, 1, 0),
    Size = UDim2.new(1, 0, 0, 3),
}
local u1221 = Instance.new("Frame")

for i53, i54 in v28 do
    u1221[i53] = i54
end

u1221.Parent = u1087
local u1234 = {max = 3, members = {}, pending = {}}
local u1237 = {}
local u1238 = false

local function v29() -- Line: 168; upvalues: u1234 (ref)
    return u1234.id ~= nil
end

local function v30() -- Line: 169; upvalues: u1234 (ref), LocalPlayer (val)
    return u1234.leader == LocalPlayer.UserId
end

local function v31(a1) -- Line: 170; upvalues: Players (val)
    local PlayerByUserId = Players:GetPlayerByUserId(a1)
    return PlayerByUserId and PlayerByUserId:GetAttribute("RRPartySlot") or nil
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local function shownChild(a1, a2) -- Line: 177; upvalues: PlayerGui (val)
    local v1 = PlayerGui:FindFirstChild(a1)

    if v1 and v1.Enabled then
        local GuiObject = a2 and v1:FindFirstChild(a2, true) or v1:FindFirstChildWhichIsA("GuiObject")

        if GuiObject
            and GuiObject.Visible
            and 0 < GuiObject.AbsoluteSize.X
            and 0 < GuiObject.AbsoluteSize.Y then
            return GuiObject
        end

        return nil
    end

    return nil
end

local RR_TouchMenu = require(v7:WaitForChild("RR_TouchMenu"))
local u1256 = ""

local function layoutHud()
    -- Line: 186
    -- upvalues: LocalPlayer (val), u1238 (ref), u2243 (val), UserInputService (val), PlayerGui (val), u2251 (val)
    -- upvalues: RR_TouchMenu (val), u1087 (val), RR_Pad (val), u2259 (val), shownChild (val), u2267 (val), u1256 (ref)
    local v1 = not (LocalPlayer:GetAttribute("RRMenuOpen") ~= true) and not u1238
        or LocalPlayer:GetAttribute("RRCityMapOpen") == true
    local AbsolutePosition = u2243.AbsolutePosition
    local PreferredInput = UserInputService.PreferredInput
    local v2 = true

    if PreferredInput ~= Enum.PreferredInput.Touch then
        v2 = PreferredInput == Enum.PreferredInput.Gamepad
    end

    local v3 = if not v2 then 34 else 44
    local RRViolation = PlayerGui:FindFirstChild("RRViolation")

    if not RRViolation then
        v2 = nil
    elseif RRViolation.Enabled then
        local GuiObject = RRViolation:FindFirstChildWhichIsA("GuiObject")
        v2 = if not GuiObject then
            nil
        else
            if not GuiObject.Visible then
                nil
            else
                if not (0 < GuiObject.AbsoluteSize.X) then
                    nil
                else
                    if not (0 < GuiObject.AbsoluteSize.Y) then nil else GuiObject
    else
        v2 = nil
    end

    local v4 = v2 and UDim.new(0, v2.AbsolutePosition.X - 6 - AbsolutePosition.X)
        or UDim.new(1, -10)
    u2251.Size = UDim2.fromOffset(v3, v3)
    local PreferredInput_2 = UserInputService.PreferredInput
    local v5 = true

    if PreferredInput_2 ~= Enum.PreferredInput.Touch then
        v5 = PreferredInput_2 == Enum.PreferredInput.Gamepad
    end

    u2251.TextSize = if not v5 then 26 else 32
    local v6 = RR_TouchMenu.place("Party", u2251, v4, u1087.Visible)

    if not v6 then
        u2251.Position = UDim2.new(v4.Scale, v4.Offset, 0, 6)
        u2251.Visible = not v1
    end

    local v7 = false

    if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
        v7 = not RR_Pad.active()
    end

    u2259.Text = if not v7 then "HOLD RS" else "P"
    u2259.Size = UDim2.fromOffset(if not v7 then 62 else 22, 20)
    u2259.Visible = not v6
        and (if RR_Pad.active() then
            not v1 and not u1238
        else
            v7 and not v1 and not u1238)
    u2259.Position = UDim2.new(v4.Scale, v4.Offset - v3 - 6, 0, 6 + (v3 - 20) / 2)
    u1087.Position = UDim2.new(1, -10, 0, 6 + v3 + 6)
    v7 = shownChild("RRCityMinimap", "OpenCityMap")
    u2267.Visible = not v1 and not u1238
    local v8 = v7
        and UDim2.fromOffset(math.max(10, v7.AbsolutePosition.X - AbsolutePosition.X), v7.AbsolutePosition.Y + v7.AbsoluteSize.Y + 8 - AbsolutePosition.Y)
        or UDim2.fromOffset(10, 6)
    u2267.Position = v8
    v8 = tostring(v2 and v2.AbsolutePosition.X)
    u1256 = v8 .. (v7 and v7.AbsolutePosition.Y + v7.AbsoluteSize.Y or 0)
end

local u1264 = {}

local function fitPartyName(a1) -- Line: 217; upvalues: UserInputService (val)
    local v1 = false

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        v1 = a1.tag.Text ~= ""
    end

    a1.tag.Position = UDim2.new(1, if not v1 then -196 else -10, 0, 0)
    a1.name.Size = UDim2.new(1, if not v1 then -262 else -148, 1, 0)
end

local function arrange()
    -- Line: 223
    -- upvalues: UserInputService (val), u2298 (val), u2306 (val), u749 (val), u501 (val), fitPartyName (val)
    -- upvalues: u845 (val), u774 (val), u786 (val), u1264 (val), u2243 (val), u2290 (val), u2282 (val), u975 (val)
    local v1
    local PreferredInput = UserInputService.PreferredInput
    local v2 = true

    if PreferredInput ~= Enum.PreferredInput.Touch then
        v2 = PreferredInput == Enum.PreferredInput.Gamepad
    end

    local v3 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
    local v4 = if not v2 then 58 else 60
    local v5 = if not v3 then if not v2 then 28 else 38 else 44
    local v6 = if not v2 then 58 else 60
    u2298.Size = UDim2.fromOffset(if not v3 then if not v2 then 28 else 38 else 44, if not v3 then if not v2 then 28 else 34 else 44)
    u2298.Position = UDim2.new(1, -12, 0, if not v3 then 8 else 3)
    u2306.Size = UDim2.fromOffset(90, v1)
    local new_2 = UDim2.new
    local v7 = if not v3 then 8 else 3
    u2306.Position = new_2(1, -(12 + u2298.Size.X.Offset + 8), 0, v7)
    u749.Position = UDim2.fromOffset(0, if not v3 then 46 else 51)
    u749.Size = UDim2.new(1, 0, 1, if not v3 then -54 else -59)

    for i = 1, 3 do
        v1 = u501[i]
        v1.row.Position = UDim2.fromOffset(18, 22 + (i - 1) * (v4 + 6))
        v1.row.Size = UDim2.new(1, -36, 0, v4)
        v1.dot.Position = UDim2.fromOffset(8, (v4 - 46) / 2)
        v1.tag.Size = UDim2.fromOffset(60, v4)

        fitPartyName(v1)

        v1.b1.Size = UDim2.fromOffset(100, v5)
        v1.b1.Position = UDim2.new(1, -186, 0, (v4 - v5) / 2)
        v1.b2.Size = UDim2.fromOffset(70, v5)
        v1.b2.Position = UDim2.new(1, -80, 0, (v4 - v5) / 2)
    end

    v3 = 22 + 3 * (v4 + 6)
    u845.Size = UDim2.new(1, -36, 0, v5)
    u845.Position = UDim2.fromOffset(18, v3)
    v3 = v3 + (v5 + 8)
    u774.Position = UDim2.fromOffset(18, v3 + 2)
    u786.Position = UDim2.fromOffset(18, v3 + 24)

    for j, k in u1264 do
        k.frame.Size = UDim2.new(1, 0, 0, v6)
        k.button.Size = UDim2.fromOffset(90, v5)
        k.button.Position = UDim2.new(1, -96, 0, (v6 - v5) / 2)
        k.face.Position = UDim2.fromOffset(8, (v6 - 46) / 2)
        k.name.Position = UDim2.fromOffset(66, v6 / 2 - 17)
        k.user.Position = UDim2.fromOffset(66, v6 / 2 + 2)
    end

    local AbsoluteSize = u2243.AbsoluteSize

    if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
        v5 = math.clamp((AbsoluteSize.X - 16) / 440, 0.6, 1)
        u2290.Scale = v5
        u2282.Size = UDim2.fromOffset(440, (math.min(if not v2 then 520 else 560, (AbsoluteSize.Y - 12) / v5)))
        u975.Scale = math.clamp((AbsoluteSize.X - 16) / 360, 0.6, 1)
    end
end

local function refreshList()
    -- Line: 266
    -- upvalues: u1234 (ref), Players (val), LocalPlayer (val), u1264 (val), u786 (val), u718 (val), u50 (val)
    -- upvalues: label (val), u95 (val), u2230 (val), u765 (val), u65 (val), button (val), u70 (val), RobRushParty (val)
    -- upvalues: u836 (val), arrange (val)
    local Attribute, UICorner, UICorner_2, v1, v2, v3, v4, v5, v6
    local v7 = {}

    for i, j in u1234.members do
        v7[j.id] = "member"
    end

    for k, n in u1234.pending do
        v7[n.id] = "invited"
    end

    local v8 = true
    local v9 = #u1234.members + #u1234.pending

    if not (u1234.max <= v9) then
        v8 = not (u1234.id ~= nil)

        if v8 then
            v9 = #u1234.pending + 1
            v8 = u1234.max <= v9
        end
    end

    v9 = {}
    local v10 = 0
    local v11 = false

    for m, i5 in Players:GetPlayers() do
        if i5 ~= LocalPlayer and v7[i5.UserId] ~= "member" then
            v9[i5.UserId] = true
            v10 = v10 + 1
            v1 = u1264[i5.UserId]

            if not v1 then
                v4 = {
                    BorderSizePixel = 0,
                    ZIndex = 12,
                    Name = i5.DisplayName:lower(),
                    BackgroundColor3 = u718,
                    Size = UDim2.new(1, 0, 0, 58),
                }
                v2 = Instance.new("Frame")

                for i6, i7 in v4 do
                    v2[i6] = i7
                end

                v2.Parent = u786
                v3 = {CornerRadius = UDim.new(0, 6)}
                UICorner = Instance.new("UICorner")

                for i8, i9 in v3 do
                    UICorner[i8] = i9
                end

                UICorner.Parent = v2
                v4 = {
                    Name = "Face",
                    BorderSizePixel = 0,
                    ZIndex = 13,
                    BackgroundColor3 = u50,
                    Size = UDim2.fromOffset(46, 46),
                    Position = UDim2.fromOffset(8, 6),
                    Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(i5.UserId),
                }
                v3 = Instance.new("ImageLabel")

                for i10, i11 in v4 do
                    v3[i10] = i11
                end

                v3.Parent = v2
                v4 = {CornerRadius = UDim.new(0, 23)}
                UICorner_2 = Instance.new("UICorner")

                for i12, i13 in v4 do
                    UICorner_2[i12] = i13
                end

                UICorner_2.Parent = v3
                v4 = label(
                    v2,
                    i5.DisplayName,
                    14,
                    u95,
                    u2230,
                    {
                        ZIndex = 13,
                        Position = UDim2.fromOffset(66, 12),
                        Size = UDim2.new(1, -172, 0, 18),
                    }
                )
                v5 = label(
                    v2,
                    "@" .. i5.Name,
                    11,
                    u765,
                    u65,
                    {
                        ZIndex = 13,
                        Position = UDim2.fromOffset(66, 31),
                        Size = UDim2.new(1, -172, 0, 14),
                    }
                )
                local u253 = button(v2, "Invite", 90, u70, u50)
                u253.Position = UDim2.new(1, -96, 0, 3)
                u253.ZIndex = 13

                u253.Activated:Connect(function() -- Line: 289; upvalues: u253 (val), RobRushParty (upval), i5 (val)
                    if u253.Active then
                        RobRushParty:FireServer("invite", i5.UserId)
                    end
                end)

                v1 = {
                    frame = v2,
                    name = v4,
                    user = v5,
                    face = v3,
                    button = u253,
                }
                u1264[i5.UserId] = v1
                v11 = true
            end

            Attribute = i5:GetAttribute("RRParty")
            v5 = if not (v7[i5.UserId] == "invited") then
                if not Attribute then "Invite" else "In a party"
            else
                "Invited"
            v1.button.Text = v5
            v4 = not v3 and not Attribute and not v8
            v1.button.Active = v4
            v1.button.Selectable = v4
            v1.button.AutoButtonColor = v4
            v6 = v4 and u70 or u50
            v1.button.BackgroundColor3 = v6
            v6 = v4 and u50 or u65
            v1.button.TextColor3 = v6
        end
    end

    for i14, i15 in u1264 do
        if not v9[i14] then
            i15.frame:Destroy()

            u1264[i14] = nil
        end
    end

    u836.Visible = v10 == 0

    if v11 then
        arrange()
    end
end

local u1289 = nil

local function refreshWindow()
    -- Line: 312
    -- upvalues: u1234 (ref), LocalPlayer (val), u501 (val), u2230 (val), u65 (val), u739 (val), Players (val)
    -- upvalues: u50 (val), fitPartyName (val), u2306 (val), refreshList (val)
    local PlayerByUserId, m, name, name_2, pend, ring, v1, v2
    local v3 = {}

    if not (u1234.id ~= nil) then
        table.insert(
            v3,
            {m = {here = true, id = LocalPlayer.UserId, name = LocalPlayer.DisplayName}}
        )
    else
        for i, j in u1234.members do
            table.insert(
                v3,
                {m = j}
            )
        end
    end

    for k, n in u1234.pending do
        table.insert(
            v3,
            {pend = n}
        )
    end

    for m2 = 1, 3 do
        v1 = u501[m2]
        m = v3[m2] and v3[m2].m
        pend = v3[m2] and v3[m2].pend
        v1.b1.Visible = false
        v1.b2.Visible = false
        v1.tag.Text = ""

        if m then
            name = v1.name
            name_2 = m.name
            name.Text = name_2 .. (if not m.here then "  (away)" else "")
            v1.name.TextColor3 = m.here and u2230 or u65
            v1.dot.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(m.id)
            v1.dot.ImageTransparency = if not m.here then 0.5 else 0
            ring = v1.ring
            PlayerByUserId = Players:GetPlayerByUserId(m.id)
            v2 = u739[PlayerByUserId and PlayerByUserId:GetAttribute("RRPartySlot") or nil or m2]
                or u739[m2]
            ring.Color = v2

            if u1234.leader == m.id then
                v1.tag.Text = "LEADER"
            end

            if u1234.leader == LocalPlayer.UserId and m.id ~= LocalPlayer.UserId then
                v1.b1.Visible = true
                v1.b2.Visible = true

                v1.b1:SetAttribute("Target", m.id)
                v1.b2:SetAttribute("Target", m.id)
                v1.b2:SetAttribute("TargetName", m.name)
            end
        else
            if not pend then
                v1.name.Text = "Empty"
                v1.name.TextColor3 = u65
                v1.dot.Image = ""
            else
                v1.name.Text = pend.name .. "  (invited)"
                v1.name.TextColor3 = u65
                v1.dot.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(pend.id)
                v1.dot.ImageTransparency = 0.5
            end

            v1.ring.Color = u50
        end

        fitPartyName(v1)
    end

    u2306.Visible = u1234.id ~= nil
    refreshList()
end

local function closeConfirm() -- Line: 354; upvalues: u1289 (ref), u917 (val)
    u1289 = nil
    u917.Visible = false
end

for i55 = 1, 3 do
    u501[i55].b1.Activated:Connect(function() -- Line: 359; upvalues: u501 (val), i55 (val), RobRushParty (val)
        local Attribute = u501[i55].b1:GetAttribute("Target")

        if Attribute then
            RobRushParty:FireServer("leader", Attribute)
        end
    end)

    u501[i55].b2.Activated:Connect(function()
        -- Line: 360
        -- upvalues: u1289 (ref), u501 (val), i55 (val), u1029 (val), u917 (val), RR_Pad (val), GuiService (val)
        -- upvalues: u1057 (val)
        u1289 = u501[i55].b2:GetAttribute("Target")

        if not u1289 then
            return
        end

        u1029.Text = ("Are you sure you want to kick %s from the party?"):format((u501[i55].b2:GetAttribute("TargetName")) or "?")
        u917.Visible = true

        if RR_Pad.active() then
            GuiService.SelectedObject = u1057
        end
    end)
end

v4.Activated:Connect(function() -- Line: 368; upvalues: u1289 (ref), RobRushParty (val), u917 (val)
    if u1289 then
        RobRushParty:FireServer("kick", u1289)
    end

    u1289 = nil
    u917.Visible = false
end)

u1057.Activated:Connect(closeConfirm)

u2306.Activated:Connect(function() -- Line: 370; upvalues: RobRushParty (val)
    RobRushParty:FireServer("leave")
end)

local function setOpen(a1)
    -- Line: 372
    -- upvalues: u1238 (ref), RR_TouchMenu (val), LocalPlayer (val), u2275 (val), u1289 (ref), u917 (val), arrange (val)
    -- upvalues: RobRushParty (val), refreshWindow (val), Menus (val), layoutHud (val), RR_Pad (val), u2298 (val)
    -- upvalues: u1237 (val), u1171 (val), u1264 (val), GuiService (val)
    local button, v1, v2, v3

    if a1 == u1238 then
        return
    end

    if a1 then
        RR_TouchMenu.close()
    end

    if not a1 then
        u1238 = a1
        u2275.Visible = a1
        u1289 = nil
        u917.Visible = false

        if a1 then
            arrange()
            RobRushParty:FireServer("sync")
            refreshWindow()
        end

        Menus.set("party", a1)
        layoutHud()

        if a1 and RR_Pad.active() then
            button = u2298

            if not u1237[1] then
                v1 = nil
                v2 = nil
                v3 = nil

                for k, n in u1264, v2, v3 do
                    if n.button.Active then
                        if not v1
                            or n.frame.AbsolutePosition.Y < v1.frame.AbsolutePosition.Y then
                            v1 = n
                        end
                    end
                end

                if v1 then
                    button = v1.button
                end
            else
                button = u1171
            end

            GuiService.SelectedObject = button
        end

        return
    end

    if LocalPlayer:GetAttribute("RRMenuOpen") ~= true and LocalPlayer:GetAttribute("RRCityMapOpen") ~= true then
        u1238 = a1
        u2275.Visible = a1
        u1289 = nil
        u917.Visible = false

        if a1 then
            arrange()
            RobRushParty:FireServer("sync")
            refreshWindow()
        end

        Menus.set("party", a1)
        layoutHud()

        if a1 and RR_Pad.active() then
            button = u2298

            if not u1237[1] then
                v1 = nil
                v2 = nil
                v3 = nil

                for i, j in u1264, v2, v3 do
                    if j.button.Active then
                        if not v1
                            or j.frame.AbsolutePosition.Y < v1.frame.AbsolutePosition.Y then
                            v1 = j
                        end
                    end
                end

                if v1 then
                    button = v1.button
                end
            else
                button = u1171
            end

            GuiService.SelectedObject = button
        end
    end
end

u2251.Activated:Connect(function() -- Line: 400; upvalues: setOpen (val), u1238 (ref)
    setOpen(not u1238)
end)

u2298.Activated:Connect(function()
    -- Line: 401
    -- upvalues: u1238 (ref), u2275 (val), u1289 (ref), u917 (val), Menus (val), layoutHud (val)
    if u1238 == false then
        return
    end

    u1238 = false
    u2275.Visible = false
    u1289 = nil
    u917.Visible = false

    Menus.set("party", false)
    layoutHud()
end)

u2275.Activated:Connect(function()
    -- Line: 402
    -- upvalues: u917 (val), u1238 (ref), u2275 (val), u1289 (ref), Menus (val), layoutHud (val)
    if not u917.Visible then
        if u1238 == false then
            return
        end

        u1238 = false
        u2275.Visible = false
        u1289 = nil
        u917.Visible = false

        Menus.set("party", false)
        layoutHud()
    end
end)

if RR_Pad.Party then
    RR_Pad.Party.Event:Connect(function() -- Line: 403; upvalues: setOpen (val), u1238 (ref)
        setOpen(not u1238)
    end)
end

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 404
    -- upvalues: UserInputService (val), setOpen (val), u1238 (ref), u917 (val), u1289 (ref), u2275 (val), Menus (val)
    -- upvalues: layoutHud (val)
    if UserInputService:GetFocusedTextBox() then
        return
    end

    if (require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).remap(a1, "Party"))
            == Enum.KeyCode.P
        and not a2 then
        setOpen(not u1238)
        return
    end

    if not u1238 then
        return
    end

    if a1.KeyCode ~= Enum.KeyCode.Escape and a1.KeyCode ~= Enum.KeyCode.ButtonB then
        return
    end

    if u917.Visible then
        u1289 = nil
        u917.Visible = false

        return
    end

    if u1238 == false then
        return
    end

    u1238 = false
    u2275.Visible = false
    u1289 = nil
    u917.Visible = false

    Menus.set("party", false)
    layoutHud()
end)

;(u2243:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 412; upvalues: u1238 (ref), arrange (val)
    if u1238 then
        arrange()
    end
end)

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
    -- Line: 413
    -- upvalues: layoutHud (val), u1238 (ref), arrange (val)
    layoutHud()

    if u1238 then
        arrange()
    end
end)

;(LocalPlayer:GetAttributeChangedSignal("RRMenuOpen")):Connect(layoutHud)
;(LocalPlayer:GetAttributeChangedSignal("RRCityMapOpen")):Connect(layoutHud)
;(workspace:GetAttributeChangedSignal("RRStoreActive")):Connect(layoutHud)

if v8:IsStudio() then
    (workspace:GetAttributeChangedSignal("RRPadTest")):Connect(layoutHud)
end

local RRPartyPeers = script.Parent:FindFirstChild("RRPartyPeers")

if not RRPartyPeers then
    local v32 = script.Parent
    RRPartyPeers = Instance.new("Folder")

    for i56, i57 in {Name = "RRPartyPeers"} do
        RRPartyPeers[i56] = i57
    end

    RRPartyPeers.Parent = v32
end

local u1511 = {}

local function refreshPanels()
    -- Line: 425
    -- upvalues: u1234 (ref), LocalPlayer (val), u1511 (val), u2267 (val), u50 (val), label (val), u765 (val)
    -- upvalues: u2230 (val), u95 (val), u70 (val), u718 (val), u65 (val), u739 (val), Players (val), RRPartyPeers (val)
    local PlayerByUserId, UICorner, UICorner_2, dot, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local v10 = nil
    local v11 = nil

    for i, j in u1234.members, v10, v11 do
        if j.id ~= LocalPlayer.UserId then
            v9[j.id] = true
            v5 = u1511[j.id]

            if not v5 then
                v8 = {
                    Name = "Member",
                    BackgroundTransparency = 0.1,
                    BorderSizePixel = 0,
                    BackgroundColor3 = u50,
                    Size = UDim2.fromOffset(176, 34),
                }
                v6 = Instance.new("Frame")

                for k, n in v8 do
                    v6[k] = n
                end

                v6.Parent = u2267
                v7 = {CornerRadius = UDim.new(0, 6)}
                UICorner = Instance.new("UICorner")

                for m, i5 in v7 do
                    UICorner[m] = i5
                end

                UICorner.Parent = v6
                v8 = {
                    BorderSizePixel = 0,
                    Position = UDim2.fromOffset(8, 7),
                    Size = UDim2.fromOffset(8, 8),
                }
                v7 = Instance.new("Frame")

                for i6, i7 in v8 do
                    v7[i6] = i7
                end

                v7.Parent = v6
                v8 = {CornerRadius = UDim.new(0, 4)}
                UICorner_2 = Instance.new("UICorner")

                for i8, i9 in v8 do
                    UICorner_2[i8] = i9
                end

                UICorner_2.Parent = v7
                v8 = label(
                    v6,
                    j.name,
                    12,
                    u765,
                    u2230,
                    {
                        Position = UDim2.fromOffset(22, 2),
                        Size = UDim2.new(1, -62, 0, 18),
                    }
                )
                v1 = label(
                    v6,
                    "",
                    9,
                    u95,
                    u70,
                    {
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, -8, 0, 2),
                        Size = UDim2.fromOffset(40, 18),
                        TextXAlignment = Enum.TextXAlignment.Right,
                    }
                )
                v3 = {
                    BorderSizePixel = 0,
                    BackgroundColor3 = u718,
                    Position = UDim2.fromOffset(8, 23),
                    Size = UDim2.new(1, -16, 0, 5),
                }
                v2 = Instance.new("Frame")

                for i10, i11 in v3 do
                    v2[i10] = i11
                end

                v2.Parent = v6
                v4 = {BorderSizePixel = 0, BackgroundColor3 = u2230, Size = UDim2.fromScale(1, 1)}
                v3 = Instance.new("Frame")

                for i12, i13 in v4 do
                    v3[i12] = i13
                end

                v3.Parent = v2
                v5 = {
                    frame = v6,
                    dot = v7,
                    name = v8,
                    tag = v1,
                    back = v2,
                    bar = v3,
                }
                u1511[j.id] = v5
            end

            v5.frame.LayoutOrder = i
            v5.name.Text = j.name
            v5.name.TextColor3 = j.here and u2230 or u65
            v5.tag.Text = if u1234.leader ~= j.id then
                if not j.here then "AWAY" else ""
            else
                "LEADER"
            v5.tag.TextColor3 = not (u1234.leader ~= j.id) and u70 or u65
            dot = v5.dot
            PlayerByUserId = Players:GetPlayerByUserId(j.id)
            v7 = u739[PlayerByUserId and PlayerByUserId:GetAttribute("RRPartySlot") or nil or i]
                or u739[1]
            dot.BackgroundColor3 = v7
            v5.back.Visible = j.here
        end
    end

    for i14, i15 in u1511 do
        if not v9[i14] then
            i15.frame:Destroy()

            u1511[i14] = nil
        end
    end

    for i16, i17 in RRPartyPeers:GetChildren() do
        v5 = tonumber(i17.Name)

        if v5 and not v9[v5] then
            i17:Destroy()
        end
    end
end

task.spawn(function()
    -- Line: 461
    -- upvalues: PlayerGui (val), shownChild (val), u1256 (ref), layoutHud (val), u1511 (val), Players (val), u75 (val)
    -- upvalues: u2230 (val), u739 (val), RRPartyPeers (val)
    local Attribute, Attribute_2, Character, GuiObject, PlayerByUserId, RRViolation, v1, v2, v3, v4, v5

    while true do
        task.wait(0.25)

        RRViolation = PlayerGui:FindFirstChild("RRViolation")

        if not RRViolation then
            v1 = nil
        elseif RRViolation.Enabled then
            GuiObject = RRViolation:FindFirstChildWhichIsA("GuiObject")
            v1 = if not GuiObject then
                nil
            else
                if not GuiObject.Visible then
                    nil
                else
                    if not (0 < GuiObject.AbsoluteSize.X) then
                        nil
                    else
                        if not (0 < GuiObject.AbsoluteSize.Y) then nil else GuiObject
        else
            v1 = nil
        end

        v2 = shownChild("RRCityMinimap", "OpenCityMap")
        v4 = tostring(v1 and v1.AbsolutePosition.X)

        if v4 .. (v2 and v2.AbsolutePosition.Y + v2.AbsoluteSize.Y or 0) ~= u1256 then
            layoutHud()
        end

        v2 = nil
        v3 = nil

        for i, j in u1511, v2, v3 do
            PlayerByUserId = Players:GetPlayerByUserId(i)
            Character = PlayerByUserId
                and PlayerByUserId.Character
                    and PlayerByUserId.Character:FindFirstChildOfClass("Humanoid")

            if Character and 0 < Character.MaxHealth then
                j.bar.Size = UDim2.fromScale(math.clamp(Character.Health / Character.MaxHealth, 0, 1), 1)
                Attribute = PlayerByUserId.Character:GetAttribute("RRState")
                j.bar.BackgroundColor3 = if Attribute == "Knocked" then
                    u75 or u2230
                else
                    not (Attribute ~= "Dead") and u75 or u2230
            end

            Attribute_2 = PlayerByUserId and PlayerByUserId:GetAttribute("RRPartySlot")

            if Attribute_2 and u739[Attribute_2] then
                j.dot.BackgroundColor3 = u739[Attribute_2]
                v5 = RRPartyPeers:FindFirstChild((tostring(i)))

                if v5 then
                    v5:SetAttribute("Color", u739[Attribute_2])
                end
            end
        end
    end
end)

local function showInvite()
    -- Line: 486
    -- upvalues: u1237 (val), u1087 (val), u1161 (val), RR_Pad (val), u1238 (ref), GuiService (val), u1171 (val)
    -- upvalues: layoutHud (val)
    local v1 = u1237[1]
    u1087.Visible = v1 ~= nil

    if v1 then
        u1161.Text = ("<font color=\"#C8F53C\">%s</font> " .. (if v1.kind ~= "crim" then "invites you to join a party" else "suggests becoming Criminals") .. "%s"):format(v1.name, if not RR_Pad.active() then "" else if u1238 then "" else "  <font color=\"#969AA2\">(hold RS to answer)</font>")

        if u1238 and RR_Pad.active() then
            GuiService.SelectedObject = u1171
        end
    end

    layoutHud()
end

u1171.Activated:Connect(function() -- Line: 496; upvalues: u1237 (val), RobRushParty (val), showInvite (val)
    local v1 = table.remove(u1237, 1)

    if v1 then
        RobRushParty:FireServer(if v1.kind ~= "crim" then "accept" else "crimAccept", v1.from)
    end

    showInvite()
end)

v27.Activated:Connect(function() -- Line: 501; upvalues: u1237 (val), RobRushParty (val), showInvite (val)
    local v1 = table.remove(u1237, 1)

    if v1 then
        RobRushParty:FireServer(if v1.kind ~= "crim" then "decline" else "crimDecline", v1.from)
    end

    showInvite()
end)

v8.Heartbeat:Connect(function() -- Line: 506; upvalues: u1237 (val), showInvite (val), u1221 (val)
    local v1 = u1237[1]

    if not v1 then
        return
    end

    local v2 = v1.untilT - os.clock()

    if not (v2 <= 0) then
        u1221.Size = UDim2.new(math.clamp(v2 / v1.total, 0, 1), 0, 0, 3)
        return
    end

    table.remove(u1237, 1)
    showInvite()
end)

RobRushParty.OnClientEvent:Connect(function(a1, a2)
    -- Line: 514
    -- upvalues: u1234 (ref), u2251 (val), u2230 (val), u70 (val), u1237 (val), showInvite (val), refreshPanels (val)
    -- upvalues: u1238 (ref), refreshWindow (val), RRPartyPeers (val), LocalPlayer (val), u1511 (val), Players (val)
    -- upvalues: u739 (val)
    if a1 == "state" and type(a2) == "table" then
        u1234 = a2
        local v1 = u1234
        local members = u1234.members or {}
        v1.members = members
        v1 = u1234
        local pending = u1234.pending or {}
        v1.pending = pending
        u1234.max = u1234.max or 3
        u2251.TextColor3 = u1234.id ~= nil and u2230 or u70

        if u1234.id ~= nil and #u1237 > 0 then
            for i = #u1237, 1, -1 do
                if u1237[i].kind ~= "crim" then
                    table.remove(u1237, i)
                end
            end

            showInvite()
        end

        refreshPanels()

        if not u1238 then
            return
        end

        refreshWindow()

        return
    end

    if a1 == "invite" and type(a2) == "table" then
        for j, k in u1237 do
            if k.from == a2.from and k.kind ~= "crim" then
                return
            end
        end

        table.insert(
            u1237,
            {
                from = a2.from,
                name = tostring(a2.name),
                untilT = os.clock() + (a2.left or 15),
                total = a2.left or 15,
            }
        )

        showInvite()

        return
    end

    if a1 == "suggest" and type(a2) == "table" then
        local v2

        for n = #u1237, 1, -1 do
            if u1237[n].kind == "crim" then
                table.remove(u1237, n)
            end
        end

        table.insert(
            u1237,
            1,
            {
                kind = "crim",
                from = v2.from,
                name = tostring(v2.name),
                untilT = os.clock() + (v2.left or 15),
                total = v2.left or 15,
            }
        )

        showInvite()

        return
    end

    if a1 == "inviteGone" then
        for i6, i7 in u1237 do
            if i7.from == a2 and i7.kind ~= "crim" then
                table.remove(u1237, i6)
                break
            end
        end

        showInvite()

        return
    end

    if a1 == "spots" and type(a2) == "table" then
        local PlayerByUserId, v3, v4
        local v5 = nil
        local v6 = nil

        for m, i5 in a2, v5, v6 do
            v3 = tonumber(m)

            if not v3 then
                if v3
                    and v3 ~= LocalPlayer.UserId
                    and typeof(i5) == "Vector3"
                    and u1511[v3] then
                    v4 = RRPartyPeers:FindFirstChild(m)

                    if v4 then
                        v4.Value = i5
                    else
                        v4 = Instance.new("Vector3Value")
                        v4.Name = m
                        PlayerByUserId = Players:GetPlayerByUserId(v3)

                        v4:SetAttribute("Color", u739[PlayerByUserId and PlayerByUserId:GetAttribute("RRPartySlot") or 1])
                        v4:SetAttribute("DisplayName", u1511[v3].name.Text)

                        v4.Value = i5
                        v4.Parent = RRPartyPeers
                    end
                end
            elseif RRPartyPeers:GetAttribute("Hide" .. m) then
                v4 = RRPartyPeers:FindFirstChild(m)

                if v4 then
                    v4:Destroy()
                end
            elseif v3 and v3 ~= LocalPlayer.UserId and typeof(i5) == "Vector3" and u1511[v3] then
                v4 = RRPartyPeers:FindFirstChild(m)

                if v4 then
                    v4.Value = i5
                else
                    v4 = Instance.new("Vector3Value")
                    v4.Name = m
                    PlayerByUserId = Players:GetPlayerByUserId(v3)

                    v4:SetAttribute("Color", u739[PlayerByUserId and PlayerByUserId:GetAttribute("RRPartySlot") or 1])
                    v4:SetAttribute("DisplayName", u1511[v3].name.Text)

                    v4.Value = i5
                    v4.Parent = RRPartyPeers
                end
            end
        end
    end
end)

Players.PlayerAdded:Connect(function() -- Line: 561; upvalues: u1238 (ref), refreshList (val)
    if u1238 then
        refreshList()
    end
end)

Players.PlayerRemoving:Connect(function() -- Line: 562; upvalues: u1238 (ref), refreshList (val)
    task.defer(function() -- Line: 562; upvalues: u1238 (upval), refreshList (upval)
        if u1238 then
            refreshList()
        end
    end)
end)

arrange()
layoutHud()
RobRushParty:FireServer("sync")