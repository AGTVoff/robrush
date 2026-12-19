-- Instance: ReplicatedStorage.RobRushUI
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushUI
-- Decompile time: 18.76 ms

local make, refreshAlpha, v1
local TextService = game:GetService("TextService")
local u249 = {}
local Atlas = require(script:WaitForChild("Atlas"))

for i, j in script:GetChildren() do
    if j:IsA("ModuleScript") and j.Name:match("^Atlas%d+$") then
        v1 = require(j)

        for k, n in v1.sprites do
            if not Atlas.sprites[k] then
                n[8] = v1.image
                Atlas.sprites[k] = n
            end
        end
    end
end

local u222 = {}

for m, i5 in script:GetChildren() do
    if i5:IsA("ModuleScript") and i5.Name:sub(1, 7) == "Prefabs" then
        for i6, i7 in require(i5) do
            u222[i6] = i7
        end
    end
end

u249.prefabs = u222
u249.atlas = Atlas
u249.palette = {
    White = Color3.fromRGB(237, 233, 228),
    Black = Color3.fromRGB(23, 21, 20),
    Gray = Color3.fromRGB(154, 152, 148),
    Main = Color3.fromRGB(197, 251, 49),
    Second = Color3.fromRGB(255, 203, 62),
    Target = Color3.fromRGB(255, 203, 62),
    Attention = Color3.fromRGB(255, 72, 72),
    Blue = Color3.fromRGB(0, 166, 236),
    Pink = Color3.fromRGB(254, 30, 124),
    Panel = Color3.fromRGB(58, 58, 55),
    Cell = Color3.fromRGB(38, 37, 37),
}
u249.rarity = {
    Color3.fromRGB(154, 152, 148),
    Color3.fromRGB(103, 248, 53),
    Color3.fromRGB(0, 166, 236),
    Color3.fromRGB(227, 117, 255),
    Color3.fromRGB(255, 213, 0),
    (Color3.fromRGB(217, 63, 63)),
}
local u130 = {}
u130.A = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
u130.B = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
u130.Bi = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic)
u130.Ai = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic)

local function hex(a1) -- Line: 54
    return string.format("#%02X%02X%02X", math.round(a1.R * 255), math.round(a1.G * 255), (math.round(a1.B * 255)))
end

local function applyRect(a1, a2) -- Line: 58
    local v1 = a2[1]
    local v2 = a2[2]
    local v3 = a2[3]
    local v4 = a2[4]
    local v5 = a2[5]
    local v6 = a2[6]
    local v7 = a2[7]
    local v8 = a2[8]
    local v9 = a2[9]
    local v10 = a2[10]
    a1.AnchorPoint = Vector2.new(v9, 1 - v10)
    a1.Position = UDim2.new(v1 + (v3 - v1) * v9, v5, 1 - (v2 + (v4 - v2) * v10), -v6)
    a1.Size = UDim2.new(v3 - v1, v7, v4 - v2, v8)
end

local function applyScale(a1, a2) -- Line: 64
    local RRScale = a1:FindFirstChild("RRScale")

    if a2 and 0.001 < (math.abs(a2 - 1)) then
        if not RRScale then
            RRScale = Instance.new("UIScale")
            RRScale.Name = "RRScale"
            RRScale.Parent = a1
        end

        RRScale.Scale = a2

        return
    end

    if RRScale then
        RRScale.Scale = 1
    end
end

local function applySprite(a1, a2, a3, a4, a5) -- Line: 79; upvalues: Atlas (val)
    local v1 = Atlas.sprites[a2]

    if not v1 then
        return false
    end

    local image = v1[8] or Atlas.image
    a1.Image = image
    a1.ImageRectOffset = Vector2.new(v1[1], v1[2])
    a1.ImageRectSize = Vector2.new(v1[3], v1[4])
    local v2 = v1[7]
    local v3 = 100 / v1[6] / (a4 or 1)

    if a3 == 1 then
        if 0 < v2[1] + v2[2] + v2[3] + v2[4] then
            a1.ScaleType = Enum.ScaleType.Slice
            a1.SliceCenter = Rect.new(v2[1], v2[2], v1[3] - v2[3], v1[4] - v2[4])
            a1.SliceScale = v3 / v1[5]
        elseif a3 == 2 then
            a1.ScaleType = Enum.ScaleType.Tile
            a1.TileSize = UDim2.fromOffset(v1[3] / v1[5] * v3, v1[4] / v1[5] * v3)
        elseif not a5 then
            a1.ScaleType = Enum.ScaleType.Stretch
        else
            a1.ScaleType = Enum.ScaleType.Fit
        end
    elseif a3 ~= 5 then
        if a3 == 2 then
            a1.ScaleType = Enum.ScaleType.Tile
            a1.TileSize = UDim2.fromOffset(v1[3] / v1[5] * v3, v1[4] / v1[5] * v3)
        elseif not a5 then
            a1.ScaleType = Enum.ScaleType.Stretch
        else
            a1.ScaleType = Enum.ScaleType.Fit
        end
    elseif 0 < v2[1] + v2[2] + v2[3] + v2[4] then
        a1.ScaleType = Enum.ScaleType.Slice
        a1.SliceCenter = Rect.new(v2[1], v2[2], v1[3] - v2[3], v1[4] - v2[4])
        a1.SliceScale = v3 / v1[5]
    elseif a3 == 2 then
        a1.ScaleType = Enum.ScaleType.Tile
        a1.TileSize = UDim2.fromOffset(v1[3] / v1[5] * v3, v1[4] / v1[5] * v3)
    elseif not a5 then
        a1.ScaleType = Enum.ScaleType.Stretch
    else
        a1.ScaleType = Enum.ScaleType.Fit
    end

    return true
