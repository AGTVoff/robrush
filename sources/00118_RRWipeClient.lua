-- Instance: Players.NebulaHub_041.PlayerScripts.RRWipeClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRWipeClient
-- Decompile time: 45.96 ms

local v1 = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = v1.LocalPlayer
local u35 = LocalPlayer:WaitForChild("PlayerGui")
local RRWipeCore = require(ReplicatedStorage:WaitForChild("RRWipeCore"))
local RRWipeUI = require(ReplicatedStorage:WaitForChild("RRWipeUI"))
local RRWipe = ReplicatedStorage:WaitForChild("RRWipe")
local u52 = nil

pcall(function() -- Line: 24; upvalues: u52 (ref), ReplicatedStorage (val)
    u52 = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Menus", 5))
end)

local u61 = Color3.fromRGB(24, 26, 24)
local u67 = Color3.fromRGB(46, 49, 44)
local u72 = Color3.fromRGB(104, 111, 96)
local u78 = Color3.fromRGB(197, 247, 53)
local u84 = Color3.fromRGB(249, 247, 235)
local u89 = Color3.fromRGB(170, 172, 160)
local u95 = Color3.fromRGB(240, 96, 84)
local u100 = Color3.fromRGB(168, 24, 24)

local function v2(a1, a2, a3) -- Line: 29
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function v3(a1, a2, a3) -- Line: 35; upvalues: u72 (val)
    local v1 = {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Thickness = a3 or 1,
        Color = a2 or u72,
    }
    local v2 = Instance.new("UIStroke")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function label(a1, a2) -- Line: 36; upvalues: u84 (val)
    local v1 = {
        BackgroundTransparency = 1,
        TextSize = 14,
        Text = "",
        TextWrapped = true,
        Font = Enum.Font.GothamBold,
        TextColor3 = u84,
    }

    for i, j in a2 do
        v1[i] = j
    end

    local TextLabel = Instance.new("TextLabel")

    for k, n in v1 do
        TextLabel[k] = n
    end

    TextLabel.Parent = a1

    return TextLabel
end

local function dots(a1) -- Line: 41
    local v1, v2
    local v3 = tostring((math.floor(a1 + 0.5)))

    repeat
        v1, v2 = v3:gsub("^(%d+)(%d%d%d)", "%1.%2")
        v3 = v1
    until v2 == 0

    return v3
end

local function off() -- Line: 50
    return workspace:GetAttribute("RRWipeOff") == true
end

local function left() -- Line: 51
    local Attribute = workspace:GetAttribute("RRWipeAt")

    if not (workspace:GetAttribute("RRWipeOff") == true) and type(Attribute) == "number" then
        return Attribute - workspace:GetServerTimeNow()
    end

    return nil
end

local function announced() -- Line: 56
    local Attribute = workspace:GetAttribute("RRWipeAnnounceAt")
    local v1 = workspace:GetAttribute("RRWipeOff") == true

    if not v1 and type(Attribute) == "number" then
        v1 = Attribute - workspace:GetServerTimeNow()
        return v1 > 0 and v1 or nil
    end

    return nil
end

local function clock(a1) -- Line: 62
    local v1 = math.max(0, (math.ceil(a1)))
    return string.format("%d:%02d", v1 // 60, v1 % 60)
end

local function long(a1) -- Line: 66
    local v1 = math.max(1, (math.ceil(a1 / 60)))

    if not (v1 >= 60) then
        return v1 .. (if v1 ~= 1 then " MINUTES" else " MINUTE")
    end

    local v2 = v1 // 60
    local v3 = v1 % 60

    return v2 .. (if v2 ~= 1 then " HOURS" else " HOUR") .. (v3 > 0 and " " .. v3 .. " MIN" or "")
end

local v4 = {
    Name = "RRWipe",
    ResetOnSpawn = false,
    DisplayOrder = 70,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u115 = Instance.new("ScreenGui")

for i, j in v4 do
    u115[i] = j
end

u115.Parent = u35
local v5 = {
    Name = "Banner",
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0,
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 90),
    Size = UDim2.new(0.94, 0, 0, 74),
    BackgroundColor3 = u100,
}
local u149 = Instance.new("Frame")

for k, n in v5 do
    u149[k] = n
end

u149.Parent = u115
v5 = {MaxSize = Vector2.new(860, 74)}
local v6 = Instance.new("UISizeConstraint")

for m, i5 in v5 do
    v6[m] = i5
end

v6.Parent = u149
v6 = {Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u84 or u72}
local u190 = Instance.new("UIStroke")

for i6, i7 in v6 do
    u190[i6] = i7
end

u190.Parent = u149
local u220 = label(
    u149,
    {
        Name = "Time",
        TextScaled = true,
        TextWrapped = false,
        Position = UDim2.new(0, 10, 0, 3),
        Size = UDim2.new(1, -20, 0.6, 0),
        Font = Enum.Font.GothamBlack,
    }
)
local v7 = Instance.new("UITextSizeConstraint")

for i8, i9 in {MaxTextSize = 40, MinTextSize = 12} do
    v7[i8] = i9
end

v7.Parent = u220
local v8 = label(
    u149,
    {
        Name = "What",
        TextScaled = true,
        TextWrapped = false,
        Text = "EVERYTHING YOU OWN WILL BE SEIZED  -  YOU WILL BE COMPENSATED IN SKILL POINTS",
        Position = UDim2.new(0, 56, 0.62, 0),
        Size = UDim2.new(1, -112, 0.32, 0),
    }
)
local v9 = Instance.new("UITextSizeConstraint")

for i10, i11 in {MaxTextSize = 16, MinTextSize = 7} do
    v9[i10] = i11
end

v9.Parent = v8
label(
    u149,
    {
        Name = "InfoKey",
        BackgroundTransparency = 0,
        TextSize = 11,
        Text = "I",
        Visible = false,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -36, 0.78, 0),
        Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = u61,
        Font = Enum.Font.GothamBold,
    }
)

v7 = {
    Name = "Info",
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "i",
    TextSize = 16,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -8, 0.78, 0),
    Size = UDim2.fromOffset(22, 22),
    BackgroundColor3 = u78,
    Font = Enum.Font.GothamBlack,
    TextColor3 = u61,
}
v8 = Instance.new("TextButton")

for i12, i13 in v7 do
    v8[i12] = i13
end

v8.Parent = u149
v7 = {CornerRadius = UDim.new(1, 0)}
v9 = Instance.new("UICorner")

for i14, i15 in v7 do
    v9[i14] = i15
end

v9.Parent = v8
v9 = {Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u84 or u72}
v7 = Instance.new("UIStroke")

for i16, i17 in v9 do
    v7[i16] = i17
end

v7.Parent = v8
;(game:GetService("TweenService")):Create(
    v7,
    TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    {Transparency = 0.85, Thickness = 5}
):Play()

v9 = {
    Name = "InfoPanel",
    BackgroundTransparency = 0.04,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    Visible = false,
    ZIndex = 5,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 172),
    Size = UDim2.new(0.94, 0, 0, 250),
    BackgroundColor3 = u61,
}
local u408 = Instance.new("TextButton")

for i18, i19 in v9 do
    u408[i18] = i19
end

u408.Parent = u115
v9 = {MaxSize = Vector2.new(620, 250)}
local v10 = Instance.new("UISizeConstraint")

for i20, i21 in v9 do
    v10[i20] = i21
end

v10.Parent = u408
v10 = {Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u78 or u72}
v9 = Instance.new("UIStroke")

for i22, i23 in v10 do
    v9[i22] = i23
end

v9.Parent = u408
label(
    u408,
    {
        Name = "Title",
        TextSize = 20,
        Text = "SKILL POINTS",
        ZIndex = 6,
        Position = UDim2.new(0, 14, 0, 8),
        Size = UDim2.new(1, -28, 0, 24),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u78,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
)

v9 = label(
    u408,
    {
        Name = "Body",
        TextSize = 14,
        TextScaled = true,
        ZIndex = 6,
        Position = UDim2.new(0, 14, 0, 36),
        Size = UDim2.new(1, -28, 1, -64),
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    }
)
local v11 = Instance.new("UITextSizeConstraint")

for i24, i25 in {MaxTextSize = 15, MinTextSize = 8} do
    v11[i24] = i25
end

v11.Parent = v9
label(
    u408,
    {
        Name = "Close",
        TextSize = 12,
        Text = "Click here or press I to close",
        ZIndex = 6,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 14, 1, -6),
        Size = UDim2.new(1, -28, 0, 16),
        Font = Enum.Font.GothamBold,
        TextColor3 = u89,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
)

v10 = RRWipeCore.RATES
v11 = {
    "When everything is seized you are paid back in skill points.",
    "-  1 point for every $"
        .. (dots(v10.ASSETS_PER_POINT))
            .. " of net worth at the wipe, up to " .. v10.MAX_POINTS .. " points.",
    "-  Net worth is everything you own: cash, items, cars and your home.",
    "Spend them at home after the wipe: the screen opens by itself, and later the gold computer at home has a Skill Points tab.",
}

for i26, i27 in RRWipeCore.SKILLS do
    table.insert(v11, i27.name .. ":  +" .. (RRWipeCore.pct(i27.per * 100)) .. " % " .. i27.text .. ", for each point.")
end

table.insert(v11, "Every wipe gives a new set: the old points and skills are replaced.")

v9.Text = table.concat(v11, "\n")

function v9(a1) -- Line: 117; upvalues: u408 (val), u149 (val)
    u408.Visible = a1 and u149.Visible
end

v8.Activated:Connect(function() -- Line: 118; upvalues: u408 (val), u149 (val)
    u408.Visible = not u408.Visible and u149.Visible
end)

u408.Activated:Connect(function() -- Line: 119; upvalues: u408 (val)
    u408.Visible = false
end)

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 120; upvalues: u149 (val), u408 (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.I then
        if u149.Visible then
            u408.Visible = not u408.Visible and u149.Visible
        end
    end
end)

v10 = {
    Name = "Message",
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    Visible = false,
    Active = false,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 90),
    Size = UDim2.new(0.9, 0, 0, 62),
    BackgroundColor3 = u61,
}
local u618 = Instance.new("Frame")

for i28, i29 in v10 do
    u618[i28] = i29
end

u618.Parent = u115
v10 = {MaxSize = Vector2.new(640, 62)}
v11 = Instance.new("UISizeConstraint")

for i30, i31 in v10 do
    v11[i30] = i31
end

v11.Parent = u618
v11 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u78 or u72}
local u659 = Instance.new("UIStroke")

for i32, i33 in v11 do
    u659[i32] = i33
end

u659.Parent = u618
local v12 = {
    Name = "Art",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(8, 8),
    Size = UDim2.fromOffset(46, 46),
    Image = RRWipeUI.ART.banner or "",
    ImageColor3 = u78,
    ScaleType = Enum.ScaleType.Fit,
    Visible = (RRWipeUI.ART.banner or "") ~= "",
}
local u697 = Instance.new("ImageLabel")

