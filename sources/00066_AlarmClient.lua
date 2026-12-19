-- Instance: Players.NebulaHub_041.PlayerScripts.AlarmClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.AlarmClient
-- Decompile time: 4.53 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Finish = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("Finish"))
local LocalPlayer = Players.LocalPlayer
local u31 = Color3.fromRGB(235, 64, 52)
local u35 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRAlarm"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 6
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function label(a1) -- Line: 20; upvalues: u35 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = u35
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextStrokeTransparency = 0.35
    TextLabel.TextStrokeColor3 = Color3.fromRGB(20, 18, 18)

    for i, j in a1 do
        TextLabel[i] = j
    end

    return TextLabel
end

local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.5, 0)
Frame.Position = UDim2.new(0.5, 0, 0, 104)
Frame.Size = UDim2.fromOffset(360, 44)
Frame.BackgroundColor3 = Color3.fromRGB(24, 20, 20)
Frame.BackgroundTransparency = 0.25
Frame.Visible = false
Frame.Parent = ScreenGui
local v1 = Instance.new("UICorner", Frame)
v1.CornerRadius = UDim.new(0, 6)
local u83 = Finish.edge(Frame, "control")
local u89 = nil

if not u83 then
    u89 = Instance.new("UIStroke", Frame)
    u89.Color = u31
    u89.Thickness = 1.5
else
    u83.ImageColor3 = u31
end

local v2 = {
    TextSize = 18,
    Text = "ALARMS GO OFF IN",
    Size = UDim2.new(1, -64, 1, 0),
    Position = UDim2.fromOffset(14, 0),
    TextXAlignment = Enum.TextXAlignment.Left,
}
label(v2).Parent = Frame
local u122 = label({
    TextSize = 28,
    Text = "10",
    Size = UDim2.fromOffset(56, 44),
    Position = UDim2.new(1, -62, 0, 0),
    TextColor3 = u31,
})
u122.Parent = Frame
local u139 = label({
    TextSize = 26,
    Text = "",
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 104),
    Size = UDim2.fromOffset(520, 44),
    TextColor3 = u31,
})
u139.Parent = ScreenGui
local u141 = 0

local function banner(a1, a2) -- Line: 51; upvalues: u139 (val), u141 (ref)
    u139.Text = a1
    u141 = os.clock() + (a2 or 4)
end

local u143 = {}

local function pretty(a1) -- Line: 58
    if type(a1) == "string" and a1 ~= "" then
        return (((a1:gsub("_", " ")):gsub("(%a)(%d)", "%1 %2")):gsub("^%l", string.upper))
    end

    return ""
end

local function mark(a1, a2) -- Line: 65; upvalues: u31 (val), label (val), ScreenGui (val), u143 (val)
    local Frame = Instance.new("Frame")
    Frame.Name = "RRAlarmMark"
    Frame.AnchorPoint = Vector2.new(0.5, 0.3)
    Frame.Size = UDim2.fromOffset(120, 74)
    Frame.BackgroundTransparency = 1
    Frame.Position = UDim2.fromOffset(-500, -500)
    local Frame_2 = Instance.new("Frame")
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.Position = UDim2.new(0.5, 0, 0, 22)
    Frame_2.Size = UDim2.fromOffset(26, 26)
    Frame_2.Rotation = 45
    Frame_2.BackgroundColor3 = u31
    Frame_2.BorderSizePixel = 0
    Frame_2.Parent = Frame
    local v1 = Instance.new("UIStroke", Frame_2)
    v1.Color = Color3.new(1, 1, 1)
    v1.Thickness = 2
    local v2 = {
        TextSize = 18,
        Text = "!",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, 22),
        Size = UDim2.fromOffset(26, 26),
    }
    label(v2).Parent = Frame
    v1 = label({
        TextSize = 14,
        Text = "",
        Position = UDim2.fromOffset(0, 44),
        Size = UDim2.new(1, 0, 0, 16),
    })
    v1.Parent = Frame
    local v3 = {
        TextSize = 12,
        Position = UDim2.fromOffset(0, 58),
        Size = UDim2.new(1, 0, 0, 14),
        TextColor3 = Color3.fromRGB(230, 226, 220),
    }
    v3.Text = (if type(a2) ~= "string" then "" else if a2 ~= "" then ((a2:gsub("_", " ")):gsub("(%a)(%d)", "%1 %2")):gsub("^%l", string.upper) else ""):upper()
    label(v3).Parent = Frame
    Frame.Parent = ScreenGui

    table.insert(
        u143,
        {
            pos = a1 + Vector3.new(0, 6, 0),
            gui = Frame,
            dist = v1,
            pulse = Frame_2,
            till = os.clock() + 45,
        }
    )
end