end

u249.applySprite = applySprite

function u249.image(a1, a2, a3, a4, a5) -- Line: 103; upvalues: applySprite (val)
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1

    applySprite(ImageLabel, a1, a4 or 0, a5, false)

    for i, j in a2 do
        ImageLabel[i] = j
    end

    ImageLabel.Parent = a3

    return ImageLabel
end

local function convertText(a1, a2, a3) -- Line: 114; upvalues: u249 (val)
    local v1
    local v2 = a1:gsub("\r", "")
    local u60 = false
    v2 = ((((v2:gsub(
        "<color=#{:palette%((%w+)%)}>",
        function(a1) -- Line: 118; upvalues: u60 (ref), u249 (upval)
            u60 = true
            local White = u249.palette[a1] or u249.palette.White

            return "<font color=\""
                .. string.format("#%02X%02X%02X", math.round(White.R * 255), math.round(White.G * 255), (math.round(White.B * 255)))
                    .. "\">"
        end
    )):gsub(
        "<color=(#%x%x%x%x%x%x)%x?%x?>",
        function(a1) -- Line: 122; upvalues: u60 (ref)
            u60 = true
            return "<font color=\"" .. a1 .. "\">"
        end
    ):gsub("</color>", "</font>")):gsub(
        "<size=([%+%-]?)(%d+)>",
        function(a1, a2_2) -- Line: 124; upvalues: u60 (ref), a2 (val)
            u60 = true
            local v1 = tonumber(a2_2)

            if a1 == "+" then
                v1 = a2 + v1
            elseif a1 == "-" then
                v1 = a2 - v1
            end

            return "<font size=\"" .. (math.max(1, (math.round(v1)))) .. "\">"
        end
    ):gsub("</size>", "</font>"):gsub("</?nobr>", "")):gsub("<sprite[^>]*>", "")):gsub("<br>", "\n")

    if v2:find("<[bius]>") then
        u60 = true
    end

    if a3 then
        local v3, v4
        local v5 = {}
        v1 = 1

        while v1 <= #v2 do
            v3, v4 = v2:find("<[^>]+>", v1)

            if not v3 then
                table.insert(v5, (v2:sub(v1):upper()))
                break
            end

            table.insert(v5, (v2:sub(v1, v3 - 1):upper()))
            table.insert(v5, (v2:sub(v3, v4)))

            v1 = v4 + 1
        end

        v2 = table.concat(v5)
    end

    v1 = u60

    return v2, v1
end

u249.convertText = convertText
local u155 = {
    Enum.TextXAlignment.Left,
    Enum.TextXAlignment.Center,
    [4] = Enum.TextXAlignment.Right,
    [8] = Enum.TextXAlignment.Left,
}
local u160 = {
    [256] = Enum.TextYAlignment.Top,
    [512] = Enum.TextYAlignment.Center,
    [1024] = Enum.TextYAlignment.Bottom,
}
local u166 = {}
u166.__index = u166

local function setTransparency(a1) -- Line: 155
    local gui = a1.gui
    local eff = a1.eff

    if a1.kind == "image" then
        gui.ImageTransparency = 1 - a1.base * eff
        return
    end

    if a1.kind == "text" then
        gui.TextTransparency = 1 - a1.base * eff
        return
    end

    if a1.kind == "block" then
        gui.BackgroundTransparency = 1 - a1.base * eff
        return
    end

    if a1.kind == "fill" then
        a1.inner[a1.innerProp] = 1 - a1.base * eff
    end
end

function refreshAlpha(a1, a2, a3) -- Line: 167; upvalues: setTransparency (val), refreshAlpha (val)
    a2.eff = a3 * a2.mul
    setTransparency(a2)

    for i, j in a2.kids do
        refreshAlpha(a1, a1.nodes[j], a2.eff)
    end
end

