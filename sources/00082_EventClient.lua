-- Instance: Players.NebulaHub_041.PlayerScripts.EventClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.EventClient
-- Decompile time: 6.86 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u21 = ReplicatedStorage:WaitForChild("RREvent", 30)

if not u21 then
    return
end

local Roles = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Roles"))
local u39 = script.Parent:WaitForChild("RRPartyPeers", 60)
local u44 = Color3.fromRGB(237, 233, 228)
local u49 = Color3.fromRGB(23, 21, 20)
local v1 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local v2 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u58 = {"valuable cargo", "batch of cash"}
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RREvent"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 5
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function frame(a1, a2) -- Line: 31
    local Frame = Instance.new("Frame")
    Frame.BorderSizePixel = 0

    for i, j in a2 do
        Frame[i] = j
    end

    Frame.Parent = a1

    return Frame
end

local function label(a1, a2) -- Line: 38; upvalues: u44 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = u44

    for i, j in a2 do
        TextLabel[i] = j
    end

    TextLabel.Parent = a1

    return TextLabel
end

local v3 = {
    Name = "Panel",
    BackgroundTransparency = 0.2,
    Visible = false,
    Position = UDim2.fromOffset(169, 54),
    Size = UDim2.fromOffset(280, 74),
    BackgroundColor3 = u49,
}
local u86 = Instance.new("Frame")
u86.BorderSizePixel = 0

for i, j in v3 do
    u86[i] = j
end

u86.Parent = ScreenGui
v3 = Instance.new("UICorner", u86)
v3.CornerRadius = UDim.new(0, 4)
local v4 = {Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = u44}
local u119 = Instance.new("Frame")
u119.BorderSizePixel = 0

for k, n in v4 do
    u119[k] = n
end

u119.Parent = u86
local v5 = {
    TextSize = 15,
    Text = "",
    Position = UDim2.fromOffset(12, 6),
    Size = UDim2.new(1, -84, 0, 18),
    FontFace = v1,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}
local u150 = Instance.new("TextLabel")
u150.BackgroundTransparency = 1
u150.TextColor3 = u44

for m, i5 in v5 do
    u150[m] = i5
end

u150.Parent = u86
local v6 = {
    TextSize = 15,
    Text = "",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -8, 0, 6),
    Size = UDim2.fromOffset(70, 18),
    FontFace = v1,
    TextXAlignment = Enum.TextXAlignment.Right,
}
local u185 = Instance.new("TextLabel")
u185.BackgroundTransparency = 1
u185.TextColor3 = u44

for i6, i7 in v6 do
    u185[i6] = i7
end

u185.Parent = u86
local v7 = {
    TextSize = 12,
    RichText = true,
    TextWrapped = true,
    Text = "",
    Position = UDim2.fromOffset(12, 27),
    Size = UDim2.new(1, -20, 1, -32),
    FontFace = v2,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
}
local u217 = Instance.new("TextLabel")
u217.BackgroundTransparency = 1
u217.TextColor3 = u44

for i8, i9 in v7 do
    u217[i8] = i9
end

u217.Parent = u86
v7 = {
    Name = "Mark",
    BackgroundTransparency = 1,
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Size = UDim2.fromOffset(40, 40),
}
local u244 = Instance.new("Frame")
u244.BorderSizePixel = 0

for i10, i11 in v7 do
    u244[i10] = i11
end

u244.Parent = ScreenGui
local v8 = {
    Rotation = 45,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(26, 26),
    BackgroundColor3 = u49,
}
local u275 = Instance.new("Frame")
u275.BorderSizePixel = 0

for i12, i13 in v8 do
    u275[i12] = i13
end

u275.Parent = u244
v8 = Instance.new("UIStroke", u275)
v8.Color = u44
v8.Thickness = 2
local v9 = Instance.new("UICorner", u275)
v9.CornerRadius = UDim.new(0, 3)
v9 = {
    TextSize = 18,
    Text = "!",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(20, 20),
    FontFace = v1,
}
local u320 = Instance.new("TextLabel")
u320.BackgroundTransparency = 1
u320.TextColor3 = u44

for i14, i15 in v9 do
    u320[i14] = i15