for i34, i35 in v12 do
    u697[i34] = i35
end

u697.Parent = u618
local u736 = label(
    u618,
    {
        Name = "Title",
        TextScaled = true,
        TextWrapped = false,
        Position = UDim2.new(0, if not u697.Visible then 10 else 60, 0, 5),
        Size = UDim2.new(1, -v12 - 10, 0, 22),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u78,
    }
)
local v13 = Instance.new("UITextSizeConstraint")

for i36, i37 in {MaxTextSize = 19, MinTextSize = 9} do
    v13[i36] = i37
end

v13.Parent = u736
local u773 = label(
    u618,
    {
        Name = "Text",
        TextScaled = true,
        Position = UDim2.new(0, v12, 0, 28),
        Size = UDim2.new(1, -v12 - 10, 0, 30),
        Font = Enum.Font.Gotham,
    }
)
v12 = Instance.new("UITextSizeConstraint")

for i38, i39 in {MaxTextSize = 13, MinTextSize = 7} do
    v12[i38] = i39
end

v12.Parent = u773
local u791 = 0

local function say(a1, a2, a3, a4, a5)
    -- Line: 139
    -- upvalues: u791 (ref), u736 (val), u773 (val), u659 (val), u697 (val), u78 (val), RRWipeUI (val), u618 (val)
    u791 = u791 + 1
    local u7 = u791
    u736.Text = a1
    u773.Text = a2
    u736.TextColor3 = a4 or u78
    u659.Color = a4 or u78
    u697.ImageColor3 = a4 or u78

    if u697.Visible then
        u697.Image = a5 or RRWipeUI.ART.banner
    end

    u618.Visible = true
    task.delay(
        a3,
        function() -- Line: 146; upvalues: u791 (upval), u7 (val), u618 (upval)
            if u791 == u7 then
                u618.Visible = false
            end
        end
    )
end

local u831 = label(
    u115,
    {
        Name = "Announce",
        TextSize = 30,
        TextWrapped = false,
        RichText = true,
        TextStrokeTransparency = 0.45,
        Visible = false,
        Active = false,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 90),
        Size = UDim2.new(0.96, 0, 0, 46),
        Font = Enum.Font.GothamBlack,
        TextColor3 = Color3.fromRGB(255, 58, 48),
        TextStrokeColor3 = Color3.new(0, 0, 0),
    }
)
local u836 = Instance.new("UIScale")

for i40, i41 in {} do
    u836[i40] = i41
end

u836.Parent = u831
local u881 = label(
    u115,
    {
        Name = "AnnounceSub",
        TextSize = 19,
        TextWrapped = false,
        TextStrokeTransparency = 0.45,
        Text = "YOU WILL BE COMPENSATED WITH SKILL POINTS",
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 136),
        Size = UDim2.fromOffset(0, 26),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamBlack,
        TextColor3 = Color3.fromRGB(255, 58, 48),
        TextStrokeColor3 = Color3.new(0, 0, 0),
    }
)
local u886 = Instance.new("UIScale")

for i42, i43 in {} do
    u886[i42] = i43
end

u886.Parent = u881
local u903 = Instance.new("UIScale")

for i44, i45 in {} do
    u903[i44] = i45
end

u903.Parent = u408
local u916 = 172
local v14 = {
    Name = "Info",
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "i",
    TextSize = 17,
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(1, 10, 0.5, 0),
    Size = UDim2.fromOffset(24, 24),
    BackgroundColor3 = u78,
    Font = Enum.Font.GothamBlack,
    TextColor3 = u61,
}
local v15 = Instance.new("TextButton")

for i46, i47 in v14 do
    v15[i46] = i47
end

v15.Parent = u881
v14 = {CornerRadius = UDim.new(1, 0)}
local v16 = Instance.new("UICorner")

for i48, i49 in v14 do
    v16[i48] = i49
end

v16.Parent = v15
v16 = {Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u84 or u72}
v14 = Instance.new("UIStroke")

for i50, i51 in v16 do
    v14[i50] = i51
end

v14.Parent = v15
v15.Activated:Connect(function() -- Line: 168; upvalues: u149 (val), u408 (val)
    if not u149.Visible then
        u408.Visible = not u408.Visible
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 169; upvalues: u149 (val), u408 (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.I and not u149.Visible then
        if u408.Visible then
            u408.Visible = false
        end
    end
end)

local u1005 = 0

function v15(a1) -- Line: 174
    local v1 = math.max(0, (math.floor(a1)))
    return string.format("%d:%02d:%02d", v1 // 3600, v1 % 3600 // 60, v1 % 60)
end

function v16() -- Line: 178; upvalues: u1005 (ref)
    u1005 = os.clock() + 30
end

local v17 = {
    Name = "Welcome",
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    Visible = false,
    ZIndex = 8,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 90),
    Size = UDim2.new(0.94, 0, 0, 96),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
}
local u1033 = Instance.new("TextButton")

for i52, i53 in v17 do
    u1033[i52] = i53
end

u1033.Parent = u115
v17 = {MaxSize = Vector2.new(780, 96)}
local v18 = Instance.new("UISizeConstraint")

for i54, i55 in v17 do
    v18[i54] = i55
end

v18.Parent = u1033
v17 = {
    Rotation = 90,
    Color = ColorSequence.new(Color3.fromRGB(255, 236, 130), Color3.fromRGB(255, 190, 40)),
}
v18 = Instance.new("UIGradient")

for i56, i57 in v17 do
    v18[i56] = i57
end

v18.Parent = u1033
v18 = {Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u78 or u72}
v17 = Instance.new("UIStroke")

for i58, i59 in v18 do
    v17[i58] = i59
end

v17.Parent = u1033
;(game:GetService("TweenService")):Create(
    v17,
    TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    {Thickness = 7, Transparency = 0.45}
):Play()

local u1157 = label(
    u1033,
    {
        Name = "Title",
        TextScaled = true,
        TextWrapped = false,
        ZIndex = 9,
        Position = UDim2.new(0, 14, 0, 7),
        Size = UDim2.new(1, -28, 0, 38),
        Font = Enum.Font.GothamBlack,
        TextColor3 = Color3.fromRGB(28, 24, 10),
    }
)
local v19 = Instance.new("UITextSizeConstraint")

for i60, i61 in {MaxTextSize = 32, MinTextSize = 12} do
    v19[i60] = i61
end

v19.Parent = u1157
local u1197 = label(
    u1033,
    {
        Name = "Text",
        TextScaled = true,
        ZIndex = 9,
        Position = UDim2.new(0, 14, 0, 48),
        Size = UDim2.new(1, -28, 0, 42),
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(52, 42, 12),
    }
)
local v20 = Instance.new("UITextSizeConstraint")

for i62, i63 in {MaxTextSize = 17, MinTextSize = 8} do
    v20[i62] = i63
end

v20.Parent = u1197
local u1214 = 0

u1033.Activated:Connect(function() -- Line: 196; upvalues: u1033 (val)
    u1033.Visible = false
end)

function v20(a1, a2, a3) -- Line: 197; upvalues: u1214 (ref), u1157 (val), u1197 (val), u1033 (val)
    u1214 = u1214 + 1
    local u5 = u1214
    u1157.Text = a1
    u1197.Text = a2
    u1033.Visible = true

    task.delay(
        a3,
        function() -- Line: 202; upvalues: u1214 (upval), u5 (val), u1033 (upval)
            if u1214 == u5 then
                u1033.Visible = false
            end
        end
    )
end

local u1227 = Instance.new("ScreenGui")

for i64, i65 in {
    Name = "RRWipeCover",
    ResetOnSpawn = false,
    DisplayOrder = 1000,
    IgnoreGuiInset = true,
    Enabled = false,
} do
    u1227[i64] = i65
end

u1227.Parent = u35
local v21 = {
    BorderSizePixel = 0,
    Active = true,
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(14, 10, 10),
}
local v22 = Instance.new("Frame")

for i66, i67 in v21 do
    v22[i66] = i67
end

v22.Parent = u1227
v21 = label(
    v22,
    {
        TextScaled = true,
        Text = "FEDERAL CONFISCATION",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 0.47, 0),
        Size = UDim2.new(0.9, 0, 0, 64),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u95,
    }
)
local v23 = Instance.new("UITextSizeConstraint")

for i68, i69 in {MaxTextSize = 54, MinTextSize = 16} do
    v23[i68] = i69
end

v23.Parent = v21
label(
    v22,
    {
        TextSize = 18,
        Text = "Your assets and property have been confiscated.\nA new cycle begins: you are being taken home to Looty Sands. Your skill points are waiting there.",
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0.49, 0),
        Size = UDim2.new(0.86, 0, 0, 80),
    }
)