local function layoutFill(a1) -- Line: 172
    local v1
    local v2 = math.clamp(a1.fillAmount, 0, 1)
    local clip = a1.clip
    local inner = a1.inner
    clip.Visible = v2 > 0.001

    if v2 <= 0.001 then
        return
    end

    if a1.fillVertical then
        clip.AnchorPoint = Vector2.new(0, if not (a1.fillOrigin == 1) then 1 else 0)
        clip.Position = UDim2.fromScale(0, if not v1 then 1 else 0)
        clip.Size = UDim2.fromScale(1, v2)
        inner.AnchorPoint = clip.AnchorPoint
        inner.Position = clip.Position
        inner.Size = UDim2.fromScale(1, 1 / v2)

        return
    end

    clip.AnchorPoint = Vector2.new(if not (a1.fillOrigin == 1) then 0 else 1, 0)
    clip.Position = UDim2.fromScale(if not v1 then 0 else 1, 0)
    clip.Size = UDim2.fromScale(v2, 1)
    inner.AnchorPoint = clip.AnchorPoint
    inner.Position = clip.Position
    inner.Size = UDim2.fromScale(1 / v2, 1)
end

local function layoutKids(a1, a2) -- Line: 199
    local gui, r, v1, v2, v3, v4, v5, v6
    local lg = a2.lg
    local v7 = {}

    for i, j in a2.c do
        r = j.r

        if r and r[1] == r[3] and r[2] == r[4] and r[5] == 0 and r[6] == 0 then
            if not j.off then
                table.insert(v7, j)
            end

            continue
        end

        return
    end

    if #v7 < 2 then
        return
    end

    local pad = lg.pad or {0, 0, 0, 0}
    local v8 = lg.sp or 0
    local v9 = lg.al or 0
    local v10 = v9 % 3
    local v11 = v9 // 3
    v9 = lg.k == "H"
    local v12 = 0
    local v13 = nil
    local v14 = nil

    for k, n in v7, v13, v14 do
        v2 = v9 and n.r[7] or n.r[8]
        v12 = v12 + (v2 + (k > 1 and v8 or 0))
    end

    local v15 = v9 and v10 or v11

    if v15 ~= 0 then
        if v15 ~= 1 then
            v14 = -v12
            v1 = v9 and pad[2] or pad[4]
            v13 = v14 - v1
        else
            v13 = -v12 / 2

            if not v13 then
                v14 = -v12
                v1 = v9 and pad[2] or pad[4]
                v13 = v14 - v1
            end
        end
    elseif not v9 then
        v13 = pad[3]

        if not v13 then
            if v15 ~= 1 then
                v14 = -v12
                v1 = v9 and pad[2] or pad[4]
                v13 = v14 - v1
            else
                v13 = -v12 / 2

                if not v13 then
                    v14 = -v12
                    v1 = v9 and pad[2] or pad[4]
                    v13 = v14 - v1
                end
            end
        end
    else
        v13 = pad[1]

        if not v13 then
            v13 = pad[3]

            if not v13 then
                if v15 ~= 1 then
                    v14 = -v12
                    v1 = v9 and pad[2] or pad[4]
                    v13 = v14 - v1
                else
                    v13 = -v12 / 2

                    if not v13 then
                        v14 = -v12
                        v1 = v9 and pad[2] or pad[4]
                        v13 = v14 - v1
                    end
                end
            end
        end
    end

    v12 = if v15 ~= 0 then if v15 ~= 1 then 1 else 0.5 else 0
    v1 = nil
    local v16 = nil

    for m, i5 in v7, v1, v16 do
        gui = a1.nodes[i5.id].gui
        v3 = i5.r[7]
        v4 = i5.r[8]

        if not v9 then
            v6 = not (v10 ~= 0) and pad[1] or (if v10 ~= 1 then -pad[2] else 0)
            gui.AnchorPoint = Vector2.new(if v10 ~= 0 then if v10 ~= 1 then 1 else 0.5 else 0, 0)
            gui.Position = UDim2.new(v5, v6, v12, v13)
            v13 = v13 + (v4 + v8)
        else
            v6 = not (v11 ~= 0) and pad[3] or (if v11 ~= 1 then -pad[4] else 0)
            gui.AnchorPoint = Vector2.new(0, if v11 ~= 0 then if v11 ~= 1 then 1 else 0.5 else 0)
            gui.Position = UDim2.new(v12, v13, v5, v6)
            v13 = v13 + (v3 + v8)
        end
    end
end

