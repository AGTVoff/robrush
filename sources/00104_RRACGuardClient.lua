-- Instance: Players.NebulaHub_041.PlayerScripts.RRACGuardClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRACGuardClient
-- Decompile time: 1.04 ms

local v1, v2, v3
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local v4 = ReplicatedStorage:WaitForChild("RRACGuardEvent", 120)

if not v4 then
    return
end

local v5 = Instance.new("ScreenGui")
v5.Name = "RRACGuardBanner"
v5.ResetOnSpawn = false
v5.DisplayOrder = 60
v5.IgnoreGuiInset = true
v5.Enabled = false
local TextLabel = Instance.new("TextLabel")
TextLabel.AnchorPoint = Vector2.new(0.5, 0)
TextLabel.Position = UDim2.new(0.5, 0, 0, 70)
TextLabel.Size = UDim2.new(0.9, 0, 0, 46)
TextLabel.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
TextLabel.BackgroundTransparency = 0.15
TextLabel.BorderSizePixel = 0
TextLabel.TextColor3 = Color3.fromRGB(255, 214, 102)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 18
TextLabel.TextWrapped = true
TextLabel.Text = ""
TextLabel.Parent = v5
local UISizeConstraint = Instance.new("UISizeConstraint")
UISizeConstraint.MaxSize = Vector2.new(560, 60)
UISizeConstraint.Parent = TextLabel
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = TextLabel
v5.Parent = LocalPlayer:WaitForChild("PlayerGui")
local u133 = nil
local u137 = 0

v4.OnClientEvent:Connect(function(a1, a2) -- Line: 37; upvalues: u133 (ref), u137 (ref)
    if a1 ~= "lock" and a1 ~= "blocked" then
        if a1 == "clear" then
            u133 = nil
        end

        return
    end

    if type(a2) == "number" then
        u133 = os.clock() + a2
    end

    if a1 ~= "blocked" then
        return
    end

    u137 = os.clock()
end)

while true do
    v2 = os.clock()

    if not u133 then
        if v5.Enabled then
            v5.Enabled = false
            u133 = nil
        end
    elseif v2 < u133 then
        v1 = math.ceil(u133 - v2)
        TextLabel.Text = ("Actions paused - your position could not be checked (%d:%02d)"):format(v1 // 60, v1 % 60)
        v3 = v2 - u137 < 0.6 and Color3.fromRGB(255, 120, 100)
            or Color3.fromRGB(255, 214, 102)
        TextLabel.TextColor3 = v3
        v5.Enabled = true
    elseif v5.Enabled then
        v5.Enabled = false
        u133 = nil
    end

    task.wait(0.2)
end