-- Instance: ReplicatedStorage.RR_StoreArt
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_StoreArt
-- Decompile time: 5.79 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9
local v10 = {}
local u188 = {
    {
        "rbxassetid://139077046877182",
        {
            "first",
            "quick",
            "big",
            "boost",
            "c20",
            "c50",
            "c100",
            "c250",
            "sergeant",
            "lieutenant",
            "captain",
            "vip",
            "commander",
            "syndicate",
            "street",
            "heist",
        },
    },
    {
        "rbxassetid://78630705172702",
        {
            "shop",
            "Featured",
            "Bundles",
            "Passes",
            "harris500_m1",
            "mc10_m1",
            "cb45_m1",
            "backpack_2",
            "vest1_m1",
            "afak_1",
            "armor_plate_1",
            "belt_1",
            "daily",
            "skills",
            "owned",
            "Cash",
        },
    },
}
local u185 = {}
local v11 = nil
local v12 = nil

for i, j in u188, v11, v12 do
    v9 = nil
    v1 = nil

    for k, n in j[2], v9, v1 do
        v2 = (k - 1) % 4
        v3 = math.floor((k - 1) / 4)
        v6 = {0, 310, 625, 940}
        v4 = v6[v2 + 1]
        v6 = {310, 625, 940, 1254}
        v5 = v6[v2 + 1]
        v8 = {0, 324, 625, 946}
        v6 = v8[v3 + 1]
        v8 = {324, 625, 946, 1254}
        v7 = v8[v3 + 1]

        if i == 2 then
            v8 = {0, 313, 622, 941}
            v4 = v8[v2 + 1]
            v8 = {313, 622, 941, 1254}
            v5 = v8[v2 + 1]
            v8 = {0, 328, 633, 944}
            v6 = v8[v3 + 1]
            v8 = {328, 633, 944, 1254}
            v7 = v8[v3 + 1]
        end

        u185[n] = {i, v4, v6, v5, v7}
    end
end

local ContentProvider = game:GetService("ContentProvider")

local function draw(a1, a2) -- Line: 22; upvalues: u188 (val)
    local v1 = u188[a2[1]]
    local v2 = (v1.backup or 1024) / 1254
    local v3 = math.round(a2[2] * v2)
    local v4 = math.round(a2[3] * v2)
    a1.ImageRectOffset = Vector2.new(v3, v4)
    a1.ImageRectSize = Vector2.new(math.round(a2[4] * v2) - v3, math.round(a2[5] * v2) - v4)
    a1.ScaleType = Enum.ScaleType.Fit
    local thumb = v1.backup and v1.thumb or v1[1]
    a1.Image = thumb
end

local function fetch(a1) -- Line: 32; upvalues: ContentProvider (val)
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Image = a1
    local u4 = false
    local success = pcall(function() -- Line: 36; upvalues: ContentProvider (upval), ImageLabel (val), u4 (ref)
        ContentProvider:PreloadAsync(
            {ImageLabel},
            function(a1, a2) -- Line: 37; upvalues: u4 (upval)
                u4 = a2 == Enum.AssetFetchStatus.Success
            end
        )
    end)

    ImageLabel:Destroy()

    return success and u4
end

local function backup(a1, a2) -- Line: 45; upvalues: ContentProvider (val), draw (val)
    if a1.requested then
        return
    end

    a1.requested = true
    task.spawn(function() -- Line: 48; upvalues: a1 (val), ContentProvider (upval), a2 (val), draw (upval)
        local thumb = a1.thumb
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Image = thumb
        local u5 = false
        local success = pcall(function() -- Line: 36; upvalues: ContentProvider (upval), ImageLabel (val), u5 (ref)
            ContentProvider:PreloadAsync(
                {ImageLabel},
                function(a1, a2) -- Line: 37; upvalues: u5 (upval)
                    u5 = a2 == Enum.AssetFetchStatus.Success
                end
            )
        end)

        ImageLabel:Destroy()

        if not success or not u5 then
            return
        end

        if a1.loaded and not a2 then
            return
        end

        a1.backup = 420

        for i, j in a1.targets do
            if i.Parent and i.Image == a1[1] then
                draw(i, j)
            end
        end
    end)
end

