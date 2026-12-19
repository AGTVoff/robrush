-- Instance: ReplicatedStorage.RRWipeUI
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RRWipeUI
-- Decompile time: 10.40 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RRWipeCore = require(ReplicatedStorage:WaitForChild("RRWipeCore"))
local LocalPlayer = Players.LocalPlayer
local u17 = {
    ART = {
        pay = "rbxassetid://108602889453066",
        eye = "rbxassetid://73985382362464",
        wash = "rbxassetid://114777510844312",
        pipOn = "rbxassetid://135752737192924",
        pipOff = "rbxassetid://136997256380650",
        lock = "rbxassetid://99378321717061",
        banner = "rbxassetid://115229641282621",
    },
}
local u19 = {}
u19.panel = Color3.fromRGB(27, 29, 28)
u19.cell = Color3.fromRGB(47, 49, 44)
u19.edge = Color3.fromRGB(88, 91, 78)
u19.text = Color3.fromRGB(237, 233, 228)
u19.soft = Color3.fromRGB(191, 192, 175)
u19.lime = Color3.fromRGB(197, 251, 49)
u17.COLORS = u19

local function new(a1, a2, a3) -- Line: 18
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function box(a1, a2, a3, a4, a5) -- Line: 24
    a1.Position = UDim2.fromOffset(math.round(a2), (math.round(a3)))
    a1.Size = UDim2.fromOffset(math.max(0, (math.round(a4))), (math.max(0, (math.round(a5)))))
end

local function num(a1, a2) -- Line: 28; upvalues: LocalPlayer (val)
    return (math.clamp(math.floor((tonumber((LocalPlayer:GetAttribute(a1)))) or 0), 0, a2))
end

function u17.state() -- Line: 30; upvalues: RRWipeCore (val), LocalPlayer (val)
    local MAX_PER_SKILL, attr, v1, v2
    local RATES = RRWipeCore.RATES

    if not RRWipeCore.off() then
        local MAX_POINTS = RATES.MAX_POINTS
        v1 = math.clamp(math.floor((tonumber((LocalPlayer:GetAttribute("RRSkillPts")))) or 0), 0, MAX_POINTS)
    else
        v1 = 0
    end

    local v3 = v1
    local v4 = {}

    for i, j in RRWipeCore.SKILLS do
        attr = j.attr
        MAX_PER_SKILL = RATES.MAX_PER_SKILL
        v2 = math.min(math.clamp(math.floor((tonumber((LocalPlayer:GetAttribute(attr)))) or 0), 0, MAX_PER_SKILL), v3)
        v4[j.key] = v2
        v3 = v3 - v2
    end

    return v1, v3, v4
end

