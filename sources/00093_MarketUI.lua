-- Instance: Players.NebulaHub_041.PlayerScripts.LS_HomeClient.MarketUI
-- Class: ModuleScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.LS_HomeClient.MarketUI
-- Decompile time: 20.90 ms

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local SandsClose = require(game.ReplicatedStorage.RobRushUI:WaitForChild("SandsClose"))
local SandsMenus = require(game.ReplicatedStorage.RobRushUI:WaitForChild("SandsMenus"))
local LocalPlayer = Players.LocalPlayer

return {
    new = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 11
        -- upvalues: LocalPlayer (val), SandsMenus (val), SandsClose (val), TweenService (val), HttpService (val)
        -- upvalues: UserInputService (val), GuiService (val)
        local v1
        local u7 = {}
        u7.panel = Color3.fromRGB(27, 29, 28)
        u7.cell = Color3.fromRGB(47, 49, 44)
        u7.edge = Color3.fromRGB(88, 91, 78)
        u7.text = a4.palette.White
        u7.soft = Color3.fromRGB(191, 192, 175)
        u7.lime = a4.palette.Main
        u7.gold = a4.palette.Second
        u7.error = Color3.fromRGB(255, 145, 124)

        local function new(a1, a2, a3, a4) -- Line: 13
            local v1 = Instance.new(a1)
            v1.Name = a2

            for i, j in a4 do
                v1[i] = j
            end

            v1.Parent = a3

            return v1
        end

        local function frame(a1, a2, a3) -- Line: 18
            local v1 = Instance.new("Frame")
            v1.Name = a1

            for i, j in {BorderSizePixel = 0, BackgroundColor3 = a3} do
                v1[i] = j
            end

            v1.Parent = a2

            return v1
        end

        local function text(a1, a2, a3, a4_2, a5, a6) -- Line: 21; upvalues: a4 (val), u7 (val)
            local v1 = {
                BackgroundTransparency = 1,
                Text = a3,
                TextSize = a4_2,
                FontFace = a5 or a4.fonts.A,
                TextColor3 = a6 or u7.text,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
            local v2 = Instance.new("TextLabel")
            v2.Name = a1

            for i, j in v1 do
                v2[i] = j
            end

            v2.Parent = a2

            return v2
        end

        local function button(a1, a2, a3) -- Line: 24; upvalues: a4 (val), u7 (val)
            local v1 = {
                TextSize = 15,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Selectable = true,
                Text = a3,
                FontFace = a4.fonts.B,
                TextColor3 = u7.text,
                BackgroundColor3 = u7.cell,
            }
            local v2 = Instance.new("TextButton")
            v2.Name = a1

            for i, j in v1 do
                v2[i] = j
            end

            v2.Parent = a2

            return v2
        end

        local function box(a1, a2, a3, a4, a5) -- Line: 27
            a1.Position = UDim2.fromOffset(math.round(a2), (math.round(a3)))
            a1.Size = UDim2.fromOffset(math.max(0, (math.round(a4))), (math.max(0, (math.round(a5)))))
        end

        local function money(a1) -- Line: 31; upvalues: a4 (val)
            return "$" .. a4.number(a1)
        end

        local function total() -- Line: 32; upvalues: LocalPlayer (upval)
            return (LocalPlayer:GetAttribute("RRCash") or 0) + (LocalPlayer:GetAttribute("RRDirtyCash") or 0)
        end

        local v2 = {BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(11, 14, 16)}
        local u55 = Instance.new("Frame")
        u55.Name = "BlackMarket"

        for i, j in v2 do
            u55[i] = j
        end

        u55.Parent = a1
        u55.Size = UDim2.fromScale(1, 1)
        u55.BackgroundTransparency = 0.2
        u55.Visible = false
        u55.Active = true

        SandsMenus.bindBackdrop(u55)

        local v3 = {BorderSizePixel = 0, BackgroundColor3 = u7.panel}
        local u86 = Instance.new("Frame")
        u86.Name = "Terminal"

        for k, n in v3 do
            u86[k] = n
        end

        u86.Parent = u55
        u86.AnchorPoint = Vector2.new(0.5, 0.5)
        u86.Position = UDim2.fromScale(0.5, 0.5)

        a5.edge(u86, u7.edge, 0.06)

        local v4 = {BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(36, 40, 35)}
        local u124 = Instance.new("Frame")
        u124.Name = "Header"

        for m, i5 in v4 do
            u124[m] = i5
        end

        u124.Parent = u86
        local u142 = a5.icon(u124, "laptop")
        local u152 = text("Heading", u124, "Black Market", 28, a4.fonts.Bi)
        local u162 = text("Balance", u124, "", 17, a4.fonts.B, u7.lime)
        u162.TextXAlignment = Enum.TextXAlignment.Right
        local u169 = button("Close", u124, "")

        SandsClose.attach(u169)
        u169.Activated:Connect(a7)

        local v5 = {BorderSizePixel = 0, BackgroundColor3 = u7.edge}
        local u185 = Instance.new("Frame")
        u185.Name = "Accent"

        for i6, i7 in v5 do
            u185[i6] = i7
        end

        u185.Parent = u86
        local v6 = {BorderSizePixel = 0, BackgroundColor3 = u7.lime}
        local v7 = Instance.new("Frame")
        v7.Name = "LSOpeningRule"

        for i8, i9 in v6 do
            v7[i8] = i9
        end

        v7.Parent = u185
        v7.Size = UDim2.fromScale(1, 1)
        v6 = {BorderSizePixel = 0, BackgroundColor3 = u7.panel}
        local u229 = Instance.new("Frame")
        u229.Name = "Categories"

        for i10, i11 in v6 do
            u229[i10] = i11
        end

        u229.Parent = u86
        local v8 = {BorderSizePixel = 0, BackgroundColor3 = u7.panel}
        local u249 = Instance.new("Frame")
        u249.Name = "Departments"

        for i12, i13 in v8 do
            u249[i12] = i13
        end

        u249.Parent = u86
        v8 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 6,
            Selectable = false,
            ScrollBarImageColor3 = u7.soft,
            CanvasSize = UDim2.new(),
            ScrollingDirection = Enum.ScrollingDirection.Y,
        }
        local u272 = Instance.new("ScrollingFrame")
        u272.Name = "Catalog"

        for i14, i15 in v8 do
            u272[i14] = i15
        end

        u272.Parent = u86
        local v9 = {BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(34, 37, 32)}
        local u295 = Instance.new("Frame")
        u295.Name = "Status"

        for i16, i17 in v9 do
            u295[i16] = i17
        end

        u295.Parent = u86
        local u320 = text("Message", u295, "", 16, a4.fonts.A, u7.soft)
        u320.TextWrapped = true
        local u322 = 1
        local u323 = 1
        local u324 = false
        local u325 = nil
        local u326 = nil
        local u327 = nil
        local u328 = nil
        local u329 = {}
        local u330 = {}
        local u331 = {}
        local u332 = {}
        local u333 = nil
        local u334 = nil

        local function message(a1, a2) -- Line: 57; upvalues: u328 (ref), u320 (val), u7 (val)
            u328 = os.clock()
            u320.Text = a1
            u320.TextColor3 = a2 or u7.soft
        end

        local function ownedSet(a1) -- Line: 61; upvalues: LocalPlayer (upval)
            local v1 = {}

            for i in string.gmatch(LocalPlayer:GetAttribute(a1) or "", "[^,]+") do
                v1[i] = true
            end

            return v1
        end

        local function decorations(a1) -- Line: 66; upvalues: a5 (val), u7 (val), TweenService (upval)
            local u7_2 = a5.edge(a1, u7.edge, 0.24)

            local function focus(a1_2) -- Line: 68; upvalues: a1 (val), TweenService (upval), u7_2 (val), u7 (upval)
                if not a1.Parent then
                    return
                end

                local v1 = TweenService
                local v2 = TweenInfo.new(0.117)
                local v3 = {}
                local lime = a1_2 and u7.lime or u7.edge
                v3.Color = lime
                v3.Transparency = if not a1_2 then 0.24 else 0

                v1:Create(u7_2, v2, v3):Play()
            end

            a1.MouseEnter:Connect(function() -- Line: 72; upvalues: focus (val)
                focus(true)
            end)

            a1.MouseLeave:Connect(function() -- Line: 72; upvalues: focus (val)
                focus(false)
            end)

            a1.SelectionGained:Connect(function() -- Line: 73; upvalues: focus (val)
                focus(true)
            end)

            a1.SelectionLost:Connect(function() -- Line: 73; upvalues: focus (val)
                focus(false)
            end)
        end

        local function clearPane(a1) -- Line: 75
            for i, j in a1:GetChildren() do
                j:Destroy()
            end
        end

        local function artFor(a1) -- Line: 78
            if a1.kind == "car" then
                return "car"
            end

            if a1.id:find("wall", 1, true) then
                return "fence"
            end

            if a1.id:find("workbench", 1, true) then
                return "counter"
            end

            if a1.id:find("collection", 1, true) then
                return "jewels"
            end

            if a1.id:find("garage", 1, true) then
                return "garage"
            end

            if a1.id:find("workshop", 1, true) then
                return "workshop"
            end

            if a1.id:find("storage", 1, true) then
                return "crate"
            end

            if a1.id:find("plan", 1, true) then
                return "plan"
            end

            if a1.id:find("key", 1, true) then
                return "keys"
            end

            return "pouch"
        end

        local function itemIcon(a1, a2) -- Line: 90; upvalues: a3 (val), a5 (val), artFor (val)
            local v1 = false

            if a2.kind == "item" then
                v1 = a3.ITEMS[a2.id]
            end

            if v1 and v1.rect then
                local rect = v1.rect
                local v2 = {BackgroundTransparency = 1}
                local sheet = v1.sheet or a3.ICONS
                v2.Image = sheet
                v2.ImageRectOffset = Vector2.new(rect[1], rect[2])
                v2.ImageRectSize = Vector2.new(rect[3], rect[4])
                v2.ScaleType = Enum.ScaleType.Fit
                local v3 = Instance.new("ImageLabel")
                v3.Name = "Merchandise"

                for i, j in v2 do
                    v3[i] = j
                end

                v3.Parent = a1

                return v3
            end

            return a5.icon(a1, (artFor(a2)))
        end

        local function activate(a1)
            -- Line: 98
            -- upvalues: u325 (ref), u7 (val), u328 (ref), u320 (val), a2 (val), u326 (ref), u327 (ref), a4 (val)
            -- upvalues: HttpService (upval), a6 (val)
            local gold_4, key_2, soft_7, v1, v2, v3
            local entry = a1.entry

            if u325 then
                local gold = u7.gold
                u328 = os.clock()
                u320.Text = "Waiting for the previous order…"
                u320.TextColor3 = gold or u7.soft

                return
            end

            if a1.state == "tier" then
                v1 = "Upgrade your home to "
                    .. a2.TIERS[a1.tier].name .. " to buy " .. entry.name .. "."
                local gold_2 = u7.gold
                u328 = os.clock()
                u320.Text = v1
                u320.TextColor3 = gold_2 or u7.soft

                return
            end

            if a1.state == "owned" then
                v1 = "You already own " .. entry.name .. "."
                local soft_3 = u7.soft
                u328 = os.clock()
                u320.Text = v1
                u320.TextColor3 = soft_3 or u7.soft

                return
            end

            v1 = if a1.state ~= "locked" then "buy" else "unlock"

            if v1 ~= "unlock" then
                if v1 == "buy" and entry.barter then
                    if u326 == a1.key then
                        v2 = os.clock() - u327

                        if not (v2 > 5) then
                            u326 = nil
                            u325 = {
                                id = HttpService:GenerateGUID(false),
                                key = a1.key,
                                action = v1,
                            }
                            v2 = "Processing " .. entry.name .. "…"
                            soft_7 = u7.soft
                            u328 = os.clock()
                            u320.Text = v2
                            u320.TextColor3 = soft_7 or u7.soft

                            a6:FireServer(v1, a1.key, u325.id)

                            return
                        end
                    end

                    key_2 = a1.key
                    v3 = os.clock()
                    u326 = key_2
                    u327 = v3
                    v2 = "Trade "
                        .. entry.give .. " for " .. entry.name .. "? Select it again to confirm."
                    gold_4 = u7.gold
                    u328 = os.clock()
                    u320.Text = v2
                    u320.TextColor3 = gold_4 or u7.soft

                    return
                end

                u326 = nil
                u325 = {id = HttpService:GenerateGUID(false), key = a1.key, action = v1}
                v2 = "Processing " .. entry.name .. "…"
                soft_7 = u7.soft
                u328 = os.clock()
                u320.Text = v2
                u320.TextColor3 = soft_7 or u7.soft

                a6:FireServer(v1, a1.key, u325.id)

                return
            end

            if u326 == a1.key then
                v2 = os.clock() - u327

                if not (v2 > 5) then
                    if v1 == "buy" and entry.barter then
                        if u326 == a1.key then
                            v2 = os.clock() - u327

                            if not (v2 > 5) then
                                u326 = nil
                                u325 = {
                                    id = HttpService:GenerateGUID(false),
                                    key = a1.key,
                                    action = v1,
                                }
                                v2 = "Processing " .. entry.name .. "…"
                                soft_7 = u7.soft
                                u328 = os.clock()
                                u320.Text = v2
                                u320.TextColor3 = soft_7 or u7.soft

                                a6:FireServer(v1, a1.key, u325.id)

                                return
                            end
                        end

                        key_2 = a1.key
                        v3 = os.clock()
                        u326 = key_2
                        u327 = v3
                        v2 = "Trade "
                            .. entry.give
                                .. " for " .. entry.name .. "? Select it again to confirm."
                        gold_4 = u7.gold
                        u328 = os.clock()
                        u320.Text = v2
                        u320.TextColor3 = gold_4 or u7.soft

                        return
                    end

                    u326 = nil
                    u325 = {id = HttpService:GenerateGUID(false), key = a1.key, action = v1}
                    v2 = "Processing " .. entry.name .. "…"
                    soft_7 = u7.soft
                    u328 = os.clock()
                    u320.Text = v2
                    u320.TextColor3 = soft_7 or u7.soft

                    a6:FireServer(v1, a1.key, u325.id)

                    return
                end
            end

            local key = a1.key
            v3 = os.clock()
            u326 = key
            u327 = v3
            v2 = "Unlock "
                .. entry.name
                    .. " for " .. ("$" .. a4.number(a1.cost)) .. "? Select it again to confirm."
            local gold_3 = u7.gold
            u328 = os.clock()
            u320.Text = v2
            u320.TextColor3 = gold_3 or u7.soft
        end

        local function showDesc(a1) -- Line: 120; upvalues: u325 (ref), u326 (ref), u328 (ref), u320 (val), u7 (val)
            if not u325 and not u326 then
                if u328 and os.clock() - u328 < 4 then
                    return
                end

                local desc = a1.entry.desc or a1.entry.name
                u320.Text = desc
                u320.TextColor3 = u7.soft
            end
        end

        local function addEntry(a1, a2_2, a3_2)
            -- Line: 124
            -- upvalues: a2 (val), button (val), u272 (val), a4 (val), u7 (val), a3 (val), text (val), itemIcon (val)
            -- upvalues: decorations (val), activate (val), u325 (ref), u326 (ref), u328 (ref), u320 (val), u329 (val)
            local v1 = a2.entry(a1)

            if not v1 then
                return
            end

            local v2 = button("Item_" .. a1, u272, "")
            local edge = a4.rarity[v1.rarity] or u7.edge
            local v3 = Instance.new("Frame")
            v3.Name = "Rarity"

            for i, j in {BorderSizePixel = 0, BackgroundColor3 = edge} do
                v3[i] = j
            end

            v3.Parent = v2
            local v4 = false

            if v1.kind == "item" then
                v4 = a3.ITEMS[v1.id]
            end

            v4 = text("ItemName", v2, if not v4 or not v4.stack then v1.name else if not (1 < (v4.lot or 1)) then v1.name else v1.name .. " ×" .. v4.lot, 15, a4.fonts.B)
            v4.TextWrapped = true
            v4.TextTruncate = Enum.TextTruncate.AtEnd
            local v5 = text("Action", v2, "", 14, a4.fonts.B, u7.lime)
            local u85 = {
                entry = v1,
                key = a1,
                tier = a2_2,
                basic = a3_2,
                button = v2,
            }
            u85.icon = itemIcon(v2, v1)
            u85.name = v4
            u85.line = v3
            u85.price = v5

            decorations(v2)

            v2.Activated:Connect(function() -- Line: 134; upvalues: activate (upval), u85 (val)
                activate(u85)
            end)

            v2.MouseEnter:Connect(function()
                -- Line: 135
                -- upvalues: u85 (val), u325 (upval), u326 (upval), u328 (upval), u320 (upval), u7 (upval)
                local v1 = u85

                if not u325 and not u326 then
                    if u328 and os.clock() - u328 < 4 then
                        return
                    end

                    local v2 = u320
                    local desc = v1.entry.desc or v1.entry.name
                    v2.Text = desc
                    u320.TextColor3 = u7.soft
                end
            end)

            v2.SelectionGained:Connect(function()
                -- Line: 135
                -- upvalues: u85 (val), u325 (upval), u326 (upval), u328 (upval), u320 (upval), u7 (upval)
                local v1 = u85

                if not u325 and not u326 then
                    if u328 and os.clock() - u328 < 4 then
                        return
                    end

                    local v2 = u320
                    local desc = v1.entry.desc or v1.entry.name
                    v2.Text = desc
                    u320.TextColor3 = u7.soft
                end
            end)

            table.insert(u329, u85)

            return u85
        end

        local function buildGrid()
            -- Line: 138
            -- upvalues: u272 (val), u329 (val), u330 (val), u326 (ref), a2 (val), u322 (ref), u323 (ref)
            -- upvalues: addEntry (val), text (val), a4 (val), u7 (val)
            local title, v1, v2, v3, v4, v5, v6

            for i, j in u272:GetChildren() do
                j:Destroy()
            end

            table.clear(u329)
            table.clear(u330)

            u272.CanvasPosition = Vector2.zero
            u326 = nil
            local v7 = a2.TABS[u322].sides[u323]

            for k = 0, 3 do
                v4 = {items = {}}
                v5 = nil
                v6 = nil

                for n, m in v7.items, v5, v6 do
                    if m[2] == k then
                        v2 = m[1]
                        v3 = m[3] == true
                        v1 = addEntry(v2, k, v3)

                        if v1 then
                            table.insert(v4.items, v1)
                        end
                    end
                end

                if #v4.items > 0 then
                    title = v7.title or a2.TIER_TITLES[k]
                    v4.title = text("Level" .. k, u272, title, 14, a4.fonts.B, u7.soft)

                    table.insert(u330, v4)
                end
            end
        end

        local function buildSides()
            -- Line: 156
            -- upvalues: u249 (val), u332 (val), a2 (val), u322 (ref), button (val), decorations (val), u323 (ref)
            -- upvalues: buildGrid (val), u334 (ref), u333 (ref)
            local v1

            for i, j in u249:GetChildren() do
                j:Destroy()
            end

            table.clear(u332)

            for k, n in a2.TABS[u322].sides do
                v1 = button("Department" .. k, u249, n.name)
                decorations(v1)

                u332[k] = v1
                v1.Activated:Connect(function()
                    -- Line: 160
                    -- upvalues: u323 (upval), k (val), buildGrid (upval), u334 (upval), u333 (upval)
                    if u323 == k then
                        return
                    end

                    u323 = k
                    buildGrid()
                    u334()
                    u333()
                end)
            end
        end

        for i18, i19 in a2.TABS do
            v1 = button("Category" .. i18, u229, i19.name)
            decorations(v1)

            u331[i18] = v1
            v1.Activated:Connect(function()
                -- Line: 165
                -- upvalues: u322 (ref), i18 (val), u323 (ref), buildSides (val), buildGrid (val), u334 (ref)
                -- upvalues: u333 (ref)
                if u322 == i18 then
                    return
                end

                u322 = i18
                u323 = 1

                buildSides()
                buildGrid()
                u334()
                u333()
            end)
        end

        local u366 = #a2.TABS + 1
        local u398 = nil
        local success, err = pcall(function() -- Line: 171
            return nil
        end)

        if success and type(err) == "table" and err.pane then
            local v10 = button("Category" .. u366, u229, "Skill Points")
            decorations(v10)

            u331[u366] = v10
            u398 = err.pane(
                u86,
                {fonts = a4.fonts, colors = u7}
            )

            v10.Activated:Connect(function() -- Line: 175; upvalues: u322 (ref), u366 (val), u334 (ref), u333 (ref)
                if u322 == u366 then
                    return
                end

                u322 = u366
                u334()
                u333()
            end)
        end

        function u334()
            -- Line: 178
            -- upvalues: u55 (val), u324 (ref), UserInputService (upval), u86 (val), u124 (val), u185 (val), u142 (val)
            -- upvalues: u169 (val), u152 (val), u162 (val), u229 (val), u249 (val), u331 (val), u332 (val), u272 (val)
            -- upvalues: u398 (ref), u322 (ref), u366 (val), u295 (val), u320 (val), u330 (val)
            local AbsoluteSize = u55.AbsoluteSize

            if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
                local TouchEnabled_2, button, fromOffset_41, fromOffset_42, icon, icon_2, line, name, name_2, price,
                    price_2, title, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
                u324 = AbsoluteSize.X < 650
                local v18 = AbsoluteSize.Y < 510
                local TouchEnabled = UserInputService.TouchEnabled

                if TouchEnabled then
                    TouchEnabled = false

                    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                        TouchEnabled = AbsoluteSize.Y < 380
                    end
                end

                local v19 = TouchEnabled and AbsoluteSize.Y < 300
                local v20 = math.min(1100, AbsoluteSize.X - (if not u324 then 36 else 12))
                local v21 = math.min(740, AbsoluteSize.Y - (if not v18 then 20 else 8))
                u86.Size = UDim2.fromOffset(v20, v21)
                u124.Position = UDim2.fromOffset(0, 0)
                u124.Size = UDim2.fromOffset(math.max(0, (math.round(v20))), (math.max(0, (math.round(if u324 then 54 else if not v18 then 66 else 54)))))
                u185.Position = UDim2.fromOffset(0, (math.round(v16 - 2)))
                u185.Size = UDim2.fromOffset(math.max(0, (math.round(v20))), 2)
                local v22 = (v16 - (if u324 then 30 else if not v18 then 42 else 30)) / 2
                u142.Position = UDim2.fromOffset(math.round(if not u324 then 20 else 9), (math.round(v22)))
                u142.Size = UDim2.fromOffset(math.max(0, (math.round(v17))), (math.max(0, (math.round(v17)))))
                v22 = v20 - v1 - 44
                local v23 = (v16 - 44) / 2
                u169.Position = UDim2.fromOffset(math.round(v22), (math.round(v23)))
                u169.Size = UDim2.fromOffset(44, 44)
                u152.TextSize = if not u324 then 28 else 19
                u162.TextSize = if not u324 then 17 else 13
                local v24 = v1 + v17 + 10
                v17 = v20 - v1 - 44 - v24 - 12
                u142.Visible = not v19
                v22 = math.min(160, (math.floor((v20 - v1 * 2 - 44 - 8) * 0.38)))

                if v19 then
                    u152.TextSize = 18
                    u162.TextSize = 13
                    u162.TextXAlignment = Enum.TextXAlignment.Left
                    u152.Position = UDim2.fromOffset(math.round(v1), 3)
                    u152.Size = UDim2.fromOffset(math.max(0, (math.round(v22))), 27)
                    u162.Position = UDim2.fromOffset(math.round(v1), 30)
                    u162.Size = UDim2.fromOffset(math.max(0, (math.round(v22))), 19)
                elseif not (v20 < 460) then
                    v23 = math.clamp(v20 * 0.23, 100, 190)
                    u162.TextXAlignment = Enum.TextXAlignment.Right
                    u162.Position = UDim2.fromOffset(math.round(v20 - v1 - 44 - v23 - 10), 0)
                    u162.Size = UDim2.fromOffset(math.max(0, (math.round(v23))), (math.max(0, (math.round(v16)))))
                    v3 = v17 - v23 - 8
                    u152.Position = UDim2.fromOffset(math.round(v24), 0)
                    u152.Size = UDim2.fromOffset(math.max(0, (math.round(v3))), (math.max(0, (math.round(v16)))))
                else
                    u162.TextXAlignment = Enum.TextXAlignment.Left
                    u152.Position = UDim2.fromOffset(math.round(v24), 3)
                    u152.Size = UDim2.fromOffset(math.max(0, (math.round(v17))), 27)
                    u162.Position = UDim2.fromOffset(math.round(v24), 30)
                    u162.Size = UDim2.fromOffset(math.max(0, (math.round(v17))), 19)
                end

                v24 = if not u324 then 8 else 5
                v17 = v20 - 2 * v1
                v23 = if not UserInputService.TouchEnabled then if not v18 then 38 else 34 else 44
                local v25 = v16 + (if not TouchEnabled then 8 else 4)
                u229.Position = UDim2.fromOffset(math.round(v1), (math.round(v25)))
                u229.Size = UDim2.fromOffset(math.max(0, (math.round(v17))), (math.max(0, (math.round(v23)))))
                v25 = v16 + v23 + 2 * v2
                u249.Position = UDim2.fromOffset(math.round(v1), (math.round(v25)))
                u249.Size = UDim2.fromOffset(math.max(0, (math.round(v17))), (math.max(0, (math.round(v23)))))
                v3 = {}
                v3[1] = u331
                v3[2] = u332
                v25 = nil
                local v26 = nil

                for i, j in v3, v25, v26 do
                    v2 = (v17 - (#j - 1) * v24) / #j
                    v6 = nil
                    v7 = nil

                    for k, n in j, v6, v7 do
                        v11 = (k - 1) * (v2 + v24)
                        fromOffset_41 = UDim2.fromOffset
                        v12 = math.round(v11)
                        n.Position = fromOffset_41(v12, 0)
                        fromOffset_42 = UDim2.fromOffset
                        v12 = math.max(0, (math.round(v2)))
                        v15 = math.round(v23)
                        n.Size = fromOffset_42(v12, (math.max(0, v15)))
                        n.TextSize = if not u324 then 15 else 13
                        TouchEnabled_2 = UserInputService.TouchEnabled

                        if TouchEnabled_2 then
                            TouchEnabled_2 = false

                            if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                                TouchEnabled_2 = u324
                            end
                        end

                        n.TextWrapped = TouchEnabled_2
                    end
                end

                v25 = v16 + 2 * v23
                v3 = v25 + (if not TouchEnabled then 25 else 12)
                v26 = v21 - v3
                v18 = v26
                    - (if not v19 then
                        (if not v18 then if not u324 then 45 else 50 else 38)
                            + (if not TouchEnabled then 9 else 4)
                    else
                        4)
                u272.Position = UDim2.fromOffset(math.round(v1), (math.round(v3)))
                u272.Size = UDim2.fromOffset(math.max(0, (math.round(v17))), (math.max(0, (math.round(v18)))))
                v3 = false

                if u398 ~= nil then
                    v3 = u322 == u366
                end

                u249.Visible = not v3
                u272.Visible = not v3

                if u398 then
                    u398.frame.Visible = v3

                    if v3 then
                        u398.layout(v1, v16 + v23 + 16, v17, v21 - (v16 + v23 + 16) - v25 - 9)
                    end
                end

                if not v19 then
                    u295.Position = UDim2.fromOffset(0, (math.round(v21 - v25)))
                    u295.Size = UDim2.fromOffset(math.max(0, (math.round(v20))), (math.max(0, (math.round(v25)))))
                    v4 = v25 - 6
                    u320.Position = UDim2.fromOffset(math.round(v1), 3)
                    u320.Size = UDim2.fromOffset(math.max(0, (math.round(v17))), (math.max(0, (math.round(v4)))))
                    u320.TextSize = if not u324 then 16 else 14
                else
                    v3 = v1 + v22 + 4
                    v23 = v20 - v1 - 44 - v3 - 4
                    v4 = v16 - 5
                    u295.Position = UDim2.fromOffset(math.round(v3), 2)
                    u295.Size = UDim2.fromOffset(math.max(0, (math.round(v23))), (math.max(0, (math.round(v4)))))
                    v4 = v23 - 8
                    v5 = v16 - 7
                    u320.Position = UDim2.fromOffset(4, 1)
                    u320.Size = UDim2.fromOffset(math.max(0, (math.round(v4))), (math.max(0, (math.round(v5)))))
                    u320.TextSize = 13
                end

                v25 = v17 - 10
                v22 = TouchEnabled and v18 < (if not u324 then 155 else 141)
                v17 = math.max(1, (math.floor((v25 + v24) / (if not v22 then if not u324 then 199 else 155 else 200))))
                v16 = (v25 - (v17 - 1) * v24) / v17
                v21 = v22 and math.clamp(v18 - 20, 54, 96) or (if not u324 then 128 else 114)
                v20 = 0
                v4 = nil
                v5 = nil

                for m, i5 in u330, v4, v5 do
                    title = i5.title
                    v10 = (if not v22 then 27 else 20) - 2
                    title.Position = UDim2.fromOffset(1, (math.round(v20)))
                    title.Size = UDim2.fromOffset(math.max(0, (math.round(v25))), (math.max(0, (math.round(v10)))))
                    v20 = v20 + v19
                    v9 = nil
                    v10 = nil

                    for i6, i7 in i5.items, v9, v10 do
                        v19 = (i6 - 1) % v17 * (v16 + v24)
                        v8 = v20 + (math.floor((i6 - 1) / v17)) * (v21 + v24)
                        button = i7.button
                        button.Position = UDim2.fromOffset(math.round(v19), (math.round(v8)))
                        button.Size = UDim2.fromOffset(math.max(0, (math.round(v16))), (math.max(0, (math.round(v21)))))

                        if not v22 then
                            v8 = v21 - 67
                            icon_2 = i7.icon
                            v13 = v16 - 20
                            icon_2.Position = UDim2.fromOffset(10, 5)
                            icon_2.Size = UDim2.fromOffset(math.max(0, (math.round(v13))), (math.max(0, (math.round(v8)))))
                            name_2 = i7.name
                            v13 = v8 + 8
                            v14 = v16 - 20
                            name_2.Position = UDim2.fromOffset(10, (math.round(v13)))
                            name_2.Size = UDim2.fromOffset(math.max(0, (math.round(v14))), 32)
                            v13 = if not u324 then 15 else 13
                            i7.name.TextSize = v13
                            price_2 = i7.price
                            v13 = v21 - 25
                            v14 = v16 - 20
                            price_2.Position = UDim2.fromOffset(10, (math.round(v13)))
                            price_2.Size = UDim2.fromOffset(math.max(0, (math.round(v14))), 20)
                            v13 = if not u324 then 14 else 13
                            i7.price.TextSize = v13
                        else
                            v19 = math.min(54, v21 - 25)
                            icon = i7.icon
                            v13 = v21 - 25
                            icon.Position = UDim2.fromOffset(6, 2)
                            icon.Size = UDim2.fromOffset(math.max(0, (math.round(v19))), (math.max(0, (math.round(v13)))))
                            name = i7.name
                            v13 = v19 + 12
                            v14 = v16 - v19 - 18
                            v15 = v21 - 24
                            name.Position = UDim2.fromOffset(math.round(v13), 1)
                            name.Size = UDim2.fromOffset(math.max(0, (math.round(v14))), (math.max(0, (math.round(v15)))))
                            i7.name.TextSize = 13
                            price = i7.price
                            v13 = v21 - 23
                            v14 = v16 - 16
                            price.Position = UDim2.fromOffset(8, (math.round(v13)))
                            price.Size = UDim2.fromOffset(math.max(0, (math.round(v14))), 20)
                            i7.price.TextSize = 13
                        end

                        line = i7.line
                        line.Position = UDim2.fromOffset(0, (math.round(v21 - 2)))
                        line.Size = UDim2.fromOffset(math.max(0, (math.round(v16))), 2)
                    end

                    v20 = v20 + ((math.ceil(#i5.items / v17)) * (v21 + v24) + 6)
                end

                u272.CanvasSize = UDim2.fromOffset(0, v20)
            end
        end

        function u333()
            -- Line: 266
            -- upvalues: LocalPlayer (upval), a2 (val), ownedSet (val), u331 (val), u322 (ref), u7 (val), u332 (val)
            -- upvalues: u323 (ref), u329 (val), a4 (val), u162 (val), u398 (ref), u366 (val)
            local entry, lime, lime_2, lime_3, panel, price, price_3, v1, v2
            local v3 = #a2.TIERS
            local v4 = math.clamp(LocalPlayer:GetAttribute("LSTier") or 1, 1, v3)
            local v5 = ownedSet("LSCars")

            ownedSet("LSMods")

            v3 = ownedSet("LSPlans")
            local v6 = ownedSet("LSCollMods")
            local LSUnlocks = ownedSet("LSUnlocks")
            local v7 = LocalPlayer:GetAttribute("LSWall")
            local v8 = nil
            local v9 = nil

            for i, j in u331, v8, v9 do
                lime_3 = not (i ~= u322) and u7.lime or u7.cell
                j.BackgroundColor3 = lime_3
                panel = not (i ~= u322) and u7.panel or u7.text
                j.TextColor3 = panel
            end

            v8 = nil
            v9 = nil

            for k, n in u332, v8, v9 do
                lime_2 = not (k ~= u323) and u7.lime or u7.soft
                n.TextColor3 = lime_2
            end

            v8 = nil
            v9 = nil

            for m, i5 in u329, v8, v9 do
                entry = i5.entry

                if entry.kind ~= "car" then
                    v1 = false

                    if entry.kind == "home" then
                        v1 = a2.MODULES[entry.id]
                            and not a2.modAdd(LocalPlayer:GetAttribute("LSMods"), entry.id, a2.TIERS[v4].slots)
                            or v3[entry.id]
                                or v6[entry.id] or v7 and entry.id == "plan_" .. v7
                    end
                else
                    v1 = v5[entry.id]

                    if not v1 then
                        v1 = false

                        if entry.kind == "home" then
                            v1 = a2.MODULES[entry.id]
                                and not a2.modAdd(LocalPlayer:GetAttribute("LSMods"), entry.id, a2.TIERS[v4].slots)
                                or v3[entry.id]
                                    or v6[entry.id] or v7 and entry.id == "plan_" .. v7
                        end
                    end
                end

                if entry.kind == "home" then
                    for i6, i7 in a2.TIERS do
                        if i7.plan == entry.id and i6 <= v4 then
                            v1 = true
                        end
                    end
                end

                v2 = if not v1 then
                    if not (v4 < i5.tier) then
                        if i5.basic then
                            "buy"
                        else
                            if not LSUnlocks[i5.key] then "locked" else "buy"
                    else
                        "tier"
                else
                    "owned"
                i5.state = v2
                price = if i5.state ~= "locked" then
                    entry.price
                else
                    a2.unlockCost(i5.key, entry)
                i5.cost = price
                i5.price.Text = if i5.state == "owned" then
                    if not a2.MODULES[entry.id] then "Owned" else "Slots full"
                else
                    if i5.state == "tier" then
                        a2.TIERS[i5.tier].name .. " required"
                    else
                        if i5.state == "locked" then
                            "Unlock  " .. "$" .. a4.number(i5.cost)
                        else
                            if not entry.barter then
                                "Buy  " .. "$" .. a4.number(i5.cost)
                            else
                                entry.label or "Barter"
                price_3 = i5.price
                lime = if i5.state ~= "buy" then
                    if i5.state ~= "locked" then u7.soft else u7.gold
                else
                    u7.lime
                price_3.TextColor3 = lime
                i5.icon.ImageTransparency = if i5.state ~= "tier" then 0 else 0.4
            end

            u162.Text = "$"
                .. a4.number((LocalPlayer:GetAttribute("RRCash") or 0) + (LocalPlayer:GetAttribute("RRDirtyCash") or 0))

            if u398 and u322 == u366 then
                u398.refresh()
            end
        end

        for i20, i21 in {
            "RRCash",
            "RRDirtyCash",
            "LSUnlocks",
            "LSTier",
            "LSMods",
            "LSPlans",
            "LSCollMods",
            "LSCars",
            "LSWall",
        } do
            (LocalPlayer:GetAttributeChangedSignal(i21)):Connect(function()
                -- Line: 301
                -- upvalues: u55 (val), u333 (ref)
                if u55.Visible then
                    u333()
                end
            end)
        end

        ;(u55:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
            -- Line: 303
            -- upvalues: u55 (val), u334 (ref)
            if u55.Visible then
                u334()
            end
        end)

        ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
            -- Line: 304
            -- upvalues: u55 (val), u334 (ref)
            if u55.Visible then
                u334()
            end
        end)

        return {
            root = u55,
            refresh = function()
                -- Line: 287
                -- upvalues: u329 (val), buildSides (val), buildGrid (val), u334 (ref), u333 (ref), a5 (val), u185 (val)
                -- upvalues: u325 (ref), u7 (val), u328 (ref), u320 (val), UserInputService (upval), GuiService (upval)
                -- upvalues: u331 (val), u322 (ref)
                if #u329 == 0 then
                    buildSides()
                    buildGrid()
                end

                u334()
                u333()
                a5.reveal(u185)

                if not u325 then
                    local soft = u7.soft
                    u328 = os.clock()
                    u320.Text = ""
                    u320.TextColor3 = soft or u7.soft
                    u328 = nil
                end

                if UserInputService:GetLastInputType().Name:find("Gamepad") then
                    GuiService.SelectedObject = u331[u322]
                end
            end,
            result = function(a1, a2)
                -- Line: 293
                -- upvalues: u325 (ref), u7 (val), u328 (ref), u320 (val), u333 (ref), u162 (val), a4 (val)
                if u325
                    and a1 == u325.id
                    and type(a2) == "table"
                    and a2.key == u325.key
                    and a2.action == u325.action then
                    u325 = nil
                    local v1 = tostring(a2.message or (if not a2.ok then "Purchase declined." else "Purchase complete."))
                    local lime = a2.ok and u7.lime or u7.error
                    u328 = os.clock()
                    u320.Text = v1
                    u320.TextColor3 = lime or u7.soft

                    u333()

                    if type(a2.balance) == "number" then
                        u162.Text = "$" .. a4.number(a2.balance)
                    end
                end
            end,
        }
    end,
}