function make(a1, a2, a3, a4, a5)
    -- Line: 235
    -- upvalues: u130 (val), u155 (val), u160 (val), convertText (val), applySprite (val), layoutFill (val)
    -- upvalues: applyRect (val), make (val), layoutKids (val)
    local v1, v2, v3
    local v4 = {
        eff = 1,
        base = 1,
        kind = "frame",
        def = a2,
        id = a2.id,
        parent = a4,
    }
    v4.kids = {}
    v4.mul = a2.al or 1
    local t = a2.t
    local i = a2.i
    local b = a2.b

    if t then
        local v5
        v3 = Instance.new("TextLabel")
        v3.BackgroundTransparency = 1
        v4.kind = "text"
        v4.base = if not t.off then t.c[4] else 0
        local v6 = bit32.band(t.st, 2) ~= 0
        local A = u130[(if t.f ~= "B" then "A" else "B") .. (if not v6 then "" else "i")]
            or u130.A
        v3.FontFace = A
        v3.TextSize = t.z
        v3.TextColor3 = Color3.new(t.c[1], t.c[2], t.c[3])
        local Center = u155[t.h] or Enum.TextXAlignment.Center
        v3.TextXAlignment = Center
        local Center_2 = u160[t.v] or Enum.TextYAlignment.Center
        v3.TextYAlignment = Center_2
        v3.TextWrapped = t.wrap == true

        if t.of and t.of ~= 0 then
            v3.TextTruncate = Enum.TextTruncate.AtEnd
        end

        if t.auto then
            v3.TextScaled = true
            local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
            UITextSizeConstraint.MinTextSize = math.max(1, t.auto[1] or 1)
            UITextSizeConstraint.MaxTextSize = math.max(UITextSizeConstraint.MinTextSize, t.auto[2] or t.z)
            UITextSizeConstraint.Parent = v3
        end

        if t.m then
            local UIPadding = Instance.new("UIPadding")
            v1 = UDim.new(0, t.m[1])
            v2 = UDim.new(0, t.m[2])
            local v7 = UDim.new(0, t.m[3])
            local v8 = UDim.new(0, t.m[4])
            UIPadding.PaddingLeft = v1
            UIPadding.PaddingTop = v2
            UIPadding.PaddingRight = v7
            UIPadding.PaddingBottom = v8
            UIPadding.Parent = v3
        end

        v4.upper = bit32.band(t.st, 16) ~= 0
        v5, v1 = convertText(t.x, t.z, v4.upper)
        v3.RichText = v1
        v3.Text = v5
    else
        local Frame_2, Frame_3, fo_2, pm, t_2

        if not i then
            if i then
                v3 = Instance.new("ImageLabel")
                v3.BackgroundTransparency = 1

                applySprite(v3, i.s, i.t, i.pm, i.fit)

                v3.ImageColor3 = Color3.new(i.c[1], i.c[2], i.c[3])
                v4.kind = "image"
                v4.base = if not i.off then i.c[4] else 0
                t_2 = i.t
                pm = i.pm
                v4.imgType = t_2
                v4.ppum = pm
            elseif not b then
                if not b then
                    v3 = Instance.new("Frame")
                    v3.BackgroundTransparency = 1
                else
                    v3 = Instance.new("Frame")
                    v3.BorderSizePixel = 0
                    v3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                    v4.kind = "block"
                    v4.base = b.c[4]
                end
            elseif b.t == 3 then
                v3 = Instance.new("Frame")
                v3.BackgroundTransparency = 1
                Frame_2 = Instance.new("Frame")
                Frame_2.Name = "Clip"
                Frame_2.BackgroundTransparency = 1
                Frame_2.ClipsDescendants = true
                Frame_2.Parent = v3
                Frame_3 = Instance.new("Frame")
                Frame_3.Name = "Fill"
                Frame_3.BorderSizePixel = 0
                Frame_3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                Frame_3.Parent = Frame_2
                v4.kind = "fill"
                v4.clip = Frame_2
                v4.inner = Frame_3
                v4.innerProp = "BackgroundTransparency"
                v4.base = b.c[4]
                v1 = b.f or 1
                v2 = b.fm == 1
                fo_2 = b.fo
                v4.fillAmount = v1
                v4.fillVertical = v2
                v4.fillOrigin = fo_2 or 0

                layoutFill(v4)
            elseif not b then
                v3 = Instance.new("Frame")
                v3.BackgroundTransparency = 1
            else
                v3 = Instance.new("Frame")
                v3.BorderSizePixel = 0
                v3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                v4.kind = "block"
                v4.base = b.c[4]
            end
        else
            local Frame, ImageLabel, fo

            if i.t == 3 then
                if i.fm == 0 or i.fm == 1 or i.t == 5 then
                    v3 = Instance.new("Frame")
                    v3.BackgroundTransparency = 1
                    Frame = Instance.new("Frame")
                    Frame.Name = "Clip"
                    Frame.BackgroundTransparency = 1
                    Frame.ClipsDescendants = true
                    Frame.Parent = v3
                    ImageLabel = Instance.new("ImageLabel")
                    ImageLabel.Name = "Fill"
                    ImageLabel.BackgroundTransparency = 1

                    applySprite(ImageLabel, i.s, if i.t ~= 5 then 0 else 1, i.pm, false)

                    ImageLabel.ImageColor3 = Color3.new(i.c[1], i.c[2], i.c[3])
                    ImageLabel.Parent = Frame
                    v4.kind = "fill"
                    v4.clip = Frame
                    v4.inner = ImageLabel
                    v4.innerProp = "ImageTransparency"
                    v4.base = if not i.off then i.c[4] else 0
                    v1 = i.f or 1
                    v2 = false

                    if i.t ~= 5 then
                        v2 = i.fm == 1
                    end

                    fo = i.fo
                    v4.fillAmount = v1
                    v4.fillVertical = v2
                    v4.fillOrigin = fo or 0

                    layoutFill(v4)
                elseif i then
                    v3 = Instance.new("ImageLabel")
                    v3.BackgroundTransparency = 1

                    applySprite(v3, i.s, i.t, i.pm, i.fit)

                    v3.ImageColor3 = Color3.new(i.c[1], i.c[2], i.c[3])
                    v4.kind = "image"
                    v4.base = if not i.off then i.c[4] else 0
                    t_2 = i.t
                    pm = i.pm
                    v4.imgType = t_2
                    v4.ppum = pm
                elseif not b then
                    if not b then
                        v3 = Instance.new("Frame")
                        v3.BackgroundTransparency = 1
                    else
                        v3 = Instance.new("Frame")
                        v3.BorderSizePixel = 0
                        v3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                        v4.kind = "block"
                        v4.base = b.c[4]
                    end
                elseif b.t == 3 then
                    v3 = Instance.new("Frame")
                    v3.BackgroundTransparency = 1
                    Frame_2 = Instance.new("Frame")
                    Frame_2.Name = "Clip"
                    Frame_2.BackgroundTransparency = 1
                    Frame_2.ClipsDescendants = true
                    Frame_2.Parent = v3
                    Frame_3 = Instance.new("Frame")
                    Frame_3.Name = "Fill"
                    Frame_3.BorderSizePixel = 0
                    Frame_3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                    Frame_3.Parent = Frame_2
                    v4.kind = "fill"
                    v4.clip = Frame_2
                    v4.inner = Frame_3
                    v4.innerProp = "BackgroundTransparency"
                    v4.base = b.c[4]
                    v1 = b.f or 1
                    v2 = b.fm == 1
                    fo_2 = b.fo
                    v4.fillAmount = v1
                    v4.fillVertical = v2
                    v4.fillOrigin = fo_2 or 0

                    layoutFill(v4)
                elseif not b then
                    v3 = Instance.new("Frame")
                    v3.BackgroundTransparency = 1
                else
                    v3 = Instance.new("Frame")
                    v3.BorderSizePixel = 0
                    v3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                    v4.kind = "block"
                    v4.base = b.c[4]
                end
            elseif i.t ~= 5 then
                if i then
                    v3 = Instance.new("ImageLabel")
                    v3.BackgroundTransparency = 1

                    applySprite(v3, i.s, i.t, i.pm, i.fit)

                    v3.ImageColor3 = Color3.new(i.c[1], i.c[2], i.c[3])
                    v4.kind = "image"
                    v4.base = if not i.off then i.c[4] else 0
                    t_2 = i.t
                    pm = i.pm
                    v4.imgType = t_2
                    v4.ppum = pm
                elseif not b then
                    if not b then
                        v3 = Instance.new("Frame")
                        v3.BackgroundTransparency = 1
                    else
                        v3 = Instance.new("Frame")
                        v3.BorderSizePixel = 0
                        v3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                        v4.kind = "block"
                        v4.base = b.c[4]
                    end
                elseif b.t == 3 then
                    v3 = Instance.new("Frame")
                    v3.BackgroundTransparency = 1
                    Frame_2 = Instance.new("Frame")
                    Frame_2.Name = "Clip"
                    Frame_2.BackgroundTransparency = 1
                    Frame_2.ClipsDescendants = true
                    Frame_2.Parent = v3
                    Frame_3 = Instance.new("Frame")
                    Frame_3.Name = "Fill"
                    Frame_3.BorderSizePixel = 0
                    Frame_3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                    Frame_3.Parent = Frame_2
                    v4.kind = "fill"
                    v4.clip = Frame_2
                    v4.inner = Frame_3
                    v4.innerProp = "BackgroundTransparency"
                    v4.base = b.c[4]
                    v1 = b.f or 1
                    v2 = b.fm == 1
                    fo_2 = b.fo
                    v4.fillAmount = v1
                    v4.fillVertical = v2
                    v4.fillOrigin = fo_2 or 0

                    layoutFill(v4)
                elseif not b then
                    v3 = Instance.new("Frame")
                    v3.BackgroundTransparency = 1
                else
                    v3 = Instance.new("Frame")
                    v3.BorderSizePixel = 0
                    v3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                    v4.kind = "block"
                    v4.base = b.c[4]
                end
            elseif i.fm == 0 or i.fm == 1 or i.t == 5 then
                v3 = Instance.new("Frame")
                v3.BackgroundTransparency = 1
                Frame = Instance.new("Frame")
                Frame.Name = "Clip"
                Frame.BackgroundTransparency = 1
                Frame.ClipsDescendants = true
                Frame.Parent = v3
                ImageLabel = Instance.new("ImageLabel")
                ImageLabel.Name = "Fill"
                ImageLabel.BackgroundTransparency = 1

                applySprite(ImageLabel, i.s, if i.t ~= 5 then 0 else 1, i.pm, false)

                ImageLabel.ImageColor3 = Color3.new(i.c[1], i.c[2], i.c[3])
                ImageLabel.Parent = Frame
                v4.kind = "fill"
                v4.clip = Frame
                v4.inner = ImageLabel
                v4.innerProp = "ImageTransparency"
                v4.base = if not i.off then i.c[4] else 0
                v1 = i.f or 1
                v2 = false

                if i.t ~= 5 then
                    v2 = i.fm == 1
                end

                fo = i.fo
                v4.fillAmount = v1
                v4.fillVertical = v2
                v4.fillOrigin = fo or 0

                layoutFill(v4)
            elseif i then
                v3 = Instance.new("ImageLabel")
                v3.BackgroundTransparency = 1

                applySprite(v3, i.s, i.t, i.pm, i.fit)

                v3.ImageColor3 = Color3.new(i.c[1], i.c[2], i.c[3])
                v4.kind = "image"
                v4.base = if not i.off then i.c[4] else 0
                t_2 = i.t
                pm = i.pm
                v4.imgType = t_2
                v4.ppum = pm
            elseif not b then
                if not b then
                    v3 = Instance.new("Frame")
                    v3.BackgroundTransparency = 1
                else
                    v3 = Instance.new("Frame")
                    v3.BorderSizePixel = 0
                    v3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                    v4.kind = "block"
                    v4.base = b.c[4]
                end
            elseif b.t == 3 then
                v3 = Instance.new("Frame")
                v3.BackgroundTransparency = 1
                Frame_2 = Instance.new("Frame")
                Frame_2.Name = "Clip"
                Frame_2.BackgroundTransparency = 1
                Frame_2.ClipsDescendants = true
                Frame_2.Parent = v3
                Frame_3 = Instance.new("Frame")
                Frame_3.Name = "Fill"
                Frame_3.BorderSizePixel = 0
                Frame_3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                Frame_3.Parent = Frame_2
                v4.kind = "fill"
                v4.clip = Frame_2
                v4.inner = Frame_3
                v4.innerProp = "BackgroundTransparency"
                v4.base = b.c[4]
                v1 = b.f or 1
                v2 = b.fm == 1
                fo_2 = b.fo
                v4.fillAmount = v1
                v4.fillVertical = v2
                v4.fillOrigin = fo_2 or 0

                layoutFill(v4)
            elseif not b then
                v3 = Instance.new("Frame")
                v3.BackgroundTransparency = 1
            else
                v3 = Instance.new("Frame")
                v3.BorderSizePixel = 0
                v3.BackgroundColor3 = Color3.new(b.c[1], b.c[2], b.c[3])
                v4.kind = "block"
                v4.base = b.c[4]
            end
        end
    end

    v3.Name = a2.n
    v3.ZIndex = a5

    if not a2.r then
        v3.Size = UDim2.fromScale(1, 1)
    else
        applyRect(v3, a2.r)
    end

    local s_2 = a2.s
    local v9 = v3:FindFirstChild("RRScale")

    if not s_2 then
        if v9 then
            v9.Scale = 1
        end
    elseif 0.001 < (math.abs(s_2 - 1)) then
        if not v9 then
            v9 = Instance.new("UIScale")
            v9.Name = "RRScale"
            v9.Parent = v3
        end

        v9.Scale = s_2
    elseif v9 then
        v9.Scale = 1
    end

    if a2.rot then
        v3.Rotation = -a2.rot
    end

    if a2.m then
        v3.ClipsDescendants = true
    end

    if a2.off then
        v3.Visible = false
    end

    if a2.fit and a2.fit[1] == 2 and v4.kind == "text" then
        v3.AutomaticSize = Enum.AutomaticSize.X
    end

    v4.gui = v3
    a1.nodes[a2.id] = v4

    if not a1.byName[a2.n] then
        a1.byName[a2.n] = v4
    end

    if a2.st then
        for i2, j in a2.st do
            j.owner = a2.id
            a1.comps[j.cid] = j

            table.insert(a1.compList, j)
        end
    end

    if a2.c then
        for k, n in a2.c do
            table.insert(v4.kids, n.id)
            make(a1, n, v3, a2.id, k)
        end
    end

    if a2.lg and a2.c then
        if a2.lg.k == "H" or a2.lg.k == "V" then
            layoutKids(a1, a2)
        end
    end

    if a2.n == "Viewport"
        and a2.r
        and a2.r[1] == 0
        and a2.r[3] == 0
        and a2.r[7] == 0
        and a2.r[8] == 0 then
        v3.AnchorPoint = Vector2.zero
        v3.Position = UDim2.new()
        v3.Size = UDim2.fromScale(1, 1)
    end

    v3.Parent = a3

    return v4
