-- Instance: Players.NebulaHub_041.PlayerScripts.RRCopKitClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRCopKitClient
-- Decompile time: 5.89 ms

local v1 = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = v1.LocalPlayer
local u16 = ReplicatedStorage:WaitForChild("RRCopKit")
local Hud = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Hud"))
local u27 = nil

pcall(function() -- Line: 9; upvalues: u27 (ref), ReplicatedStorage (val)
    u27 = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Menus", 5))
end)

local colors = Hud.colors
local white = colors.white
local dark = colors.dark
local lime = colors.lime
local red = colors.red
local font = Hud.font
local u40 = Instance.new("ScreenGui")
u40.Name = "RRCopKit"
u40.ResetOnSpawn = false
u40.DisplayOrder = 8
u40.Enabled = false
u40.Parent = LocalPlayer:WaitForChild("PlayerGui")
local u52 = Instance.new("Frame")
u52.AnchorPoint = Vector2.new(0.5, 0.5)
u52.Position = UDim2.fromScale(0.5, 0.5)
u52.Size = UDim2.fromOffset(440, 0)
u52.AutomaticSize = Enum.AutomaticSize.Y
u52.BackgroundColor3 = dark
u52.BackgroundTransparency = 0.08
u52.BorderSizePixel = 0
u52.Parent = u40
local v2 = Instance.new("UICorner", u52)
v2.CornerRadius = UDim.new(0, 6)
local u79 = Instance.new("UIScale", u52)
local UserInputService = game:GetService("UserInputService")
local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Name = "KitScroll"
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
local v3 = Vector2.new(0.5, 0.5)
local v4 = UDim2.fromScale(0.5, 0.5)
ScrollingFrame.AnchorPoint = v3
ScrollingFrame.Position = v4
ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.Visible = false
ScrollingFrame.Parent = u40

local function fit()
    -- Line: 31
    -- upvalues: u40 (val), UserInputService (val), u52 (val), ScrollingFrame (val), u79 (val)
    local AbsoluteSize = u40.AbsoluteSize

    if not (AbsoluteSize.X < 32) and not (AbsoluteSize.Y < 32) then
        local v1, v2, v3

        if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
            if u52.Parent ~= u40 then
                v2 = Vector2.new(0.5, 0.5)
                v3 = UDim2.fromScale(0.5, 0.5)
                u52.AnchorPoint = v2
                u52.Position = v3
                u52.Parent = u40
            end

            local v4 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
                or Vector2.new(1280, 720)
            u79.Scale = math.clamp(math.min((v4.Y - 16) / 480, (v4.X - 16) / 440), 0.45, 1)
        else
            if u52.Parent ~= ScrollingFrame then
                v2 = Vector2.new(0.5, 0)
                v3 = UDim2.new(0.5, -3, 0, 0)
                u52.AnchorPoint = v2
                u52.Position = v3
                u52.Parent = ScrollingFrame
            end

            u79.Scale = math.min(1, (AbsoluteSize.X - 24) / 440)
            local v5 = math.ceil(u52.AbsoluteSize.Y)
            ScrollingFrame.Size = UDim2.fromOffset(math.min(AbsoluteSize.X - 12, 452), (math.min(AbsoluteSize.Y - 16, v5)))
            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v5)
        end

        ScrollingFrame.Visible = v1
    end
end

;(u40:GetPropertyChangedSignal("AbsoluteSize")):Connect(fit)
;(u52:GetPropertyChangedSignal("AbsoluteSize")):Connect(fit)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fit)

local function setOpen(a1) -- Line: 57; upvalues: ScrollingFrame (val), fit (val), u40 (val), u27 (ref)
    if a1 then
        ScrollingFrame.CanvasPosition = Vector2.zero
        fit()
    end

    u40.Enabled = a1

    if u27 then
        u27.set("copkit", a1)
    end
end

local v5 = Instance.new("UIPadding", u52)
local v6 = UDim.new(0, 14)
local v7 = UDim.new(0, 14)
local v8 = UDim.new(0, 14)
local v9 = UDim.new(0, 14)
v5.PaddingTop = v6
v5.PaddingBottom = v7
v5.PaddingLeft = v8
v5.PaddingRight = v9
v5 = Instance.new("UIListLayout", u52)
v5.Padding = UDim.new(0, 6)
v5.SortOrder = Enum.SortOrder.LayoutOrder

local function label(a1, a2, a3, a4, a5) -- Line: 66; upvalues: font (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, 0, 0, 0)
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y
    TextLabel.TextWrapped = true
    TextLabel.FontFace = font
    TextLabel.TextSize = a3
    TextLabel.TextColor3 = a4
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = a2
    TextLabel.LayoutOrder = a5 or 0
    TextLabel.Parent = a1

    return TextLabel
end

local u164 = label(u52, "SELECT EQUIPMENT", 20, white, 1)
local u171 = label(u52, "", 14, white, 2)
u171.TextTransparency = 0.25
local u173 = {}

local function clear() -- Line: 77; upvalues: u173 (val)
    for i, j in u173 do
        j:Destroy()
    end

    table.clear(u173)
end

