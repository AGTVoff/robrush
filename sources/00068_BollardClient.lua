-- Instance: Players.NebulaHub_041.PlayerScripts.BollardClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.BollardClient
-- Decompile time: 2.57 ms

if not require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushPlace")).isCity then
    return
end

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage_2 = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local TouchEnabled = game:GetService("UserInputService").TouchEnabled

if TouchEnabled then
    if game.PlaceId == 134478737307892 then
        TouchEnabled = ReplicatedStorage_2:WaitForChild("RR_CityTouchContext")
    else
        TouchEnabled = false

        if game.PlaceId == 0 then
            TouchEnabled = game:GetService("RunService"):IsStudio()

            if TouchEnabled then
                TouchEnabled = false

                if workspace:GetAttribute("LSTouchRehearsal") == true then
                    TouchEnabled = ReplicatedStorage_2:WaitForChild("RR_CityTouchContext")
                end
            end
        end
    end
end

local u70 = TouchEnabled

if u70 then
    u70 = require(TouchEnabled)
end

local u77 = ReplicatedStorage_2:WaitForChild("RobRushBollards")
local u81 = Instance.new("ScreenGui")
u81.Name = "RRBollardHint"
u81.ResetOnSpawn = false
u81.IgnoreGuiInset = true
u81.DisplayOrder = 5
u81.Enabled = false
u81.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.5, 1)
Frame.Position = UDim2.new(0.5, 0, 0.86, 0)
Frame.Size = UDim2.fromOffset(210, 30)
Frame.BackgroundTransparency = 1
Frame.Parent = u81
local TextLabel = Instance.new("TextLabel")
TextLabel.Size = UDim2.fromOffset(40, 28)
TextLabel.Position = UDim2.fromOffset(0, 1)
TextLabel.BackgroundColor3 = Color3.fromRGB(24, 26, 30)
TextLabel.BackgroundTransparency = 0.25
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 15
TextLabel.Text = "Alt"
TextLabel.Parent = Frame
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 5)
UICorner.Parent = TextLabel
local TextLabel_2 = Instance.new("TextLabel")
TextLabel_2.Size = UDim2.new(1, -50, 1, 0)
TextLabel_2.Position = UDim2.fromOffset(50, 0)
TextLabel_2.BackgroundTransparency = 1
TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
TextLabel_2.TextStrokeTransparency = 0.5
TextLabel_2.Font = Enum.Font.GothamMedium
TextLabel_2.TextSize = 17
TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel_2.Text = "Block Road"
TextLabel_2.Parent = Frame

local function current() -- Line: 57; upvalues: LocalPlayer (val), CollectionService (val)
    if LocalPlayer:GetAttribute("RRRole") == "Police" and not LocalPlayer:GetAttribute("RRDetainedUntil") then
        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if HumanoidRootPart
            and Humanoid
            and not (Humanoid.Health <= 0)
            and Character:GetAttribute("RRState") == nil then
            local Attribute, v1, v2

            for i, j in CollectionService:GetTagged("RRBollards") do
                v2 = j:GetAttribute("RRRegionCF")
                Attribute = j:GetAttribute("RRRegionSize")

                if v2 and Attribute then
                    v1 = v2:PointToObjectSpace(HumanoidRootPart.Position)

                    if (math.abs(v1.X)) <= Attribute.X / 2
                        and (math.abs(v1.Y)) <= Attribute.Y / 2
                        and (math.abs(v1.Z)) <= Attribute.Z / 2 then
                        return j
                    end
                end
            end

            return nil
        end

        return nil
    end

    return nil
end

local function cooldownLeft(a1) -- Line: 72
    return (a1:GetAttribute("RRBollardCooldown") or 0) - workspace:GetServerTimeNow()
end

local u173 = nil

task.spawn(function() -- Line: 77; upvalues: u173 (ref), current (val), u81 (val), TextLabel_2 (val), TextLabel (val)
    local v1, v2

    while true do
        task.wait(0.2)

        u173 = current()
        u81.Enabled = u173 ~= nil

        if u173 then
            v1 = (u173:GetAttribute("RRBollardCooldown") or 0) - workspace:GetServerTimeNow()

            if not (v1 > 0) then
                TextLabel_2.Text = "Block Road"
                TextLabel_2.TextTransparency = 0
                TextLabel.TextTransparency = 0
            else
                v2 = math.ceil(v1)
                TextLabel_2.Text = string.format("Block Road  %d:%02d", v2 // 60, v2 % 60)
                TextLabel_2.TextTransparency = 0.45
                TextLabel.TextTransparency = 0.45
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 101; upvalues: current (val), u77 (val)
    if not a2
        and require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).wrap(a1, "Bollard").KeyCode
            == Enum.KeyCode.LeftAlt then
        local v1 = current()

        if v1 and (v1:GetAttribute("RRBollardCooldown") or 0) - workspace:GetServerTimeNow() <= 0 then
            u77:FireServer()
        end
    end
end)

if u70 then
    u70.target(
        Frame,
        function() -- Line: 97; upvalues: current (val), u77 (val)
            local v1 = current()

            if v1 and (v1:GetAttribute("RRBollardCooldown") or 0) - workspace:GetServerTimeNow() <= 0 then
                u77:FireServer()
            end
        end
    )

    u70.Changed:Connect(function() -- Line: 106; upvalues: TextLabel (val), u70 (val)
        TextLabel.Text = if not u70.active() then "Alt" else "Tap"
    end)

    TextLabel.Text = if not u70.active() then "Alt" else "Tap"
end