end

function u249.build(a1, a2, a3) -- Line: 354; upvalues: u222 (val), u166 (val), make (val), refreshAlpha (val)
    local v1 = u222[a1]
    assert(v1, "RobRushUI: no prefab " .. (tostring(a1)))

    local v2 = {
        nodes = {},
        byName = {},
        comps = {},
        compList = {},
        name = a1,
    }
    local v3 = setmetatable(v2, u166)
    v2 = make(v3, v1, nil, nil, 1)
    v3.top = v2
    v3.root = v2.gui

    refreshAlpha(v3, v2, 1)

    if a3 then
        for i, j in a3 do
            v3.root[i] = j
        end
    end

    v3.root.Parent = a2

    return v3
end

local function resolve(a1, a2) -- Line: 367
    if type(a2) == "table" then
        return a2
    end

    if type(a2) == "number" then
        return a1.nodes[a2]
    end

    if type(a2) == "string" then
        return a1.byName[a2]
    end

    return nil
end

function u166.node(a1, a2) -- Line: 373
    return a1.nodes[a2]
end

function u166:find(a2, a3) -- Line: 374
    local v1, v2, v3

    if not a3 then
        return self.byName[a2]
    end

    if not (if type(a3) ~= "table" then
        if type(a3) ~= "number" then
            if type(a3) ~= "string" then nil else self.byName[a3]
        else
            self.nodes[a3]
    else
        a3) then
        return nil
    end

    local v4 = {v2}

    while #v4 > 0 do
        v3 = table.remove(v4)

        if v3 ~= v2 and v3.def.n == a2 then
            return v3
        end

        for i = #v3.kids, 1, -1 do
            table.insert(v4, v1.nodes[v3.kids[i]])
        end
    end

    return nil