function v10.apply(a1, a2) -- Line: 58; upvalues: u185 (val), u188 (val), draw (val), ContentProvider (val)
    local v1 = u185[a2]

    if not v1 then
        return
    end

    local u6 = u188[v1[1]]
    u6.targets[a1] = v1

    draw(a1, v1)

    if a1.Parent and a1.Parent.Name == "ShopButton" then
        (a1.Parent:GetPropertyChangedSignal("Visible")):Connect(function()
            -- Line: 64
            -- upvalues: u6 (val), a1 (val), ContentProvider (upval), draw (upval)
            if not u6.requested and not a1.IsLoaded then
                task.delay(
                    4,
                    function() -- Line: 66; upvalues: u6 (upval), a1 (upval), ContentProvider (upval), draw (upval)
                        if not u6.requested
                            and a1.Parent
                            and a1.Image == u6[1]
                            and not a1.IsLoaded then
                            local v1
                            local Parent = a1

                            while Parent do
                                if Parent:IsA("GuiObject") and not Parent.Visible then
                                    return
                                end

                                if Parent:IsA("ScreenGui") and not Parent.Enabled then
                                    return
                                end

                                if Parent:IsA("ScrollingFrame") then
                                    v1 = a1.AbsolutePosition.Y - Parent.AbsolutePosition.Y

                                    if not (Parent.AbsoluteSize.Y <= v1)
                                        and not (v1 + a1.AbsoluteSize.Y <= 0) then
                                        Parent = Parent.Parent
                                        continue
                                    end

                                    return
                                end

                                Parent = Parent.Parent
                            end

                            local u43 = u6

                            if u43.requested then
                                return
                            end

                            u43.requested = true
                            local spawn = task.spawn
                            local u47 = true

                            spawn(function()
                                -- Line: 48
                                -- upvalues: u43 (val), ContentProvider (upval), u47 (val), draw (upval)
                                local thumb = u43.thumb
                                local ImageLabel = Instance.new("ImageLabel")
                                ImageLabel.Image = thumb
                                local u5 = false
                                local success = pcall(function()
                                    -- Line: 36
                                    -- upvalues: ContentProvider (upval), ImageLabel (val), u5 (ref)
                                    ContentProvider:PreloadAsync(
                                        {ImageLabel},
                                        function(a1, a2) -- Line: 37; upvalues: u5 (upval)
                                            u5 = a2 == Enum.AssetFetchStatus.Success
                                        end
                                    )
                                end)

                                ImageLabel:Destroy()

                                if not success or not u5 then
                                    return
                                end

                                if u43.loaded and not u47 then
                                    return
                                end

                                u43.backup = 420

                                for i, j in u43.targets do
                                    if i.Parent and i.Image == u43[1] then
                                        draw(i, j)
                                    end
                                end
                            end)
                        end
                    end
                )
            end
        end)
        return
    end

    if not u6.requested then
        if a1.IsLoaded then
            return
        end

        task.delay(
            4,
            function() -- Line: 66; upvalues: u6 (val), a1 (val), ContentProvider (upval), draw (upval)
                if not u6.requested
                    and a1.Parent
                    and a1.Image == u6[1]
                    and not a1.IsLoaded then
                    local v1
                    local Parent = a1

                    while Parent do
                        if Parent:IsA("GuiObject") and not Parent.Visible then
                            return
                        end

                        if Parent:IsA("ScreenGui") and not Parent.Enabled then
                            return
                        end

                        if Parent:IsA("ScrollingFrame") then
                            v1 = a1.AbsolutePosition.Y - Parent.AbsolutePosition.Y

                            if not (Parent.AbsoluteSize.Y <= v1)
                                and not (v1 + a1.AbsoluteSize.Y <= 0) then
                                Parent = Parent.Parent
                                continue
                            end

                            return
                        end

                        Parent = Parent.Parent
                    end

                    local u43 = u6

                    if u43.requested then
                        return
                    end

                    u43.requested = true
                    local spawn = task.spawn
                    local u47 = true

                    spawn(function()
                        -- Line: 48
                        -- upvalues: u43 (val), ContentProvider (upval), u47 (val), draw (upval)
                        local thumb = u43.thumb
                        local ImageLabel = Instance.new("ImageLabel")
                        ImageLabel.Image = thumb
                        local u5 = false
                        local success = pcall(function()
                            -- Line: 36
                            -- upvalues: ContentProvider (upval), ImageLabel (val), u5 (ref)
                            ContentProvider:PreloadAsync(
                                {ImageLabel},
                                function(a1, a2) -- Line: 37; upvalues: u5 (upval)
                                    u5 = a2 == Enum.AssetFetchStatus.Success
                                end
                            )
                        end)

                        ImageLabel:Destroy()

                        if not success or not u5 then
                            return
                        end

                        if u43.loaded and not u47 then
                            return
                        end

                        u43.backup = 420

                        for i, j in u43.targets do
                            if i.Parent and i.Image == u43[1] then
                                draw(i, j)
                            end
                        end
                    end)
                end
            end
        )
    end
