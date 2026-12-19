-- Instance: Players.NebulaHub_041.PlayerScripts.KeyMarksClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.KeyMarksClient
-- Decompile time: 4.41 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u21 = ReplicatedStorage:WaitForChild("RRKeyLocks", 60)

if not u21 then
    return
end

local Loot = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Loot"))
local u39 = script.Parent:WaitForChild("RRPartyPeers", 60)
local u44 = Color3.fromRGB(255, 200, 40)
local u49 = Color3.fromRGB(18, 17, 16)
local u53 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRKeyMarks"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 5
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function frame(a1, a2) -- Line: 27
    local Frame = Instance.new("Frame")
    Frame.BorderSizePixel = 0

    for i, j in a2 do
        Frame[i] = j
    end

    Frame.Parent = a1

    return Frame
end

local function draw() -- Line: 35; upvalues: ScreenGui (val), u49 (val), u44 (val), u53 (val)
    local v1 = {
        Name = "KeyMark",
        BackgroundTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(40, 40),
    }
    local v2 = Instance.new("Frame")
    v2.BorderSizePixel = 0

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = ScreenGui
    v1 = {
        Rotation = 45,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(26, 26),
        BackgroundColor3 = u49,
    }
    local v3 = Instance.new("Frame")
    v3.BorderSizePixel = 0

    for k, n in v1 do
        v3[k] = n
    end

    v3.Parent = v2
    v1 = Instance.new("UIStroke", v3)
    v1.Color = u44
    v1.Thickness = 2
    local v4 = Instance.new("UICorner", v3)
    v4.CornerRadius = UDim.new(0, 3)
    v4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, -5, 0.5, 0),
        Size = UDim2.fromOffset(8, 8),
    }
    v1 = Instance.new("Frame")
    v1.BorderSizePixel = 0

    for m, i5 in v4 do
        v1[m] = i5
    end

    v1.Parent = v2
    v4 = Instance.new("UICorner", v1)
    v4.CornerRadius = UDim.new(1, 0)
    v3 = Instance.new("UIStroke", v1)
    v3.Color = u44
    v3.Thickness = 2
    v4 = {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.fromOffset(10, 2),
        BackgroundColor3 = u44,
    }
    v1 = Instance.new("Frame")
    v1.BorderSizePixel = 0

    for i6, i7 in v4 do
        v1[i6] = i7
    end

    v1.Parent = v2
    v4 = {
        Position = UDim2.new(0.5, 5, 0.5, 1),
        Size = UDim2.fromOffset(2, 4),
        BackgroundColor3 = u44,
    }
    v3 = Instance.new("Frame")
    v3.BorderSizePixel = 0

    for i8, i9 in v4 do
        v3[i8] = i9
    end

    v3.Parent = v2
    v4 = {
        Position = UDim2.new(0.5, 8, 0.5, 1),
        Size = UDim2.fromOffset(2, 3),
        BackgroundColor3 = u44,
    }
    local Frame = Instance.new("Frame")
    Frame.BorderSizePixel = 0

    for i10, i11 in v4 do
        Frame[i10] = i11
    end

    Frame.Parent = v2
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u53
    TextLabel.TextSize = 14
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextStrokeTransparency = 0.35
    TextLabel.TextStrokeColor3 = u49
    TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    TextLabel.Position = UDim2.new(0.5, 0, 1, 2)
    TextLabel.Size = UDim2.fromOffset(90, 16)
    TextLabel.Text = ""
    TextLabel.Parent = v2
    local v5 = {
        Rotation = 45,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(8, 8),
        BackgroundColor3 = u44,
    }
    local v6 = Instance.new("Frame")
    v6.BorderSizePixel = 0

    for i12, i13 in v5 do
        v6[i12] = i13
    end

    v6.Parent = v2

    return {holder = v2, dist = TextLabel, arrow = v6}
end

local u67 = {}

local function held() -- Line: 61; upvalues: Loot (val), LocalPlayer (val)
    local v1 = {}
    local success, err = pcall(function() -- Line: 63; upvalues: Loot (upval), LocalPlayer (upval)
        return (Loot.decode(LocalPlayer:GetAttribute("RRInv")))
    end)

    if success and type(err) == "table" then
        for i, j in err do
            if type(j) == "string" then
                v1[j] = true
            end
        end
    end

    return v1