end

function u166.all(a1, a2) -- Line: 386
    local v1 = {}

    for i, j in a1.nodes do
        if j.def.n == a2 then
            table.insert(v1, j)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 389
            return a1.id < a2.id
        end
    )

    return v1
end

function u166.gui(a1, a2) -- Line: 392
    local v1 = if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2
    return v1 and v1.gui
end

function u166.show(a1, a2, a3) -- Line: 396
    local v1 = if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2

    if v1 then
        local v2 = not not a3
        v1.gui.Visible = v2
    end
end

function u166.text(a1, a2, a3) -- Line: 400; upvalues: convertText (val)
    local v1 = if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2

    if v1 and v1.kind == "text" then
        local v2, v3 = convertText(tostring(a3), v1.def.t.z, v1.upper)
        v1.gui.RichText = v3
        v1.gui.Text = v2
    end
end

function u166.alpha(a1, a2, a3) -- Line: 407; upvalues: refreshAlpha (val)
    local v1

    if not (if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2) then
        return
    end

    v1.mul = a3
    local parent = v1.parent and a1.nodes[v1.parent]

    refreshAlpha(a1, v1, parent and parent.eff or 1)
end

function u166.fill(a1, a2, a3) -- Line: 414; upvalues: layoutFill (val)
    local v1 = if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2

    if v1 and v1.kind == "fill" then
        v1.fillAmount = a3
        layoutFill(v1)
    end
