-- Instance: Players.NebulaHub_041.PlayerScripts.ImmuneClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.ImmuneClient
-- Decompile time: 8.49 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local u24 = Color3.new(1, 1, 1)

local function now() -- Line: 17
    return workspace:GetServerTimeNow()
end

local function new(a1, a2, a3) -- Line: 18
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local u27 = nil

local function hudFont() -- Line: 25; upvalues: u27 (ref), ReplicatedStorage (val)
    if not u27 then
        local success, err = pcall(function() -- Line: 27; upvalues: ReplicatedStorage (upval)
            return require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Hud"))
        end)
        u27 = success
            and type(err) == "table" and not (typeof(err.font) ~= "Font") and err.font
            or Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
    end

    return u27
end

local u47 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.499, 0),
    NumberSequenceKeypoint.new(0.501, 1),
    (NumberSequenceKeypoint.new(1, 1)),
})

local function badge(a1, a2) -- Line: 37; upvalues: u24 (val), u47 (val)
    local v1, v2, v3, v4
    local v5 = math.max(2, (math.floor(a2 * 0.09 + 0.5)))
    local v6 = {Name = "Mark", BackgroundTransparency = 1, Size = UDim2.fromOffset(a2, a2)}
    local v7 = Instance.new("Frame")

    for i, j in v6 do
        v7[i] = j
    end

    v7.Parent = a1
    local v8 = {
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(1, -2, 1, -2),
    }
    v6 = Instance.new("Frame")

    for k, n in v8 do
        v6[k] = n
    end

    v6.Parent = v7
    v8 = {CornerRadius = UDim.new(1, 0)}
    local UICorner = Instance.new("UICorner")

    for m, i5 in v8 do
        UICorner[m] = i5
    end

    UICorner.Parent = v6
    v8 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.52),
        Size = UDim2.fromScale(0.42, 0.5),
    }
    v6 = Instance.new("Frame")

    for i6, i7 in v8 do
        v6[i6] = i7
    end

    v6.Parent = v7
    v8 = {
        BorderSizePixel = 0,
        Rotation = 45,
        BackgroundColor3 = u24,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.58),
        Size = UDim2.fromScale(0.7071, 0.594),
    }
    local Frame = Instance.new("Frame")

    for i8, i9 in v8 do
        Frame[i8] = i9
    end

    Frame.Parent = v6
    local v9 = {BorderSizePixel = 0, BackgroundColor3 = u24, Size = UDim2.fromScale(1, 0.59)}
    v8 = Instance.new("Frame")

    for i10, i11 in v9 do
        v8[i10] = i11
    end

    v8.Parent = v6
    v9 = {CornerRadius = UDim.new(0.18, 0)}
    v6 = Instance.new("UICorner")
    local v10 = nil

    for i12, i13 in v9, nil, v10 do
        v6[i12] = i13
    end

    v6.Parent = v8
    local u187 = {}

    for i14 = 1, 2 do
        v10 = i14 == 2
        v2 = {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.fromScale(0.5, 1),
            Position = UDim2.fromScale(if not v10 then 0.5 else 0, 0),
        }
        v1 = Instance.new("Frame")

        for i15, i16 in v2 do
            v1[i15] = i16
        end

        v1.Parent = v7
        v3 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(2, v5 * -2, 1, v5 * -2),
            Position = UDim2.new(if not v10 then -1 else 0, v5, 0, v5),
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
        v4 = {Thickness = v5, Color = u24, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
        v3 = Instance.new("UIStroke")

        for i21, i22 in v4 do
            v3[i21] = i22
        end

        v3.Parent = v2
        v4 = Instance.new("UIGradient")

        for i23, i24 in {Transparency = u47, Rotation = if not v10 then 0 else 180} do
            v4[i23] = i24
        end

        v4.Parent = v3
        u187[i14] = v4
    end

    return v7,
        function(a1) -- Line: 61; upvalues: u187 (val)
            local v1 = math.clamp(a1, 0, 1) * 360
            u187[1].Rotation = math.clamp(v1, 0, 180)
            u187[2].Rotation = math.clamp(v1, 180, 360)
        end
end

local u49 = {}

local function untag(a1) -- Line: 70; upvalues: u49 (val)
    local v1 = u49[a1]

    if v1 then
        v1.gui:Destroy()

        u49[a1] = nil
    end
end

local function showSelf() -- Line: 74; upvalues: RunService (val)
    return RunService:IsStudio() and workspace:GetAttribute("T_immuneSelf") == true
end

local u52 = 0

local function scan()
    -- Line: 76
    -- upvalues: Players (val), LocalPlayer (val), RunService (val), u49 (val), PlayerGui (val), badge (val)
    local Character, Head, v1, v2, v3, v4
    local ServerTimeNow = workspace:GetServerTimeNow()

    for i, j in Players:GetPlayers() do
        Character = j.Character

        if Character then
            if j == LocalPlayer then
                v2 = RunService:IsStudio() and workspace:GetAttribute("T_immuneSelf") == true

                if v2
                    and not u49[Character]
                    and ServerTimeNow < (Character:GetAttribute("RRImmuneUntil") or 0) then
                    Head = Character:FindFirstChild("Head")

                    if Head and Head:IsA("BasePart") then
                        v4 = {
                            Name = "RRImmuneTag",
                            StudsOffsetWorldSpace = Vector3.new(0, 2.5, 0),
                            MaxDistance = 100,
                            AlwaysOnTop = false,
                            LightInfluence = 0,
                            ResetOnSpawn = false,
                            Adornee = Head,
                            Size = UDim2.fromOffset(34, 34),
                        }
                        v3 = Instance.new("BillboardGui")

                        for m, i5 in v4 do
                            v3[m] = i5
                        end

                        v3.Parent = PlayerGui
                        _, v1 = badge(v3, 34)
                        u49[Character] = {gui = v3, set = v1}
                    end
                end
            elseif not u49[Character] and ServerTimeNow < (Character:GetAttribute("RRImmuneUntil") or 0) then
                Head = Character:FindFirstChild("Head")

                if Head and Head:IsA("BasePart") then
                    v4 = {
                        Name = "RRImmuneTag",
                        StudsOffsetWorldSpace = Vector3.new(0, 2.5, 0),
                        MaxDistance = 100,
                        AlwaysOnTop = false,
                        LightInfluence = 0,
                        ResetOnSpawn = false,
                        Adornee = Head,
                        Size = UDim2.fromOffset(34, 34),
                    }
                    v3 = Instance.new("BillboardGui")

                    for k, n in v4 do
                        v3[k] = n
                    end

                    v3.Parent = PlayerGui
                    _, v1 = badge(v3, 34)
                    u49[Character] = {gui = v3, set = v1}
                end
            end
        end
    end
end

local u54 = nil
local u55 = nil
local u56 = nil

local function buildHud()
    -- Line: 95
    -- upvalues: u54 (ref), PlayerGui (val), u55 (ref), badge (val), hudFont (val), u24 (val), u56 (ref)
    local v1
    local v2 = math.max(0.6, workspace.CurrentCamera.ViewportSize.Y / 1080)
    local v3 = Instance.new("ScreenGui")

    for i, j in {
        Name = "RRImmuneHud",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 4,
        Enabled = false,
    } do
        v3[i] = j
    end

    v3.Parent = PlayerGui
    u54 = v3
    v3 = math.floor(v2 * 44 + 0.5)
    local v4 = {
        Name = "Row",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.16),
        Size = UDim2.fromOffset(v3, v3),
        AutomaticSize = Enum.AutomaticSize.X,
    }
    local v5 = u54
    local v6 = Instance.new("Frame")

    for k, n in v4 do
        v6[k] = n
    end

    v6.Parent = v5
    v4 = {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, (math.floor(v2 * 8))),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local UIListLayout = Instance.new("UIListLayout")

    for m, i5 in v4 do
        UIListLayout[m] = i5
    end

    UIListLayout.Parent = v6
    v5, v1 = badge(v6, v3)
    u55 = v1
    v5.LayoutOrder = 1
    v5 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Text = "INVULNERABILITY",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, v3),
        FontFace = hudFont(),
        TextSize = math.floor(v2 * 20),
        TextColor3 = u24,
    }
    v4 = Instance.new("TextLabel")

    for i6, i7 in v5 do
        v4[i6] = i7
    end

    v4.Parent = v6
    local UIStroke = Instance.new("UIStroke")

    for i8, i9 in {Thickness = 1.2, Transparency = 0.4} do
        UIStroke[i8] = i9
    end

    UIStroke.Parent = v4
    v1 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Text = "",
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, v3),
        FontFace = hudFont(),
        TextSize = math.floor(v2 * 24),
        TextColor3 = u24,
    }
    v5 = Instance.new("TextLabel")

    for i10, i11 in v1 do
        v5[i10] = i11
    end

    v5.Parent = v6
    v4 = Instance.new("UIStroke")

    for i12, i13 in {Thickness = 1.2, Transparency = 0.4} do
        v4[i12] = i13
    end

    v4.Parent = v5