end

u320.Parent = u244
local v10 = {
    TextSize = 14,
    TextStrokeTransparency = 0.35,
    Text = "",
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 1, 2),
    Size = UDim2.fromOffset(90, 16),
    FontFace = v1,
    TextStrokeColor3 = u49,
}
local u354 = Instance.new("TextLabel")
u354.BackgroundTransparency = 1
u354.TextColor3 = u44

for i16, i17 in v10 do
    u354[i16] = i17
end

u354.Parent = u244
v10 = {
    Rotation = 45,
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Size = UDim2.fromOffset(8, 8),
    BackgroundColor3 = u44,
}
local u382 = Instance.new("Frame")
u382.BorderSizePixel = 0

for i18, i19 in v10 do
    u382[i18] = i19
end

u382.Parent = u244

local function rich(a1) -- Line: 70; upvalues: u58 (val)
    local v1, v2, v3, v4
    local v5 = ((a1:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")

    for i, j in u58 do
        v2, v3 = v5:find(j, 1, true)

        if v2 then
            v4 = v5:sub(1, v2 - 1)
            v1 = v3 + 1
            v5 = v4 .. "<font color=\"" .. "#00A6EC" .. "\">" .. j .. "</font>" .. v5:sub(v1)
        end
    end

    return v5
end

local function mmss(a1) -- Line: 78
    local v1 = math.max(0, (math.ceil(a1)))
    return ("%d:%02d"):format(v1 // 60, v1 % 60)
end

local u399 = nil
local u400 = nil
local u401 = nil

local function clearPin() -- Line: 86; upvalues: u399 (ref)
    if u399 then
        u399:Destroy()

        u399 = nil
    end
end

local function place() -- Line: 89; upvalues: LocalPlayer (val), ScreenGui (val), u86 (val)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
    local RRCityMinimap = PlayerGui and PlayerGui:FindFirstChild("RRCityMinimap")
    local v1 = RRCityMinimap and RRCityMinimap:FindFirstChild("OpenCityMap")

    if v1 and v1:IsA("GuiObject") and 0 < v1.AbsoluteSize.X then
        if game:GetService("UserInputService").PreferredInput == Enum.PreferredInput.Touch then
            local v2 = v1.AbsolutePosition - ScreenGui.AbsolutePosition
            local AbsoluteSize = ScreenGui.AbsoluteSize
            u86.Position = UDim2.fromOffset(math.clamp(v2.X + v1.AbsoluteSize.X + 8, 4, (math.max(4, AbsoluteSize.X - 284))), (math.clamp(v2.Y, 4, (math.max(4, AbsoluteSize.Y - 78)))))

            return
        end

        local GuiInset = game:GetService("GuiService"):GetGuiInset()
        u86.Position = UDim2.fromOffset(v1.AbsolutePosition.X + v1.AbsoluteSize.X + 8, v1.AbsolutePosition.Y + GuiInset.Y)
    end
end

;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 105; upvalues: u86 (val), place (val)
    if u86.Visible then
        task.defer(place)
    end
end)

local function refresh()
    -- Line: 108
    -- upvalues: u21 (val), Roles (val), LocalPlayer (val), u401 (ref), u86 (val), u244 (val), u399 (ref), u400 (ref)
    -- upvalues: u150 (val), u217 (val), rich (val), u275 (val), u49 (val), u44 (val), u320 (val), u119 (val), u39 (val)
    -- upvalues: place (val), u185 (val)
    local Attribute = u21:GetAttribute("Kind")
    local v1 = Roles.of(LocalPlayer)
    local v2 = u21:GetAttribute("PrepareEnd")
    local Attribute_2 = u21:GetAttribute("End")
    u401 = u21:GetAttribute("Pos")

    if Attribute
        and v1 == Roles.CRIMINAL
        and type(v2) == "number"
        and type(Attribute_2) == "number" then
        local v3 = u401

        if typeof(v3) == "Vector3" then
            v1 = workspace:GetServerTimeNow()
            local v4 = if not (v1 < v2) then "active" else "prepare"

            if v4 ~= u400 then
                u400 = v4
                u150.Text = u21:GetAttribute("Title") or ""
                u217.Text = rich(v4 == "prepare" and u21:GetAttribute("Prepare") or u21:GetAttribute("Text") or "")
                u275.BackgroundColor3 = v3 and u49 or u44
                u320.TextColor3 = v3 and u44 or u49
                u119.BackgroundColor3 = v3 and Color3.fromRGB(120, 116, 112) or u44

                if u399 then
                    u399:Destroy()

                    u399 = nil
                end

                if u39 then
                    u399 = Instance.new("Vector3Value")
                    u399.Name = "event_" .. Attribute
                    u399.Value = u401

                    u399:SetAttribute("Color", v3 and u49 or u44)
                    u399:SetAttribute("Shape", "diamond")

                    u399.Parent = u39
                end

                place()
            end

            local v5 = math.max(0, (math.ceil((not (v4 ~= "prepare") and v2 or Attribute_2) - v1)))
            u185.Text = ("%d:%02d"):format(v5 // 60, v5 % 60)
            local v6 = false

            if LocalPlayer:GetAttribute("RRMenuOpen") ~= true then
                v6 = LocalPlayer:GetAttribute("RRCityMapOpen") ~= true
            end

            u86.Visible = v6

            return
        end
    end

    u86.Visible = false
    u244.Visible = false

    if u399 then
        u399:Destroy()

        u399 = nil
    end

    u400 = nil
    u401 = nil
end

for i20, i21 in {"Kind", "PrepareEnd", "End", "Pos"} do
    (u21:GetAttributeChangedSignal(i21)):Connect(function() -- Line: 147; upvalues: u400 (ref), refresh (val)
        u400 = nil
        task.defer(refresh)
    end)
end

;(LocalPlayer:GetAttributeChangedSignal("RRRole")):Connect(function() -- Line: 149; upvalues: u400 (ref), refresh (val)
    u400 = nil
    refresh()
end)

task.spawn(function() -- Line: 150; upvalues: refresh (val)
    while true do
        refresh()
        task.wait(0.25)
    end
end)

RunService.RenderStepped:Connect(function()
    -- Line: 157
    -- upvalues: u400 (ref), u401 (ref), LocalPlayer (val), u244 (val), u382 (val), u354 (val)
    if u400 and u401 then
        local CurrentCamera = workspace.CurrentCamera
        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart
            and LocalPlayer:GetAttribute("RRMenuOpen") ~= true
            and LocalPlayer:GetAttribute("RRCityMapOpen") ~= true then
            local ViewportSize = CurrentCamera.ViewportSize
            local v1 = ViewportSize.X / 2
            local v2 = ViewportSize.Y / 2
            local v3 = math.max(60, v1 - 70)
            local v4 = math.max(60, v2 - 90)
            local v5, v6 = CurrentCamera:WorldToViewportPoint(u401)
            local X = v5.X
            local Y = v5.Y

            if v5.Z < 0 then
                X = ViewportSize.X - X
                Y = ViewportSize.Y - Y
            end

            local v7 = X - v1
            local v8 = Y - v2
            local v9 = v6

            if v9 then
                v9 = false

                if 0 < v5.Z then
                    v9 = (v7 / v3) ^ 2 + (v8 / v4) ^ 2 <= 1
                end
            end

            if not v9 then
                if (math.abs(v7)) < 0.001 and (math.abs(v8)) < 0.001 then
                    v8 = 1
                end

                v6 = 1 / math.sqrt((v7 / v3) ^ 2 + (v8 / v4) ^ 2)
                X = v1 + v7 * v6
                Y = v2 + v8 * v6
                v6 = math.sqrt(v7 * v7 + v8 * v8)
                u382.Position = UDim2.new(0.5, v7 / v6 * 24, 0.5, v8 / v6 * 24)
                u382.Visible = true
                u354.Text = ""
            else
                u382.Visible = false
                u354.Text = string.format("%d m", (math.floor((u401 - HumanoidRootPart.Position).Magnitude * 0.28 + 0.5)))
            end

            u244.Position = UDim2.fromOffset(X, Y)
            u244.Visible = true

            return
        end

        u244.Visible = false
    end
end)