local v24 = {
    Name = "RRSkills",
    ResetOnSpawn = false,
    DisplayOrder = 80,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u1332 = Instance.new("ScreenGui")

for i70, i71 in v24 do
    u1332[i70] = i71
end

u1332.Parent = u35
v24 = {
    Name = "Skills",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Visible = false,
    Active = true,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(820, 496),
    BackgroundColor3 = u61,
}
local u1362 = Instance.new("Frame")

for i72, i73 in v24 do
    u1362[i72] = i73
end

u1362.Parent = u1332
v23 = {
    Name = "SkillsShade",
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 0,
    Position = UDim2.fromOffset(0, -200),
    Size = UDim2.new(1, 0, 1, 400),
    BackgroundColor3 = Color3.new(0, 0, 0),
}
local u1394 = Instance.new("Frame")

for i74, i75 in v23 do
    u1394[i74] = i75
end

u1394.Parent = u1332

function v23(a1) -- Line: 220
    pcall(function() -- Line: 221; upvalues: a1 (val)
        local Lighting = game:GetService("Lighting")
        local v1 = Lighting:FindFirstChild("RRWipeDim")
        local RRWipeBlur = Lighting:FindFirstChild("RRWipeBlur")

        if not a1 and not v1 and not RRWipeBlur then
            return
        end

        local v2 = v1

        if not v2 then
            v2 = Instance.new("ColorCorrectionEffect")

            for i, j in {Name = "RRWipeDim", Brightness = -0.35, Contrast = -0.05, Enabled = false} do
                v2[i] = j
            end

            v2.Parent = Lighting
        end

        v1 = v2
        v2 = RRWipeBlur

        if not v2 then
            v2 = Instance.new("BlurEffect")

            for k, n in {Name = "RRWipeBlur", Size = 14, Enabled = false} do
                v2[k] = n
            end

            v2.Parent = Lighting
        end

        v1.Enabled = a1
        v2.Enabled = a1
    end)
end

local u1412 = Instance.new("UIScale")

for i76, i77 in {} do
    u1412[i76] = i77
end

u1412.Parent = u1362
local v25 = {
    Name = "FreeMouse",
    BackgroundTransparency = 1,
    Text = "",
    Modal = true,
    Size = UDim2.fromOffset(0, 0),
}
local v26 = Instance.new("TextButton")
local v27 = nil

for i78, i79 in v25, v27 do
    v26[i78] = i79
end

v26.Parent = u1362
label(
    u1362,
    {
        Name = "Thanks",
        TextSize = 26,
        Text = "THANK YOU FOR PLAYING THE LAST CYCLE",
        Position = UDim2.fromOffset(24, 12),
        Size = UDim2.fromOffset(700, 32),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u78,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
)

local v28 = {
    Name = "HeadStart",
    TextSize = 18,
    Text = "These skill points are your head start in the new one. Place them now - or later on the gold computer at home (Skill Points).",
    Position = UDim2.fromOffset(24, 50),
    Size = UDim2.fromOffset(720, 52),
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
}
label(u1362, v28)

if (RRWipeUI.ART.banner or "") ~= "" then
    v25 = {
        Name = "Art",
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(22, 12),
        Size = UDim2.fromOffset(58, 58),
        Image = RRWipeUI.ART.banner,
        ImageColor3 = u78,
        ScaleType = Enum.ScaleType.Fit,
    }
    v26 = Instance.new("ImageLabel")

    for i80, i81 in v25 do
        v26[i80] = i81
    end

    v26.Parent = u1362
    v25 = u1362.Thanks
    v26 = u1362.HeadStart
    v28 = UDim2.fromOffset(92, 12)
    v27 = UDim2.fromOffset(92, 50)
    v25.Position = v28
    v26.Position = v27
    v25 = u1362.Thanks
    v26 = u1362.HeadStart
    v28 = UDim2.fromOffset(660, 32)
    v27 = UDim2.fromOffset(660, 52)
    v25.Size = v28
    v26.Size = v27
end

v26 = {
    Name = "Close",
    BorderSizePixel = 0,
    TextSize = 16,
    Text = "X",
    Selectable = true,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -14, 0, 14),
    Size = UDim2.fromOffset(40, 40),
    BackgroundColor3 = u67,
    Font = Enum.Font.GothamBold,
    TextColor3 = u84,
}
local u1552 = Instance.new("TextButton")

for i82, i83 in v26 do
    u1552[i82] = i83
end

u1552.Parent = u1362
v28 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u72}
v26 = Instance.new("UIStroke")

for i84, i85 in v28 do
    v26[i84] = i85
end

v26.Parent = u1552
local u1596 = RRWipeUI.pane(
    u1362,
    {
        colors = {
            panel = u61,
            cell = u67,
            edge = u72,
            text = u84,
            soft = u89,
            lime = u78,
        },
    }
)
local Size = u1362.Thanks.Size
local Size_2 = u1362.HeadStart.Size
local v29 = u1362.Thanks
local v30 = Instance.new("UITextSizeConstraint")

for i86, i87 in {MaxTextSize = 26, MinTextSize = 12} do
    v30[i86] = i87
end

v30.Parent = v29
v29 = u1362.HeadStart
v30 = Instance.new("UITextSizeConstraint")

for i88, i89 in {MaxTextSize = 18, MinTextSize = 11} do
    v30[i88] = i89
end

v30.Parent = v29

local function fit()
    -- Line: 248
    -- upvalues: u1332 (val), UserInputService (val), u1412 (val), u1362 (val), u1552 (val), u1596 (val), Size (val)
    -- upvalues: Size_2 (val)
    local AbsoluteSize = u1332.AbsoluteSize

    if not (AbsoluteSize.X < 32) and not (AbsoluteSize.Y < 32) then
        local v1

        if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
            local v2 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
                or Vector2.new(1280, 720)
            u1412.Scale = math.min(1, v2.X / 860, v2.Y / 536)
            u1362.Size = UDim2.fromOffset(820, 496)
            u1552.Size = UDim2.fromOffset(40, 40)
            local Thanks_2 = u1362.Thanks
            local HeadStart_2 = u1362.HeadStart
            Thanks_2.Size = Size
            HeadStart_2.Size = Size_2

            u1596.layout(24, 112, 772, 372)
        else
            local v3 = math.min(820, AbsoluteSize.X - 16)
            local v4 = math.min(496, AbsoluteSize.Y - 12)
            u1412.Scale = 1
            u1362.Size = UDim2.fromOffset(v3, v4)
            u1552.Size = UDim2.fromOffset(44, 44)
            u1362.Thanks.Size = UDim2.new(1, -u1362.Thanks.Position.X.Offset - 66, 0, 32)
            u1362.HeadStart.Size = UDim2.new(1, -u1362.HeadStart.Position.X.Offset - 66, 0, 56)

            u1596.layout(12, 112, v3 - 24, v4 - 120)
        end

        local Thanks_3 = u1362.Thanks
        local HeadStart_3 = u1362.HeadStart
        Thanks_3.TextScaled = v1
        HeadStart_3.TextScaled = v1
    end
end

fit()
;(u1332:GetPropertyChangedSignal("AbsoluteSize")):Connect(fit)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fit)

local function setOpen(a1)
    -- Line: 274
    -- upvalues: LocalPlayer (val), u1362 (val), fit (val), u1394 (val), u1596 (val), u52 (ref), RunService (val)
    -- upvalues: UserInputService (val), GuiService (val), RRWipeUI (val), say (val)
    local Visible, v1

    if not a1 then
        Visible = u1362.Visible
        fit()

        u1362.Visible = a1
        u1394.Visible = a1

        pcall(function() -- Line: 221; upvalues: a1 (val)
            local Lighting = game:GetService("Lighting")
            local v1 = Lighting:FindFirstChild("RRWipeDim")
            local RRWipeBlur = Lighting:FindFirstChild("RRWipeBlur")

            if not a1 and not v1 and not RRWipeBlur then
                return
            end

            local v2 = v1

            if not v2 then
                v2 = Instance.new("ColorCorrectionEffect")

                for i, j in {Name = "RRWipeDim", Brightness = -0.35, Contrast = -0.05, Enabled = false} do
                    v2[i] = j
                end

                v2.Parent = Lighting
            end

            v1 = v2
            v2 = RRWipeBlur

            if not v2 then
                v2 = Instance.new("BlurEffect")

                for k, n in {Name = "RRWipeBlur", Size = 14, Enabled = false} do
                    v2[k] = n
                end

                v2.Parent = Lighting
            end

            v1.Enabled = a1
            v2.Enabled = a1
        end)

        u1596.frame.Visible = a1

        if u52 then
            pcall(u52.set, "wipeskills", a1)
        end

        pcall(function() -- Line: 283; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRWipeMouse")
        end)

        if a1 then
            RunService:BindToRenderStep(
                "RRWipeMouse",
                Enum.RenderPriority.Last.Value + 1,
                function() -- Line: 284; upvalues: UserInputService (upval)
                    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                end
            )
        end

        if a1 then
            u1596.refresh()

            if not UserInputService:GetLastInputType().Name:find("Gamepad") then
                return
            end

            GuiService.SelectedObject = u1596.first

            return
        end

        if Visible then
            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u1362) then
                GuiService.SelectedObject = nil
            end

            _, v1 = RRWipeUI.state()

            if v1 > 0 then
                say("GO TO THE GOLD COMPUTER AT HOME TO PLACE YOUR SKILL POINTS", v1 .. " point" .. (if v1 ~= 1 then "s" else "") .. " left. Gold computer, Skill Points tab - whenever you want.", 8, nil, RRWipeUI.ART.pipOn)
            end
        end

        return
    end

    if not (workspace:GetAttribute("RRWipeOff") == true) and not LocalPlayer:GetAttribute("RRWiping") then
        Visible = u1362.Visible
        fit()

        u1362.Visible = a1
        u1394.Visible = a1

        pcall(function() -- Line: 221; upvalues: a1 (val)
            local Lighting = game:GetService("Lighting")
            local v1 = Lighting:FindFirstChild("RRWipeDim")
            local RRWipeBlur = Lighting:FindFirstChild("RRWipeBlur")

            if not a1 and not v1 and not RRWipeBlur then
                return
            end

            local v2 = v1

            if not v2 then
                v2 = Instance.new("ColorCorrectionEffect")

                for i, j in {Name = "RRWipeDim", Brightness = -0.35, Contrast = -0.05, Enabled = false} do
                    v2[i] = j
                end

                v2.Parent = Lighting
            end

            v1 = v2
            v2 = RRWipeBlur

            if not v2 then
                v2 = Instance.new("BlurEffect")

                for k, n in {Name = "RRWipeBlur", Size = 14, Enabled = false} do
                    v2[k] = n
                end

                v2.Parent = Lighting
            end

            v1.Enabled = a1
            v2.Enabled = a1
        end)

        u1596.frame.Visible = a1

        if u52 then
            pcall(u52.set, "wipeskills", a1)
        end

        pcall(function() -- Line: 283; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRWipeMouse")
        end)

        if a1 then
            RunService:BindToRenderStep(
                "RRWipeMouse",
                Enum.RenderPriority.Last.Value + 1,
                function() -- Line: 284; upvalues: UserInputService (upval)
                    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                end
            )
        end

        if a1 then
            u1596.refresh()

            if not UserInputService:GetLastInputType().Name:find("Gamepad") then
                return
            end

            GuiService.SelectedObject = u1596.first

            return
        end

        if Visible then
            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u1362) then
                GuiService.SelectedObject = nil
            end

            _, v1 = RRWipeUI.state()

            if v1 > 0 then
                say("GO TO THE GOLD COMPUTER AT HOME TO PLACE YOUR SKILL POINTS", v1 .. " point" .. (if v1 ~= 1 then "s" else "") .. " left. Gold computer, Skill Points tab - whenever you want.", 8, nil, RRWipeUI.ART.pipOn)
            end
        end
    end
end

u1552.Activated:Connect(function() -- Line: 294; upvalues: setOpen (val)
    setOpen(false)
end)

local TweenService = game:GetService("TweenService")
Color3.fromRGB(255, 203, 62)

local v31 = {
    Name = "IntroShade",
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    Modal = true,
    Visible = false,
    Selectable = false,
    ZIndex = 20,
    Position = UDim2.fromOffset(0, -200),
    Size = UDim2.new(1, 0, 1, 400),
    BackgroundColor3 = Color3.new(0, 0, 0),
}
local u1705 = Instance.new("TextButton")

for i90, i91 in v31 do
    u1705[i90] = i91
end

u1705.Parent = u1332
local v32 = {
    Name = "Reward",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 21,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(760, 430),
    BackgroundColor3 = u61,
}
v31 = Instance.new("Frame")

for i92, i93 in v32 do
    v31[i92] = i93
end

v31.Parent = u1705
local u1752 = Instance.new("UIScale")