end

RunService.RenderStepped:Connect(function()
    -- Line: 114
    -- upvalues: u52 (ref), scan (val), u49 (val), LocalPlayer (val), u54 (ref), buildHud (val), u55 (ref), u56 (ref)
    local v1, v2
    local ServerTimeNow = workspace:GetServerTimeNow()

    if u52 <= ServerTimeNow then
        u52 = ServerTimeNow + 0.2
        scan()
    end

    local v3 = nil
    local v4 = nil

    for i, j in u49, v3, v4 do
        v1 = (i:GetAttribute("RRImmuneUntil") or 0) - ServerTimeNow

        if not i.Parent then
            v2 = u49[i]

            if v2 then
                v2.gui:Destroy()

                u49[i] = nil
            end
        elseif not (v1 <= 0) then
            j.gui.Enabled = i:GetAttribute("RRState") ~= "Hidden"
            j.set(v1 / 60)
        else
            v2 = u49[i]

            if v2 then
                v2.gui:Destroy()

                u49[i] = nil
            end
        end
    end

    local Character = LocalPlayer.Character
    v3 = Character and (Character:GetAttribute("RRImmuneUntil") or 0) - ServerTimeNow or 0

    if not (v3 > 0) then
        if u54 and u54.Enabled then
            u54.Enabled = false
        end

        return
    end

    if not u54 then
        buildHud()
    end

    u54.Enabled = true
    u55(v3 / 60)

    u56.Text = tostring((math.ceil(v3)))
end)

