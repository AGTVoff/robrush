-- Instance: ReplicatedStorage.RR_StoreView
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_StoreView
-- Decompile time: 30.65 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u35 = LocalPlayer:WaitForChild("PlayerGui")
local RR_StoreCatalog = require(ReplicatedStorage:WaitForChild("RR_StoreCatalog"))
local RR_StoreArt = require(ReplicatedStorage:WaitForChild("RR_StoreArt"))
local RRShopCore = require(ReplicatedStorage:WaitForChild("RRShopCore"))
local Loot = require(ReplicatedStorage.RobRushCharacter.Loot)
local Menus = require(ReplicatedStorage.RobRushCharacter.Menus)
local RRShop = ReplicatedStorage:WaitForChild("RRShop")
local u69 = utf8.char(57346)
local fromRGB = Color3.fromRGB
local u76 = fromRGB(24, 26, 24)
local u82 = fromRGB(36, 39, 35)
local u87 = fromRGB(49, 53, 47)
local u93 = fromRGB(197, 247, 53)
local u99 = fromRGB(249, 247, 235)
local u104 = fromRGB(185, 190, 177)
local GothamBlack = Enum.Font.GothamBlack
local GothamBold = Enum.Font.GothamBold
local GothamMedium = Enum.Font.GothamMedium
local fromOffset = UDim2.fromOffset
local u112 = UDim2.fromScale(1, 1)