for i94, i95 in {} do
    u1752[i94] = i95
end

u1752.Parent = v31
local u1781 = label(
    v31,
    {
        Name = "Title",
        TextScaled = true,
        TextWrapped = false,
        ZIndex = 22,
        Position = UDim2.fromOffset(20, 8),
        Size = UDim2.new(1, -40, 0, 46),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u78,
    }
)
local v33 = Instance.new("UITextSizeConstraint")

for i96, i97 in {MaxTextSize = 38, MinTextSize = 14} do
    v33[i96] = i97
end

v33.Parent = u1781
local u1814 = label(
    v31,
    {
        Name = "Text",
        TextSize = 21,
        ZIndex = 22,
        Position = UDim2.fromOffset(40, 66),
        Size = UDim2.new(1, -80, 0, 60),
        Font = Enum.Font.GothamMedium,
    }
)
local u1830 = label(
    v31,
    {
        Name = "Caption",
        TextSize = 19,
        ZIndex = 22,
        Position = UDim2.fromOffset(24, 146),
        Size = UDim2.new(1, -48, 0, 24),
        Font = Enum.Font.GothamBold,
        TextColor3 = u89,
    }
)
local u1852 = label(
    v31,
    {
        Name = "Number",
        TextSize = 96,
        TextWrapped = false,
        ZIndex = 22,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, 226),
        Size = UDim2.new(1, -48, 0, 104),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u78,
    }
)
local u1857 = Instance.new("UIScale")

for i98, i99 in {} do
    u1857[i98] = i99
end

u1857.Parent = u1852
local u1887 = label(
    v31,
    {
        Name = "Foot",
        TextSize = 17,
        RichText = true,
        ZIndex = 22,
        Position = UDim2.fromOffset(40, 290),
        Size = UDim2.new(1, -80, 0, 68),
        Font = Enum.Font.Gotham,
        TextColor3 = u84,
    }
)
local v34 = {
    Name = "Next",
    BorderSizePixel = 0,
    TextSize = 21,
    Text = "NEXT",
    Selectable = true,
    Visible = false,
    ZIndex = 22,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -8),
    Size = UDim2.fromOffset(250, 56),
    BackgroundColor3 = u78,
    Font = Enum.Font.GothamBlack,
    TextColor3 = u61,
}
local u1909 = Instance.new("TextButton")

for i100, i101 in v34 do
    u1909[i100] = i101
end

u1909.Parent = v31
v34 = {Name = "IntroFx", BackgroundTransparency = 1, ZIndex = 30, Size = UDim2.fromScale(1, 1)}
local u1930 = Instance.new("Frame")

for i102, i103 in v34 do
    u1930[i102] = i103
end

u1930.Parent = u1332

for i104, i105 in {u1781, u1814, u1830, u1852, u1887} do
    i105.TextStrokeTransparency = 0.5
end

function v34() -- Line: 318; upvalues: u1705 (val), LocalPlayer (val)
    return u1705.Visible
        and not (workspace:GetAttribute("RRWipeOff") == true)
            and not LocalPlayer:GetAttribute("RRWiping")
end

local function onScreen(a1) -- Line: 320; upvalues: u35 (val)
    local Parent

    while a1 do
        if a1 == u35 then
            break
        end

        if a1:IsA("GuiObject") and not a1.Visible then
            return false
        end

        if a1:IsA("ScreenGui") and not a1.Enabled then
            return false
        end

        Parent = a1.Parent
    end

    return a1 == u35
end

local function cashSpot()
    -- Line: 328
    -- upvalues: dots (val), LocalPlayer (val), u35 (val), u1332 (val), onScreen (val)
    local ViewportSize

    if not workspace.CurrentCamera then
        ViewportSize = Vector2.new(1280, 720)
    else
        ViewportSize = workspace.CurrentCamera.ViewportSize

        if not ViewportSize then
            ViewportSize = Vector2.new(1280, 720)
        end
    end

    local u21 = dots((math.max(0, (tonumber((LocalPlayer:GetAttribute("RRCash")))) or 0)))
    local u22 = nil

    pcall(function()
        -- Line: 332
        -- upvalues: u35 (upval), u1332 (upval), u21 (val), onScreen (upval), ViewportSize (val), u22 (ref)
        local AbsolutePosition, AbsoluteSize, X

        for i, j in u35:GetDescendants() do
            if j:IsA("TextLabel")
                and not j:IsDescendantOf(u1332)
                and (j.ContentText:gsub("[%$%s]", "")) == u21
                and onScreen(j) then
                AbsolutePosition = j.AbsolutePosition
                AbsoluteSize = j.AbsoluteSize

                if 0 < AbsoluteSize.X then
                    X = AbsolutePosition.X

                    if ViewportSize.X * 0.6 < X
                        and AbsolutePosition.Y < ViewportSize.Y * 0.25 then
                        u22 = {AbsolutePosition + AbsoluteSize / 2, AbsoluteSize}
                        return
                    end
                end
            end
        end
    end)

    if u22 then
        return u22[1], u22[2]
    end

    return (Vector2.new(ViewportSize.X - 46, 30)), (Vector2.new(60, 20))
end

local function countUp(a1, a2, a3)
    -- Line: 343
    -- upvalues: u1705 (val), LocalPlayer (val), u1852 (val), dots (val), RunService (val), u1857 (val)
    -- upvalues: TweenService (val)
    local Visible, v1
    local v2 = os.clock()
    local v3, v4, v5 = a3, a2, a1

    while true do
        Visible = u1705.Visible
            and not (workspace:GetAttribute("RRWipeOff") == true)
                and not LocalPlayer:GetAttribute("RRWiping")

        if not Visible then
            break
        end

        v1 = math.min(1, ((os.clock()) - v2) / v3)
        u1852.Text = v4 .. dots(v5 * (1 - (1 - v1) ^ 3))

        if v1 >= 1 then
            break
        end

        RunService.RenderStepped:Wait()
    end

    u1852.Text = v4 .. dots(v5)
    u1857.Scale = 1.18

    TweenService:Create(
        u1857,
        TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        {Scale = 1}
    ):Play()
end

local function flyCash(a1)
    -- Line: 355
    -- upvalues: cashSpot (val), u1852 (val), u78 (val), u1930 (val), u72 (val), TweenService (val), label (val)
    -- upvalues: dots (val)
    local UICorner, v1, v2, v3
    local v4, v5 = cashSpot()
    local v6 = u1852.AbsolutePosition + u1852.AbsoluteSize / 2
    local v7 = Random.new()

    for i = 1, 10 do
        v3 = {
            BorderSizePixel = 0,
            ZIndex = 31,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(v6.X + v7:NextInteger(-90, 90), v6.Y + v7:NextInteger(-22, 22)),
            Size = UDim2.fromOffset(20, 20),
            BackgroundColor3 = u78,
        }
        local u49 = Instance.new("Frame")

        for j, k in v3 do
            u49[j] = k
        end

        u49.Parent = u1930
        v3 = {CornerRadius = UDim.new(1, 0)}
        UICorner = Instance.new("UICorner")

        for n, m in v3 do
            UICorner[n] = m
        end

        UICorner.Parent = u49
        v2 = {
            Thickness = 2,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = (Color3.fromRGB(70, 100, 12)) or u72,
        }
        v1 = Instance.new("UIStroke")

        for i5, i6 in v2 do
            v1[i5] = i6
        end

        v1.Parent = u49
        v3 = TweenService:Create(
            u49,
            TweenInfo.new(i * 0.04 + 0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, i * 0.03),
            {
                Position = UDim2.fromOffset(v4.X, v4.Y),
                Size = UDim2.fromOffset(9, 9),
            }
        )

        v3.Completed:Connect(function() -- Line: 365; upvalues: u49 (val)
            u49:Destroy()
        end)

        v3:Play()
    end

    v7 = label(
        u1930,
        {
            TextSize = 30,
            TextWrapped = false,
            ZIndex = 32,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(v6.X, v6.Y - 58),
            Size = UDim2.fromOffset(280, 40),
            Font = Enum.Font.GothamBlack,
            TextColor3 = u78,
            Text = "+$" .. dots(a1),
        }
    )
    v6 = TweenService:Create(
        v7,
        TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {TextSize = 14, Position = UDim2.fromOffset(v4.X, v4.Y)}
    )

    v6:Play()
    v6.Completed:Wait()
    v7:Destroy()

    local v8 = {
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        ZIndex = 31,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(v4.X, v4.Y),
        Size = UDim2.fromOffset(v5.X + 16, v5.Y + 12),
        BackgroundColor3 = u78,
    }
    local u255 = Instance.new("Frame")

    for i7, i8 in v8 do
        u255[i7] = i8
    end

    u255.Parent = u1930
    v8 = {CornerRadius = UDim.new(0, 6)}
    v6 = Instance.new("UICorner")

    for i9, i10 in v8 do
        v6[i9] = i10
    end

    v6.Parent = u255
    local v9 = {Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u78 or u72}
    v4 = Instance.new("UIStroke")

    for i11, i12 in v9 do
        v4[i11] = i12
    end

    v4.Parent = u255
    TweenService:Create(
        v4,
        TweenInfo.new(0.8),
        {Transparency = 1}
    ):Play()

    v4 = TweenService:Create(
        u255,
        TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(v5.X + 64, v5.Y + 46),
        }
    )
    v4.Completed:Connect(function() -- Line: 381; upvalues: u255 (val)
        u255:Destroy()
    end)

    v4:Play()
    task.wait(0.3)
end

local function waitNext(a1)
    -- Line: 385
    -- upvalues: u1909 (val), UserInputService (val), GuiService (val), u1705 (val), LocalPlayer (val)
    local Visible
    u1909.Text = a1
    u1909.Visible = true

    if UserInputService:GetLastInputType().Name:find("Gamepad") then
        GuiService.SelectedObject = u1909
    end

    local u50 = false
    local v1 = u1909.Activated:Connect(function() -- Line: 390; upvalues: u50 (ref)
        u50 = true
    end)
    local v2 = UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 391; upvalues: u50 (ref)
        if not a2 then
            if a1.KeyCode == Enum.KeyCode.Return
                or a1.KeyCode == Enum.KeyCode.KeypadEnter then
                u50 = true
            end
        end
    end)

    while not u50 do
        Visible = u1705.Visible
            and not (workspace:GetAttribute("RRWipeOff") == true)
                and not LocalPlayer:GetAttribute("RRWiping")

        if not Visible then
            break
        end

        task.wait()
    end

    v1:Disconnect()
    v2:Disconnect()

    u1909.Visible = false
end