local u66 = setmetatable(
    {},
    {__mode = "k"}
)
local u67 = nil

local function popup(a1)
    -- Line: 141
    -- upvalues: u67 (ref), PlayerGui (val), hudFont (val), u24 (val), RunService (val)
    local v1

    if not u67 then
        v1 = Instance.new("ScreenGui")

        for i, j in {Name = "RRImmunePopups", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 5} do
            v1[i] = j
        end

        v1.Parent = PlayerGui
        u67 = v1
    elseif not u67.Parent then
        v1 = Instance.new("ScreenGui")

        for k, n in {Name = "RRImmunePopups", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 5} do
            v1[k] = n
        end

        v1.Parent = PlayerGui
        u67 = v1
    end

    local u29 = math.max(0.5, workspace.CurrentCamera.ViewportSize.Y / 1080)
    local v2 = {
        BackgroundTransparency = 1,
        Text = "Invulnerable!",
        TextTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(u29 * 360, u29 * 50),
        FontFace = hudFont(),
        TextSize = u29 * 30,
        TextColor3 = u24,
    }
    local v3 = u67
    local u47 = Instance.new("TextLabel")

    for m, i5 in v2 do
        u47[m] = i5
    end

    u47.Parent = v3
    local u64 = Instance.new("UIStroke")

    for i6, i7 in {Thickness = 1.2, Transparency = 1} do
        u64[i6] = i7
    end

    u64.Parent = u47
    local u78 = os.clock()
    local u79 = nil
    u79 = (RunService.RenderStepped:Connect(function()
        -- Line: 151
        -- upvalues: u78 (val), u47 (val), u79 (ref), a1 (val), u29 (val), u64 (val)
        local v1 = os.clock() - u78

        if not (v1 >= 1) and u47.Parent then
            local v2, v3 = workspace.CurrentCamera:WorldToViewportPoint(a1)
            u47.Visible = v3
            u47.Position = UDim2.fromOffset(v2.X, v2.Y - 4 * v1 * (1 - v1) * 60 * u29 - u29 * 20)
            v3 = v1 < 0.1 and v1 / 0.1
                or (if not (v1 < 0.6) then math.max(0, 1 - (v1 - 0.6) / 0.4) else 1)
            u47.TextTransparency = 1 - v3
            u64.Transparency = 1 - v3 * 0.7

            return
        end

        u79:Disconnect()
        u47:Destroy()
    end))
