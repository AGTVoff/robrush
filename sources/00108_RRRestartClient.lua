-- Instance: Players.NebulaHub_041.PlayerScripts.RRRestartClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRRestartClient
-- Decompile time: 3.59 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u25 = LocalPlayer:WaitForChild("PlayerGui")
local RRRestart = ReplicatedStorage:WaitForChild("RRRestart")
local u35 = Color3.fromRGB(24, 26, 24)
local u40 = Color3.fromRGB(104, 111, 96)
local u46 = Color3.fromRGB(197, 247, 53)
local u52 = Color3.fromRGB(249, 247, 235)
local u57 = Color3.fromRGB(240, 96, 84)
local u61 = Instance.new("ScreenGui")
u61.Name = "RRRestart"
u61.ResetOnSpawn = false
u61.DisplayOrder = 60
u61.Enabled = false
local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "Banner"
TextLabel.AnchorPoint = Vector2.new(0.5, 0)
TextLabel.Position = UDim2.new(0.5, 0, 0, 52)
TextLabel.Size = UDim2.fromOffset(430, 30)
TextLabel.BackgroundColor3 = Color3.fromRGB(19, 18, 18)
TextLabel.BackgroundTransparency = 0.1
TextLabel.BorderSizePixel = 0
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 15
TextLabel.TextColor3 = u52
TextLabel.Text = ""
TextLabel.Parent = u61
local UIStroke = Instance.new("UIStroke")
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke.Thickness = 1
UIStroke.Color = u46
UIStroke.Parent = TextLabel
u61.Parent = u25

local function left() -- Line: 27
    local Attribute = workspace:GetAttribute("RRRestartAt")

    if type(Attribute) ~= "number" then
        return nil
    end

    return Attribute - workspace:GetServerTimeNow()
end

local u100 = nil
local u101 = 0

local function label() -- Line: 34; upvalues: u100 (ref), u57 (val), u101 (ref), u46 (val), u52 (val)
    local v1

    if not u100 then
        return
    end

    local Attribute = workspace:GetAttribute("RRRestartAt")

    if if type(Attribute) == "number" then Attribute - workspace:GetServerTimeNow() else nil then
        v1 = u100
        u100.Text = "Cancel restart  [9]"
        v1.TextColor3 = u57

        return
    end

    if os.clock() - u101 < 4 then
        v1 = u100
        u100.Text = "Press again: 10:00"
        v1.TextColor3 = u46

        return
    end

    v1 = u100
    u100.Text = "Restart timer  [9]"
    v1.TextColor3 = u52
end

local function press() -- Line: 45; upvalues: RRRestart (val), u101 (ref), u100 (ref), u57 (val), u46 (val), u52 (val)
    local v1
    local Attribute = workspace:GetAttribute("RRRestartAt")

    if if type(Attribute) == "number" then Attribute - workspace:GetServerTimeNow() else nil then
        RRRestart:FireServer("cancel")
    elseif not (os.clock() - u101 < 4) then
        u101 = os.clock()
    else
        u101 = 0
        RRRestart:FireServer("start")
    end

    if not u100 then
        return
    end

    local Attribute_2 = workspace:GetAttribute("RRRestartAt")

    if if type(Attribute_2) == "number" then Attribute_2 - workspace:GetServerTimeNow() else nil then
        v1 = u100
        u100.Text = "Cancel restart  [9]"
        v1.TextColor3 = u57

        return
    end

    if os.clock() - u101 < 4 then
        v1 = u100
        u100.Text = "Press again: 10:00"
        v1.TextColor3 = u46

        return
    end

    v1 = u100
    u100.Text = "Restart timer  [9]"
    v1.TextColor3 = u52
end

local u104 = 0

