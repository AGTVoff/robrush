-- Instance: Players.NebulaHub_041.PlayerScripts.RRTrunkWarnClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRTrunkWarnClient
-- Decompile time: 3.18 ms

local v1 = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u16 = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = v1.LocalPlayer
local u27 = ReplicatedStorage:WaitForChild("RobRushCharacter")
local TrunkWarn = u27:WaitForChild("TrunkWarn")
local Hud = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Hud"))
local u42 = nil

pcall(function() -- Line: 11; upvalues: u42 (ref), u27 (val)
    u42 = require(u27:WaitForChild("Menus", 5))
end)

local colors = Hud.colors
local white = colors.white
local dark = colors.dark
local lime = colors.lime
local font = Hud.font
local u54 = Instance.new("ScreenGui")
u54.Name = "RRTrunkWarn"
u54.ResetOnSpawn = false
u54.DisplayOrder = 9
u54.Enabled = false
u54.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.Position = UDim2.fromScale(0.5, 0.5)
Frame.Size = UDim2.fromOffset(420, 0)
Frame.AutomaticSize = Enum.AutomaticSize.Y
Frame.BackgroundColor3 = dark
Frame.BackgroundTransparency = 0.08
Frame.BorderSizePixel = 0
Frame.Parent = u54
local v2 = Instance.new("UICorner", Frame)
v2.CornerRadius = UDim.new(0, 6)
local u92 = Instance.new("UIScale", Frame)
local v3 = Instance.new("UIPadding", Frame)
local v4 = UDim.new(0, 14)
local v5 = UDim.new(0, 14)
local v6 = UDim.new(0, 14)
local v7 = UDim.new(0, 14)
v3.PaddingTop = v4
v3.PaddingBottom = v5
v3.PaddingLeft = v6
v3.PaddingRight = v7
v3 = Instance.new("UIListLayout", Frame)
v3.Padding = UDim.new(0, 8)
v3.SortOrder = Enum.SortOrder.LayoutOrder

local function label(a1, a2, a3, a4) -- Line: 29; upvalues: font (val), white (val), Frame (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, 0, 0, 0)
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y
    TextLabel.TextWrapped = true
    TextLabel.FontFace = font
    TextLabel.TextSize = a2
    TextLabel.TextColor3 = white
    TextLabel.TextTransparency = a4 or 0
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = a1
    TextLabel.LayoutOrder = a3
    TextLabel.Parent = Frame

    return TextLabel
end

label("TRUNK", 20, 1)
label("All contents of the current vehicle's trunk will be dropped on the ground and available to other players!", 15, 2, 0.15)

local function button(a1, a2, a3) -- Line: 38; upvalues: lime (val), white (val), font (val), dark (val), Frame (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = a2
    TextButton.Size = UDim2.new(1, 0, 0, 38)
    TextButton.BackgroundColor3 = a3 and lime or white
    TextButton.BackgroundTransparency = if not a3 then 0.86 else 0
    TextButton.BorderSizePixel = 0
    TextButton.FontFace = font
    TextButton.TextSize = 15
    TextButton.TextColor3 = a3 and dark or white
    TextButton.Text = a2
    TextButton.LayoutOrder = a1
    TextButton.Parent = Frame
    local v1 = Instance.new("UICorner", TextButton)
    v1.CornerRadius = UDim.new(0, 4)

    return TextButton
end

local u140 = button(10, "Continue", true)
local u145 = button(11, "Cancel", false)
local u146 = nil
local u147 = 0

local function setOpen(a1)
    -- Line: 50
    -- upvalues: u92 (val), u54 (val), u42 (ref), u16 (val), GuiService (val), u145 (val), u140 (val), u146 (ref)
    if a1 then
        local CurrentCamera = workspace.CurrentCamera
        local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize
            or Vector2.new(1280, 720)
        u92.Scale = math.clamp(math.min((ViewportSize.Y - 16) / 260, (ViewportSize.X - 16) / 420), 0.45, 1)
    end

    u54.Enabled = a1

    if u42 then
        u42.set("trunkwarn", a1)
    end

    if not a1 then
        if not a1 then
            if GuiService.SelectedObject == u140 or GuiService.SelectedObject == u145 then
                GuiService.SelectedObject = nil
            end
        end
    elseif u16:GetLastInputType().Name:find("Gamepad") then
        GuiService.SelectedObject = u145
    elseif not a1 then
        if GuiService.SelectedObject == u140 or GuiService.SelectedObject == u145 then
            GuiService.SelectedObject = nil
        end
    end

    if not a1 then
        u146 = nil
    end
end

u140.Activated:Connect(function()
    -- Line: 65
    -- upvalues: u146 (ref), u54 (val), u42 (ref), GuiService (val), u140 (val), u145 (val), TrunkWarn (val)
    local v1 = u146
    u54.Enabled = false

    if u42 then
        u42.set("trunkwarn", false)
    end

    if GuiService.SelectedObject == u140 or GuiService.SelectedObject == u145 then
        GuiService.SelectedObject = nil
    end

    u146 = nil

    if v1 then
        TrunkWarn:FireServer(v1)
    end
end)

u145.Activated:Connect(function()
    -- Line: 70
    -- upvalues: u54 (val), u42 (ref), GuiService (val), u140 (val), u145 (val), u146 (ref)
    u54.Enabled = false

    if u42 then
        u42.set("trunkwarn", false)
    end

    if GuiService.SelectedObject == u140 or GuiService.SelectedObject == u145 then
        GuiService.SelectedObject = nil
    end

    u146 = nil
end)

TrunkWarn.OnClientEvent:Connect(function(a1)
    -- Line: 71
    -- upvalues: u146 (ref), u147 (ref), setOpen (val), u54 (val), LocalPlayer (val), u42 (ref), GuiService (val)
    -- upvalues: u140 (val), u145 (val)
    if typeof(a1) ~= "Instance" then
        return
    end

    u146 = a1
    u147 = u147 + 1
    local u6 = u147

    setOpen(true)

    task.spawn(function()
        -- Line: 78
        -- upvalues: u54 (upval), u147 (upval), u6 (val), LocalPlayer (upval), a1 (val), u42 (upval), GuiService (upval)
        -- upvalues: u140 (upval), u145 (upval), u146 (upval)
        local Character
        local v1 = os.clock()

        while u54.Enabled do
            if u147 ~= u6 then
                break
            end

            Character = LocalPlayer.Character
                and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

            if not (25 < os.clock() - v1)
                and Character
                and a1.Parent
                and not (18 < (Character.Position - a1.Position).Magnitude) then
                task.wait(0.3)
                continue
            end

            u54.Enabled = false

            if u42 then
                u42.set("trunkwarn", false)
            end

            if GuiService.SelectedObject == u140 or GuiService.SelectedObject == u145 then
                GuiService.SelectedObject = nil
            end

            u146 = nil

            return
        end
    end)
end)