end

;(ReplicatedStorage:WaitForChild("RRImmuneEvent")).OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 162
    -- upvalues: u66 (val), popup (val)
    if a1 == "blocked" and typeof(a3) == "Vector3" then
        local v1 = os.clock()
        local v2 = not (typeof(a2) ~= "Instance") and a2 or "?"
        local v3 = u66[v2] or 0

        if v1 - 0.5 < v3 then
            return
        end

        u66[v2] = v1
        popup(a3)
    end
end)

LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 173; upvalues: ReplicatedStorage (val)
    local function told(a1_2) -- Line: 174; upvalues: a1 (val), ReplicatedStorage (upval)
        (a1:GetAttributeChangedSignal(a1_2)):Connect(function()
            -- Line: 175
            -- upvalues: a1 (upval), a1_2 (val), ReplicatedStorage (upval)
            if a1:GetAttribute(a1_2) == true then
                local v1 = a1:GetAttribute("RRImmuneUntil") or 0

                if workspace:GetServerTimeNow() < v1 then
                    (ReplicatedStorage:WaitForChild("RRImmuneEvent")):FireServer("input")
                end
            end
        end)
    end

    local AttributeChangedSignal = a1:GetAttributeChangedSignal("RRCrouch")
    local u6 = "RRCrouch"

    AttributeChangedSignal:Connect(function() -- Line: 175; upvalues: a1 (val), u6 (val), ReplicatedStorage (upval)
        if a1:GetAttribute(u6) == true then
            local v1 = a1:GetAttribute("RRImmuneUntil") or 0

            if workspace:GetServerTimeNow() < v1 then
                (ReplicatedStorage:WaitForChild("RRImmuneEvent")):FireServer("input")
            end
        end
    end)

    local AttributeChangedSignal_2 = a1:GetAttributeChangedSignal("RREmote")
    local u15 = "RREmote"

    AttributeChangedSignal_2:Connect(function() -- Line: 175; upvalues: a1 (val), u15 (val), ReplicatedStorage (upval)
        if a1:GetAttribute(u15) == true then
            local v1 = a1:GetAttribute("RRImmuneUntil") or 0

            if workspace:GetServerTimeNow() < v1 then
                (ReplicatedStorage:WaitForChild("RRImmuneEvent")):FireServer("input")
            end
        end
    end)
end)

if LocalPlayer.Character then
    local Character = LocalPlayer.Character

    local function told(a1) -- Line: 174; upvalues: Character (val), ReplicatedStorage (val)
        (Character:GetAttributeChangedSignal(a1)):Connect(function()
            -- Line: 175
            -- upvalues: Character (upval), a1 (val), ReplicatedStorage (upval)
            if Character:GetAttribute(a1) == true then
                local v1 = Character:GetAttribute("RRImmuneUntil") or 0

                if workspace:GetServerTimeNow() < v1 then
                    (ReplicatedStorage:WaitForChild("RRImmuneEvent")):FireServer("input")
                end
            end
        end)
    end

    local AttributeChangedSignal = Character:GetAttributeChangedSignal("RRCrouch")
    local u91 = "RRCrouch"

    AttributeChangedSignal:Connect(function()
        -- Line: 175
        -- upvalues: Character (val), u91 (val), ReplicatedStorage (val)
        if Character:GetAttribute(u91) == true then
            local v1 = Character:GetAttribute("RRImmuneUntil") or 0

            if workspace:GetServerTimeNow() < v1 then
                (ReplicatedStorage:WaitForChild("RRImmuneEvent")):FireServer("input")
            end
        end
    end)

    local AttributeChangedSignal_2 = Character:GetAttributeChangedSignal("RREmote")
    local u100 = "RREmote"

    AttributeChangedSignal_2:Connect(function()
        -- Line: 175
        -- upvalues: Character (val), u100 (val), ReplicatedStorage (val)
        if Character:GetAttribute(u100) == true then
            local v1 = Character:GetAttribute("RRImmuneUntil") or 0

            if workspace:GetServerTimeNow() < v1 then
                (ReplicatedStorage:WaitForChild("RRImmuneEvent")):FireServer("input")
            end
        end
    end)
end