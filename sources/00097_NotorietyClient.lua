-- Instance: Players.NebulaHub_041.PlayerScripts.NotorietyClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.NotorietyClient
-- Decompile time: 9.15 ms

if not require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushPlace")).isCity then
    return
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local u28 = Color3.fromRGB(205, 255, 77)
local u33 = Color3.fromRGB(24, 26, 24)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRNotoriety"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 4
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.BackgroundTransparency = 1
Frame.AnchorPoint = Vector2.new(0, 1)
Frame.Position = UDim2.new(0.19, 0, 1, -18)
Frame.Size = UDim2.fromOffset(190, 60)
Frame.Parent = ScreenGui
local UIScale = Instance.new("UIScale")
UIScale.Parent = Frame

local function fit() -- Line: 24; upvalues: UIScale (val)
    local CurrentCamera = workspace.CurrentCamera
    UIScale.Scale = math.clamp((CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080, 0.6, 1.4)
end

local CurrentCamera = workspace.CurrentCamera
UIScale.Scale = math.clamp((CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) / 1080, 0.6, 1.4)

;(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fit)

local function text(a1, a2, a3, a4, a5, a6, a7) -- Line: 30
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = a2
    TextLabel.Position = a3
    TextLabel.Font = a7 and Enum.Font.GothamBold or Enum.Font.GothamMedium
    TextLabel.TextSize = a5
    TextLabel.TextColor3 = a6
    TextLabel.Text = a4
    TextLabel.Parent = a1

    return TextLabel
end

local v1 = UDim2.fromOffset(46, 18)
local v2 = UDim2.fromOffset(0, 0)
local v3 = Color3.new(1, 1, 1)
local u109 = Instance.new("TextLabel")
u109.BackgroundTransparency = 1
u109.Size = v1
u109.Position = v2
u109.Font = Enum.Font.GothamBold or Enum.Font.GothamMedium
u109.TextSize = 15
u109.TextColor3 = v3
u109.Text = "lvl 4"
u109.Parent = Frame
u109.TextStrokeTransparency = 0.6
local Frame_4 = Instance.new("Frame")
Frame_4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame_4.BackgroundTransparency = 0.4
Frame_4.BorderSizePixel = 0
Frame_4.Position = UDim2.fromOffset(2, 20)
Frame_4.Size = UDim2.fromOffset(42, 4)
Frame_4.Parent = Frame
local Frame_2 = Instance.new("Frame")
Frame_2.BackgroundColor3 = u28
Frame_2.BorderSizePixel = 0
Frame_2.Size = UDim2.fromScale(0, 1)
Frame_2.Parent = Frame_4
v3 = UDim2.fromOffset(18, 18)
local v4 = UDim2.fromOffset(14, 30)
local v5 = Color3.new(1, 1, 1)
v1 = Instance.new("TextLabel")
v1.BackgroundTransparency = 1
v1.Size = v3
v1.Position = v4
v1.Font = Enum.Font.GothamBold or Enum.Font.GothamMedium
v1.TextSize = 12
v1.TextColor3 = v5
v1.Text = "J"
v1.Parent = Frame
v1.BackgroundTransparency = 0.45
v1.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

local function chip(a1, a2) -- Line: 59; upvalues: Frame (val), u33 (val), u28 (val)
    local v1 = UDim2.fromOffset(56, 14)
    local v2 = UDim2.fromOffset(a1, -2)
    local v3 = Color3.new(1, 1, 1)
    local v4 = Instance.new("TextLabel")
    v4.BackgroundTransparency = 1
    v4.Size = v1
    v4.Position = v2
    v4.Font = Enum.Font.GothamMedium
    v4.TextSize = 11
    v4.TextColor3 = v3
    v4.Text = a2
    v4.Parent = Frame
    v4.TextStrokeTransparency = 0.6
    v1 = UDim2.fromOffset(52, 18)
    v2 = UDim2.fromOffset(a1 + 2, 14)
    v4 = Instance.new("TextLabel")
    v4.BackgroundTransparency = 1
    v4.Size = v1
    v4.Position = v2
    v4.Font = Enum.Font.GothamBold or Enum.Font.GothamMedium
    v4.TextSize = 13
    v4.TextColor3 = u33
    v4.Text = "+0%"
    v4.Parent = Frame
    v4.BackgroundTransparency = 0
    v4.BackgroundColor3 = u28
    v4.BorderSizePixel = 0

    return v4
end

local u192 = chip(54, "Cargo")
local u196 = chip(116, "Items")
local u200 = Instance.new("TextLabel")
u200.Visible = false
u200.AnchorPoint = Vector2.new(0, 1)
u200.Position = UDim2.fromOffset(0, -10)
u200.Size = UDim2.fromOffset(300, 92)
u200.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
u200.BackgroundTransparency = 0.2
u200.BorderSizePixel = 0
u200.Font = Enum.Font.GothamMedium
u200.TextSize = 14
u200.TextColor3 = Color3.new(1, 1, 1)
u200.TextXAlignment = Enum.TextXAlignment.Left
u200.TextYAlignment = Enum.TextYAlignment.Top
u200.TextWrapped = true
u200.RichText = true
u200.Parent = Frame
local UIPadding = Instance.new("UIPadding")
UIPadding.PaddingLeft = UDim.new(0, 10)
UIPadding.PaddingTop = UDim.new(0, 8)
UIPadding.PaddingRight = UDim.new(0, 10)
UIPadding.Parent = u200

local function pct(a1) -- Line: 89
    return "+" .. (math.floor((a1 or 0) * 100 + 0.5)) .. "%"
end

local function dots(a1) -- Line: 90
    local v1 = tostring((math.floor(a1))):reverse():gsub("(%d%d%d)", "%1."):reverse()

    if v1:sub(1, 1) == "." then
        v1 = v1:sub(2)
    end

    return v1
end

local function refresh()
    -- Line: 96
    -- upvalues: LocalPlayer (val), Frame (val), u109 (val), Frame_2 (val), u192 (val), u196 (val), u200 (val)
    -- upvalues: dots (val)
    local Attribute = LocalPlayer:GetAttribute("RRNoto")
    local v1 = false

    if Attribute ~= nil then
        v1 = LocalPlayer:GetAttribute("RRRole") ~= "Police"
    end

    Frame.Visible = v1

    if not Attribute then
        return
    end

    local v2 = LocalPlayer:GetAttribute("RRNotoPts") or 0
    local Attribute_2 = LocalPlayer:GetAttribute("RRNotoNeed")
    u109.Text = "lvl " .. Attribute
    Frame_2.Size = UDim2.fromScale(Attribute_2 and math.clamp(v2 / Attribute_2, 0, 1) or 1, 1)
    u192.Text = "+"
        .. (math.floor(((LocalPlayer:GetAttribute("RRCargoBonus")) or 0) * 100 + 0.5)) .. "%"
    u196.Text = "+"
        .. (math.floor(((LocalPlayer:GetAttribute("RRSellBonus")) or 0) * 100 + 0.5)) .. "%"
    local v3 = "+"
        .. (math.floor(((LocalPlayer:GetAttribute("RRCargoBonus")) or 0) * 100 + 0.5)) .. "%"
    local v4 = "+" .. (math.floor(((LocalPlayer:GetAttribute("RRSellBonus")) or 0) * 100 + 0.5)) .. "%"
    local v5 = Attribute_2 and "Next level: " .. (dots(v2)) .. " / " .. dots(Attribute_2)
        or "Highest level"
    u200.Text = "<b>NOTORIETY  level "
        .. Attribute .. "</b>\nCargo Sale Bonus " .. v3 .. "\nItem Sale Bonus " .. v4 .. "\n" .. v5
end

local v6 = {"RRNoto", "RRNotoPts", "RRNotoNeed", "RRSellBonus", "RRCargoBonus", "RRRole"}

for i, j in v6 do
    (LocalPlayer:GetAttributeChangedSignal(j)):Connect(refresh)
end

refresh()

if UserInputService.TouchEnabled then
    local ReplicatedStorage_2 = game:GetService("ReplicatedStorage")
    v6 = true

    if game.PlaceId ~= 134478737307892 then
        v6 = false

        if game.PlaceId == 0 then
            v6 = game:GetService("RunService"):IsStudio()
                and workspace:GetAttribute("LSTouchRehearsal") == true
        end
    end

    local RR_CityTouchContext = v6 and ReplicatedStorage_2:WaitForChild("RR_CityTouchContext")

    if RR_CityTouchContext then
        local u314 = require(RR_CityTouchContext)
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
        local Hud = require((ReplicatedStorage_2:WaitForChild("RobRushWeapons")):WaitForChild("Hud"))
        local Health = Hud.root:WaitForChild("Health")
        local GuiService = game:GetService("GuiService")
        local ScreenGui_2 = Instance.new("ScreenGui")
        ScreenGui_2.Name = "RRCityTouchNotoriety"
        ScreenGui_2.ResetOnSpawn = false
        ScreenGui_2.DisplayOrder = 8
        ScreenGui_2.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        ScreenGui_2.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
        ScreenGui_2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui_2.Enabled = false
        ScreenGui_2.Parent = PlayerGui
        local u356 = Instance.new("Frame")
        u356.Size = UDim2.fromScale(1, 1)
        u356.BackgroundTransparency = 1
        u356.Parent = ScreenGui_2

        local function button(a1, a2, a3) -- Line: 136; upvalues: u33 (val)
            local TextButton = Instance.new("TextButton")
            TextButton.Name = a1
            TextButton.Text = a2
            TextButton.TextSize = 13
            TextButton.Font = Enum.Font.GothamBold
            TextButton.TextColor3 = Color3.fromRGB(249, 249, 236)
            TextButton.BackgroundColor3 = u33
            TextButton.BackgroundTransparency = 0.16
            TextButton.BorderSizePixel = 0
            TextButton.Selectable = false
            TextButton.Size = UDim2.fromOffset(48, 44)
            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 7)
            UICorner.Parent = TextButton
            TextButton.Parent = a3

            return TextButton
        end

        local u370 = button("Level", "", u356)
        u370.ZIndex = 3
        u370.Size = UDim2.fromOffset(46, 44)
        u370.BackgroundTransparency = 1
        u370.TextYAlignment = Enum.TextYAlignment.Top
        local UIPadding_2 = Instance.new("UIPadding")
        UIPadding_2.PaddingTop = UDim.new(0, 5)
        UIPadding_2.Parent = u370
        local Frame_3 = Instance.new("Frame")
        Frame_3.Position = UDim2.new(0, 5, 0, 16)
        Frame_3.BackgroundColor3 = u28
        Frame_3.BorderSizePixel = 0
        Frame_3.Parent = u370
        local TextButton = Instance.new("TextButton")
        TextButton.Name = "Dismiss"
        TextButton.Size = UDim2.fromScale(1, 1)
        TextButton.Text = ""
        TextButton.BackgroundTransparency = 1
        TextButton.ZIndex = 1
        TextButton.Selectable = false
        TextButton.Visible = false
        TextButton.Parent = u356
        local u415 = button("Close", "Done", u356)
        u415.ZIndex = 4
        u415.Visible = false
        local Size = u200.Size
        local Position = u200.Position
        local AnchorPoint = u200.AnchorPoint
        local ZIndex = u200.ZIndex
        local PaddingRight = UIPadding.PaddingRight
        local u429 = false

        local function show(a1) -- Line: 182; upvalues: u200 (val), u415 (val), u429 (ref), TextButton (val)
            u200.Visible = a1
            u415.Visible = a1 and u429
            TextButton.Visible = a1 and u429
        end

        local function layout()
            -- Line: 187
            -- upvalues: u429 (ref), u356 (val), Health (val), u370 (val), u200 (val), u415 (val)
            if not u429 then
                return
            end

            local AbsoluteSize = u356.AbsoluteSize

            if not (AbsoluteSize.X < 64) and not (AbsoluteSize.Y < 56) then
                local v1 = Health.AbsolutePosition - u356.AbsolutePosition
                local v2 = math.clamp(math.round(v1.X + Health.AbsoluteSize.X - 48), 4, AbsoluteSize.X - 52)
                local v3 = math.clamp(math.round(v1.Y + (Health.AbsoluteSize.Y - 44) * 0.5), 0, AbsoluteSize.Y - 44)
                u370.Position = UDim2.fromOffset(v2, v3)
                v1 = math.min(300, AbsoluteSize.X - 12)
                local v4 = math.clamp(v2 + 48 - v1, 6, AbsoluteSize.X - v1 - 6)
                v2 = math.clamp(v3 - 116, 0, (math.max(0, AbsoluteSize.Y - 110)))
                u200.Position = UDim2.fromOffset(v4, v2)
                u200.Size = UDim2.fromOffset(v1, 110)
                u415.Position = UDim2.fromOffset(v4 + v1 - 51, v2 + 2)
            end
        end

        local function sync()
            -- Line: 202
            -- upvalues: u314 (val), u429 (ref), u200 (val), u415 (val), TextButton (val), u356 (val), Frame (val)
            -- upvalues: AnchorPoint (val), ZIndex (val), UIPadding (val), PaddingRight (val), Size (val)
            -- upvalues: Position (val), ScreenGui (val), ScreenGui_2 (val), Hud (val), LocalPlayer (val)
            -- upvalues: GuiService (val), UserInputService (val), u370 (val), Frame_3 (val), Frame_2 (val)
            -- upvalues: layout (val)
            local v1 = u314.active()

            if v1 ~= u429 then
                u429 = v1
                u200.Visible = false
                u415.Visible = false
                TextButton.Visible = false
                u200.Parent = v1 and u356 or Frame
                u200.AnchorPoint = v1 and Vector2.zero or AnchorPoint
                u200.ZIndex = if not v1 then ZIndex else 2
                UIPadding.PaddingRight = v1 and UDim.new(0, 56) or PaddingRight

                if not v1 then
                    u200.Size = Size
                    u200.Position = Position
                end
            end

            ScreenGui.Enabled = not v1
            ScreenGui_2.Enabled = v1
                and Frame.Visible
                    and Hud.gui.Enabled
                        and not LocalPlayer:GetAttribute("RRMenuOpen")
                            and not LocalPlayer:GetAttribute("RRCityMapOpen")
                                and not GuiService.MenuIsOpen
                                    and not UserInputService:GetFocusedTextBox()

            if v1 and not ScreenGui_2.Enabled then
                u200.Visible = false
                u415.Visible = false
                TextButton.Visible = false
            end

            u370.Text = "Lv " .. tostring((LocalPlayer:GetAttribute("RRNoto")) or 0)
            Frame_3.Size = UDim2.fromOffset(math.round(38 * Frame_2.Size.X.Scale), 2)

            layout()
        end

        u370.Activated:Connect(function()
            -- Line: 222
            -- upvalues: ScreenGui_2 (val), u200 (val), u415 (val), u429 (ref), TextButton (val)
            if ScreenGui_2.Enabled then
                local v1 = not u200.Visible
                u200.Visible = v1
                u415.Visible = v1 and u429
                TextButton.Visible = v1 and u429
            end
        end)

        TextButton.Activated:Connect(function() -- Line: 223; upvalues: u200 (val), u415 (val), TextButton (val)
            u200.Visible = false
            u415.Visible = false
            TextButton.Visible = false
        end)

        u415.Activated:Connect(function() -- Line: 224; upvalues: u200 (val), u415 (val), TextButton (val)
            u200.Visible = false
            u415.Visible = false
            TextButton.Visible = false
        end)

        ;(Frame:GetPropertyChangedSignal("Visible")):Connect(sync)
        ;(u109:GetPropertyChangedSignal("Text")):Connect(sync)
        ;(Frame_2:GetPropertyChangedSignal("Size")):Connect(sync)
        ;(Hud.gui:GetPropertyChangedSignal("Enabled")):Connect(sync)
        ;(Health:GetPropertyChangedSignal("AbsolutePosition")):Connect(layout)
        ;(Health:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
        ;(u356:GetPropertyChangedSignal("AbsolutePosition")):Connect(layout)
        ;(u356:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
        u314.Changed:Connect(sync)
        sync()
    end
end

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 238; upvalues: ScreenGui (val), Frame (val), u200 (val)
    if not a2
        and (require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).remap(a1, "Notoriety"))
            == Enum.KeyCode.J
        and ScreenGui.Enabled
        and Frame.Visible then
        u200.Visible = not u200.Visible
    end
end)