local function fitReward()
    -- Line: 399
    -- upvalues: u1332 (val), UserInputService (val), u1752 (val), u1909 (val), u1887 (val)
    local AbsoluteSize = u1332.AbsoluteSize

    if not (AbsoluteSize.X < 32) and not (AbsoluteSize.Y < 32) then
        local v1

        if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
            AbsoluteSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
                or Vector2.new(1280, 720)
        end

        local v2 = v1
            and math.min(1, (AbsoluteSize.X - 16) / 760, (AbsoluteSize.Y - 12) / 430)
            or math.min(1, AbsoluteSize.X / 800, AbsoluteSize.Y / 500)
        u1752.Scale = v2
        local v3 = v1 and math.max(56, (math.ceil(44 / v2))) or 56
        u1909.Size = UDim2.fromOffset(250, v3)
        u1887.Size = UDim2.new(1, -80, 0, (math.clamp(126 - v3, 28, 68)))
    end
end

;(u1332:GetPropertyChangedSignal("AbsoluteSize")):Connect(fitReward)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fitReward)
fitReward()

local u2006 = false

local function intro(a1, a2, a3, a4, a5)
    -- Line: 414
    -- upvalues: u2006 (ref), LocalPlayer (val), fitReward (val), u1909 (val), u618 (val), u1033 (val), u1705 (val)
    -- upvalues: u52 (ref), RunService (val), UserInputService (val), u1781 (val), u1814 (val), u1830 (val), u1887 (val)
    -- upvalues: u1852 (val), countUp (val), flyCash (val), waitNext (val), dots (val), GuiService (val), u1930 (val)
    if not u2006
        and not (workspace:GetAttribute("RRWipeOff") == true)
        and not LocalPlayer:GetAttribute("RRWiping") then
        u2006 = true
        fitReward()

        u1909.Visible = false
        u618.Visible = false
        u1033.Visible = false
        u1705.Visible = true
        local u30 = true

        pcall(function() -- Line: 221; upvalues: u30 (val)
            local Lighting = game:GetService("Lighting")
            local v1 = Lighting:FindFirstChild("RRWipeDim")
            local RRWipeBlur = Lighting:FindFirstChild("RRWipeBlur")

            if not u30 and not v1 and not RRWipeBlur then
                return
            end

            local v2 = v1

            if not v2 then
                v2 = Instance.new("ColorCorrectionEffect")

                for i, j in {Name = "RRWipeDim", Brightness = -0.35, Contrast = -0.05, Enabled = false} do
                    v2[i] = j
                end

                v2.Parent = Lighting
            end

            v1 = v2
            v2 = RRWipeBlur

            if not v2 then
                v2 = Instance.new("BlurEffect")

                for k, n in {Name = "RRWipeBlur", Size = 14, Enabled = false} do
                    v2[k] = n
                end

                v2.Parent = Lighting
            end

            v1.Enabled = u30
            v2.Enabled = u30
        end)

        if u52 then
            pcall(u52.set, "wipeintro", true)
        end

        pcall(function() -- Line: 424; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRWipeIntroMouse")
        end)

        RunService:BindToRenderStep(
            "RRWipeIntroMouse",
            Enum.RenderPriority.Last.Value + 1,
            function() -- Line: 425; upvalues: UserInputService (upval)
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
        )

        local success_4, err = pcall(function()
            -- Line: 426
            -- upvalues: a1 (val), u1781 (upval), u1814 (upval), a4 (val), u1830 (upval), u1887 (upval), a5 (val)
            -- upvalues: u1852 (upval), countUp (upval), u1705 (upval), LocalPlayer (upval), flyCash (upval)
            -- upvalues: waitNext (upval), a2 (val), dots (upval), a3 (val)
            local v1, v2

            if a1 > 0 then
                u1781.Text = "THANK YOU FOR PLAYING THE LAST CYCLE"
                u1814.Text = (if not a4 then "" else "A wipe happened while you were away. ")
                    .. "You're a very valuable player. So you don't start from zero, here is your cash reward."
                u1830.Text = "YOUR CASH REWARD"
                v1 = u1887
                v2 = u1887
                local GothamBold = Enum.Font.GothamBold
                v1.TextSize = 25
                v2.Font = GothamBold
                u1887.Text = a5 and a5 .. " What you build now is yours to keep." or ""
                u1852.Text = "$0"

                task.wait(0.6)
                countUp(a1, "$", 1.6)
                task.wait(0.25)

                local Visible = u1705.Visible
                    and not (workspace:GetAttribute("RRWipeOff") == true)
                        and not LocalPlayer:GetAttribute("RRWiping")

                if Visible then
                    flyCash(a1)
                end

                waitNext(if not (a2 > 0) then "LET'S GO" else "NEXT")
            end

            if a2 > 0 then
                local Visible_2 = u1705.Visible
                    and not (workspace:GetAttribute("RRWipeOff") == true)
                        and not LocalPlayer:GetAttribute("RRWiping")

                if Visible_2 then
                    u1781.Text = "YOUR SKILL POINTS"
                    u1814.Text = "Everything you owned was worth $"
                        .. (dots(a3)) .. ". We've compensated you with skill points. Here's how many you earned."
                    u1830.Text = "SKILL POINTS EARNED"
                    v1 = u1887
                    v2 = u1887
                    local Gotham = Enum.Font.Gotham
                    v1.TextSize = 17
                    v2.Font = Gotham
                    u1887.Text = "Each point is a buff for this whole cycle: more money, better loot or faster money cleaning."
                    u1852.Text = "0"

                    task.wait(0.4)
                    countUp(a2, "", (math.clamp(0.5 + a2 * 0.06, 0.8, 2)))
                    waitNext("NEXT")
                end
            end
        end)

        if not success_4 then
            warn("[Wipe] reward cards:", err)
        end

        u1705.Visible = false
        local u73 = false

        pcall(function() -- Line: 221; upvalues: u73 (val)
            local Lighting = game:GetService("Lighting")
            local v1 = Lighting:FindFirstChild("RRWipeDim")
            local RRWipeBlur = Lighting:FindFirstChild("RRWipeBlur")

            if not u73 and not v1 and not RRWipeBlur then
                return
            end

            local v2 = v1

            if not v2 then
                v2 = Instance.new("ColorCorrectionEffect")

                for i, j in {Name = "RRWipeDim", Brightness = -0.35, Contrast = -0.05, Enabled = false} do
                    v2[i] = j
                end

                v2.Parent = Lighting
            end

            v1 = v2
            v2 = RRWipeBlur

            if not v2 then
                v2 = Instance.new("BlurEffect")

                for k, n in {Name = "RRWipeBlur", Size = 14, Enabled = false} do
                    v2[k] = n
                end

                v2.Parent = Lighting
            end

            v1.Enabled = u73
            v2.Enabled = u73
        end)

        u1909.Visible = false
        pcall(function() -- Line: 456; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRWipeIntroMouse")
        end)

        if u52 then
            pcall(u52.set, "wipeintro", false)
        end

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u1705) then
            GuiService.SelectedObject = nil
        end

        for i, j in u1930:GetChildren() do
            j:Destroy()
        end

        u2006 = false
    end
end

task.spawn(function() -- Line: 463; upvalues: u1705 (val), u1362 (val)
    while true do
        task.wait(1)

        if not u1705.Visible and not u1362.Visible then
            local u7 = false
            pcall(function() -- Line: 221; upvalues: u7 (val)
                local Lighting = game:GetService("Lighting")
                local v1 = Lighting:FindFirstChild("RRWipeDim")
                local RRWipeBlur = Lighting:FindFirstChild("RRWipeBlur")

                if not u7 and not v1 and not RRWipeBlur then
                    return
                end

                local v2 = v1

                if not v2 then
                    v2 = Instance.new("ColorCorrectionEffect")

                    for i, j in {Name = "RRWipeDim", Brightness = -0.35, Contrast = -0.05, Enabled = false} do
                        v2[i] = j
                    end

                    v2.Parent = Lighting
                end

                v1 = v2
                v2 = RRWipeBlur

                if not v2 then
                    v2 = Instance.new("BlurEffect")

                    for k, n in {Name = "RRWipeBlur", Size = 14, Enabled = false} do
                        v2[k] = n
                    end

                    v2.Parent = Lighting
                end

                v1.Enabled = u7
                v2.Enabled = u7
            end)
        end
    end
end)

local u2018 = nil