local function make(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 23; upvalues: fromOffset (val)
    local v1 = Instance.new(a1)
    v1.Name = a3
    v1.Size = fromOffset(a6, a7)
    v1.Position = fromOffset(a4, a5)
    v1.BorderSizePixel = 0

    if not a8 then
        v1.BackgroundTransparency = 1
    else
        v1.BackgroundColor3 = a8
    end

    v1.Parent = a2

    return v1
end

local function border(a1, a2, a3) -- Line: 33
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = a2
    UIStroke.Thickness = a3 or 1
    UIStroke.Parent = a1

    return UIStroke
end

local function text(a1, a2, a3, a4, a5, a6) -- Line: 41; upvalues: GothamBold (val)
    a1.Text = a2
    a1.TextSize = a3
    a1.TextColor3 = a4
    a1.Font = a5 or GothamBold
    a1.TextXAlignment = a6 and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
    a1.TextYAlignment = Enum.TextYAlignment.Center
    a1.TextWrapped = true

    return a1
end

local function label(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 51
    -- upvalues: fromOffset (val), GothamBold (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a2
    TextLabel.Size = fromOffset(a5, a6)
    TextLabel.Position = fromOffset(a3, a4)
    TextLabel.BorderSizePixel = 0
    TextLabel.BackgroundTransparency = 1
    TextLabel.Parent = a1
    TextLabel.Text = a7
    TextLabel.TextSize = a8
    TextLabel.TextColor3 = a9
    TextLabel.Font = a10 or GothamBold
    TextLabel.TextXAlignment = a11 and Enum.TextXAlignment.Center
        or Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.TextWrapped = true

    return TextLabel
end

local function button(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 54
    -- upvalues: fromOffset (val), GothamBlack (val), GothamBold (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = a2
    TextButton.Size = fromOffset(a5, a6)
    TextButton.Position = fromOffset(a3, a4)
    TextButton.BorderSizePixel = 0

    if not a10 then
        TextButton.BackgroundTransparency = 1
    else
        TextButton.BackgroundColor3 = a10
    end

    TextButton.Parent = a1
    TextButton.Text = a7
    TextButton.TextSize = a8
    TextButton.TextColor3 = a9
    TextButton.Font = GothamBlack or GothamBold
    TextButton.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
    TextButton.TextYAlignment = Enum.TextYAlignment.Center
    TextButton.TextWrapped = true

    TextButton.Activated:Connect(a11)

    return TextButton
end

local function icon(a1, a2, a3, a4, a5) -- Line: 59; upvalues: fromOffset (val), RR_StoreArt (val)
    local v1 = "Art_" .. a2
    local v2 = Instance.new("ImageLabel")
    v2.Name = v1
    v2.Size = fromOffset(a5, a5)
    v2.Position = fromOffset(a3, a4)
    v2.BorderSizePixel = 0
    v2.BackgroundTransparency = 1
    v2.Parent = a1

    RR_StoreArt.apply(v2, a2)

    return v2
end

local function wash(a1, a2) -- Line: 64; upvalues: u82 (val)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, u82),
        ColorSequenceKeypoint.new(0.46, u82),
        (ColorSequenceKeypoint.new(1, u82:Lerp(a2, 0.26))),
    })
    UIGradient.Rotation = -15
    UIGradient.Parent = a1
end

local function scroll(a1, a2, a3, a4, a5) -- Line: 70; upvalues: fromOffset (val), u93 (val)
    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Name = "Offers"
    ScrollingFrame.Size = fromOffset(a4, a5)
    ScrollingFrame.Position = fromOffset(a2, a3)
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.Parent = a1
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    ScrollingFrame.ScrollBarThickness = 4
    ScrollingFrame.ScrollBarImageColor3 = u93
    ScrollingFrame.CanvasSize = fromOffset(0, 0)
    ScrollingFrame.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    ScrollingFrame.Active = true

    return ScrollingFrame
end

local u121 = {"Featured", "Cash", "Bundles", "Passes"}
local u126 = {
    Featured = {"first", "vip", "sergeant", "quick", "commander", "syndicate"},
    Cash = {"c20", "c50", "c100", "c250", "boost"},
}
u126.Bundles = {
    "quick",
    "street",
    "heist",
    "big",
    "first",
    "sergeant",
    "lieutenant",
    "captain",
    (table.unpack(RRShopCore.ITEMS)),
}
u126.Passes = {"vip", "commander", "syndicate", "first"}

local function used(a1) -- Line: 87; upvalues: LocalPlayer (val), RRShopCore (val)
    local Attribute = LocalPlayer:GetAttribute("RRShopPack")

    if a1 == "big" then
        return RRShopCore.hasKey(Attribute, "street") or RRShopCore.hasKey(Attribute, "heist")
    end

    return RRShopCore.KIT[a1] and RRShopCore.hasKey(Attribute, a1)
end

local function owned(a1) -- Line: 92; upvalues: RR_StoreCatalog (val), LocalPlayer (val)
    local attr = RR_StoreCatalog.by[a1].attr
    return attr and LocalPlayer:GetAttribute(attr) == true
end

local function visible(a1) -- Line: 96; upvalues: RR_StoreCatalog (val)
    return RR_StoreCatalog.enabled(a1) and 0 < RR_StoreCatalog.by[a1].id
end

local function remaining() -- Line: 99; upvalues: LocalPlayer (val)
    local v1 = (tonumber((LocalPlayer:GetAttribute("RRShopBoost"))) or 0) - workspace:GetServerTimeNow()

    if v1 > 0 then
        return ("%dh %02dm left"):format(math.floor(v1 / 3600), (math.floor(v1 % 3600 / 60)))
    end
end

local function kitText(a1) -- Line: 103; upvalues: RRShopCore (val), Loot (val)
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in RRShopCore.KITS, v6, v7 do
        if v8 == "big" then
            v3 = {}
            v4 = nil
            v1 = nil

            for k, n in j.items, v4, v1 do
                v2 = Loot.ITEMS[n[1]]
                table.insert(v3, (1 < n[2] and n[2] .. "× " or "") .. (v2 and v2.name or n[1]))
            end

            table.insert(v5, j.title .. "   /   " .. (table.concat(v3, "  ·  ")))
        elseif v8 == j.key then
            v3 = {}
            v4 = nil
            v1 = nil

            for m, i5 in j.items, v4, v1 do
                v2 = Loot.ITEMS[i5[1]]
                table.insert(v3, (1 < i5[2] and i5[2] .. "× " or "") .. (v2 and v2.name or i5[1]))
            end

            table.insert(v5, j.title .. "   /   " .. (table.concat(v3, "  ·  ")))
        end
    end

    return v5
end

return function(a1)
    -- Line: 117
    -- upvalues: u35 (val), fromRGB (val), fromOffset (val), u112 (val), u76 (val), u93 (val), RunService (val)
    -- upvalues: RR_StoreCatalog (val), LocalPlayer (val), used (val), u69 (val), u87 (val), u99 (val), Loot (val)
    -- upvalues: MarketplaceService (val), UserInputService (val), GuiService (val), u121 (val), RRShop (val)
    -- upvalues: GothamBlack (val), GothamBold (val), wash (val), u82 (val), RR_StoreArt (val), GothamMedium (val)
    -- upvalues: u104 (val), kitText (val), u126 (val), Menus (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RRGoldStore"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 76
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Enabled = false
    ScreenGui.Parent = u35
    local v1 = fromRGB(9, 11, 10)
    local v2 = Instance.new("Frame")
    v2.Name = "Shade"
    v2.Size = fromOffset(0, 0)
    v2.Position = fromOffset(0, 0)
    v2.BorderSizePixel = 0

    if not v1 then
        v2.BackgroundTransparency = 1
    else
        v2.BackgroundColor3 = v1
    end

    v2.Parent = ScreenGui
    v2.Size = u112
    v2.BackgroundTransparency = 0.28
    v2.Active = true
    v1 = u76
    local u41 = Instance.new("Frame")
    u41.Name = "Shop"
    u41.Size = fromOffset(0, 0)
    u41.Position = fromOffset(0, 0)
    u41.BorderSizePixel = 0

    if not v1 then
        u41.BackgroundTransparency = 1
    else
        u41.BackgroundColor3 = v1
    end

    u41.Parent = ScreenGui
    u41.AnchorPoint = Vector2.new(0.5, 0.5)
    u41.Position = UDim2.fromScale(0.5, 0.5)
    u41.Active = true
    u41.SelectionGroup = true
    local Stop = Enum.SelectionBehavior.Stop
    local Stop_2 = Enum.SelectionBehavior.Stop
    u41.SelectionBehaviorUp = Stop
    u41.SelectionBehaviorDown = Stop_2
    local Stop_3 = Enum.SelectionBehavior.Stop
    local Stop_4 = Enum.SelectionBehavior.Stop
    u41.SelectionBehaviorLeft = Stop_3
    u41.SelectionBehaviorRight = Stop_4
    v1 = u93
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = v1
    UIStroke.Thickness = 2
    UIStroke.Parent = u41
    local u75 = 1
    local u76_2 = nil
    local u77 = nil
    local u78 = 0
    local u79 = nil
    local u80 = 0
    local u81 = {}
    local u82_2 = {}
    local u83 = {}
    local u84 = 0
    local u98 = RunService:IsStudio()

    if u98 then
        u98 = false

        if game.PlaceId == 0 then
            u98 = workspace:GetAttribute("RRStoreRehearsal") == true
        end
    end

    local u99_2 = nil
    local u100 = nil

    local function price(a1)
        -- Line: 145
        -- upvalues: RR_StoreCatalog (upval), LocalPlayer (upval), used (upval), u81 (val), u69 (upval)
        local attr = RR_StoreCatalog.by[a1].attr

        if attr and LocalPlayer:GetAttribute(attr) == true then
            return "OWNED", false
        end

        if used(a1) then
            return if a1 ~= "big" then "CLAIMED" else "LOCKED", false
        end

        local v1 = u81[a1]

        if v1 == false then
            return "OFF SALE", false
        end

        if not v1 then
            return "…", false
        end

        return u69 .. " " .. v1, true
    end

    local function refresh()
        -- Line: 153
        -- upvalues: ScreenGui (val), u83 (ref), RR_StoreCatalog (upval), LocalPlayer (upval), used (upval), u81 (val)
        -- upvalues: u69 (upval), u93 (upval), u87 (upval), u76 (upval), u99 (upval), u41 (val), Loot (upval)
        local attr, v1, v2, v3, v4

        if not ScreenGui.Enabled then
            return
        end

        local v5 = nil
        local v6 = nil

        for i, j in u83, v5, v6 do
            attr = RR_StoreCatalog.by[i].attr
            v3 = attr and LocalPlayer:GetAttribute(attr) == true

            if v3 then
                v1 = "OWNED"
                v2 = false
            elseif not used(i) then
                v3 = u81[i]

                if v3 == false then
                    v1 = "OFF SALE"
                    v2 = false
                elseif v3 then
                    v1 = u69 .. " " .. v3
                    v2 = true
                else
                    v1 = "…"
                    v2 = false
                end
            else
                v1 = if i ~= "big" then "CLAIMED" else "LOCKED"
                v2 = false
            end

            v4 = if not v2 then "" else if not j:IsA("GuiButton") then "" else "BUY   "
            j.Text = v4 .. v1
            j.BackgroundColor3 = v2 and u93 or u87
            j.TextColor3 = v2 and u76 or u99

            if j:IsA("GuiButton") then
                j.Active = v2
                j.Selectable = v2
            end
        end

        local Balance = u41:FindFirstChild("Balance")

        if Balance then
            Balance.Text = "$" .. Loot.number(tonumber((LocalPlayer:GetAttribute("RRCash"))) or 0)
        end
    end

    local function resolve(a1)
        -- Line: 165
        -- upvalues: u82_2 (val), u81 (val), RR_StoreCatalog (upval), u98 (val), MarketplaceService (upval)
        -- upvalues: refresh (val)
        if not u82_2[a1] and u81[a1] == nil then
            local u7 = RR_StoreCatalog.by[a1]

            if u98 then
                u81[a1] = u7.price
                return
            end

            u82_2[a1] = true
            task.spawn(function()
                -- Line: 170
                -- upvalues: MarketplaceService (upval), u7 (val), u81 (upval), a1 (val), u82_2 (upval), refresh (upval)
                local success, err = pcall(function() -- Line: 171; upvalues: MarketplaceService (upval), u7 (upval)
                    local v1 = MarketplaceService
                    local id = u7.id

                    return v1:GetProductInfoAsync(id, u7.pass and Enum.InfoType.GamePass or Enum.InfoType.Product)
                end)

                if not success
                    or not err
                    or not err.IsForSale
                    or type(err.PriceInRobux) ~= "number"
                    or not (0 < err.PriceInRobux) then
                    u81[a1] = false
                    task.delay(
                        30,
                        function() -- Line: 178; upvalues: u81 (upval), a1 (upval)
                            if u81[a1] == false then
                                u81[a1] = nil
                            end
                        end
                    )
                else
                    u81[a1] = err.PriceInRobux
                end

                u82_2[a1] = nil
                refresh()
            end)
        end
    end

    local function selectPad(a1) -- Line: 184; upvalues: UserInputService (upval), GuiService (upval)
        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and a1 then
            GuiService.SelectedObject = a1
        end
    end

    local function switch(a1)
        -- Line: 187
        -- upvalues: ScreenGui (val), u75 (ref), u121 (upval), u76_2 (ref), u77 (ref), u78 (ref), u79 (ref), u99_2 (ref)
        if not ScreenGui.Enabled then
            return
        end

        u75 = (a1 - 1) % #u121 + 1
        u76_2 = nil
        u77 = nil
        u78 = 0
        u79 = nil

        u99_2()
    end

    local function back() -- Line: 193; upvalues: u76_2 (ref), u79 (ref), u99_2 (ref), u100 (ref)
        if not u76_2 then
            u100()
            return
        end

        u76_2 = nil
        u79 = nil

        u99_2()
    end

    local function buy(a1)
        -- Line: 196
        -- upvalues: ScreenGui (val), RR_StoreCatalog (upval), u76_2 (ref), u84 (ref), LocalPlayer (upval), used (upval)
        -- upvalues: u81 (val), u69 (upval), RRShop (upval)
        if ScreenGui.Enabled and RR_StoreCatalog.active() and u76_2 == a1 then
            local v1 = RR_StoreCatalog.enabled(a1) and 0 < RR_StoreCatalog.by[a1].id

            if v1 and not (os.clock() < u84) then
                local v2
                local attr = RR_StoreCatalog.by[a1].attr
                local v3 = attr and LocalPlayer:GetAttribute(attr) == true

                if v3 then
                    v2 = false
                elseif not used(a1) then
                    v3 = u81[a1]

                    if v3 == false then
                        v2 = false
                    elseif v3 then
                        v1 = u69 .. " " .. v3
                        v2 = true
                    else
                        v2 = false
                    end
                else
                    if a1 ~= "big" then end

                    v2 = false
                end

                if not v2 then
                    return
                end

                u84 = os.clock() + 1
                RRShop:FireServer("store", a1)
            end
        end
    end

    local function card(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 203
        -- upvalues: RR_StoreCatalog (upval), u82_2 (val), u81 (val), u98 (val), MarketplaceService (upval)
        -- upvalues: refresh (val), u99 (upval), ScreenGui (val), u78 (ref), u77 (ref), u76_2 (ref), u79 (ref)
        -- upvalues: u99_2 (ref), fromOffset (upval), GothamBlack (upval), GothamBold (upval), wash (upval), u82 (upval)
        -- upvalues: u93 (upval), LocalPlayer (upval), RR_StoreArt (upval), GothamMedium (upval), u83 (ref), u76 (upval)
        local v1, v2
        local u9 = RR_StoreCatalog.by[a2]

        if not u82_2[a2] and u81[a2] == nil then
            local u16 = RR_StoreCatalog.by[a2]

            if not u98 then
                u82_2[a2] = true
                task.spawn(function()
                    -- Line: 170
                    -- upvalues: MarketplaceService (upval), u16 (val), u81 (upval), a2 (val), u82_2 (upval)
                    -- upvalues: refresh (upval)
                    local success, err = pcall(function()
                        -- Line: 171
                        -- upvalues: MarketplaceService (upval), u16 (upval)
                        local v1 = MarketplaceService
                        local id = u16.id

                        return v1:GetProductInfoAsync(id, u16.pass and Enum.InfoType.GamePass or Enum.InfoType.Product)
                    end)

                    if not success
                        or not err
                        or not err.IsForSale
                        or type(err.PriceInRobux) ~= "number"
                        or not (0 < err.PriceInRobux) then
                        u81[a2] = false
                        task.delay(
                            30,
                            function() -- Line: 178; upvalues: u81 (upval), a2 (upval)
                                if u81[a2] == false then
                                    u81[a2] = nil
                                end
                            end
                        )
                    else
                        u81[a2] = err.PriceInRobux
                    end

                    u82_2[a2] = nil
                    refresh()
                end)
            else
                u81[a2] = u16.price
            end
        end

        local v3 = "Offer_" .. a2
        local v4 = u99
        local v5 = Color3.new(1, 1, 1)
        local v6 = Instance.new("TextButton")
        v6.Name = v3
        v6.Size = fromOffset(a5, a6)
        v6.Position = fromOffset(a3, a4)
        v6.BorderSizePixel = 0

        if not v5 then
            v6.BackgroundTransparency = 1
        else
            v6.BackgroundColor3 = v5
        end

        v6.Parent = a1
        local v7 = GothamBlack
        v6.Text = ""
        v6.TextSize = 12
        v6.TextColor3 = v4
        v6.Font = v7 or GothamBold
        v6.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
        v6.TextYAlignment = Enum.TextYAlignment.Center
        v6.TextWrapped = true

        v6.Activated:Connect(function()
            -- Line: 206
            -- upvalues: ScreenGui (upval), a2 (val), RR_StoreCatalog (upval), u78 (upval), a1 (val), u77 (upval)
            -- upvalues: u76_2 (upval), u79 (upval), u99_2 (upval)
            if ScreenGui.Enabled
                and RR_StoreCatalog.enabled(a2)
                and 0 < RR_StoreCatalog.by[a2].id then
                u78 = a1.CanvasPosition.Y
                u77 = a2
                u76_2 = a2
                u79 = nil

                u99_2()
            end
        end)

        v6.AutoButtonColor = false
        wash(v6, u9.color)

        v4, v5 = u82:Lerp(u9.color, 0.35)
        local u98_2 = Instance.new("UIStroke")
        u98_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        u98_2.Color = v4
        u98_2.Thickness = v5 or 1
        u98_2.Parent = v6

        v6.MouseEnter:Connect(function() -- Line: 215; upvalues: u98_2 (val), u93 (upval)
            u98_2.Color = u93
        end)

        v6.MouseLeave:Connect(function() -- Line: 216; upvalues: u98_2 (val), u82 (upval), u9 (val)
            u98_2.Color = u82:Lerp(u9.color, 0.35)
        end)

        local color_2 = u9.color
        local Frame = Instance.new("Frame")
        Frame.Name = "Stripe"
        Frame.Size = fromOffset(4, a6)
        Frame.Position = fromOffset(0, 0)
        Frame.BorderSizePixel = 0

        if not color_2 then
            Frame.BackgroundTransparency = 1
        else
            Frame.BackgroundColor3 = color_2
        end

        Frame.Parent = v6
        v4 = if not a7 then 17 else 12
        v5 = math.floor((math.min(a6 - 14, a5 * 0.39)))
        local u154 = a5 - v5 - v4 - 8
        local tag = if u9.tag ~= "POLICE" then u9.tag else "POLICE BADGES"

        if a2 == "boost" then
            v2 = (tonumber((LocalPlayer:GetAttribute("RRShopBoost"))) or 0) - workspace:GetServerTimeNow()
            v1 = if not (v2 > 0) then
                nil
            else
                ("%dh %02dm left"):format(math.floor(v2 / 3600), (math.floor(v2 % 3600 / 60)))

            if v1 then
                v1 = (tonumber((LocalPlayer:GetAttribute("RRShopBoost"))) or 0)
                    - workspace:GetServerTimeNow()
                tag = if not (v1 > 0) then
                    nil
                else
                    ("%dh %02dm left"):format(math.floor(v1 / 3600), (math.floor(v1 % 3600 / 60)))
            end
        end

        v1 = a5 - v5 - 7
        v2 = math.floor((a6 - v5) / 2)
        local v8 = "Art_" .. a2
        local v9 = Instance.new("ImageLabel")
        v9.Name = v8
        v9.Size = fromOffset(v5, v5)
        v9.Position = fromOffset(v1, v2)
        v9.BorderSizePixel = 0
        v9.BackgroundTransparency = 1
        v9.Parent = v6

        RR_StoreArt.apply(v9, a2)

        local color_3 = u9.color
        local v10 = GothamBlack
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "Tag"
        TextLabel.Size = fromOffset(u154, if not a7 then 20 else 15)
        TextLabel.Position = fromOffset(v4, if not a7 then 14 else 6)
        TextLabel.BorderSizePixel = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.Parent = v6
        TextLabel.Text = tag
        TextLabel.TextSize = if not a7 then 12 else 10
        TextLabel.TextColor3 = color_3
        TextLabel.Font = v10 or GothamBold
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center
        TextLabel.TextWrapped = true
        v9 = {sergeant = "5× SERGEANT", lieutenant = "3× LIEUTENANT", captain = "3× CAPTAIN"}
        v7 = v9[a2]
        v8 = v2 + v5
        local v11 = v7 or string.upper(u9.title)
        local v12 = u99
        local v13 = GothamBlack
        v9 = Instance.new("TextLabel")
        v9.Name = "Product"
        v9.Size = fromOffset(u154, if not a7 then 32 else 24)
        v9.Position = fromOffset(v4, v8)
        v9.BorderSizePixel = 0
        v9.BackgroundTransparency = 1
        v9.Parent = v6
        v9.Text = v11
        v9.TextSize = if not a7 then 21 else 17
        v9.TextColor3 = v12
        local v14 = v13 or GothamBold
        v9.Font = v14
        v9.TextXAlignment = Enum.TextXAlignment.Left
        v9.TextYAlignment = Enum.TextYAlignment.Center
        v9.TextWrapped = true
        v9.TextWrapped = false

        ;(function(a1, a2) -- Line: 231; upvalues: GothamBlack (upval), u154 (val)
            local Text, TextService, v1, v2

            for i = a2, 10, -1 do
                TextService = game:GetService("TextService")
                Text = a1.Text
                v2 = GothamBlack
                v1 = Vector2.new(1500, 100)

                if TextService:GetTextSize(Text, i, v2, v1).X <= u154 - 6 then
                    a1.TextSize = i
                    return
                end
            end

            a1.TextSize = 10
        end)(v9, if not a7 then 22 else 18)

        v8 = a6 - (if not a7 then 34 else 25)
        v7 = v8 - (if not a7 then 15 else 8)
        v8 = v2 + v5 + v1 + 1

        if 29 <= v7 - v8 and u9.tag ~= "CASH" then
            v12 = if not a7 then 44 else 34
            v11 = math.min(v7 - v8 - 2, v12)
            local summary = u9.summary
            v12 = math.min(if not a7 then 15 else 12, (math.max(10, (math.floor((v7 - v8 - 2) / 2.35)))))
            v13 = u99
            v14 = GothamMedium
            local TextLabel_2 = Instance.new("TextLabel")
            TextLabel_2.Name = "Summary"
            TextLabel_2.Size = fromOffset(u154, v11)
            TextLabel_2.Position = fromOffset(v4, v8)
            TextLabel_2.BorderSizePixel = 0
            TextLabel_2.BackgroundTransparency = 1
            TextLabel_2.Parent = v6
            TextLabel_2.Text = summary
            TextLabel_2.TextSize = v12
            TextLabel_2.TextColor3 = v13
            TextLabel_2.Font = v14 or GothamBold
            TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
            TextLabel_2.TextYAlignment = Enum.TextYAlignment.Center
            TextLabel_2.TextWrapped = true
        end

        v8 = math.min(u154, if not a7 then 118 else 92)
        v11 = u83
        v13 = u76
        v14 = GothamBlack
        v10 = Instance.new("TextLabel")
        v10.Name = "Price"
        v10.Size = fromOffset(v8, v9)
        v10.Position = fromOffset(v4, v7)
        v10.BorderSizePixel = 0
        v10.BackgroundTransparency = 1
        v10.Parent = v6
        v10.Text = ""
        v10.TextSize = if not a7 then 16 else 13
        v10.TextColor3 = v13
        v10.Font = v14 or GothamBold
        v10.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
        v10.TextYAlignment = Enum.TextYAlignment.Center
        v10.TextWrapped = true
        v11[a2] = v10
        v11 = u83[a2]
        v11.BackgroundTransparency = 0

        return v6
    end

    local function details(a1, a2, a3, a4, a5, a6)
        -- Line: 251
        -- upvalues: RR_StoreCatalog (upval), u82_2 (val), u81 (val), u98 (val), MarketplaceService (upval)
        -- upvalues: refresh (val), u41 (val), fromOffset (upval), wash (upval), RR_StoreArt (upval), u93 (upval)
        -- upvalues: LocalPlayer (upval), used (upval), GothamBlack (upval), GothamBold (upval), u99 (upval)
        -- upvalues: GothamMedium (upval), u104 (upval), kitText (upval), u87 (upval), back (val), u76 (upval)
        -- upvalues: buy (val), u83 (ref)
        local v1 = RR_StoreCatalog.by[a1]

        if not u82_2[a1] and u81[a1] == nil then
            local u15 = RR_StoreCatalog.by[a1]

            if not u98 then
                u82_2[a1] = true
                task.spawn(function()
                    -- Line: 170
                    -- upvalues: MarketplaceService (upval), u15 (val), u81 (upval), a1 (val), u82_2 (upval)
                    -- upvalues: refresh (upval)
                    local success, err = pcall(function()
                        -- Line: 171
                        -- upvalues: MarketplaceService (upval), u15 (upval)
                        local v1 = MarketplaceService
                        local id = u15.id

                        return v1:GetProductInfoAsync(id, u15.pass and Enum.InfoType.GamePass or Enum.InfoType.Product)
                    end)

                    if not success
                        or not err
                        or not err.IsForSale
                        or type(err.PriceInRobux) ~= "number"
                        or not (0 < err.PriceInRobux) then
                        u81[a1] = false
                        task.delay(
                            30,
                            function() -- Line: 178; upvalues: u81 (upval), a1 (upval)
                                if u81[a1] == false then
                                    u81[a1] = nil
                                end
                            end
                        )
                    else
                        u81[a1] = err.PriceInRobux
                    end

                    u82_2[a1] = nil
                    refresh()
                end)
            else
                u81[a1] = u15.price
            end
        end

        local v2 = a3 - (if not a6 then 72 else 56)
        local v3 = v2 - a4
        local v4 = math.floor((math.min(a2 * 0.33, (math.max(120, v3 + 12)))))
        local v5 = Color3.new(1, 1, 1)
        local v6 = Instance.new("Frame")
        v6.Name = "Preview"
        v6.Size = fromOffset(v4, v3)
        v6.Position = fromOffset(a5, a4)
        v6.BorderSizePixel = 0

        if not v5 then
            v6.BackgroundTransparency = 1
        else
            v6.BackgroundColor3 = v5
        end

        v6.Parent = u41
        wash(v6, v1.color)

        local v7 = math.max(40, (math.min(v4 - 24, v3 - 16)))
        v5 = (v4 - v7) / 2
        local v8 = (v3 - v7) / 2
        local v9 = "Art_" .. a1
        local v10 = Instance.new("ImageLabel")
        v10.Name = v9
        v10.Size = fromOffset(v7, v7)
        v10.Position = fromOffset(v5, v8)
        v10.BorderSizePixel = 0
        v10.BackgroundTransparency = 1
        v10.Parent = v6

        RR_StoreArt.apply(v10, a1)

        v7 = 2 * a5 + v4
        v8 = a2 - v7 - a5
        local u126 = Instance.new("ScrollingFrame")
        u126.Name = "Offers"
        u126.Size = fromOffset(v8, v3)
        u126.Position = fromOffset(v7, a4)
        u126.BorderSizePixel = 0
        u126.BackgroundTransparency = 1
        u126.Parent = u41
        u126.ScrollingDirection = Enum.ScrollingDirection.Y
        u126.ScrollBarThickness = 4
        u126.ScrollBarImageColor3 = u93
        u126.CanvasSize = fromOffset(0, 0)
        u126.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
        u126.Active = true
        local u150 = a2 - v7 - a5 - 10
        local tag = v1.tag
        local attr = RR_StoreCatalog.by[a1].attr

        if attr and LocalPlayer:GetAttribute(attr) == true then
            tag = "OWNED"
        elseif used(a1) then
            tag = "UNAVAILABLE THIS CYCLE"
        end

        local color = v1.color
        local v11 = GothamBlack
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "Tag"
        TextLabel.Size = fromOffset(u150, 18)
        TextLabel.Position = fromOffset(0, 0)
        TextLabel.BorderSizePixel = 0
        TextLabel.BackgroundTransparency = 1
        TextLabel.Parent = u126
        TextLabel.Text = tag
        TextLabel.TextSize = if not a6 then 14 else 12
        TextLabel.TextColor3 = color
        TextLabel.Font = v11 or GothamBold
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center
        TextLabel.TextWrapped = true
        v8 = string.upper(v1.title)
        v9 = u99
        v11 = GothamBlack
        v5 = Instance.new("TextLabel")
        v5.Name = "Product"
        v5.Size = fromOffset(u150, if not a6 then 48 else 30)
        v5.Position = fromOffset(0, 18)
        v5.BorderSizePixel = 0
        v5.BackgroundTransparency = 1
        v5.Parent = u126
        v5.Text = v8
        v5.TextSize = if not a6 then 32 else 22
        v5.TextColor3 = v9
        v5.Font = v11 or GothamBold
        v5.TextXAlignment = Enum.TextXAlignment.Left
        v5.TextYAlignment = Enum.TextYAlignment.Center
        v5.TextWrapped = true
        v5.TextScaled = true
        v5.TextWrapped = true
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
        UITextSizeConstraint.MaxTextSize = if not a6 then 34 else 23
        UITextSizeConstraint.Parent = v5
        local u278 = v7 + 24

        local function copy(a1, a2, a3)
            -- Line: 275
            -- upvalues: a6 (val), u150 (val), u126 (val), u278 (ref), fromOffset (upval), GothamBold (upval)
            local v1
            local v2 = math.ceil(((game:GetService("TextService")):GetTextSize(a1, if not a6 then 17 else 14, a3, (Vector2.new(math.max(20, u150 - 8), 2000)))).Y * 1.12)
                + 6
            local v3 = u278
            local v4 = Instance.new("TextLabel")
            v4.Name = "Info"
            v4.Size = fromOffset(u150, v2)
            v4.Position = fromOffset(0, v3)
            v4.BorderSizePixel = 0
            v4.BackgroundTransparency = 1
            v4.Parent = u126
            v4.Text = a1
            v4.TextSize = v1
            v4.TextColor3 = a2
            v4.Font = a3 or GothamBold
            v4.TextXAlignment = Enum.TextXAlignment.Left
            v4.TextYAlignment = Enum.TextYAlignment.Center
            v4.TextWrapped = true
            v4.TextYAlignment = Enum.TextYAlignment.Top
            u278 = u278 + (v2 + (if not a6 then 9 else 4))
        end

        copy(v1.detail, u99, GothamMedium)

        if a1 == "boost" then
            v5 = (tonumber((LocalPlayer:GetAttribute("RRShopBoost"))) or 0) - workspace:GetServerTimeNow()

            if if not (v5 > 0) then
                nil
            else
                ("%dh %02dm left"):format(math.floor(v5 / 3600), (math.floor(v5 % 3600 / 60))) then
                v7 = (tonumber((LocalPlayer:GetAttribute("RRShopBoost"))) or 0)
                    - workspace:GetServerTimeNow()
                copy(if not (v7 > 0) then nil else ("%dh %02dm left"):format(math.floor(v7 / 3600), (math.floor(v7 % 3600 / 60))), u93, GothamBold)
            end
        end

        if v1.pass and a1 ~= "vip" then
            copy("Select in Wardrobe. Bonuses follow normal cycle rules.", u104, GothamMedium)
        end

        if v1.tag ~= "CASH" and a1 ~= "vip" and a1 ~= "syndicate" and a1 ~= "boost" then
            copy("Gear goes to your bag off duty in Looty Sands. Collect overflow at the Gold Shop. Gear resets each cycle.", u104, GothamMedium)
        end

        for i, j in kitText(a1) do
            copy(j, u99, GothamMedium)
        end

        u126.CanvasSize = fromOffset(0, u278)
        v8 = v2 + (if not a6 then 12 else 5)
        v1 = math.floor((math.min(a2 * 0.34, 280)))
        local v12 = math.min(v4, 150)
        local v13 = u99
        local v14 = u87
        v9 = Instance.new("TextButton")
        v9.Name = "Back"
        v9.Size = fromOffset(v12, if not a6 then 48 else 44)
        v9.Position = fromOffset(a5, v8)
        v9.BorderSizePixel = 0

        if not v14 then
            v9.BackgroundTransparency = 1
        else
            v9.BackgroundColor3 = v14
        end

        v9.Parent = u41
        local v15 = GothamBlack
        v9.Text = "‹   BACK"
        v9.TextSize = if not a6 then 16 else 14
        v9.TextColor3 = v13
        v9.Font = v15 or GothamBold
        v9.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
        v9.TextYAlignment = Enum.TextYAlignment.Center
        v9.TextWrapped = true

        v9.Activated:Connect(back)

        local v16 = a2 - a5 - v1
        v14 = u76
        local v17 = u93
        v11 = Instance.new("TextButton")
        v11.Name = "Purchase"
        v11.Size = fromOffset(v1, v2)
        v11.Position = fromOffset(v16, v8)
        v11.BorderSizePixel = 0

        if not v17 then
            v11.BackgroundTransparency = 1
        else
            v11.BackgroundColor3 = v17
        end

        v11.Parent = u41
        local v18 = GothamBlack
        v11.Text = ""
        v11.TextSize = if not a6 then 20 else 17
        v11.TextColor3 = v14
        v11.Font = v18 or GothamBold
        v11.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
        v11.TextYAlignment = Enum.TextYAlignment.Center
        v11.TextWrapped = true

        v11.Activated:Connect(function() -- Line: 295; upvalues: buy (upval), a1 (val)
            buy(a1)
        end)

        u83[a1] = v11
        v11 = a5 + math.min(v4, 150) + 8
        v4 = if not u98 then "Confirm in Roblox" else "Studio simulation"

        if not used(a1) then
            local attr_2 = RR_StoreCatalog.by[a1].attr

            if attr_2 and LocalPlayer:GetAttribute(attr_2) == true then
                v4 = "Already owned"
            end
        else
            v4 = "Available next cycle"
        end

        v16 = a2 - a5 - v1 - v11 - 6
        v17 = u104
        v15 = GothamBold
        local TextLabel_2 = Instance.new("TextLabel")
        TextLabel_2.Name = "Action"
        TextLabel_2.Size = fromOffset(v16, v2)
        TextLabel_2.Position = fromOffset(v11, v8)
        TextLabel_2.BorderSizePixel = 0
        TextLabel_2.BackgroundTransparency = 1
        TextLabel_2.Parent = u41
        TextLabel_2.Text = v4
        TextLabel_2.TextSize = if not a6 then 15 else 12
        TextLabel_2.TextColor3 = v17
        TextLabel_2.Font = v15 or GothamBold
        TextLabel_2.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
        TextLabel_2.TextYAlignment = Enum.TextYAlignment.Center
        TextLabel_2.TextWrapped = true

        return v9
    end

    function u99_2()
        -- Line: 303
        -- upvalues: ScreenGui (val), u41 (val), u83 (ref), fromOffset (upval), u99 (upval), u87 (upval), u100 (ref)
        -- upvalues: GothamBlack (upval), GothamBold (upval), u82 (upval), a1 (val), RR_StoreArt (upval), u93 (upval)
        -- upvalues: u76_2 (ref), RR_StoreCatalog (upval), details (val), u121 (upval), u75 (ref), u76 (upval)
        -- upvalues: u77 (ref), u78 (ref), u79 (ref), u99_2 (ref), u126 (upval), card (val), u104 (upval), refresh (val)
        -- upvalues: fromRGB (upval), UserInputService (upval), GuiService (upval)
        if not ScreenGui.Enabled then
            return
        end

        local AbsoluteSize = ScreenGui.AbsoluteSize

        if not (AbsoluteSize.X < 250) and not (AbsoluteSize.Y < 170) then
            local TextLabel_3, TextLabel_4, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
            local v15 = true

            if not (AbsoluteSize.Y < 530) then
                v15 = AbsoluteSize.X < 760
            end

            local v16 = math.floor((math.min(1100, AbsoluteSize.X - (if not v15 then 22 else 7) * 2)))
            local v17 = math.floor((math.min(640, AbsoluteSize.Y - v3 * 2)))
            local v18 = if not v15 then 48 else 44
            local v19 = if not v15 then 14 else 9

            for i, j in u41:GetChildren() do
                if j:IsA("GuiObject") then
                    j:Destroy()
                end
            end

            u83 = {}
            u41.Size = fromOffset(v16, v17)
            local v20 = ((if not v15 then 70 else 50) - (if not v15 then 48 else 44)) / 2
            local v21 = v16 - (if not v15 then 18 else 9) - v14
            local v22 = u99
            local v23 = u87
            local v24 = Instance.new("TextButton")
            v24.Name = "Close"
            v24.Size = fromOffset(v14, v14)
            v24.Position = fromOffset(v21, v20)
            v24.BorderSizePixel = 0

            if not v23 then
                v24.BackgroundTransparency = 1
            else
                v24.BackgroundColor3 = v23
            end

            v24.Parent = u41
            local v25 = GothamBlack
            v24.Text = "×"
            v24.TextSize = if not v15 then 33 else 28
            v24.TextColor3 = v22
            v24.Font = v25 or GothamBold
            v24.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
            v24.TextYAlignment = Enum.TextYAlignment.Center
            v24.TextWrapped = true

            v24.Activated:Connect(u100)

            v24.Modal = true
            v24 = if not v15 then 148 else 115
            local v26 = v16 - v3 - v14 - v24 - v19
            v22 = u99
            v23 = u82
            v21 = Instance.new("TextButton")
            v21.Name = "Rewards"
            v21.Size = fromOffset(v24, v14)
            v21.Position = fromOffset(v26, v20)
            v21.BorderSizePixel = 0

            if not v23 then
                v21.BackgroundTransparency = 1
            else
                v21.BackgroundColor3 = v23
            end

            v21.Parent = u41
            v25 = GothamBlack
            v21.Text = ""
            v21.TextSize = 12
            v21.TextColor3 = v22
            local v27 = v25 or GothamBold
            v21.Font = v27
            v21.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
            v21.TextYAlignment = Enum.TextYAlignment.Center
            v21.TextWrapped = true

            v21.Activated:Connect(function() -- Line: 323; upvalues: u100 (upval), a1 (upval)
                u100()
                a1()
            end)

            local v28 = (v14 - (if not v15 then 32 else 25)) / 2
            local ImageLabel = Instance.new("ImageLabel")
            ImageLabel.Name = "Art_daily"
            ImageLabel.Size = fromOffset(v20, v20)
            ImageLabel.Position = fromOffset(8, v28)
            ImageLabel.BorderSizePixel = 0
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.Parent = v21

            RR_StoreArt.apply(ImageLabel, "daily")

            v28 = v20 + 13
            v22 = v24 - v20 - 17
            local v29 = u99
            v25 = GothamBlack
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Name = "Text"
            TextLabel.Size = fromOffset(v22, v14)
            TextLabel.Position = fromOffset(v28, 0)
            TextLabel.BorderSizePixel = 0
            TextLabel.BackgroundTransparency = 1
            TextLabel.Parent = v21
            TextLabel.Text = "REWARDS"
            TextLabel.TextSize = if not v15 then 15 else 12
            TextLabel.TextColor3 = v29
            local v30 = v25 or GothamBold
            TextLabel.Font = v30
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center
            TextLabel.TextWrapped = true
            v22 = (v1 - (if not v15 then 45 else 34)) / 2
            v24 = Instance.new("ImageLabel")
            v24.Name = "Art_shop"
            v24.Size = fromOffset(v21, v21)
            v24.Position = fromOffset(v3, v22)
            v24.BorderSizePixel = 0
            v24.BackgroundTransparency = 1
            v24.Parent = u41

            RR_StoreArt.apply(v24, "shop")

            v20 = v3 + v21 + v19
            v21 = if not v15 then 216 else 144

            if 120 < v26 - v20 then
                v22 = math.min(v26 - v20 - 4, v21)
                v29 = u93
                v25 = GothamBlack
                local TextLabel_2 = Instance.new("TextLabel")
                TextLabel_2.Name = "Title"
                TextLabel_2.Size = fromOffset(v22, v1)
                TextLabel_2.Position = fromOffset(v20, 0)
                TextLabel_2.BorderSizePixel = 0
                TextLabel_2.BackgroundTransparency = 1
                TextLabel_2.Parent = u41
                TextLabel_2.Text = "GOLD SHOP"
                TextLabel_2.TextSize = if not v15 then 28 else 18
                TextLabel_2.TextColor3 = v29
                TextLabel_2.Font = v25 or GothamBold
                TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
                TextLabel_2.TextYAlignment = Enum.TextYAlignment.Center
                TextLabel_2.TextWrapped = true
            end

            v28 = math.min(250, v26 - v20 - v21 - 8)

            if v28 > 100 then
                v23 = v26 - v28 - 13
                v25 = u99
                v27 = GothamBold
                v21 = Instance.new("TextLabel")
                v21.Name = "Balance"
                v21.Size = fromOffset(v28, v1)
                v21.Position = fromOffset(v23, 0)
                v21.BorderSizePixel = 0
                v21.BackgroundTransparency = 1
                v21.Parent = u41
                v21.Text = ""
                v21.TextSize = if not v15 then 19 else 14
                v21.TextColor3 = v25
                v21.Font = v27 or GothamBold
                v21.TextXAlignment = Enum.TextXAlignment.Left
                v21.TextYAlignment = Enum.TextYAlignment.Center
                v21.TextWrapped = true
                v21.TextXAlignment = Enum.TextXAlignment.Right
                v21.TextTruncate = Enum.TextTruncate.AtEnd
                v21.TextWrapped = false
            end

            v22 = nil

            if not u76_2 then
                u76_2 = nil
                v28 = (v16 - 2 * v3 - 3 * v19) / 4
                v29 = nil
                v25 = nil

                for k, n in u121, v29, v25 do
                    v26 = k == u75
                    v4 = v3 + (k - 1) * (v28 + v19)
                    v5 = u76
                    v6 = v26 and u93 or u87
                    v20 = Instance.new("TextButton")
                    v20.Name = n
                    v20.Size = fromOffset(v28, v18)
                    v20.Position = fromOffset(v4, v1)
                    v20.BorderSizePixel = 0

                    if not v6 then
                        v20.BackgroundTransparency = 1
                    else
                        v20.BackgroundColor3 = v6
                    end

                    v20.Parent = u41
                    v8 = GothamBlack
                    v20.Text = ""
                    v20.TextSize = 14
                    v20.TextColor3 = v5
                    v9 = v8 or GothamBold
                    v20.Font = v9
                    v20.TextXAlignment = Enum.TextXAlignment.Center
                        or Enum.TextXAlignment.Left
                    v20.TextYAlignment = Enum.TextYAlignment.Center
                    v20.TextWrapped = true

                    v20.Activated:Connect(function()
                        -- Line: 347
                        -- upvalues: k (val), ScreenGui (upval), u75 (upval), u121 (upval), u76_2 (upval), u77 (upval)
                        -- upvalues: u78 (upval), u79 (upval), u99_2 (upval)
                        if not ScreenGui.Enabled then
                            return
                        end

                        u75 = (k - 1) % #u121 + 1
                        u76_2 = nil
                        u77 = nil
                        u78 = 0
                        u79 = nil

                        u99_2()
                    end)

                    v2 = if not v15 then 28 else 23
                    v4 = if not v15 then 16 else if not (v28 < 120) then 13 else 11
                    v5 = 0

                    if v28 >= 118 then
                        v5 = v2 + 8
                        v6 = math.max(3, (v28 - v5 - ((game:GetService("TextService")):GetTextSize(n:upper(), v4, GothamBlack, (Vector2.new(500, 50)))).X) / 2)
                        v7 = (v18 - v2) / 2
                        v9 = "Art_" .. n
                        v8 = Instance.new("ImageLabel")
                        v8.Name = v9
                        v8.Size = fromOffset(v2, v2)
                        v8.Position = fromOffset(v6, v7)
                        v8.BorderSizePixel = 0
                        v8.BackgroundTransparency = 1
                        v8.Parent = v20

                        RR_StoreArt.apply(v8, n)

                        v5 = v5 + v6
                    end

                    v7 = v5 > 0 and v28 - v5 or v28
                    v8 = n:upper()
                    v10 = GothamBlack
                    v11 = v5 == 0
                    TextLabel_4 = Instance.new("TextLabel")
                    TextLabel_4.Name = "Label"
                    TextLabel_4.Size = fromOffset(v7, v18)
                    TextLabel_4.Position = fromOffset(v5, 0)
                    TextLabel_4.BorderSizePixel = 0
                    TextLabel_4.BackgroundTransparency = 1
                    TextLabel_4.Parent = v20
                    TextLabel_4.Text = v8
                    TextLabel_4.TextSize = v4
                    TextLabel_4.TextColor3 = v26 and u76 or u99
                    TextLabel_4.Font = v10 or GothamBold
                    TextLabel_4.TextXAlignment = v11 and Enum.TextXAlignment.Center
                        or Enum.TextXAlignment.Left
                    TextLabel_4.TextYAlignment = Enum.TextYAlignment.Center
                    TextLabel_4.TextWrapped = true

                    if v26 then
                        v22 = v20
                    end
                end

                v28 = v1 + v18 + v19
                v23 = v17 - v28 - v3
                v27 = v3 - 2
                v30 = v16 - v3 * 2 + 5
                v2 = v23 + 2
                v29 = Instance.new("ScrollingFrame")
                v29.Name = "Offers"
                v29.Size = fromOffset(v30, v2)
                v29.Position = fromOffset(v27, v28)
                v29.BorderSizePixel = 0
                v29.BackgroundTransparency = 1
                v29.Parent = u41
                v29.ScrollingDirection = Enum.ScrollingDirection.Y
                v29.ScrollBarThickness = 4
                v29.ScrollBarImageColor3 = u93
                v29.CanvasSize = fromOffset(0, 0)
                v29.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
                v29.Active = true
                v28 = {}
                v25 = u126[u121[u75]]
                v27 = nil
                v30 = nil

                for m, i5 in v25, v27, v30 do
                    v5 = RR_StoreCatalog.enabled(i5) and 0 < RR_StoreCatalog.by[i5].id

                    if v5 then
                        table.insert(v28, i5)
                    end
                end

                v25 = if not (v16 >= 900) then
                    if not (v16 < 435) then 2 else 1
                else
                    if u75 ~= 2 then 3 else 2

                if #v28 == 4 then
                    v25 = math.min(v25, 2)
                end

                v27 = math.floor((v16 - 2 * v3 - 6 - v19 * (v25 - 1)) / v25)
                v30 = math.max(if not v15 then 155 else 88, (math.floor((v23 - v19 - 2) / 2)))

                if v15 then
                    v30 = math.min(v30, 158)
                end

                v2 = true

                if not (v30 < 155) then
                    v2 = v27 < 285
                end

                v4 = v28
                v5 = nil
                v6 = nil

                for i6, i7 in v4, v5, v6 do
                    v12 = 2 + (i6 - 1) % v25 * (v27 + v19)
                    v13 = 2 + (math.floor((i6 - 1) / v25)) * (v30 + v19)
                    v9 = card(v29, i7, v12, v13, v27, v30, v2)

                    if u77 == i7 then
                        v22 = v9
                    end
                end

                if #v28 == 0 then
                    v4 = v16 - 2 * v3
                    v5 = u104
                    v6 = GothamBold
                    TextLabel_3 = Instance.new("TextLabel")
                    TextLabel_3.Name = "None"
                    TextLabel_3.Size = fromOffset(v4, v23)
                    TextLabel_3.Position = fromOffset(0, 0)
                    TextLabel_3.BorderSizePixel = 0
                    TextLabel_3.BackgroundTransparency = 1
                    TextLabel_3.Parent = v29
                    TextLabel_3.Text = "No offers available right now."
                    TextLabel_3.TextSize = 16
                    TextLabel_3.TextColor3 = v5
                    TextLabel_3.Font = v6 or GothamBold
                    TextLabel_3.TextXAlignment = Enum.TextXAlignment.Center
                        or Enum.TextXAlignment.Left
                    TextLabel_3.TextYAlignment = Enum.TextYAlignment.Center
                    TextLabel_3.TextWrapped = true
                end

                v2 = (math.ceil(#v28 / v25)) * (v30 + v19) - v19 + 4
                v29.CanvasSize = fromOffset(0, (math.max(0, v2)))
                v29.CanvasPosition = Vector2.new(0, (math.clamp(u78, 0, (math.max(0, v2 - v23)))))
            else
                v29 = u76_2
                v23 = RR_StoreCatalog.enabled(v29) and 0 < RR_StoreCatalog.by[v29].id

                if not v23 then
                    u76_2 = nil
                    v28 = (v16 - 2 * v3 - 3 * v19) / 4
                    v29 = nil
                    v25 = nil

                    for i8, i9 in u121, v29, v25 do
                        v26 = i8 == u75
                        v4 = v3 + (i8 - 1) * (v28 + v19)
                        v5 = u76
                        v6 = v26 and u93 or u87
                        v20 = Instance.new("TextButton")
                        v20.Name = i9
                        v20.Size = fromOffset(v28, v18)
                        v20.Position = fromOffset(v4, v1)
                        v20.BorderSizePixel = 0

                        if not v6 then
                            v20.BackgroundTransparency = 1
                        else
                            v20.BackgroundColor3 = v6
                        end

                        v20.Parent = u41
                        v8 = GothamBlack
                        v20.Text = ""
                        v20.TextSize = 14
                        v20.TextColor3 = v5
                        v9 = v8 or GothamBold
                        v20.Font = v9
                        v20.TextXAlignment = Enum.TextXAlignment.Center
                            or Enum.TextXAlignment.Left
                        v20.TextYAlignment = Enum.TextYAlignment.Center
                        v20.TextWrapped = true

                        v20.Activated:Connect(function()
                            -- Line: 347
                            -- upvalues: i8 (val), ScreenGui (upval), u75 (upval), u121 (upval), u76_2 (upval)
                            -- upvalues: u77 (upval), u78 (upval), u79 (upval), u99_2 (upval)
                            if not ScreenGui.Enabled then
                                return
                            end

                            u75 = (i8 - 1) % #u121 + 1
                            u76_2 = nil
                            u77 = nil
                            u78 = 0
                            u79 = nil

                            u99_2()
                        end)

                        v2 = if not v15 then 28 else 23
                        v4 = if not v15 then 16 else if not (v28 < 120) then 13 else 11
                        v5 = 0

                        if v28 >= 118 then
                            v5 = v2 + 8
                            v6 = math.max(3, (v28 - v5 - ((game:GetService("TextService")):GetTextSize(i9:upper(), v4, GothamBlack, (Vector2.new(500, 50)))).X) / 2)
                            v7 = (v18 - v2) / 2
                            v9 = "Art_" .. i9
                            v8 = Instance.new("ImageLabel")
                            v8.Name = v9
                            v8.Size = fromOffset(v2, v2)
                            v8.Position = fromOffset(v6, v7)
                            v8.BorderSizePixel = 0
                            v8.BackgroundTransparency = 1
                            v8.Parent = v20

                            RR_StoreArt.apply(v8, i9)

                            v5 = v5 + v6
                        end

                        v7 = v5 > 0 and v28 - v5 or v28
                        v8 = i9:upper()
                        v10 = GothamBlack
                        v11 = v5 == 0
                        TextLabel_4 = Instance.new("TextLabel")
                        TextLabel_4.Name = "Label"
                        TextLabel_4.Size = fromOffset(v7, v18)
                        TextLabel_4.Position = fromOffset(v5, 0)
                        TextLabel_4.BorderSizePixel = 0
                        TextLabel_4.BackgroundTransparency = 1
                        TextLabel_4.Parent = v20
                        TextLabel_4.Text = v8
                        TextLabel_4.TextSize = v4
                        TextLabel_4.TextColor3 = v26 and u76 or u99
                        TextLabel_4.Font = v10 or GothamBold
                        TextLabel_4.TextXAlignment = v11 and Enum.TextXAlignment.Center
                            or Enum.TextXAlignment.Left
                        TextLabel_4.TextYAlignment = Enum.TextYAlignment.Center
                        TextLabel_4.TextWrapped = true

                        if v26 then
                            v22 = v20
                        end
                    end

                    v28 = v1 + v18 + v19
                    v23 = v17 - v28 - v3
                    v27 = v3 - 2
                    v30 = v16 - v3 * 2 + 5
                    v2 = v23 + 2
                    v29 = Instance.new("ScrollingFrame")
                    v29.Name = "Offers"
                    v29.Size = fromOffset(v30, v2)
                    v29.Position = fromOffset(v27, v28)
                    v29.BorderSizePixel = 0
                    v29.BackgroundTransparency = 1
                    v29.Parent = u41
                    v29.ScrollingDirection = Enum.ScrollingDirection.Y
                    v29.ScrollBarThickness = 4
                    v29.ScrollBarImageColor3 = u93
                    v29.CanvasSize = fromOffset(0, 0)
                    v29.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
                    v29.Active = true
                    v28 = {}
                    v25 = u126[u121[u75]]
                    v27 = nil
                    v30 = nil

                    for i10, i11 in v25, v27, v30 do
                        v5 = RR_StoreCatalog.enabled(i11)
                            and 0 < RR_StoreCatalog.by[i11].id

                        if v5 then
                            table.insert(v28, i11)
                        end
                    end

                    v25 = if not (v16 >= 900) then
                        if not (v16 < 435) then 2 else 1
                    else
                        if u75 ~= 2 then 3 else 2

                    if #v28 == 4 then
                        v25 = math.min(v25, 2)
                    end

                    v27 = math.floor((v16 - 2 * v3 - 6 - v19 * (v25 - 1)) / v25)
                    v30 = math.max(if not v15 then 155 else 88, (math.floor((v23 - v19 - 2) / 2)))

                    if v15 then
                        v30 = math.min(v30, 158)
                    end

                    v2 = true

                    if not (v30 < 155) then
                        v2 = v27 < 285
                    end

                    v4 = v28
                    v5 = nil
                    v6 = nil

                    for i12, i13 in v4, v5, v6 do
                        v12 = 2 + (i12 - 1) % v25 * (v27 + v19)
                        v13 = 2 + (math.floor((i12 - 1) / v25)) * (v30 + v19)
                        v9 = card(v29, i13, v12, v13, v27, v30, v2)

                        if u77 == i13 then
                            v22 = v9
                        end
                    end

                    if #v28 == 0 then
                        v4 = v16 - 2 * v3
                        v5 = u104
                        v6 = GothamBold
                        TextLabel_3 = Instance.new("TextLabel")
                        TextLabel_3.Name = "None"
                        TextLabel_3.Size = fromOffset(v4, v23)
                        TextLabel_3.Position = fromOffset(0, 0)
                        TextLabel_3.BorderSizePixel = 0
                        TextLabel_3.BackgroundTransparency = 1
                        TextLabel_3.Parent = v29
                        TextLabel_3.Text = "No offers available right now."
                        TextLabel_3.TextSize = 16
                        TextLabel_3.TextColor3 = v5
                        TextLabel_3.Font = v6 or GothamBold
                        TextLabel_3.TextXAlignment = Enum.TextXAlignment.Center
                            or Enum.TextXAlignment.Left
                        TextLabel_3.TextYAlignment = Enum.TextYAlignment.Center
                        TextLabel_3.TextWrapped = true
                    end

                    v2 = (math.ceil(#v28 / v25)) * (v30 + v19) - v19 + 4
                    v29.CanvasSize = fromOffset(0, (math.max(0, v2)))
                    v29.CanvasPosition = Vector2.new(0, (math.clamp(u78, 0, (math.max(0, v2 - v23)))))
                else
                    v22 = details(u76_2, v16, v17, v1, v3, v15)
                end
            end

            refresh()

            if u79 then
                v29 = v16 - 2 * v3 - v14 - v19
                v25 = v1 - 6
                v27 = u79[1]
                v2 = u79[2] and u93 or fromRGB(255, 164, 132)
                v4 = GothamBold
                v18 = Instance.new("TextLabel")
                v18.Name = "Notice"
                v18.Size = fromOffset(v29, v25)
                v18.Position = fromOffset(v3, 3)
                v18.BorderSizePixel = 0
                v18.BackgroundTransparency = 1
                v18.Parent = u41
                v18.Text = v27
                v18.TextSize = if not v15 then 16 else 13
                v18.TextColor3 = v2
                v18.Font = v4 or GothamBold
                v18.TextXAlignment = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
                v18.TextYAlignment = Enum.TextYAlignment.Center
                v18.TextWrapped = true
                v18.BackgroundTransparency = 0
                v18.BackgroundColor3 = u82
                v18.Active = true
                v18.ZIndex = 5
            end

            if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and v22 then
                GuiService.SelectedObject = v22
            end
        end
    end

    function u100() -- Line: 392; upvalues: ScreenGui (val), GuiService (upval), Menus (upval), RunService (upval)
        if not ScreenGui.Enabled then
            return
        end

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = nil
        end

        ScreenGui.Enabled = false
        Menus.set("goldstore", false)
        RunService:UnbindFromRenderStep("RRStoreMouse")
    end

    local v3 = u99_2

    ;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(v3)

    UserInputService.InputBegan:Connect(function(a1)
        -- Line: 411
        -- upvalues: ScreenGui (val), UserInputService (upval), u76_2 (ref), u79 (ref), u99_2 (ref), u100 (ref)
        -- upvalues: u75 (ref), u121 (upval), u77 (ref), u78 (ref)
        if ScreenGui.Enabled and not UserInputService:GetFocusedTextBox() then
            local KeyCode = a1.KeyCode

            if KeyCode ~= Enum.KeyCode.ButtonB and KeyCode ~= Enum.KeyCode.Backspace then
                local v1

                if KeyCode == Enum.KeyCode.ButtonL1 then
                    v1 = u75 - 1

                    if not ScreenGui.Enabled then
                        return
                    end

                    u75 = (v1 - 1) % #u121 + 1
                    u76_2 = nil
                    u77 = nil
                    u78 = 0
                    u79 = nil

                    u99_2()

                    return
                end

                if KeyCode == Enum.KeyCode.ButtonR1 then
                    v1 = u75 + 1

                    if not ScreenGui.Enabled then
                        return
                    end

                    u75 = (v1 - 1) % #u121 + 1
                    u76_2 = nil
                    u77 = nil
                    u78 = 0
                    u79 = nil

                    u99_2()
                end

                return
            end

            if not u76_2 then
                u100()
                return
            end

            u76_2 = nil
            u79 = nil

            u99_2()
        end
    end)

    for i, j in {"RRCash", "RRShopPack", "RRVip", "RRCommander", "RRSyndicate", "RRFirstScore"} do
        (LocalPlayer:GetAttributeChangedSignal(j)):Connect(refresh)
    end

    v3 = u100
    ;(LocalPlayer:GetAttributeChangedSignal("RRWiping")):Connect(v3)

    v3 = u100
    LocalPlayer.CharacterRemoving:Connect(v3)

    v3 = u100
    ;(workspace:GetAttributeChangedSignal("RRStoreActive")):Connect(v3)

    v3 = u99_2
    ;(workspace:GetAttributeChangedSignal("RRStoreRevision")):Connect(v3)

    RRShop.OnClientEvent:Connect(function(a1, a2, a3)
        -- Line: 425
        -- upvalues: ScreenGui (val), u80 (ref), u79 (ref), u99_2 (ref), u41 (val)
        if a1 == "notice" and ScreenGui.Enabled and type(a2) == "string" then
            u80 = u80 + 1
            local u10 = u80
            u79 = {a2, a3}

            u99_2()

            task.delay(
                6,
                function() -- Line: 431; upvalues: u10 (val), u80 (upval), u79 (upval), u41 (upval)
                    if u10 == u80 then
                        u79 = nil
                        local Notice = u41:FindFirstChild("Notice")

                        if Notice then
                            Notice:Destroy()
                        end
                    end
                end
            )
        end
    end)

    return {
        open = function()
            -- Line: 399
            -- upvalues: RR_StoreCatalog (upval), LocalPlayer (upval), ScreenGui (val), Menus (upval)
            -- upvalues: RunService (upval), UserInputService (upval), u81 (val), u75 (ref), u121 (upval), u76_2 (ref)
            -- upvalues: u77 (ref), u78 (ref), u79 (ref), u99_2 (ref)
            if RR_StoreCatalog.active()
                and not LocalPlayer:GetAttribute("RRWiping")
                and LocalPlayer:GetAttribute("RRDataReady") == true then
                if ScreenGui.Enabled then
                    return
                end

                Menus.set("goldstore", true)

                ScreenGui.Enabled = true
                RunService:BindToRenderStep(
                    "RRStoreMouse",
                    Enum.RenderPriority.Last.Value + 2,
                    function() -- Line: 404; upvalues: UserInputService (upval)
                        if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
                            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                        end
                    end
                )

                for i in u81 do
                    if u81[i] == false then
                        u81[i] = nil
                    end
                end

                if not ScreenGui.Enabled then
                    return
                end

                u75 = 0 % #u121 + 1
                u76_2 = nil
                u77 = nil
                u78 = 0
                u79 = nil

                u99_2()
            end
        end,
        close = u100,
        active = RR_StoreCatalog.active,
    }
end