RunService.Heartbeat:Connect(function(a1)
    -- Line: 58
    -- upvalues: u104 (ref), LocalPlayer (val), u25 (val), TextLabel (val), u57 (val), u52 (val), UIStroke (val)
    -- upvalues: u46 (val), u61 (val), u100 (ref), u101 (ref)
    local v1
    u104 = u104 + a1

    if u104 < 0.25 then
        return
    end

    u104 = 0
    local Attribute = workspace:GetAttribute("RRRestartAt")
    local v2 = if type(Attribute) == "number" then Attribute - workspace:GetServerTimeNow() else nil
    local v3 = false

    if v2 ~= nil then
        v3 = false

        if v2 > -180 then
            v3 = not LocalPlayer:GetAttribute("RRCityMapOpen")
        end
    end

    if v3 then
        local RRTutorial = u25:FindFirstChild("RRTutorial")
        TextLabel.Position = UDim2.new(0.5, 0, 0, (math.max(52, (RRTutorial and RRTutorial.Enabled and RRTutorial:GetAttribute("OccupiedHeight") or 0) + 44)))

        if not (v2 > 0) then
            TextLabel.Text = "SERVER RESTARTING NOW"
            TextLabel.TextColor3 = u57
            UIStroke.Color = u57
        else
            v1 = math.ceil(v2)
            TextLabel.Text = string.format("SERVER RESTART IN %d:%02d  -  get your loot home", v1 // 60, v1 % 60)
            TextLabel.TextColor3 = v2 <= 60 and u57 or u52
            UIStroke.Color = v2 <= 60 and u57 or u46
        end
    end

    if u61.Enabled ~= v3 then
        u61.Enabled = v3
    end

    if not u100 then
        return
    end

    v2 = workspace:GetAttribute("RRRestartAt")

    if if type(v2) == "number" then v2 - workspace:GetServerTimeNow() else nil then
        v1 = u100
        u100.Text = "Cancel restart  [9]"
        v1.TextColor3 = u57

        return
    end

    if os.clock() - u101 < 4 then
        v1 = u100
        u100.Text = "Press again: 10:00"
        v1.TextColor3 = u46

        return
    end

    v1 = u100
    u100.Text = "Restart timer  [9]"
    v1.TextColor3 = u52
end)

task.spawn(function()
    -- Line: 83
    -- upvalues: LocalPlayer (val), u25 (val), u100 (ref), u35 (val), u40 (val), u57 (val), u101 (ref), u46 (val)
    -- upvalues: u52 (val), press (val), UserInputService (val)
    while LocalPlayer:GetAttribute("RRAdmin") ~= true do
        LocalPlayer:GetAttributeChangedSignal("RRAdmin"):Wait()
    end

    local Launcher = (u25:WaitForChild("RRAdmin")):WaitForChild("Launcher")
    u100 = Instance.new("TextButton")
    u100.Name = "RestartTimer"
    u100.Position = UDim2.fromOffset(0, 144)
    u100.Size = UDim2.new(1, 0, 0, 42)
    u100.BackgroundColor3 = u35
    u100.BorderSizePixel = 0
    u100.Font = Enum.Font.GothamBold
    u100.TextSize = 13
    u100.Parent = Launcher
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Thickness = 1
    UIStroke.Color = u40
    UIStroke.Parent = u100

    if u100 then
        local v1
        local Attribute = workspace:GetAttribute("RRRestartAt")

        if if type(Attribute) == "number" then Attribute - workspace:GetServerTimeNow() else nil then
            v1 = u100
            u100.Text = "Cancel restart  [9]"
            v1.TextColor3 = u57
        elseif not (os.clock() - u101 < 4) then
            v1 = u100
            u100.Text = "Restart timer  [9]"
            v1.TextColor3 = u52
        else
            v1 = u100
            u100.Text = "Press again: 10:00"
            v1.TextColor3 = u46
        end
    end

    local v2 = press
    u100.Activated:Connect(v2)

    UserInputService.InputBegan:Connect(function(a1, a2)
        -- Line: 96
        -- upvalues: UserInputService (upval), press (upval)
        if not a2
            and not UserInputService:GetFocusedTextBox()
            and a1.KeyCode == Enum.KeyCode.Nine then
            press()
        end
    end)
end)