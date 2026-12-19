-- Instance: Players.NebulaHub_041.PlayerScripts.BackupClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.BackupClient
-- Decompile time: 5.87 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u20 = LocalPlayer:WaitForChild("PlayerGui")
local RRBackup = ReplicatedStorage:WaitForChild("RRBackup", 30)

if not RRBackup then
    return
end

local v1 = Color3.fromRGB(22, 24, 28)
local v2 = Color3.fromRGB(38, 41, 47)
local u43 = Color3.fromRGB(200, 245, 60)
local v3 = Color3.fromRGB(240, 240, 236)
local u53 = Color3.new(1, 1, 1)
local v4 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u61 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)

local function now() -- Line: 21
    return workspace:GetServerTimeNow()
end

local function new(a1, a2, a3) -- Line: 22
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local u68 = Instance.new("ScreenGui")

for i, j in {Name = "RRBackupAsk", ResetOnSpawn = false, DisplayOrder = 41, Enabled = false} do
    u68[i] = j
end

u68.Parent = u20
local v5 = {
    Name = "Invite",
    BackgroundTransparency = 0.05,
    BorderSizePixel = 0,
    BackgroundColor3 = v1,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -10, 0, 152),
    Size = UDim2.fromOffset(330, 98),
}
local u100 = Instance.new("Frame")

for k, n in v5 do
    u100[k] = n
end

u100.Parent = u68
v5 = {CornerRadius = UDim.new(0, 8)}
local UICorner = Instance.new("UICorner")

for m, i5 in v5 do
    UICorner[m] = i5
end

UICorner.Parent = u100
v5 = {
    BackgroundTransparency = 1,
    RichText = true,
    TextWrapped = true,
    TextSize = 15,
    Text = "Police department expansion! <font color=\"#C8F53C\">Salary bonus</font>. Enlist now?",
    Position = UDim2.fromOffset(16, 6),
    Size = UDim2.new(1, -32, 0, 38),
    FontFace = v4,
    TextColor3 = v3,
}
local TextLabel = Instance.new("TextLabel")

for i6, i7 in v5 do
    TextLabel[i6] = i7
end

TextLabel.Parent = u100

local function button(a1, a2, a3, a4) -- Line: 37; upvalues: u61 (val), u100 (val)
    local v1 = {
        AutoButtonColor = true,
        BorderSizePixel = 0,
        TextSize = 15,
        BackgroundColor3 = a3,
        Position = UDim2.new(0.5, a2, 0, 50),
        Size = UDim2.fromOffset(120, 38),
        FontFace = u61,
        TextColor3 = a4,
        Text = a1,
    }
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = u100
    v1 = {CornerRadius = UDim.new(0, 6)}
    local UICorner = Instance.new("UICorner")

    for k, n in v1 do
        UICorner[k] = n
    end

    UICorner.Parent = v2

    return v2
end

v5 = button("Accept", -128, u43, v1)
v1 = button("Decline", 8, v2, v3)
local v6 = {
    BorderSizePixel = 0,
    BackgroundColor3 = u43,
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 0, 1, 0),
    Size = UDim2.new(1, 0, 0, 3),
}
local u200 = Instance.new("Frame")

for i8, i9 in v6 do
    u200[i8] = i9
end

u200.Parent = u100
local u213 = nil
local u214 = 30
local u215 = nil

local function answer(a1) -- Line: 50; upvalues: u213 (ref), u215 (ref), u68 (val), RRBackup (val)
    if not u213 then
        return
    end

    u215 = u213
    u68.Enabled = false

    RRBackup:FireServer(a1)
end

v5.Activated:Connect(function() -- Line: 56; upvalues: u213 (ref), u215 (ref), u68 (val), RRBackup (val)
    if not u213 then
        return
    end

    u215 = u213
    u68.Enabled = false

    RRBackup:FireServer(true)
end)

v1.Activated:Connect(function() -- Line: 57; upvalues: u213 (ref), u215 (ref), u68 (val), RRBackup (val)
    if not u213 then
        return
    end

    u215 = u213
    u68.Enabled = false

    RRBackup:FireServer(false)
end)

local u231 = nil
local u232 = nil
local u233 = nil
local u253 = (NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.499, 0),
    NumberSequenceKeypoint.new(0.501, 1),
    (NumberSequenceKeypoint.new(1, 1)),
}))

local function hudFont() -- Line: 63; upvalues: ReplicatedStorage (val), u61 (val)
    local success, err = pcall(function() -- Line: 64; upvalues: ReplicatedStorage (upval)
        return require((ReplicatedStorage:WaitForChild("RobRushWeapons", 5)):WaitForChild("Hud", 5))
    end)
    return success
        and type(err) == "table" and not (typeof(err.font) ~= "Font") and err.font
        or u61
end