end

function u166:color(a2, a3, a4) -- Line: 420; upvalues: setTransparency (val)
    local v1

    if not (if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else self.byName[a2]
        else
            self.nodes[a2]
    else
        a2) then
        return
    end

    if v1.kind == "image" then
        v1.gui.ImageColor3 = a3
    elseif v1.kind == "text" then
        v1.gui.TextColor3 = a3
    elseif v1.kind == "block" then
        v1.gui.BackgroundColor3 = a3
    elseif v1.kind == "fill" then
        if not v1.inner:IsA("ImageLabel") then
            v1.inner.BackgroundColor3 = a3
        else
            v1.inner.ImageColor3 = a3
        end
    end

    if a4 then
        v1.base = a4
        setTransparency(v1)
    end
end

function u166.sprite(a1, a2, a3, a4) -- Line: 434; upvalues: applySprite (val)
    local v1 = if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2

    if v1 and v1.kind == "image" then
        applySprite(v1.gui, a3, v1.imgType or 0, v1.ppum, a4)
    end
end

function u166.rect(a1, a2, a3, a4) -- Line: 439; upvalues: applyRect (val)
    local v1

    if not (if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2) then
        return
    end

    applyRect(v1.gui, a3)

    if a4 then
        local gui = v1.gui
        local RRScale = gui:FindFirstChild("RRScale")

        if a4 and 0.001 < (math.abs(a4 - 1)) then
            if not RRScale then
                RRScale = Instance.new("UIScale")
                RRScale.Name = "RRScale"
                RRScale.Parent = gui
            end

            RRScale.Scale = a4

            return
        end

        if RRScale then
            RRScale.Scale = 1
        end
    end
end

function u166.button(a1, a2, a3) -- Line: 445
    local v1

    if not (if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2) then
        return nil
    end

    local TextButton = Instance.new("TextButton")
    TextButton.Name = "RRButton"
    TextButton.BackgroundTransparency = 1
    TextButton.Text = ""
    TextButton.AutoButtonColor = false
    TextButton.Size = UDim2.fromScale(1, 1)
    TextButton.ZIndex = 1000
    TextButton.Parent = v1.gui

    if a3 then
        TextButton.Activated:Connect(a3)
    end

    return TextButton
end

