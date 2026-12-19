-- Instance: Players.NebulaHub_041.PlayerGui.RewardPopup.LayoutController
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerGui.RewardPopup.LayoutController
-- Decompile time: 2.52 ms

local Parent = script.Parent
local Scrim = Parent:WaitForChild("Scrim")
local Panel = Parent:WaitForChild("Panel")
local PanelScale = Panel:WaitForChild("PanelScale")
local Scroll = Panel:WaitForChild("Scroll")
local Content = Scroll:WaitForChild("Content")
local u25 = Vector2.new(890, 676)
local u26 = {}

local function bounds(a1, a2, a3, a4, a5) -- Line: 14; upvalues: u26 (val)
    if u26[a1] == nil then
        u26[a1] = {a1.Position, a1.Size}
    end

    a1.Position = UDim2.fromOffset(math.round(a2), (math.round(a3)))
    a1.Size = UDim2.fromOffset(math.round(a4), (math.round(a5)))
end

local function artBounds(a1, a2, a3, a4, a5, a6) -- Line: 22; upvalues: bounds (val)
    bounds(a1[a2], a3, a4, a5, a6)
    bounds(a1[a2 .. "Fallback"], a3, a4, a5, a6)
end

local function compactLayout(a1)
    -- Line: 27
    -- upvalues: PanelScale (val), Panel (val), Content (val), Scroll (val), bounds (val)
    local Subtitle, v1, v2, v3, v4, v5, v6, v7
    local v8 = math.max(1, (math.min(640, a1.X - 16)))
    local v9 = (if not (v8 < 400) then 146 else 116) + 40
    local v10 = v9 + 180 + 7
    local v11 = v10 + 66
    local v12 = math.max(1, (math.min(v11, a1.Y - 16)))
    local v13 = v12 < v11
    PanelScale.Scale = 1
    Panel.Size = UDim2.fromOffset(v8, v12)
    Content.Size = UDim2.fromOffset(v8, v11)
    Scroll.CanvasSize = UDim2.fromOffset(0, v11)
    Scroll.ScrollingEnabled = v13
    Scroll.ScrollBarThickness = if not v13 then 0 else 3

    bounds(Content.Headline, (if not (v8 < 385) then 15 else 10) + 3, 9, v8 * 0.52, v7 - 12)

    local v14 = v8 * 0.46
    local v15 = v8 * 0.5

    bounds(Content.Burst, v14, 3, v15, v7)
    bounds(Content.BurstFallback, v14, 3, v15, v7)

    v14 = v8 * 0.54
    v15 = v8 * 0.37
    local v16 = v7 - 14

    bounds(Content.Hero, v14, 19, v15, v16)
    bounds(Content.HeroFallback, v14, 19, v15, v16)

    v14 = v8 * 0.79
    bounds(Content.Sparkle, v14, 13, 17, 17)
    bounds(Content.SparkleFallback, v14, 13, 17, 17)
    bounds(Content.Close, v8 - 44 - 5, 5, 44, 44)
    bounds(Content.Progress, v6 + 2, v7 + 6, math.min(336, v8 - 2 * v6 - 6), 24)

    v13 = v8 - 2 * v6
    v12 = math.clamp(v13 * 0.265, 85, 144)
    v11 = if not (v8 < 385) then 53 else 37
    v7 = math.max(12, v13 - v12 - v11 - 15)

    for i, v in ipairs({
        {Content.FavouriteRow, "Favourite", "StarIcon"},
        {Content.GroupRow, "Join", "GroupIcon"},
        {Content.LikeRow, "Like", "LikeIcon"},
    }) do
        v1 = v[1]
        v2 = v[2]
        v3 = v[3]

        bounds(v1, v6, v9 + (i - 1) * 60, v13, 54)

        v5 = (54 - (if not (v8 < 385) then 28 else 22)) / 2
        bounds(v1[v3], 7, v5, v4, v4)
        bounds(v1[v3 .. "Fallback"], 7, v5, v4, v4)
        bounds(v1.Divider, v11 - 6, 12, 1, 30)

        Subtitle = v1:FindFirstChild("Subtitle")
        bounds(v1.Title, v11, if not Subtitle then 6 else 4, v7, if not Subtitle then 42 else 24)

        if Subtitle then
            bounds(Subtitle, v11, 29, v7, 17)
        end

        bounds(v1[v2], v13 - v12 - 5, 5, v12, 44)
    end

    local v17 = math.clamp(v13 * 0.29, 71, 158)
    bounds(Content.Claim, v6, v10, v13 - v17 - 12, 47)
    bounds(Content.Later, v8 - v6 - v17, v10, v17, 47)
end

local function update()
    -- Line: 79
    -- upvalues: Scrim (val), u25 (val), compactLayout (val), u26 (val), PanelScale (val), Panel (val), Content (val)
    -- upvalues: Scroll (val)
    local AbsoluteSize = Scrim.AbsoluteSize

    if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
        local v1, v2
        local v3 = math.min(1, (AbsoluteSize.X - 24) / u25.X, (AbsoluteSize.Y - 24) / u25.Y)

        if v3 < 0.9565217391304348 then
            compactLayout(AbsoluteSize)
            return
        end

        for k, v in pairs(u26) do
            v1 = v[1]
            v2 = v[2]
            k.Position = v1
            k.Size = v2
        end

        PanelScale.Scale = v3
        Panel.Size = UDim2.fromOffset(u25.X, u25.Y)
        Content.Size = Panel.Size
        Scroll.CanvasPosition = Vector2.zero
        Scroll.CanvasSize = UDim2.fromOffset(0, u25.Y)
        Scroll.ScrollingEnabled = false
        Scroll.ScrollBarThickness = 0
    end
end

;(Scrim:GetPropertyChangedSignal("AbsoluteSize")):Connect(update)

;(Parent:GetPropertyChangedSignal("Enabled")):Connect(function()
    -- Line: 101
    -- upvalues: Parent (val), Scroll (val), update (val)
    if Parent.Enabled then
        Scroll.CanvasPosition = Vector2.zero
        update()
    end
end)

update()