local function buildHud()
    -- Line: 67
    -- upvalues: ReplicatedStorage (val), u61 (val), u231 (ref), u20 (val), u43 (val), u53 (val), u253 (val), u232 (ref)
    -- upvalues: u233 (ref)
    local v1, v2, v3, v4
    local v5 = math.max(0.6, workspace.CurrentCamera.ViewportSize.Y / 1080)
    local success, err = pcall(function() -- Line: 64; upvalues: ReplicatedStorage (upval)
        return require((ReplicatedStorage:WaitForChild("RobRushWeapons", 5)):WaitForChild("Hud", 5))
    end)
    local font_2 = success
        and type(err) == "table" and not (typeof(err.font) ~= "Font") and err.font
        or u61
    local v6 = Instance.new("ScreenGui")

    for i, j in {
        Name = "RRBackupHud",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 4,
        Enabled = false,
    } do
        v6[i] = j
    end

    v6.Parent = u20
    u231 = v6
    v6 = math.floor(v5 * 44 + 0.5)
    local v7 = math.max(2, (math.floor(v6 * 0.09 + 0.5)))
    local v8 = {
        Name = "Row",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.215),
        Size = UDim2.fromOffset(v6, v6),
        AutomaticSize = Enum.AutomaticSize.X,
    }
    local v9 = u231
    local v10 = Instance.new("Frame")

    for k, n in v8 do
        v10[k] = n
    end

    v10.Parent = v9
    v8 = {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, (math.floor(v5 * 8))),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local UIListLayout = Instance.new("UIListLayout")

    for m, i5 in v8 do
        UIListLayout[m] = i5
    end

    UIListLayout.Parent = v10
    v9 = {
        Name = "Mark",
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromOffset(v6, v6),
    }
    v8 = Instance.new("Frame")

    for i6, i7 in v9 do
        v8[i6] = i7
    end

    v8.Parent = v10
    local v11 = {
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -2, 1, -2),
    }
    v9 = Instance.new("Frame")

    for i8, i9 in v11 do
        v9[i8] = i9
    end

    v9.Parent = v8
    v11 = {CornerRadius = UDim.new(1, 0)}
    local UICorner = Instance.new("UICorner")
    local v12 = nil

    for i10, i11 in v11, nil, v12 do
        UICorner[i10] = i11
    end

    UICorner.Parent = v9
    v11 = {
        BackgroundTransparency = 1,
        Text = "+25%",
        Size = UDim2.fromScale(1, 1),
        FontFace = font_2,
        TextSize = math.floor(v5 * 13),
        TextColor3 = u43,
    }
    v9 = Instance.new("TextLabel")

    for i12, i13 in v11 do
        v9[i12] = i13
    end

    v9.Parent = v8
    local u212 = {}

    for i14 = 1, 2 do
        v12 = i14 == 2
        v2 = {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.fromScale(0.5, 1),
            Position = UDim2.fromScale(if not v12 then 0.5 else 0, 0),
        }
        v1 = Instance.new("Frame")

        for i15, i16 in v2 do
            v1[i15] = i16
        end

        v1.Parent = v8
        v3 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(2, v7 * -2, 1, v7 * -2),
            Position = UDim2.new(if not v12 then -1 else 0, v7, 0, v7),
        }
        v2 = Instance.new("Frame")

        for i17, i18 in v3 do
            v2[i17] = i18
        end

        v2.Parent = v1
        v3 = {CornerRadius = UDim.new(1, 0)}
        v1 = Instance.new("UICorner")

        for i19, i20 in v3 do
            v1[i19] = i20
        end

        v1.Parent = v2
        v4 = {Thickness = v7, Color = u53, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
        v3 = Instance.new("UIStroke")

        for i21, i22 in v4 do
            v3[i21] = i22
        end

        v3.Parent = v2
        v4 = Instance.new("UIGradient")

        for i23, i24 in {Transparency = u253, Rotation = if not v12 then 0 else 180} do
            v4[i23] = i24
        end

        v4.Parent = v3
        u212[i14] = v4
    end

    function u232(a1) -- Line: 95; upvalues: u212 (val)
        local v1 = math.clamp(a1, 0, 1) * 360
        u212[1].Rotation = math.clamp(v1, 0, 180)
        u212[2].Rotation = math.clamp(v1, 180, 360)
    end

    local v13 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Text = "POLICE BACKUP",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, v6),
        FontFace = font_2,
        TextSize = math.floor(v5 * 20),
        TextColor3 = u53,
    }
    v8 = Instance.new("TextLabel")

    for i25, i26 in v13 do
        v8[i25] = i26
    end

    v8.Parent = v10
    v7 = Instance.new("UIStroke")

    for i27, i28 in {Thickness = 1.2, Transparency = 0.4} do
        v7[i27] = i28
    end

    v7.Parent = v8
    local v14 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Text = "",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, v6),
        FontFace = font_2,
        TextSize = math.floor(v5 * 24),
        TextColor3 = u53,
    }
    v13 = Instance.new("TextLabel")

    for i29, i30 in v14 do
        v13[i29] = i30
    end

    v13.Parent = v10
    v8 = Instance.new("UIStroke")

    for i31, i32 in {Thickness = 1.2, Transparency = 0.4} do
        v8[i31] = i32
    end

    v8.Parent = v13
end

RunService.Heartbeat:Connect(function()
    -- Line: 108
    -- upvalues: LocalPlayer (val), u215 (ref), u213 (ref), u214 (ref), u68 (val), u200 (val), u231 (ref)
    -- upvalues: buildHud (val), u232 (ref), u233 (ref)
    local ServerTimeNow = workspace:GetServerTimeNow()
    local Attribute = LocalPlayer:GetAttribute("RRBackupAsk")

    if type(Attribute) ~= "number" or not (ServerTimeNow < Attribute) or Attribute == u215 then
        u213 = nil

        if u68.Enabled then
            u68.Enabled = false
        end
    else
        if u213 ~= Attribute then
            local v1 = math.max(1, Attribute - ServerTimeNow)
            u213 = Attribute
            u214 = v1
        end

        u68.Enabled = true
        u200.Size = UDim2.new(math.clamp((Attribute - ServerTimeNow) / u214, 0, 1), 0, 0, 3)
    end

    local v2 = (LocalPlayer:GetAttribute("RRBackupUntil") or 0) - ServerTimeNow

    if v2 > 0 and LocalPlayer:GetAttribute("RRRole") == "Police" then
        if not u231 then
            buildHud()
        end

        u231.Enabled = true
        u232(v2 / 900)

        local v3 = math.ceil(v2)
        u233.Text = string.format("%d:%02d", v3 // 60, v3 % 60)

        return
    end

    if u231 and u231.Enabled then
        u231.Enabled = false
    end
end)