local function note()
    -- Line: 471
    -- upvalues: LocalPlayer (val), u2018 (ref), HttpService (val), u35 (val), dots (val), RRWipeCore (val), intro (val)
    -- upvalues: u1362 (val), u78 (val), setOpen (val), u1214 (ref), u1157 (val), u1197 (val), u1033 (val), say (val)
    local Attribute = LocalPlayer:GetAttribute("RRWipeNote")

    if Attribute ~= nil and Attribute ~= u2018 then
        local v1 = workspace:GetAttribute("RRWipeOff") == true

        if not v1 then
            local success, err = pcall(HttpService.JSONDecode, HttpService, Attribute)

            if success and type(err) == "table" then
                local RobRushLoading, Thanks, Thanks_2, u350, v2, v3, v4
                u2018 = Attribute
                v1 = os.clock()

                while true do
                    if not (os.clock() - v1 < 25) then
                        break
                    end

                    if LocalPlayer.Character
                        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        and LocalPlayer:GetAttribute("RRDataReady") == true
                        and not LocalPlayer:GetAttribute("RRTravelling")
                        and (workspace:GetAttribute("RRPlace") ~= "sands"
                            or LocalPlayer:GetAttribute("Plot") ~= nil) then
                        break
                    end

                    task.wait(0.25)
                end

                task.wait(1.5)

                if err.preview then
                    local Panel, v5
                    v1 = os.clock()

                    while true do
                        if not (os.clock() - v1 < 120) then
                            break
                        end

                        v5 = u35:FindFirstChild("RRAdmin")
                        Panel = v5 and v5:FindFirstChild("Panel")

                        if not Panel or not Panel:IsA("GuiObject") or not Panel.Visible then
                            break
                        end

                        task.wait(0.2)
                    end
                end

                local v6 = math.floor((tonumber(err.points)) or 0)
                local v7 = "Seized: $"
                    .. (dots(tonumber(err.assets) or 0))
                        .. " of net worth  =  " .. v6 .. " skill point" .. (if v6 ~= 1 then "s" else "")
                v7 = err.away == true
                local v8 = math.floor((tonumber(err.gift)) or 0)
                local v9 = math.ceil(((tonumber(err.at) or 0) + (RRWipeCore.PROMISE or 0) - (workspace:GetServerTimeNow())) / 86400)

                if not (v9 >= 1) then
                    v2 = nil
                else
                    v4 = v9 >= 14 and (math.floor(v9 / 7 + 0.5)) .. " WEEKS"
                        or v9 .. (if v9 ~= 1 then " DAYS" else " DAY")
                    v2 = "NO WIPE FOR THE NEXT " .. v4 .. ". What you build now is yours to keep." or nil
                end

                if not (v9 >= 1) then
                    v3 = nil
                else
                    local v10 = v9 >= 14 and (math.floor(v9 / 7 + 0.5)) .. " weeks"
                        or v9 .. (if v9 ~= 1 then " days" else " day")
                    v3 = "No wipe for the next <font color=\"#C5F735\">" .. v10 .. "</font>." or nil
                end

                if not (v8 > 0) and not (v6 > 0) then
                    if v6 > 0 then
                        Thanks = u1362.Thanks
                        Thanks_2 = u1362.Thanks
                        Thanks.Text = "PLACE YOUR SKILL POINTS"
                        Thanks_2.TextColor3 = u78
                        u1362.HeadStart.RichText = false
                        u1362.HeadStart.Text = "Put them into any of these three. Want to do it later? Close this and use the gold computer at home (Skill Points tab) whenever you want."

                        setOpen(true)

                        return
                    end

                    if v8 <= 0 and v2 then
                        u1214 = u1214 + 1
                        u350 = u1214
                        u1157.Text = "A NEW CYCLE HAS BEGUN"
                        u1197.Text = v2
                        u1033.Visible = true

                        task.delay(
                            18,
                            function() -- Line: 202; upvalues: u1214 (upval), u350 (val), u1033 (upval)
                                if u1214 == u350 then
                                    u1033.Visible = false
                                end
                            end
                        )
                    end

                    say(if not v7 then "A NEW CYCLE HAS BEGUN" else "A WIPE HAPPENED WHILE YOU WERE AWAY", "No skill points this time: a wipe gives 1 for every $" .. (dots(RRWipeCore.RATES.ASSETS_PER_POINT)) .. " of net worth. Happy looting!", 9)

                    return
                end

                v4 = os.clock()

                while true do
                    v4 = os.clock() - v4

                    if not (v4 < 60) then
                        break
                    end

                    RobRushLoading = u35:FindFirstChild("RobRushLoading")

                    if not RobRushLoading
                        or not RobRushLoading:IsA("ScreenGui")
                        or not RobRushLoading.Enabled then
                        break
                    end

                    task.wait(0.2)
                end

                task.wait(0.5)
                intro(v8, v6, math.floor((tonumber(err.assets)) or 0), v7, v3)

                if not (workspace:GetAttribute("RRWipeOff") == true)
                    and not LocalPlayer:GetAttribute("RRWiping") then
                    if v6 > 0 then
                        Thanks = u1362.Thanks
                        Thanks_2 = u1362.Thanks
                        Thanks.Text = "PLACE YOUR SKILL POINTS"
                        Thanks_2.TextColor3 = u78
                        u1362.HeadStart.RichText = false
                        u1362.HeadStart.Text = "Put them into any of these three. Want to do it later? Close this and use the gold computer at home (Skill Points tab) whenever you want."

                        setOpen(true)

                        return
                    end

                    if v8 <= 0 and v2 then
                        u1214 = u1214 + 1
                        u350 = u1214
                        u1157.Text = "A NEW CYCLE HAS BEGUN"
                        u1197.Text = v2
                        u1033.Visible = true

                        task.delay(
                            18,
                            function() -- Line: 202; upvalues: u1214 (upval), u350 (val), u1033 (upval)
                                if u1214 == u350 then
                                    u1033.Visible = false
                                end
                            end
                        )
                    end

                    say(if not v7 then "A NEW CYCLE HAS BEGUN" else "A WIPE HAPPENED WHILE YOU WERE AWAY", "No skill points this time: a wipe gives 1 for every $" .. (dots(RRWipeCore.RATES.ASSETS_PER_POINT)) .. " of net worth. Happy looting!", 9)
                end
            end
        end
    end
end

;(LocalPlayer:GetAttributeChangedSignal("RRWipeNote")):Connect(function() -- Line: 523; upvalues: note (val)
    task.spawn(note)
end)

task.spawn(note)

task.spawn(function() -- Line: 526; upvalues: LocalPlayer (val), u35 (val), u1005 (ref)
    local RobRushLoading
    local v1 = os.clock()

    while true do
        if not (os.clock() - v1 < 30) then
            break
        end

        if LocalPlayer.Character
            and LocalPlayer:GetAttribute("RRDataReady") == true
            and not LocalPlayer:GetAttribute("RRTravelling") then
            break
        end

        task.wait(0.25)
    end

    task.wait(2)

    v1 = os.clock()

    while true do
        if not (os.clock() - v1 < 60) then
            break
        end

        RobRushLoading = u35:FindFirstChild("RobRushLoading")

        if not RobRushLoading or not RobRushLoading:IsA("ScreenGui") or not RobRushLoading.Enabled then
            break
        end

        task.wait(0.2)
    end

    local Attribute = workspace:GetAttribute("RRWipeAnnounceAt")
    local v2 = workspace:GetAttribute("RRWipeOff") == true

    if v2 then
        v1 = nil
    elseif type(Attribute) == "number" then
        v2 = Attribute - workspace:GetServerTimeNow()
        v1 = v2 > 0 and v2 or nil
    else
        v1 = nil
    end

    if v1 then
        u1005 = os.clock() + 30
    end
end)

local Attribute = workspace:GetAttribute("RRWipeAnnounceAt")
;(workspace:GetAttributeChangedSignal("RRWipeAnnounceAt")):Connect(function()
    -- Line: 544
    -- upvalues: Attribute (ref), u1005 (ref)
    local v1
    local v2 = workspace:GetAttribute("RRWipeAnnounceAt")
    local Attribute_2 = workspace:GetAttribute("RRWipeAnnounceAt")
    local v3 = workspace:GetAttribute("RRWipeOff") == true

    if v3 then
        v1 = nil
    elseif type(Attribute_2) == "number" then
        v3 = Attribute_2 - workspace:GetServerTimeNow()
        v1 = v3 > 0 and v3 or nil
    else
        v1 = nil
    end

    if v2 ~= Attribute and v1 then
        u1005 = os.clock() + 30
    end

    Attribute = v2
end)

local u2056 = nil
local u2057 = nil
local u2058 = nil
local u2059 = nil
local u2060 = nil
local u2061 = 0
local ANNOUNCE = RRWipeCore.ANNOUNCE

