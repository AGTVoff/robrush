-- Instance: Players.NebulaHub_041.PlayerScripts.LS_HomeClient.StationLayout
-- Class: ModuleScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.LS_HomeClient.StationLayout
-- Decompile time: 3.34 ms

local RobRushUI = require(game.ReplicatedStorage:WaitForChild("RobRushUI"))
local SandsClose = require(game.ReplicatedStorage.RobRushUI:WaitForChild("SandsClose"))
local SandsMenus = require(game.ReplicatedStorage.RobRushUI:WaitForChild("SandsMenus"))
local HomeArt = require(script.Parent:WaitForChild("HomeArt"))
local u34 = {}
local u35 = {}
u35.panel = Color3.fromRGB(27, 29, 28)
u35.header = Color3.fromRGB(36, 40, 35)
u35.cell = Color3.fromRGB(47, 49, 44)
u35.rule = Color3.fromRGB(86, 91, 78)
u35.text = RobRushUI.palette.White
u35.muted = Color3.fromRGB(191, 192, 175)
u35.active = RobRushUI.palette.Main
u35.gold = RobRushUI.palette.Second
u34.colors = u35

function u34.box(a1, a2, a3, a4, a5) -- Line: 13
    a1.Position = UDim2.fromOffset(math.round(a2), (math.round(a3)))
    a1.Size = UDim2.fromOffset(math.max(0, (math.round(a4))), (math.max(0, (math.round(a5)))))
end

function u34.frame(a1, a2, a3) -- Line: 17; upvalues: u35 (val)
    local Frame = Instance.new("Frame")
    Frame.Name = a2
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = a3 or u35.cell
    Frame.Parent = a1

    return Frame
end

function u34.label(a1, a2, a3, a4, a5, a6) -- Line: 22; upvalues: RobRushUI (val), u35 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a2
    TextLabel.Text = a3
    TextLabel.TextSize = a4
    TextLabel.FontFace = a6 or RobRushUI.fonts.B
    TextLabel.TextColor3 = a5 or u35.text
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TextLabel.BackgroundTransparency = 1
    TextLabel.Parent = a1

    return TextLabel
end