local function row(a1, a2, a3, a4, a5, a6) -- Line: 82; upvalues: white (val), u52 (val), label (val), u173 (val)
    local v1 = Instance.new(if not a6 then "Frame" else "TextButton")
    v1.Size = UDim2.new(1, 0, 0, 50)
    v1.BackgroundColor3 = white
    v1.BackgroundTransparency = if not a6 then 0.94 else 0.86
    v1.BorderSizePixel = 0
    v1.LayoutOrder = a1
    v1.Parent = u52

    if a6 then
        v1.Text = ""
        v1.AutoButtonColor = true

        v1.Activated:Connect(a6)
    end

    local v2 = Instance.new("UICorner", v1)
    v2.CornerRadius = UDim.new(0, 4)
    v2 = label(v1, a2, 16, white)
    v2.AutomaticSize = Enum.AutomaticSize.None
    v2.Position = UDim2.fromOffset(10, 6)
    v2.Size = UDim2.new(1, -170, 0, 18)
    v2.TextTransparency = if not a6 then 0.35 else 0
    v2 = label(v1, a3, 12, white)
    v2.AutomaticSize = Enum.AutomaticSize.None
    v2.Position = UDim2.fromOffset(10, 27)
    v2.Size = UDim2.new(1, -20, 0, 16)
    v2.TextTransparency = 0.45
    v2.TextTruncate = Enum.TextTruncate.AtEnd
    v2.TextWrapped = false
    v2 = label(v1, a4, 13, a5)
    v2.AutomaticSize = Enum.AutomaticSize.None
    v2.AnchorPoint = Vector2.new(1, 0)
    v2.Position = UDim2.new(1, -10, 0, 5)
    v2.Size = UDim2.new(0, 160, 0, 20)
    v2.TextXAlignment = Enum.TextXAlignment.Right

    table.insert(u173, v1)

    return v1
end

local function button(a1, a2, a3, a4)
    -- Line: 100
    -- upvalues: UserInputService (val), lime (val), white (val), font (val), dark (val), u52 (val), u173 (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Size = UDim2.new(1, 0, 0, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 36 else 44)
    TextButton.BackgroundColor3 = a3 and lime or white
    TextButton.BackgroundTransparency = if not a3 then 0.86 else 0
    TextButton.BorderSizePixel = 0
    TextButton.FontFace = font
    TextButton.TextSize = 15
    TextButton.TextColor3 = a3 and dark or white
    TextButton.Text = a2
    TextButton.LayoutOrder = a1
    TextButton.Parent = u52
    local v1 = Instance.new("UICorner", TextButton)
    v1.CornerRadius = UDim.new(0, 4)

    TextButton.Activated:Connect(a4)
    table.insert(u173, TextButton)
end

local u177 = {}
local u178 = nil

local function confirm(a1)
    -- Line: 111
    -- upvalues: u173 (val), u164 (val), u171 (val), button (val), u16 (val), u178 (ref), u177 (ref)
    for i, j in u173 do
        j:Destroy()
    end

    table.clear(u173)

    u164.Text = "EQUIPMENT CHANGE"
    u171.Text = "Your current equipment and badge will be lost. Do you want to continue?"

    button(
        10,
        "Continue",
        true,
        function() -- Line: 115; upvalues: u16 (upval), a1 (val)
            u16:FireServer("take", a1.key)
        end
    )

    button(
        11,
        "Cancel",
        false,
        function() -- Line: 116; upvalues: u178 (upval), u177 (upval)
            u178(u177)
        end
    )
end

function u178(a1)
    -- Line: 118
    -- upvalues: u177 (ref), u173 (val), u164 (val), u171 (val), row (val), white (val), lime (val), confirm (val)
    -- upvalues: u16 (val), red (val), button (val), u40 (val), u27 (ref)
    u177 = a1

    for i, j in u173 do
        j:Destroy()
    end

    table.clear(u173)

    u164.Text = "SELECT EQUIPMENT"
    local u110 = nil

    for k, n in u177 do
        if n.worn then
            u110 = n
        end
    end

    u171.Text = "Badges are your ticket to better gear. The rarer the badge, the better the gear. Badges are single-use."
    row(10, "Patrol Officer", "Standard issue", if not u110 then "In Use" else "Free", u110 and white or lime)

    for m, i5 in u177 do
        if i5.worn then
            row(10 + m, i5.name, i5.gear, "In Use", lime)
        elseif not (0 < i5.have) then
            row(10 + m, i5.name, i5.gear, i5.badge .. "  0/1", red)
        else
            row(
                10 + m,
                i5.name,
                i5.gear,
                i5.badge .. "  " .. i5.have .. "/1",
                white,
                function() -- Line: 130; upvalues: u110 (ref), confirm (upval), i5 (val), u16 (upval)
                    if u110 then
                        confirm(i5)
                        return
                    end

                    u16:FireServer("take", i5.key)
                end
            )
        end
    end

    button(
        99,
        "Close",
        false,
        function() -- Line: 137; upvalues: u40 (upval), u27 (upval)
            u40.Enabled = false

            if u27 then
                u27.set("copkit", false)
            end
        end
    )
end

u16.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 139
    -- upvalues: u178 (ref), ScrollingFrame (val), fit (val), u40 (val), u27 (ref), u171 (val)
    if a1 ~= "kits" then
        if a1 == "close" then
            u40.Enabled = false

            if not u27 then
                return
            end

            u27.set("copkit", false)

            return
        end

        if a1 == "result" then
            if a2 then
                u40.Enabled = false

                if u27 then
                    u27.set("copkit", false)
                    return
                end
            elseif a3 then
                u171.Text = tostring(a3)
            end
        end

        return
    end

    local v1 = false

    for i, j in a2 do
        if 0 < j.have and not j.worn then
            v1 = true
        end
    end

    if a3 == "show" then
        u178(a2)

        ScrollingFrame.CanvasPosition = Vector2.zero
        fit()

        u40.Enabled = true

        if u27 then
            u27.set("copkit", true)
            return
        end

        return
    end

    if a3 == "duty" and v1 then
        u178(a2)

        ScrollingFrame.CanvasPosition = Vector2.zero
        fit()

        u40.Enabled = true

        if not u27 then
            return
        end

        u27.set("copkit", true)

        return
    end

    if not u40.Enabled then
        return
    end

    u178(a2)
end)