if RRWipeCore.ADMINS[LocalPlayer.UserId] then
    task.spawn(function()
        -- Line: 558
        -- upvalues: LocalPlayer (val), u35 (val), u2056 (ref), u61 (val), u95 (val), u72 (val), u2057 (ref), u67 (val)
        -- upvalues: u2058 (ref), u84 (val), RRWipeCore (val), u89 (val), ANNOUNCE (ref), u78 (val), u2059 (ref)
        -- upvalues: u2061 (ref), RRWipe (val), label (val), u2060 (ref), u100 (val)
        local v1, v2, v3, v4, v5

        while LocalPlayer:GetAttribute("RRAdmin") ~= true do
            LocalPlayer:GetAttributeChangedSignal("RRAdmin"):Wait()
        end

        local Panel = (u35:WaitForChild("RRAdmin")):WaitForChild("Panel")
        local v6 = {
            Name = "WipeBar",
            BackgroundTransparency = 0.04,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 1, 8),
            Size = UDim2.new(1, 0, 0, 262),
            BackgroundColor3 = u61,
        }
        local v7 = Instance.new("Frame")

        for i, j in v6 do
            v7[i] = j
        end

        v7.Parent = Panel
        u2056 = v7
        v7 = u2056
        local v8 = {
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = u95 or u72,
        }
        local v9 = Instance.new("UIStroke")

        for k, n in v8 do
            v9[k] = n
        end

        v9.Parent = v7
        v6 = {
            Name = "Wipe",
            BorderSizePixel = 0,
            TextSize = 14,
            Text = "Wipe everything...",
            Position = UDim2.fromOffset(8, 8),
            Size = UDim2.new(1, -16, 0, 34),
            BackgroundColor3 = u67,
            Font = Enum.Font.GothamBold,
            TextColor3 = u95,
        }
        v9 = u2056
        v7 = Instance.new("TextButton")

        for m, i5 in v6 do
            v7[m] = i5
        end

        v7.Parent = v9
        u2057 = v7
        v7 = u2057
        v9 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u72}
        v6 = Instance.new("UIStroke")

        for i6, i7 in v9 do
            v6[i6] = i7
        end

        v6.Parent = v7
        v6 = {
            Name = "Announce",
            BorderSizePixel = 0,
            TextSize = 14,
            Text = "Announce wipe",
            Position = UDim2.fromOffset(8, 48),
            Size = UDim2.new(1, -16, 0, 34),
            BackgroundColor3 = u67,
            Font = Enum.Font.GothamBold,
            TextColor3 = u84,
        }
        v9 = u2056
        v7 = Instance.new("TextButton")

        for i8, i9 in v6 do
            v7[i8] = i9
        end

        v7.Parent = v9
        u2058 = v7
        v7 = u2058
        v9 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u72}
        v6 = Instance.new("UIStroke")

        for i10, i11 in v9 do
            v6[i10] = i11
        end

        v6.Parent = v7
        v7 = {
            Name = "Picks",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(8, 88),
            Size = UDim2.new(1, -16, 0, 26),
        }
        v6 = u2056
        local v10 = Instance.new("Frame")

        for i12, i13 in v7 do
            v10[i12] = i13
        end

        v10.Parent = v6
        v7 = {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 4),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
        local UIListLayout = Instance.new("UIListLayout")

        for i14, i15 in v7 do
            UIListLayout[i14] = i15
        end

        UIListLayout.Parent = v10
        local u817 = {}
        v6 = #RRWipeCore.ANNOUNCE_PICKS
        v8 = nil
        local v11 = nil

        for i16, i17 in RRWipeCore.ANNOUNCE_PICKS, v8, v11 do
            v5 = {
                BorderSizePixel = 0,
                AutoButtonColor = false,
                TextSize = 13,
                Name = "Pick" .. i17,
                LayoutOrder = i16,
            }
            v5.Size = UDim2.new(1 / v6, (v6 - 1) * -4 / v6, 1, 0)
            v5.BackgroundColor3 = u67
            v5.Font = Enum.Font.GothamBold
            v5.TextColor3 = u84
            v1 = i17 < 3600 and i17 // 60 .. "m" or i17 // 3600 .. "h"
            v5.Text = v1
            v4 = Instance.new("TextButton")

            for i18, i19 in v5 do
                v4[i18] = i19
            end

            v4.Parent = v10
            v1 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u72}
            v5 = Instance.new("UIStroke")

            for i20, i21 in v1 do
                v5[i20] = i21
            end

            v5.Parent = v4
            u817[i17] = v4
        end

        v9 = {
            Name = "PickTime",
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            TextSize = 13,
            PlaceholderText = "or type a time: 2:30 = 2 h 30 min, 45m, 6h",
            Text = "",
            Position = UDim2.fromOffset(8, 120),
            Size = UDim2.new(1, -16, 0, 26),
            BackgroundColor3 = u67,
            Font = Enum.Font.GothamBold,
            TextColor3 = u84,
            PlaceholderColor3 = u89,
        }
        v8 = u2056
        local u262 = Instance.new("TextBox")

        for i22, i23 in v9 do
            u262[i22] = i23
        end

        u262.Parent = v8
        v9 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u72}
        local u707 = Instance.new("UIStroke")

        for i24, i25 in v9 do
            u707[i24] = i25
        end

        u707.Parent = u262

        local function showPick(a1)
            -- Line: 586
            -- upvalues: u817 (val), ANNOUNCE (upval), u78 (upval), u67 (upval), u61 (upval), u84 (upval), u707 (val)
            -- upvalues: u72 (upval)
            local v1
            local v2 = nil
            local v3 = nil
            local v4 = a1

            for i, j in u817, v2, v3 do
                v1 = not v4 and i == ANNOUNCE
                j.BackgroundColor3 = v1 and u78 or u67
                j.TextColor3 = v1 and u61 or u84
            end

            u707.Color = v4 and u78 or u72
        end

        local function parseTime(a1) -- Line: 593
            local v1 = string.gsub(string.lower(a1), "%s+", "")
            local v2, v3 = string.match(v1, "^(%d+):(%d%d?)$")

            if v2 then
                return (tonumber(v3)) < 60 and tonumber(v2) * 3600 + tonumber(v3) * 60
                    or nil
            end

            local v4, v5 = string.match(v1, "^(%d+)h(%d*)m?i?n?$")
            v2 = v4

            if v2 then
                return tonumber(v2) * 3600 + (tonumber(v5) or 0) * 60
            end

            v3 = string.match(v1, "^(%d+)mi?n?$")

            if v3 then
                return tonumber(v3) * 60
            end

            v2 = string.match(v1, "^(%d+)$")

            if v2 then
                return tonumber(v2) * 3600
            end

            return nil
        end

        local function readBox()
            -- Line: 605
            -- upvalues: u262 (val), parseTime (val), RRWipeCore (upval), u2059 (upval), u84 (upval), u2061 (upval)
            -- upvalues: u707 (val), u95 (upval), ANNOUNCE (upval), u817 (val), u67 (upval), u78 (upval), u72 (upval)
            local Text = u262.Text

            if string.match(Text, "^%s*$") then
                return nil
            end

            local v1 = parseTime(Text)

            if v1 and not (v1 < RRWipeCore.ANNOUNCE_MIN) and not (RRWipeCore.ANNOUNCE_MAX < v1) then
                local v2
                ANNOUNCE = v1

                for i, j in u817 do
                    v2 = u84
                    j.BackgroundColor3 = u67
                    j.TextColor3 = v2
                end

                u707.Color = u78 or u72

                return v1
            end

            if u2059 then
                u2059.Text = "\""
                    .. Text
                        .. "\" is not a time from "
                            .. (math.floor(RRWipeCore.ANNOUNCE_MIN / 60))
                                .. " minutes to "
                                    .. (math.floor(RRWipeCore.ANNOUNCE_MAX / 3600))
                                        .. " hours. Type it like 2:30 (2 h 30 min), 45m or 6h."
                u2059.TextColor3 = u84
                u2061 = os.clock() + 8
            end

            u707.Color = u95

            return false
        end

        u262.FocusLost:Connect(function()
            -- Line: 623
            -- upvalues: readBox (val), u817 (val), ANNOUNCE (upval), u78 (upval), u67 (upval), u61 (upval), u84 (upval)
            -- upvalues: u707 (val), u72 (upval)
            if readBox() == nil then
                local v1, v2
                local v3 = nil
                local v4 = nil

                for i, j in u817, v3, v4 do
                    v2 = i == ANNOUNCE and u78 or u67
                    j.BackgroundColor3 = v2
                    j.TextColor3 = v1 and u61 or u84
                end

                u707.Color = u72
            end
        end)

        for i26, i27 in u817 do
            i27.Activated:Connect(function()
                -- Line: 625
                -- upvalues: ANNOUNCE (upval), i26 (val), u262 (val), u817 (val), u78 (upval), u67 (upval), u61 (upval)
                -- upvalues: u84 (upval), u707 (val), u72 (upval)
                local v1, v2
                u262.Text = ""
                local v3 = nil
                local v4 = nil

                for i, j in u817, v3, v4 do
                    v2 = i == i26 and u78 or u67
                    j.BackgroundColor3 = v2
                    j.TextColor3 = v1 and u61 or u84
                end

                u707.Color = u72
            end)
        end

        local v12 = nil
        v4 = nil

        for i28, i29 in u817, v12, v4 do
            v3 = i28 == ANNOUNCE and u78 or u67
            i29.BackgroundColor3 = v3
            i29.TextColor3 = v2 and u61 or u84
        end

        u707.Color = u72
        v12 = {
            Name = "Preview",
            BorderSizePixel = 0,
            TextSize = 14,
            Text = "Preview after-wipe screens (only you)",
            Position = UDim2.fromOffset(8, 152),
            Size = UDim2.new(1, -16, 0, 34),
            BackgroundColor3 = u67,
            Font = Enum.Font.GothamBold,
            TextColor3 = u78,
        }
        v4 = u2056
        local v13 = Instance.new("TextButton")

        for i30, i31 in v12 do
            v13[i30] = i31
        end

        v13.Parent = v4
        v4 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u72}
        v12 = Instance.new("UIStroke")

        for i32, i33 in v4 do
            v12[i32] = i33
        end

        v12.Parent = v13
        v13.Activated:Connect(function() -- Line: 631; upvalues: RRWipe (upval)
            if workspace:GetAttribute("RRWipeOff") == true then
                return
            end

            RRWipe:FireServer("preview")
        end)

        u2059 = label(
            u2056,
            {
                TextSize = 11,
                Text = "Wipe: full reset, 10 minutes after you confirm. Announce: a countdown to the time picked under it (10 min - 24 h); it starts nothing. To change it, cancel and announce again. Preview: the after-wipe screens for you, nothing is wiped.",
                Position = UDim2.fromOffset(8, 190),
                Size = UDim2.new(1, -16, 0, 66),
                Font = Enum.Font.Gotham,
                TextColor3 = u89,
            }
        )
        local u402 = Instance.new("ScreenGui")

        for i34, i35 in {Name = "RRWipeAsk", ResetOnSpawn = false, DisplayOrder = 950, Enabled = false} do
            u402[i34] = i35
        end

        u402.Parent = u35
        u2060 = u402
        v4 = {
            BorderSizePixel = 0,
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(480, 250),
            BackgroundColor3 = u61,
        }
        v12 = Instance.new("Frame")

        for i36, i37 in v4 do
            v12[i36] = i37
        end

        v12.Parent = u402
        v1 = {
            Thickness = 2,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = u95 or u72,
        }
        v5 = Instance.new("UIStroke")

        for i38, i39 in v1 do
            v5[i38] = i39
        end

        v5.Parent = v12
        v4 = {BackgroundTransparency = 1, Text = "", Modal = true, Size = UDim2.fromOffset(0, 0)}
        local TextButton = Instance.new("TextButton")

        for i40, i41 in v4 do
            TextButton[i40] = i41
        end

        TextButton.Parent = v12
        label(
            v12,
            {
                TextSize = 22,
                Text = "WIPE EVERYTHING?",
                Position = UDim2.fromOffset(20, 16),
                Size = UDim2.new(1, -40, 0, 28),
                Font = Enum.Font.GothamBlack,
                TextColor3 = u95,
            }
        )

        label(
            v12,
            {
                TextSize = 14,
                Position = UDim2.fromOffset(20, 52),
                Size = UDim2.new(1, -40, 0, 110),
                Font = Enum.Font.Gotham,
                Text = "In "
                    .. (math.floor(RRWipeCore.COUNTDOWN / 60))
                        .. " minutes EVERY player on EVERY server of both places loses cash, items, cars, homes, unlocks and clans, and is sent to Looty Sands. Offline players are reset when they next join.\n\nYou can stop it during the "
                            .. (math.floor(RRWipeCore.COUNTDOWN / 60))
                                .. " minutes. After that it cannot be undone from here.",
            }
        )

        v5 = {
            Name = "Yes",
            BorderSizePixel = 0,
            TextSize = 15,
            Text = "Yes, wipe everything",
            Position = UDim2.new(0, 20, 1, -62),
            Size = UDim2.fromOffset(250, 44),
            BackgroundColor3 = u100,
            Font = Enum.Font.GothamBlack,
            TextColor3 = u84,
        }
        v4 = Instance.new("TextButton")

        for i42, i43 in v5 do
            v4[i42] = i43
        end

        v4.Parent = v12
        v2 = {
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = u95 or u72,
        }
        v1 = Instance.new("UIStroke")

        for i44, i45 in v2 do
            v1[i44] = i45
        end

        v1.Parent = v4
        v1 = {
            Name = "Cancel",
            BorderSizePixel = 0,
            TextSize = 15,
            Text = "Cancel",
            Position = UDim2.new(1, -190, 1, -62),
            Size = UDim2.fromOffset(170, 44),
            BackgroundColor3 = u67,
            Font = Enum.Font.GothamBold,
            TextColor3 = u84,
        }
        v5 = Instance.new("TextButton")

        for i46, i47 in v1 do
            v5[i46] = i47
        end

        v5.Parent = v12
        v2 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u72}
        v1 = Instance.new("UIStroke")

        for i48, i49 in v2 do
            v1[i48] = i49
        end

        v1.Parent = v5
        v5.Activated:Connect(function() -- Line: 650; upvalues: u402 (val)
            u402.Enabled = false
        end)

        v4.Activated:Connect(function() -- Line: 651; upvalues: u402 (val), RRWipe (upval)
            u402.Enabled = false
            RRWipe:FireServer("start")
        end)

        u2057.Activated:Connect(function() -- Line: 655; upvalues: RRWipe (upval), u402 (val)
            if workspace:GetAttribute("RRWipeOff") == true then
                return
            end

            local Attribute = workspace:GetAttribute("RRWipeAt")

            if if workspace:GetAttribute("RRWipeOff") == true then
                nil
            else
                if type(Attribute) == "number" then Attribute - workspace:GetServerTimeNow() else nil then
                RRWipe:FireServer("stop")
                return
            end

            u402.Enabled = true
        end)

        u2058.Activated:Connect(function() -- Line: 659; upvalues: RRWipe (upval), readBox (val), ANNOUNCE (upval)
            local v1

            if workspace:GetAttribute("RRWipeOff") == true then
                return
            end

            local Attribute = workspace:GetAttribute("RRWipeAnnounceAt")
            local v2 = workspace:GetAttribute("RRWipeOff") == true

            if v2 then
                v1 = nil
            elseif type(Attribute) == "number" then
                v2 = Attribute - workspace:GetServerTimeNow()
                v1 = v2 > 0 and v2 or nil
            else
                v1 = nil
            end

            if v1 then
                RRWipe:FireServer("unannounce")
                return
            end

            v1 = readBox()

            if v1 == false then
                return
            end

            RRWipe:FireServer("announce", v1 or ANNOUNCE)
        end)
    end)