end

for m, i5 in u188 do
    i5.targets = setmetatable(
        {},
        {__mode = "k"}
    )
    v3 = i5[1]:match("%d+")
    i5.thumb = "rbxthumb://type=Asset&id=" .. v3 .. "&w=420&h=420"

    task.defer(function() -- Line: 91; upvalues: i5 (val), ContentProvider (val), draw (val)
        local v1 = i5[1]
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Image = v1
        local u6 = false
        local success = pcall(function() -- Line: 36; upvalues: ContentProvider (upval), ImageLabel (val), u6 (ref)
            ContentProvider:PreloadAsync(
                {ImageLabel},
                function(a1, a2) -- Line: 37; upvalues: u6 (upval)
                    u6 = a2 == Enum.AssetFetchStatus.Success
                end
            )
        end)

        ImageLabel:Destroy()

        i5.loaded = success and u6

        if i5.loaded then
            if i5.backup then
                i5.backup = nil

                for i, j in i5.targets do
                    if i.Parent and i.Image == i5.thumb then
                        draw(i, j)
                    end
                end
            end

            return
        end

        local u16 = i5

        if u16.requested then
            return
        end

        u16.requested = true
        local spawn = task.spawn
        local u20 = nil

        spawn(function() -- Line: 48; upvalues: u16 (val), ContentProvider (upval), u20 (val), draw (upval)
            local thumb = u16.thumb
            local ImageLabel = Instance.new("ImageLabel")
            ImageLabel.Image = thumb
            local u5 = false
            local success = pcall(function()
                -- Line: 36
                -- upvalues: ContentProvider (upval), ImageLabel (val), u5 (ref)
                ContentProvider:PreloadAsync(
                    {ImageLabel},
                    function(a1, a2) -- Line: 37; upvalues: u5 (upval)
                        u5 = a2 == Enum.AssetFetchStatus.Success
                    end
                )
            end)

            ImageLabel:Destroy()

            if not success or not u5 then
                return
            end

            if u16.loaded and not u20 then
                return
            end

            u16.backup = 420

            for i, j in u16.targets do
                if i.Parent and i.Image == u16[1] then
                    draw(i, j)
                end
            end
        end)
    end)

    task.delay(
        4,
        function() -- Line: 105; upvalues: i5 (val), ContentProvider (val), draw (val)
            if not i5.loaded then
                local u2 = i5

                if u2.requested then
                    return
                end

                u2.requested = true
                local spawn = task.spawn
                local u6 = nil

                spawn(function() -- Line: 48; upvalues: u2 (val), ContentProvider (upval), u6 (val), draw (upval)
                    local thumb = u2.thumb
                    local ImageLabel = Instance.new("ImageLabel")
                    ImageLabel.Image = thumb
                    local u5 = false
                    local success = pcall(function()
                        -- Line: 36
                        -- upvalues: ContentProvider (upval), ImageLabel (val), u5 (ref)
                        ContentProvider:PreloadAsync(
                            {ImageLabel},
                            function(a1, a2) -- Line: 37; upvalues: u5 (upval)
                                u5 = a2 == Enum.AssetFetchStatus.Success
                            end
                        )
                    end)

                    ImageLabel:Destroy()

                    if not success or not u5 then
                        return
                    end

                    if u2.loaded and not u6 then
                        return
                    end

                    u2.backup = 420

                    for i, j in u2.targets do
                        if i.Parent and i.Image == u2[1] then
                            draw(i, j)
                        end
                    end
                end)
            end
        end
    )
end

return v10