task.spawn(function()
    -- Line: 86
    -- upvalues: ReplicatedStorage (val), u139 (val), u141 (ref), mark (val), ScreenGui (val)
    local CharacterEvent = (ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("CharacterEvent", 30)

    if not CharacterEvent then
        return
    end

    CharacterEvent.OnClientEvent:Connect(function(a1, a2, a3)
        -- Line: 89
        -- upvalues: u139 (upval), u141 (upval), mark (upval), ScreenGui (upval)
        if a1 == "alarmcall" and typeof(a2) == "Vector3" then
            local v1 = if type(a3) ~= "string" then
                ""
            else
                if a3 ~= "" then
                    ((a3:gsub("_", " ")):gsub("(%a)(%d)", "%1 %2")):gsub("^%l", string.upper)
                else
                    ""
            local v2 = not (v1 == "") and "ALARM  -  " .. v1:upper() or "ALARM TRIGGERED"
            u139.Text = v2
            u141 = os.clock() + 6

            mark(a2, a3)

            local Sound = Instance.new("Sound")
            Sound.SoundId = "rbxasset://sounds/electronicpingshort.wav"
            Sound.Volume = 0.8
            Sound.PlaybackSpeed = 0.8
            Sound.Parent = ScreenGui

            Sound:Play()

            task.delay(
                0.35,
                function() -- Line: 98; upvalues: Sound (val)
                    if Sound.Parent then
                        Sound.PlaybackSpeed = 1.05
                        Sound:Play()
                    end
                end
            )

            ;(game:GetService("Debris")):AddItem(Sound, 3)

            return
        end

        if a1 == "alarmwent" then
            u139.Text = "ALARM TRIGGERED  -  THE POLICE ARE COMING"
            u141 = os.clock() + 4

            return
        end

        if a1 == "npcsay" and typeof(a2) == "Instance" and type(a3) == "string" then
            local Head = a2:FindFirstChild("Head")

            if not Head then
                Head = a2:FindFirstChild("HumanoidRootPart")
            end

            if Head then
                pcall(function() -- Line: 105; upvalues: Head (val), a3 (val)
                    (game:GetService("TextChatService")):DisplayBubble(Head, a3)
                end)
            end
        end
    end)
end)

RunService.RenderStepped:Connect(function()
    -- Line: 110
    -- upvalues: LocalPlayer (val), u141 (ref), u139 (val), Frame (val), u122 (val), u83 (val), u89 (ref), u143 (val)
    local v1, v2
    local v3 = os.clock()
    local Attribute = LocalPlayer:GetAttribute("RRAlarmAt")
    local v4 = Attribute and Attribute - workspace:GetServerTimeNow() or nil
    u139.Visible = v3 < u141

    if v1 then
        u139.TextTransparency = (math.sin(v3 * 9) * 0.5 + 0.5) * 0.3 + 0.15
    end

    if not v4 or not (v4 > -0.2) or v1 then
        Frame.Visible = false
    else
        Frame.Visible = true
        local v5 = math.max(0, (math.ceil(v4)))
        u122.Text = tostring(v5)
        local v6 = 1 - v4 % 1
        local v7 = v5 <= 3 and 0.6 * v6 or 0.2

        if not u83 then
            u89.Transparency = v7
        else
            u83.ImageTransparency = v7
        end

        v2 = v5 <= 3 and math.max(0, 1 - v6 * 3) * 6 or 0
        u122.TextSize = 28 + v2
    end

    if #u143 > 0 then
        local X, Y, v8, v9, v10, v11, v12, v13, v14
        local Character = LocalPlayer.Character
        v1 = Character and Character:FindFirstChild("HumanoidRootPart")
        local CurrentCamera = workspace.CurrentCamera
        local ViewportSize = CurrentCamera.ViewportSize

        for i = #u143, 1, -1 do
            v13 = u143[i]

            if v13.till < v3 then
                v13.gui:Destroy()
                table.remove(u143, i)
            elseif LocalPlayer:GetAttribute("RRRole") == "Police" then
                if v1 then
                    v13.dist.Text = string.format("%d m", (math.floor((v13.pos - v1.Position).Magnitude * 0.28 + 0.5)))
                end

                v13.pulse.BackgroundTransparency = (math.sin(v3 * 6) * 0.5 + 0.5) * 0.25
                v14, v2 = CurrentCamera:WorldToViewportPoint(v13.pos)
                X = v14.X
                Y = v14.Y

                if v14.Z < 0 then
                    X = ViewportSize.X - X
                    Y = ViewportSize.Y - Y
                end

                if not v2 or v14.Z < 0 then
                    v8 = ViewportSize.X / 2
                    v9 = ViewportSize.Y / 2
                    v10 = X - v8
                    v11 = Y - v9

                    if (math.abs(v10)) < 0.001 and (math.abs(v11)) < 0.001 then
                        v11 = 1
                    end

                    v12 = math.min(v10 > 0 and (ViewportSize.X - 70 - v8) / v10 or (70 - v8) / math.min(v10, -0.001), v11 > 0 and (ViewportSize.Y - 80 - v9) / v11 or (40 - v9) / math.min(v11, -0.001))
                    X = v8 + v10 * v12
                    Y = v9 + v11 * v12
                end

                v13.gui.Position = UDim2.fromOffset(X, Y)
            else
                v13.gui:Destroy()
                table.remove(u143, i)
            end
        end
    end
end)