end

local function refresh() -- Line: 71; upvalues: held (val), u21 (val), u67 (val), draw (val), u39 (val), u49 (val)
    local Attribute, Vector3Value, v1, v2
    local v3 = held()

    for i, j in u21:GetChildren() do
        Attribute = j:GetAttribute("Item")
        v1 = j:IsA("Vector3Value")

        if v1 then
            v1 = false

            if Attribute ~= nil then
                v1 = v3[Attribute] == true
            end
        end

        v2 = u67[j]

        if not v1 then
            if v2 and not v1 then
                v2.view.holder:Destroy()

                if v2.pin then
                    v2.pin:Destroy()
                end

                u67[j] = nil
            end
        elseif not v2 then
            v2 = {view = draw(), pos = j.Value + Vector3.new(0, 4, 0)}

            if u39 then
                Vector3Value = Instance.new("Vector3Value")
                Vector3Value.Name = "key_" .. Attribute
                Vector3Value.Value = j.Value

                Vector3Value:SetAttribute("Color", u49)
                Vector3Value:SetAttribute("Shape", "diamond")

                Vector3Value.Parent = u39
                v2.pin = Vector3Value
            end

            u67[j] = v2
        elseif v2 and not v1 then
            v2.view.holder:Destroy()

            if v2.pin then
                v2.pin:Destroy()
            end

            u67[j] = nil
        end
    end
end

;(LocalPlayer:GetAttributeChangedSignal("RRInv")):Connect(refresh)

u21.ChildAdded:Connect(function() -- Line: 97; upvalues: refresh (val)
    task.defer(refresh)
end)

u21.ChildRemoved:Connect(function(a1) -- Line: 98; upvalues: u67 (val)
    local v1 = u67[a1]

    if v1 then
        v1.view.holder:Destroy()

        if v1.pin then
            v1.pin:Destroy()
        end

        u67[a1] = nil
    end
end)

refresh()

RunService.RenderStepped:Connect(function() -- Line: 108; upvalues: u67 (val), LocalPlayer (val)
    local X, Y, v1, v2, v3, v4, v5, view

    if next(u67) == nil then
        return
    end

    local CurrentCamera = workspace.CurrentCamera
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v6 = not HumanoidRootPart

    if not v6 then
        v6 = true

        if LocalPlayer:GetAttribute("RRMenuOpen") ~= true then
            v6 = LocalPlayer:GetAttribute("RRCityMapOpen") == true
        end
    end

    local ViewportSize = CurrentCamera.ViewportSize
    local v7 = ViewportSize.X / 2
    local v8 = ViewportSize.Y / 2
    local v9 = math.max(60, v7 - 70)
    local v10 = math.max(60, v8 - 90)
    local v11 = nil
    local v12 = nil

    for i, j in u67, v11, v12 do
        view = j.view

        if not v6 then
            v1, v2 = CurrentCamera:WorldToViewportPoint(j.pos)
            X = v1.X
            Y = v1.Y

            if v1.Z < 0 then
                X = ViewportSize.X - X
                Y = ViewportSize.Y - Y
            end

            v3 = X - v7
            v4 = Y - v8
            v5 = v2

            if v5 then
                v5 = false

                if 0 < v1.Z then
                    v5 = (v3 / v9) ^ 2 + (v4 / v10) ^ 2 <= 1
                end
            end

            if not v5 then
                if (math.abs(v3)) < 0.001 and (math.abs(v4)) < 0.001 then
                    v4 = 1
                end

                v2 = 1 / math.sqrt((v3 / v9) ^ 2 + (v4 / v10) ^ 2)
                X = v7 + v3 * v2
                Y = v8 + v4 * v2
                v2 = math.sqrt(v3 * v3 + v4 * v4)
                view.arrow.Position = UDim2.new(0.5, v3 / v2 * 24, 0.5, v4 / v2 * 24)
                view.arrow.Visible = true
                view.dist.Text = ""
            else
                view.arrow.Visible = false
                view.dist.Text = string.format("%d m", (math.floor((j.pos - HumanoidRootPart.Position).Magnitude * 0.28 + 0.5)))
            end

            view.holder.Position = UDim2.fromOffset(X, Y)
            view.holder.Visible = true
        else
            view.holder.Visible = false
        end
    end
end)