local function applyComp(a1, a2, a3) -- Line: 461; upvalues: applyRect (val), applySprite (val), setTransparency (val)
    local v1 = a1.nodes[a2.to]
    local v = a2.v and a2.v[a3]

    if v1 and v ~= nil then
        a2.cur = a3 - 1

        if a2.k == "GameObject" then
            v1.gui.Visible = v
            return
        end

        if a2.k == "GraphicColor" then
            if not v then
                return
            end

            a1:color(v1, Color3.new(v[1], v[2], v[3]), v[4])

            return
        end

        if a2.k == "RectTransform" then
            applyRect(v1.gui, v)

            local gui = v1.gui
            local v2 = v[11]
            local RRScale = gui:FindFirstChild("RRScale")

            if v2 and 0.001 < (math.abs(v2 - 1)) then
                if not RRScale then
                    RRScale = Instance.new("UIScale")
                    RRScale.Name = "RRScale"
                    RRScale.Parent = gui
                end

                RRScale.Scale = v2

                return
            end

            if not RRScale then
                return
            end

            RRScale.Scale = 1

            return
        end

        if a2.k == "Image" and v1.kind == "image" then
            if v.s then
                applySprite(v1.gui, v.s, v1.imgType or 0, v1.ppum, v.fit)
            end

            if v.c then
                v1.gui.ImageColor3 = Color3.new(v.c[1], v.c[2], v.c[3])
            end

            if not v.c then
                if not v.on then
                    v1.base = 0
                elseif v1.base == 0 then
                    v1.base = 1
                end
            elseif v.c[4] then
                v1.base = v.c[4]
            elseif not v.on then
                v1.base = 0
            elseif v1.base == 0 then
                v1.base = 1
            end

            if not v.on then
                v1.base = 0
            end

            setTransparency(v1)
        end
    end
end

local function inScope(a1, a2, a3) -- Line: 483
    if not a3 then
        return true
    end

    local v1 = a1.nodes[a2.owner]
    local v2, v3 = a3, a1

    while v1 do
        if v1 == v2 then
            return true
        end

        v1 = v1.parent and v3.nodes[v1.parent]
    end

    return false
end

function u166.state(a1, a2, a3) -- Line: 493; upvalues: applyComp (val)
    local v1, v2, v3, v4
    local v5 = a3
        and (if type(a3) ~= "table" then
            if type(a3) ~= "number" then
                if type(a3) ~= "string" then nil else a1.byName[a3]
            else
                a1.nodes[a3]
        else
            a3)
    local v6 = false
    local compList = a1.compList
    local v7 = nil
    local v8 = nil
    local v9, v10 = a1, a2

    for i, j in compList, v7, v8 do
        if j.k == "Group" then
            if v5 then
                v1 = v9.nodes[j.owner]

                while v1 do
                    if v1 ~= v5 then
                        v1 = v1.parent and v9.nodes[v1.parent]
                        continue
                    else
                        v4 = true
                    end

                    if v4 then
                        v4 = table.find(j.names, v10)

                        if v4 then
                            v6 = true
                            j.cur = v4 - 1

                            for k, n in j.els do
                                v2 = v9.comps[n]

                                if v2 and v2.k ~= "Group" then
                                    v3 = table.find(v2.names, v10)

                                    if v3 then
                                        applyComp(v9, v2, v3)
                                    end
                                end
                            end
                        end
                    end

                    break
                end

                v4 = false
            else
                v4 = true
            end

            if v4 then
                v4 = table.find(j.names, v10)

                if v4 then
                    v6 = true
                    j.cur = v4 - 1

                    for m, i5 in j.els do
                        v2 = v9.comps[i5]

                        if v2 and v2.k ~= "Group" then
                            v3 = table.find(v2.names, v10)

                            if v3 then
                                applyComp(v9, v2, v3)
                            end
                        end
                    end
                end
            end
        end
    end

    return v6
end

function u166.set(a1, a2, a3) -- Line: 515; upvalues: applyComp (val)
    local v1 = if type(a2) ~= "table" then
        if type(a2) ~= "number" then
            if type(a2) ~= "string" then nil else a1.byName[a2]
        else
            a1.nodes[a2]
    else
        a2

    if v1 and v1.def.st then
        local v2
        local v3 = false

        for i, j in v1.def.st do
            if j.k ~= "Group" then
                v2 = table.find(j.names, a3)

                if v2 then
                    applyComp(a1, j, v2)

                    v3 = true
                end
            end
        end

        return v3
    end

    return false
end

function u166.destroy(a1) -- Line: 527
    a1.root:Destroy()
end

function u249.number(a1) -- Line: 533
    local v1, v2
    local v3 = tostring((math.floor((math.abs(a1)) + 0.5)))

    repeat
        v1, v2 = v3:gsub("^(%d+)(%d%d%d)", "%1.%2")
        v3 = v1
    until v2 == 0

    return (if not (a1 < 0) then "" else "-") .. v3
end

function u249.textWidth(a1, a2, a3) -- Line: 542; upvalues: u130 (val), TextService (val)
    local success, err = pcall(function()
        -- Line: 543
        -- upvalues: a1 (val), a2 (val), a3 (val), u130 (upval), TextService (upval)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = a1
        GetTextBoundsParams.Size = a2
        GetTextBoundsParams.Font = a3 or u130.A
        GetTextBoundsParams.Width = 4000

        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end)
    return success and err.X or #a1 * a2 * 0.55
end

u249.fonts = u130

return u249