function u34.button(a1, a2, a3, a4) -- Line: 29; upvalues: RobRushUI (val), u35 (val), HomeArt (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = a2
    TextButton.Text = a3
    TextButton.FontFace = RobRushUI.fonts.B
    TextButton.TextSize = 15
    TextButton.TextColor3 = u35.text
    TextButton.BackgroundColor3 = u35.cell
    TextButton.BorderSizePixel = 0
    TextButton.Selectable = true
    TextButton.Parent = a1

    HomeArt.edge(TextButton, u35.rule, 0.3)

    if a4 then
        TextButton.Activated:Connect(a4)
    end

    return TextButton
end

function u34.select(a1, a2) -- Line: 37; upvalues: u35 (val)
    local active = if not a2 then u35.cell else u35.active
    a1.BackgroundColor3 = active
    local panel = if not a2 then u35.text else u35.panel
    a1.TextColor3 = panel
end

function u34.new(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 43
    -- upvalues: u34 (val), SandsMenus (val), u35 (val), HomeArt (val), RobRushUI (val), SandsClose (val)
    local u16 = u34.frame(a1, a2, Color3.fromRGB(11, 14, 16))
    u16.Size = UDim2.fromScale(1, 1)
    u16.BackgroundTransparency = 0.3
    u16.Active = true
    u16.Visible = false

    SandsMenus.bindBackdrop(u16)

    local u34_2 = u34.frame(u16, "Panel", u35.panel)
    u34_2.AnchorPoint = Vector2.new(0.5, 0.5)
    u34_2.Position = UDim2.fromScale(0.5, 0.5)

    HomeArt.edge(u34_2, u35.rule, 0.08)

    local u56 = u34.frame(u34_2, "Header", u35.header)
    local u62 = HomeArt.icon(
        u56,
        a4,
        {Name = "StationIcon"}
    )
    local u74 = u34.label(u56, "Heading", a3, 24, u35.text, RobRushUI.fonts.Bi)
    local u81 = u34.button(u56, "Close", "", a7)

    SandsClose.attach(u81)

    local u92 = u34.frame(u56, "Accent", u35.rule)
    local v1 = u34.frame(u92, "LSOpeningRule", u35.active)
    v1.Size = UDim2.fromScale(1, 1)
    local u110 = u34.frame(u34_2, "Tabs", u35.panel)
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Name = "Contents"
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.ScrollBarThickness = 5
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    ScrollingFrame.ScrollBarImageColor3 = u35.muted
    ScrollingFrame.CanvasSize = UDim2.new()
    ScrollingFrame.Parent = u34_2
    local u129 = u34.frame(u34_2, "Footer", u35.header)
    local u130 = {}
    local u131 = {
        footerHeight = 0,
        width = 0,
        contentWidth = 0,
        root = u16,
        body = ScrollingFrame,
        footer = u129,
        accent = u92,
    }

    function u131.tab(a1, a2, a3, a4) -- Line: 64; upvalues: u34 (upval), u110 (val), u130 (val)
        local v1 = u34.button(u110, a2, a3, a4)
        table.insert(u130, v1)

        return v1
    end

    function u131:fit()
        -- Line: 68
        -- upvalues: u16 (val), a5 (val), a6 (val), a2 (val), u34_2 (val), u34 (upval), u56 (val), u92 (val), u62 (val)
        -- upvalues: u74 (val), u81 (val), u130 (val), u110 (val), ScrollingFrame (val), u129 (val)
        local AbsoluteSize = u16.AbsoluteSize

        if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
            local v1, v2
            local v3 = math.min(a5, AbsoluteSize.X - 12)
            local v4 = math.min(a6, AbsoluteSize.Y - 12)
            local v5 = v4 < 440
            local Attribute = false

            if a2 == "MoneyDesk" then
                Attribute = game.Players.LocalPlayer:GetAttribute("RRTutorialSolo")
                    and AbsoluteSize.Y < 300
            end

            local v6 = if not Attribute then if v3 < 450 then 54 else if not v5 then 64 else 54 else 44
            u34_2.Size = UDim2.fromOffset(v3, v4)

            u34.box(u56, 0, 0, v3, v6)
            u34.box(u92, 0, v6 - 2, v3, 2)

            local v7 = if v6 ~= 54 then 40 else 32
            local box = u34.box
            local v8 = (v6 - v7) / 2

            box(u62, if not (v3 < 450) then 16 else 10, v8, v7, v7)

            local v9 = v2 + v7 + 10
            u34.box(u74, v9, 0, v3 - v9 - v2 - 54, v6)

            u74.TextSize = if not (v3 < 420) then 24 else 19
            u34.box(u81, v3 - v2 - 44, (v6 - 44) / 2, 44, 44)

            v9 = v6 + 8
            v7 = v3 - v2 * 2
            local v10 = #u130

            if not (v10 > 0) then
                u110.Visible = false
                v1 = self
            else
                local box_4, v11, v12
                v6 = if not Attribute then 44 else 36

                u34.box(u110, v2, v9, v7, v6)

                v10 = (v7 - (#u130 - 1) * 5) / #u130
                v8 = nil
                local v13 = nil
                v1 = self

                for i, j in u130, v8, v13 do
                    box_4 = u34.box
                    v12 = (i - 1) * (v10 + 5)

                    box_4(j, v12, 0, v10, v6)

                    v11 = if not (v10 < 90) then 15 else 13
                    j.TextSize = v11
                end

                v9 = v9 + (v6 + 8)
            end

            v1.width = v3
            v1.contentWidth = math.max(1, v7 - 9)
            local shortFooterHeight = if not Attribute then
                0 < v1.footerHeight and v5 and v1.shortFooterHeight or v1.footerHeight
            else
                0

            u34.box(ScrollingFrame, v2, v9, v7, v4 - v9 - shortFooterHeight - 8)

            u129.Visible = shortFooterHeight > 0
            u34.box(u129, 0, v4 - shortFooterHeight, v3, shortFooterHeight)

            if v1.onLayout then
                v1.onLayout(v1.contentWidth, v3, shortFooterHeight, v5)
            end
        end
    end

    ;(u16:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 100; upvalues: u16 (val), u131 (val)
        if u16.Visible then
            u131:fit()
        end
    end)

    return u131
end

return u34