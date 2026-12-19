-- Instance: Players.NebulaHub_041.PlayerScripts.ViolationClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.ViolationClient
-- Decompile time: 1.18 ms

if not require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushPlace")).isCity then
    return
end

local LocalPlayer = game:GetService("Players").LocalPlayer
local u21 = Instance.new("ScreenGui")
u21.Name = "RRViolation"
u21.ResetOnSpawn = false
u21.IgnoreGuiInset = true
u21.DisplayOrder = 5
u21.Enabled = false
u21.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(1, 0)
Frame.Position = UDim2.new(1, -20, 0, 64)
Frame.Size = UDim2.fromOffset(190, 38)
Frame.BackgroundColor3 = Color3.fromRGB(24, 26, 30)
Frame.BackgroundTransparency = 0.45
Frame.BorderSizePixel = 0
Frame.Parent = u21
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 5)
UICorner.Parent = Frame
local TextLabel = Instance.new("TextLabel")
TextLabel.BackgroundTransparency = 1
TextLabel.Position = UDim2.fromOffset(10, 3)
TextLabel.Size = UDim2.new(1, -20, 0, 18)
TextLabel.Font = Enum.Font.GothamMedium
TextLabel.TextSize = 13
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.Text = "Traffic Violations"
TextLabel.Parent = Frame
local Frame_2 = Instance.new("Frame")
Frame_2.Position = UDim2.fromOffset(10, 24)
Frame_2.Size = UDim2.new(1, -20, 0, 6)
Frame_2.BackgroundColor3 = Color3.new(0, 0, 0)
Frame_2.BackgroundTransparency = 0.4
Frame_2.BorderSizePixel = 0
Frame_2.Parent = Frame
local u108 = Instance.new("Frame")
u108.Size = UDim2.fromScale(0, 1)
u108.BackgroundColor3 = Color3.fromRGB(255, 170, 60)
u108.BorderSizePixel = 0
u108.Parent = Frame_2

task.spawn(function() -- Line: 24; upvalues: LocalPlayer (val), TextLabel (val), u108 (val), u21 (val)
    local Attribute, Attribute_2, v1, v2

    while true do
        task.wait(0.25)

        v1 = LocalPlayer:GetAttribute("RRViolation") or 0
        Attribute = LocalPlayer:GetAttribute("RRDetainedUntil")
        Attribute_2 = LocalPlayer:GetAttribute("RRRole")

        if not Attribute then
            if not (v1 > 0) then
                u21.Enabled = false
            else
                TextLabel.Text = "Traffic Violations  " .. v1 .. "/" .. 20
                u108.Size = UDim2.fromScale(math.clamp(v1 / 20, 0, 1), 1)
                u21.Enabled = true
            end
        elseif Attribute_2 ~= "Criminal" then
            v2 = math.max(0, (math.ceil(Attribute - (workspace:GetServerTimeNow()))))
            TextLabel.Text = string.format("Detained  %d:%02d", v2 // 60, v2 % 60)
            u108.Size = UDim2.fromScale(1, 1)
            u21.Enabled = true
        elseif not (v1 > 0) then
            u21.Enabled = false
        else
            TextLabel.Text = "Traffic Violations  " .. v1 .. "/" .. 20
            u108.Size = UDim2.fromScale(math.clamp(v1 / 20, 0, 1), 1)
            u21.Enabled = true
        end
    end
end)