end

RRWipe.OnClientEvent:Connect(function(a1, a2) -- Line: 668; upvalues: u2059 (ref), u84 (val), u2061 (ref)
    if a1 == "notice" and u2059 and type(a2) == "string" then
        local v1 = u2059
        u2059.Text = a2
        v1.TextColor3 = u84
        u2061 = os.clock() + 12
    end
end)

local u2085 = 0
RunService.Heartbeat:Connect(function(a1)
    -- Line: 677
    -- upvalues: u2085 (ref), LocalPlayer (val), u35 (val), u1005 (ref), u408 (val), u149 (val), u115 (val), u836 (val)
    -- upvalues: u831 (val), u886 (val), u881 (val), u916 (ref), u903 (val), u220 (val), u100 (val), u190 (val)
    -- upvalues: u84 (val), u1033 (val), u618 (val), UserInputService (val), u1227 (val), u1362 (val), setOpen (val)
    -- upvalues: u2057 (ref), u2056 (ref), GuiService (val), u61 (val), u78 (val), u2060 (ref), u95 (val), u67 (val)
    -- upvalues: u2058 (ref), ANNOUNCE (ref), u2061 (ref), u2059 (ref), u89 (val)
    local v1, v2, v3, v4
    u2085 = u2085 + a1

    if u2085 < 0.2 then
        return
    end

    u2085 = 0
    local Attribute = workspace:GetAttribute("RRWipeAt")
    local v5 = if workspace:GetAttribute("RRWipeOff") == true then
        nil
    else
        if type(Attribute) == "number" then Attribute - workspace:GetServerTimeNow() else nil
    local v6 = false

    if v5 ~= nil then
        v6 = false

        if v5 > -20 then
            v6 = not LocalPlayer:GetAttribute("RRCityMapOpen")
        end
    end

    local RRTutorial = u35:FindFirstChild("RRTutorial")
    local Attribute_2 = RRTutorial and RRTutorial.Enabled and RRTutorial:GetAttribute("OccupiedHeight")
        or 0
    local v7 = math.max(90, Attribute_2 + 84)
    local Attribute_3 = workspace:GetAttribute("RRWipeAnnounceAt")
    local v8 = workspace:GetAttribute("RRWipeOff") == true

    if v8 then
        v2 = nil
    elseif type(Attribute_3) == "number" then
        v8 = Attribute_3 - workspace:GetServerTimeNow()
        v2 = v8 > 0 and v8 or nil
    else
        v2 = nil
    end

    local Visible = false

    if v2 ~= nil then
        Visible = if os.clock() < u1005 then
            not v6
        else
            u408.Visible and not u149.Visible and not v6
    end

    if Visible then
        if not workspace.CurrentCamera or not workspace.CurrentCamera.ViewportSize then
            Vector2.new(1280, 720)
        end

        local AbsoluteSize = u115.AbsoluteSize
        v3 = math.clamp(math.min(AbsoluteSize.X / 900, AbsoluteSize.Y / 500), 0.5, 1.35)
        v4 = math.max(46, Attribute_2 > 0 and Attribute_2 + 84 or 0)
        u836.Scale = v3
        u831.Position = UDim2.new(0.5, 0, 0, v4)
        v1 = math.max(0, (math.floor(v2)))
        u831.Text = "<font size=\"40\">!</font>   A WIPE IS COMING IN "
            .. string.format("%d:%02d:%02d", v1 // 3600, v1 % 3600 // 60, v1 % 60)
        u886.Scale = u836.Scale
        u881.Position = UDim2.new(0.5, 0, 0, v4 + v3 * 48)
        u916 = v4 + v3 * 82
        u903.Scale = math.clamp((AbsoluteSize.Y - u916 - 6) / 250, 0.45, 1)
    end

    if u831.Visible ~= Visible then
        u831.Visible = Visible
    end

    if u881.Visible ~= Visible then
        u881.Visible = Visible
    end

    if not Visible and not v6 and u408.Visible then
        u408.Visible = false
    end

    if v6 then
        u149.Position = UDim2.new(0.5, 0, 0, v7)

        if not (v5 > 0) then
            v3 = "FEDERAL CONFISCATION NOW"
        else
            v2 = math.max(0, (math.ceil(v5)))
            v3 = "FEDERAL CONFISCATION IN " .. string.format("%d:%02d", v2 // 60, v2 % 60)
                or "FEDERAL CONFISCATION NOW"
        end

        u220.Text = v3
        local v9 = false

        if v5 <= 60 then
            v9 = os.clock() % 1 < 0.5
        end

        u149.BackgroundColor3 = v9 and Color3.fromRGB(230, 40, 40) or u100
        u190.Color = v9 and Color3.fromRGB(255, 230, 120) or u84
    end

    if u149.Visible ~= v6 then
        u149.Visible = v6
    end

    local new = UDim2.new
    v1 = if not Visible then 0 else 52
    u1033.Position = new(0.5, 0, 0, v7 + (if not v6 then 0 else 82) + v1)
    u618.Position = UDim2.new(0.5, 0, 0, v7 + (if not v6 then 0 else 82) + (if not Visible then 0 else 52) + (if not u1033.Visible then 0 else 104))

    if not Visible then
        v3 = v7 + 82
        v8 = v3 + (if not u618.Visible then 0 else 68)
    else
        v8 = u916

        if not v8 then
            v3 = v7 + 82
            v8 = v3 + (if not u618.Visible then 0 else 68)
        end
    end

    if not Visible then
        u903.Scale = 1
    end

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch
        and u408.Visible
        and 0 < u115.AbsoluteSize.Y then
        v3 = v8 + 250 * u903.Scale

        if u115.AbsoluteSize.Y - 6 < v3 then
            u903.Scale = math.clamp((u115.AbsoluteSize.Y - 12) / 250, 0.1, 1)
            v8 = (u115.AbsoluteSize.Y - 250 * u903.Scale) / 2
        end
    end

    u408.Position = UDim2.new(0.5, 0, 0, v8)

    if u408.Visible and not v6 and not Visible then
        u408.Visible = false
    end

    v8 = false

    if LocalPlayer:GetAttribute("RRWiping") == true then
        v8 = not (workspace:GetAttribute("RRWipeOff") == true)
    end

    if u1227.Enabled ~= v8 then
        u1227.Enabled = v8
    end

    if v8 then
        if u1362.Visible then
            setOpen(false)
        end
    elseif workspace:GetAttribute("RRWipeOff") == true and u1362.Visible then
        setOpen(false)
    end

    if workspace:GetAttribute("RRWipeOff") == true and u618.Visible then
        u618.Visible = false
    end

    if u2057 then
        local v10, v11, v12, v13
        u2056.Visible = not (workspace:GetAttribute("RRWipeOff") == true)
        local Parent = u2056.Parent

        if Parent and Parent:IsA("GuiObject") then
            local v14 = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.Y
                or 720)
                - GuiService:GetGuiInset().Y
            v7 = Parent.AbsolutePosition.Y + Parent.AbsoluteSize.Y + 8
                + u2056.AbsoluteSize.Y
                <= v14
            v3 = u2056
            v4 = v7 and UDim2.new(0, 0, 1, 8) or UDim2.new(1, 8, 0, 0)
            v3.Position = v4
        end

        if not v5 or not (v5 > -5) then
            v4 = u2057
            v10 = u2057
            u2057.Text = "Wipe everything..."
            v4.TextColor3 = u95
            v10.BackgroundColor3 = u67
        else
            v3 = u2057
            v4 = u2057
            v10 = u2057
            v8 = math.max(0, (math.ceil(v5)))
            v3.Text = "STOP THE WIPE   " .. string.format("%d:%02d", v8 // 60, v8 % 60)
            v4.TextColor3 = u61
            v10.BackgroundColor3 = u78

            if u2060 and u2060.Enabled then
                u2060.Enabled = false
            end
        end

        local Attribute_4 = workspace:GetAttribute("RRWipeAnnounceAt")
        v4 = workspace:GetAttribute("RRWipeOff") == true

        if v4 then
            v6 = nil
        elseif type(Attribute_4) == "number" then
            v4 = Attribute_4 - workspace:GetServerTimeNow()
            v6 = v4 > 0 and v4 or nil
        else
            v6 = nil
        end

        v3 = u2058

        if not v6 then
            v12 = math.max(1, (math.ceil(ANNOUNCE / 60)))

            if not (v12 >= 60) then
                v11 = v12 .. (if v12 ~= 1 then " MINUTES" else " MINUTE")
            else
                v1 = v12 // 60
                v13 = v12 % 60
                v11 = v1
                    .. (if v1 ~= 1 then " HOURS" else " HOUR")
                        .. (v13 > 0 and " " .. v13 .. " MIN" or "")
            end

            v4 = "Announce wipe in " .. v11:lower()
        else
            local v15 = math.max(1, (math.ceil(v6 / 60)))

            if not (v15 >= 60) then
                v11 = v15 .. (if v15 ~= 1 then " MINUTES" else " MINUTE")
            else
                v12 = v15 // 60
                v1 = v15 % 60
                v11 = v12
                    .. (if v12 ~= 1 then " HOURS" else " HOUR")
                        .. (v1 > 0 and " " .. v1 .. " MIN" or "")
            end

            v11 = v11:lower()
            v4 = "Cancel announcement  (" .. v11 .. ")"

            if not v4 then
                v12 = math.max(1, (math.ceil(ANNOUNCE / 60)))

                if not (v12 >= 60) then
                    v11 = v12 .. (if v12 ~= 1 then " MINUTES" else " MINUTE")
                else
                    v1 = v12 // 60
                    v13 = v12 % 60
                    v11 = v1
                        .. (if v1 ~= 1 then " HOURS" else " HOUR")
                            .. (v13 > 0 and " " .. v13 .. " MIN" or "")
                end

                v4 = "Announce wipe in " .. v11:lower()
            end
        end

        v3.Text = v4
        v3 = u2058
        v4 = v6 and Color3.fromRGB(255, 203, 62) or u84
        v3.TextColor3 = v4
        v3 = os.clock()

        if u2061 < v3 and u2059.TextColor3 == u84 then
            v4 = u2059
            u2059.Text = "Wipe: full reset, 10 minutes after you confirm. Announce: a countdown to the time picked under it (10 min - 24 h); it starts nothing. To change it, cancel and announce again. Preview: the after-wipe screens for you, nothing is wiped."
            v4.TextColor3 = u89
        end
    end
end)