function u17.pane(a1, a2)
    -- Line: 42
    -- upvalues: u19 (val), ReplicatedStorage (val), RRWipeCore (val), u17 (val), LocalPlayer (val)
    local MAX_PER_SKILL, UIStroke, UITextSizeConstraint_2, UITextSizeConstraint_3, desc, name, v1, v2, v3, v4, v5, v6,
        v7, v8, v9, v10, v11, v12
    local v13 = a2 or {}
    local u697 = {}
    local v14 = nil
    local v15 = nil

    for i, j in u19, v14, v15 do
        v12 = v13.colors and v13.colors[i] or j
        u697[i] = v12
    end

    local fonts = v13.fonts

    if fonts then
        fonts = v13.fonts.A
    end

    local fonts_2 = v13.fonts

    if fonts_2 then
        fonts_2 = v13.fonts.B
    end

    local function label(a1, a2, a3, a4, a5) -- Line: 47; upvalues: u697 (val), fonts_2 (val), fonts (val)
        local v1 = {
            BackgroundTransparency = 1,
            Text = "",
            TextWrapped = true,
            Name = a2,
            TextSize = a3,
            TextColor3 = a5 or u697.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
        }
        local v2 = Instance.new("TextLabel")

        for i, j in v1 do
            v2[i] = j
        end

        v2.Parent = a1

        if a4 and fonts_2 then
            v2.FontFace = fonts_2
            return v2
        end

        if fonts and not a4 then
            v2.FontFace = fonts
            return v2
        end

        v2.Font = a4 and Enum.Font.GothamBold or Enum.Font.Gotham

        return v2
    end

    local RRWipe = ReplicatedStorage:WaitForChild("RRWipe")
    local RATES = RRWipeCore.RATES
    local v16 = {
        Name = "SkillPoints",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 6,
        Selectable = false,
        Visible = false,
        ScrollBarImageColor3 = u697.soft,
        CanvasSize = UDim2.new(),
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }
    local u591 = Instance.new("ScrollingFrame")

    for k, n in v16 do
        u591[k] = n
    end

    u591.Parent = a1
    local u671 = label(u591, "PointsLeft", 17, true, u697.lime)
    local u672 = label(u591, "HowPointsCome", 12, false, u697.soft)
    u672.Text = "Skill points come at a wipe: 1 for every $"
        .. (tostring(RATES.ASSETS_PER_POINT):reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", ""))
            .. " of net worth (cash, items, cars, home),"
                .. " up to "
                    .. RATES.MAX_POINTS
                        .. " points. They last for this cycle only. A placed point is locked until the next wipe."
    u672.Visible = false
    local u673 = {}
    local v17 = nil
    local v18 = nil

    for m, i5 in RRWipeCore.SKILLS, v17, v18 do
        v2 = {BorderSizePixel = 0, Name = i5.key, BackgroundColor3 = u697.cell}
        v1 = Instance.new("Frame")

        for i6, i7 in v2 do
            v1[i6] = i7
        end

        v1.Parent = u591
        v2 = {
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = u697.edge,
        }
        UIStroke = Instance.new("UIStroke")

        for i8, i9 in v2 do
            UIStroke[i8] = i9
        end

        UIStroke.Parent = v1
        v3 = {
            Name = "Icon",
            BackgroundTransparency = 1,
            Image = u17.ART[i5.key] or "",
            ImageColor3 = u697.lime,
            ScaleType = Enum.ScaleType.Fit,
        }
        v2 = Instance.new("ImageLabel")

        for i10, i11 in v3 do
            v2[i10] = i11
        end

        v2.Parent = v1
        v3 = label(v1, "Name", 20, true, u697.lime)
        v3.Text = i5.name
        v4 = label(v1, "Each", 17, false, u697.soft)
        v4.Text = "Each point: +"
            .. (RRWipeCore.pct(i5.per * 100)) .. " % " .. i5.text .. "."
        v5 = {}
        MAX_PER_SKILL = RATES.MAX_PER_SKILL

        for i12 = 1, MAX_PER_SKILL do
            v10 = {
                BorderSizePixel = 0,
                Image = "",
                Name = "Pip" .. i12,
                BackgroundColor3 = u697.panel,
                ScaleType = Enum.ScaleType.Fit,
            }
            v9 = Instance.new("ImageLabel")

            for i13, i14 in v10 do
                v9[i13] = i14
            end

            v9.Parent = v1
            v11 = {
                Name = "Lock",
                BorderSizePixel = 0,
                Visible = false,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = u697.panel,
                Image = u17.ART.lock,
                ImageColor3 = u697.panel,
                ScaleType = Enum.ScaleType.Fit,
            }
            v10 = Instance.new("ImageLabel")

            for i15, i16 in v11 do
                v10[i15] = i16
            end

            v10.Parent = v9

            if u17.ART.lock ~= "" then
                v10.BackgroundTransparency = 1
                v10.Size = UDim2.fromScale(0.54, 0.54)
            end

            v5[i12] = {pip = v9, lock = v10}
        end

        v6 = label(v1, "Locked", 12, false, u697.soft)
        v8 = {
            Name = "LockIcon",
            BackgroundTransparency = 1,
            Visible = false,
            Image = u17.ART.lock,
            ImageColor3 = u697.soft,
            ScaleType = Enum.ScaleType.Fit,
        }
        v7 = Instance.new("ImageLabel")

        for i17, i18 in v8 do
            v7[i17] = i18
        end

        v7.Parent = v1
        v8 = label(v1, "Now", 16, true, u697.text)
        v9 = label(v1, "Next", 14, true, u697.lime)
        v11 = {
            Name = "Place",
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Selectable = true,
            Text = "+0 %",
            TextSize = 19,
            BackgroundColor3 = u697.lime,
            TextColor3 = u697.panel,
        }
        v10 = Instance.new("TextButton")

        for i19, i20 in v11 do
            v10[i19] = i20
        end

        v10.Parent = v1

        if not fonts_2 then
            v10.Font = Enum.Font.GothamBold
        else
            v10.FontFace = fonts_2
        end

        v10.Activated:Connect(function() -- Line: 85; upvalues: u17 (upval), i5 (val), RATES (val), RRWipe (val)
            local v1, v2
            _, v1, v2 = u17.state()

            if v1 > 0 and v2[i5.key] < RATES.MAX_PER_SKILL then
                RRWipe:FireServer("skill", i5.key)
            end
        end)

        u673[m] = {
            sk = i5,
            card = v1,
            icon = v2,
            name = v3,
            desc = v4,
            pips = v5,
            locked = v6,
            lockIcon = v7,
            now = v8,
            next = v9,
            btn = v10,
        }
    end

    local function refresh()
        -- Line: 91
        -- upvalues: u17 (upval), u671 (val), u697 (val), u673 (val), RATES (val), RRWipeCore (upval)
        local btn_2, btn_3, lime_2, lime_3, lime_4, panel, pct, pip, pipOn, pip_2, pip_3, v1, v2, v3, v4
        local v5, v6, v7 = u17.state()
        u671.Text = if not (v5 <= 0) then
            "You have "
                .. v5
                    .. " skill point"
                        .. (if v5 ~= 1 then "s" else "")
                            .. "  -  " .. (v6 > 0 and v6 .. " left to place" or "all placed")
        else
            "No skill points this cycle. They are given at a wipe."
        local lime = v6 > 0 and u697.lime or u697.text
        u671.TextColor3 = lime
        local v8 = nil
        local v9 = nil

        for i, j in u673, v8, v9 do
            v5 = v7[j.sk.key]
            v4 = nil
            v1 = nil

            for k, n in j.pips, v4, v1 do
                v2 = k <= v5
                n.pip.Visible = v2

                if u17.ART.pipOn == "" or u17.ART.pipOff == "" then
                    pip_3 = n.pip
                    lime_4 = v2 and u697.lime or u697.panel
                    pip_3.BackgroundColor3 = lime_4
                else
                    n.pip.BackgroundTransparency = 1
                    pip = n.pip
                    pipOn = v2 and u17.ART.pipOn or u17.ART.pipOff
                    pip.Image = pipOn
                    pip_2 = n.pip
                    lime_3 = v2 and u697.lime or u697.soft
                    pip_2.ImageColor3 = lime_3
                end

                n.lock.Visible = v2
            end

            j.lockIcon.Visible = false
            j.locked.Position = UDim2.fromOffset(if not j.lockIcon.Visible then 12 else 30, j.locked.Position.Y.Offset)
            j.locked.Text = ""
            j.now.Text = ""
            v3 = RATES.MAX_PER_SKILL <= v5
            j.next.Text = ""
            v4 = false

            if v6 > 0 then
                v4 = not v3
            end

            pct = RRWipeCore.pct
            v1 = "+"
                .. (pct(v5 > 0 and RRWipeCore.bonusPct(j.sk.key, v5) or 0)) .. " %"
            j.btn.Text = v3 and "MAX   " .. v1 or v1
            btn_2 = j.btn
            lime_2 = v4 and u697.lime or u697.panel
            btn_2.BackgroundColor3 = lime_2
            btn_3 = j.btn
            panel = v4 and u697.panel or u697.soft
            btn_3.TextColor3 = panel

            if j.y then
                j.next.Position = UDim2.fromOffset(12, v5 > 0 and j.y.next or j.y.pip)
            end
        end
    end

    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

    for i21, i22 in {MinTextSize = 10, MaxTextSize = 17} do
        UITextSizeConstraint[i21] = i22
    end

    UITextSizeConstraint.Parent = u671
    v17 = nil
    v18 = nil

    for i23, i24 in u673, v17, v18 do
        name = i24.name
        UITextSizeConstraint_2 = Instance.new("UITextSizeConstraint")

        for i25, i26 in {MinTextSize = 10, MaxTextSize = 18} do
            UITextSizeConstraint_2[i25] = i26
        end

        UITextSizeConstraint_2.Parent = name
        desc = i24.desc
        UITextSizeConstraint_3 = Instance.new("UITextSizeConstraint")

        for i27, i28 in {MinTextSize = 10, MaxTextSize = 15} do
            UITextSizeConstraint_3[i27] = i28
        end

        UITextSizeConstraint_3.Parent = desc
    end

    for i29, i30 in {"RRSkillPts", "RRSkillPay", "RRSkillEye", "RRSkillWash"} do
        (LocalPlayer:GetAttributeChangedSignal(i30)):Connect(function()
            -- Line: 180
            -- upvalues: u591 (val), refresh (val)
            if u591.Visible then
                refresh()
            end
        end)
    end

    return {
        frame = u591,
        layout = function(a1, a2, a3, a4)
            -- Line: 130
            -- upvalues: u591 (val), u671 (val), u17 (upval), u673 (val), u672 (val), refresh (val)
            local btn, btn_2, card, desc, desc_2, desc_3, icon, icon_2, lockIcon, locked, name, name_2, name_3, next,
                now, pip, v1, v2, v3, v4, v5, v6, v7, v8
            u591.Position = UDim2.fromOffset(math.round(a1), (math.round(a2)))
            u591.Size = UDim2.fromOffset(math.max(0, (math.round(a3))), (math.max(0, (math.round(a4)))))
            local v9 = a3 - 10
            local v10 = game:GetService("UserInputService").PreferredInput
                == Enum.PreferredInput.Touch

            if v10 then
                v10 = true

                if not (a4 < 266) then
                    v10 = a3 < 740
                end
            end

            u671.TextScaled = v8
            local v11 = if not ((if not v8 then 560 else 470) <= v9) then 1 else 3
            local v12 = v9 - 4
            u671.Position = UDim2.fromOffset(2, 0)
            u671.Size = UDim2.fromOffset(math.max(0, (math.round(v12))), 24)
            local v13 = (v9 - (v11 - 1) * 10) / v11
            local v14 = if not (0 < (if u17.ART.pay == "" then 0 else 40)) then 0 else 18
            local v15 = if not v10 then 208 + v14 else 182
            local v16 = nil
            local v17 = nil

            for i, j in u673, v16, v17 do
                v1 = (i - 1) % v11 * (v13 + 10)
                v2 = 30 + (math.floor((i - 1) / v11)) * (v15 + 10)
                card = j.card
                card.Position = UDim2.fromOffset(math.round(v1), (math.round(v2)))
                card.Size = UDim2.fromOffset(math.max(0, (math.round(v13))), (math.max(0, (math.round(v15)))))
                name = j.name
                desc = j.desc
                name.TextScaled = v8
                desc.TextScaled = v8

                if not v10 then
                    icon_2 = j.icon
                    icon_2.Position = UDim2.fromOffset(12, 10)
                    icon_2.Size = UDim2.fromOffset(math.max(0, (math.round(v12))), (math.max(0, (math.round(v12)))))
                    name_3 = j.name
                    v5 = 10 + (if not (v12 > 0) then 0 else 8)
                    v6 = v13 - 24 - v12
                    name_3.Position = UDim2.fromOffset(math.round(12 + (v12 > 0 and v12 + 8 or 0)), (math.round(v5)))
                    name_3.Size = UDim2.fromOffset(math.max(0, (math.round(v6))), 24)
                    desc_3 = j.desc
                    v4 = 40 + v14
                    v5 = v13 - 24
                    desc_3.Position = UDim2.fromOffset(12, (math.round(v4)))
                    desc_3.Size = UDim2.fromOffset(math.max(0, (math.round(v5))), 80)
                else
                    icon = j.icon
                    icon.Position = UDim2.fromOffset(8, 6)
                    icon.Size = UDim2.fromOffset(26, 26)
                    name_2 = j.name
                    v4 = v13 - 48
                    name_2.Position = UDim2.fromOffset(40, 6)
                    name_2.Size = UDim2.fromOffset(math.max(0, (math.round(v4))), 26)
                    desc_2 = j.desc
                    v4 = v13 - 16
                    desc_2.Position = UDim2.fromOffset(8, 36)
                    desc_2.Size = UDim2.fromOffset(math.max(0, (math.round(v4))), 64)
                end

                v1 = if not (u17.ART.pipOn ~= "") then 4 else 3
                v3 = math.min(22, (v13 - 24 - 9 * v1) / 10)

                if v10 then
                    v3 = math.min(v3, 19)
                end

                v5 = nil
                v6 = nil

                for k, n in j.pips, v5, v6 do
                    pip = n.pip
                    v7 = if not v10 then 124 + v14 else 103
                    pip.Position = UDim2.fromOffset(math.round(12 + (k - 1) * (v3 + v1)), (math.round(v7)))
                    pip.Size = UDim2.fromOffset(math.max(0, (math.round(v3))), (math.max(0, (math.round(v2 and v3 or 12)))))
                end

                v5 = 94 + v14
                v1 = v5 + (v2 and v3 or 12) + 4
                lockIcon = j.lockIcon
                lockIcon.Position = UDim2.fromOffset(12, (math.round(v1)))
                lockIcon.Size = UDim2.fromOffset(14, 14)
                locked = j.locked
                v5 = if not j.lockIcon.Visible then 12 else 30
                v6 = v13 - 24 - 18
                locked.Position = UDim2.fromOffset(math.round(v5), (math.round(v1)))
                locked.Size = UDim2.fromOffset(math.max(0, (math.round(v6))), 16)
                now = j.now
                v5 = 134 + v14
                v6 = v13 - 24
                now.Position = UDim2.fromOffset(12, (math.round(v5)))
                now.Size = UDim2.fromOffset(math.max(0, (math.round(v6))), 22)
                next = j.next
                v5 = 158 + v14
                v6 = v13 - 24
                next.Position = UDim2.fromOffset(12, (math.round(v5)))
                next.Size = UDim2.fromOffset(math.max(0, (math.round(v6))), 20)

                if not v8 then
                    btn_2 = j.btn
                    v5 = v15 - 48
                    v6 = v13 - 24
                    btn_2.Position = UDim2.fromOffset(12, (math.round(v5)))
                    btn_2.Size = UDim2.fromOffset(math.max(0, (math.round(v6))), 38)
                else
                    btn = j.btn
                    v5 = v15 - 52
                    v6 = v13 - 16
                    btn.Position = UDim2.fromOffset(8, (math.round(v5)))
                    btn.Size = UDim2.fromOffset(math.max(0, (math.round(v6))), 44)
                end

                v4 = {pip = 94 + v14, next = 158 + v14}
                j.y = v4
            end

            v12 = 30 + (math.ceil(#u673 / v11)) * (v15 + 10)
            v16 = v9 - 4
            u672.Position = UDim2.fromOffset(2, (math.round(v12)))
            u672.Size = UDim2.fromOffset(math.max(0, (math.round(v16))), 44)
            u591.CanvasSize = UDim2.fromOffset(0, v12)

            refresh()
        end,
        refresh = refresh,
        first = u673[1].btn,
    }
end

return u17