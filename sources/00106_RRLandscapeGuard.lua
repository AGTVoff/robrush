-- Instance: Players.NebulaHub_041.PlayerScripts.RRLandscapeGuard
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRLandscapeGuard
-- Decompile time: 1.05 ms

if not game:GetService("UserInputService").TouchEnabled then
    return
end

local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRRotatePhone"
ScreenGui.ResetOnSpawn = false
ScreenGui.ScreenInsets = Enum.ScreenInsets.None
ScreenGui.ClipToDeviceSafeArea = false
ScreenGui.DisplayOrder = 1100
local TextButton = Instance.new("TextButton")
TextButton.Visible = false
TextButton.Name = "PortraitCover"
TextButton.Size = UDim2.fromScale(1, 1)
TextButton.BackgroundColor3 = Color3.fromRGB(23, 26, 23)
TextButton.BorderSizePixel = 0
TextButton.Text = ""
TextButton.AutoButtonColor = false
TextButton.Selectable = false
TextButton.Active = true
TextButton.Parent = ScreenGui

local function line(a1, a2, a3, a4) -- Line: 25; upvalues: TextButton (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.new(0.5, 0, 0.5, a2)
    TextLabel.Size = UDim2.new(0.9, 0, 0, a3 + 14)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextColor3 = a4
    TextLabel.Text = a1
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MaxTextSize = a3
    UITextSizeConstraint.Parent = TextLabel
    TextLabel.Parent = TextButton
end

line("ROB RUSH", -42, 18, Color3.fromRGB(197, 247, 53))
line("Turn your device sideways", 0, 24, Color3.fromRGB(248, 248, 240))
line("Use landscape to play.", 38, 15, Color3.fromRGB(198, 203, 193))

local function update() -- Line: 44; upvalues: ScreenGui (val), TextButton (val), PlayerGui (val)
    local AbsoluteSize = ScreenGui.AbsoluteSize
    local v1 = false

    if 0 < AbsoluteSize.X then
        v1 = false

        if AbsoluteSize.X < AbsoluteSize.Y then
            v1 = PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait
        end
    end

    TextButton.Visible = v1
end

ScreenGui.Parent = PlayerGui

;(PlayerGui:GetPropertyChangedSignal("CurrentScreenOrientation")):Connect(update)
;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(update)

local AbsoluteSize = ScreenGui.AbsoluteSize
local v1 = false

if 0 < AbsoluteSize.X then
    v1 = false

    if AbsoluteSize.X < AbsoluteSize.Y then
        v1 = PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait
    end
end

TextButton.Visible = v1