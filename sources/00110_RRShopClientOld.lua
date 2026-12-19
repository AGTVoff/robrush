-- Instance: Players.NebulaHub_041.PlayerScripts.RRShopClientOld
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRShopClientOld
-- Decompile time: 23.32 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local v19 = LocalPlayer:WaitForChild("PlayerGui")
local RRShopCoreOld = require(ReplicatedStorage:WaitForChild("RRShopCoreOld"))
local Loot = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Loot"))
local RRShop = ReplicatedStorage:WaitForChild("RRShop")
local u2446 = nil

pcall(function() -- Line: 22; upvalues: u2446 (ref), ReplicatedStorage (val)
    u2446 = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Menus", 5))
end)

local u2447 = Color3.fromRGB(24, 26, 24)
local u2448 = Color3.fromRGB(35, 38, 34)
local u2449 = Color3.fromRGB(46, 49, 44)
local u2330 = Color3.fromRGB(197, 247, 53)
local u2450 = Color3.fromRGB(112, 146, 34)
local u2451 = Color3.fromRGB(249, 247, 235)
local u2452 = Color3.fromRGB(170, 172, 160)
local u2453 = Color3.fromRGB(118, 150, 84)
local u2454 = Color3.fromRGB(240, 110, 96)
local u2455 = utf8.char(57346)

local function new(a1, a2, a3) -- Line: 30
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function stroke(a1, a2, a3) -- Line: 36; upvalues: u2450 (val)
    local v1 = {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Thickness = a3 or 1,
        Color = a2 or u2450,
    }
    local v2 = Instance.new("UIStroke")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function label(a1, a2) -- Line: 37; upvalues: u2451 (val)
    local v1 = {
        BackgroundTransparency = 1,
        TextSize = 14,
        Text = "",
        TextWrapped = true,
        Font = Enum.Font.GothamBold,
        TextColor3 = u2451,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    }

    for i, j in a2 do
        v1[i] = j
    end

    local TextLabel = Instance.new("TextLabel")

    for k, n in v1 do
        TextLabel[k] = n
    end

    TextLabel.Parent = a1

    return TextLabel
end

local function button(a1, a2) -- Line: 43; upvalues: u2330 (val), u2447 (val)
    local v1 = {
        BorderSizePixel = 0,
        AutoButtonColor = true,
        TextSize = 15,
        Text = "",
        Selectable = true,
        BackgroundColor3 = u2330,
        Font = Enum.Font.GothamBlack,
        TextColor3 = u2447,
    }

    for i, j in a2 do
        v1[i] = j
    end

    local TextButton = Instance.new("TextButton")

    for k, n in v1 do
        TextButton[k] = n
    end

    TextButton.Parent = a1

    return TextButton
end

local function money(a1) -- Line: 48; upvalues: Loot (val)
    return "$" .. Loot.number((math.floor(a1)))
end

local function short(a1) -- Line: 49
    return a1 >= 1000 and (string.format("%g", a1 / 1000)) .. "K" or tostring(a1)
end

local function num(a1) -- Line: 50; upvalues: LocalPlayer (val)
    return tonumber((LocalPlayer:GetAttribute(a1))) or 0
end

local function today() -- Line: 51; upvalues: LocalPlayer (val), RRShopCoreOld (val)
    return tonumber((LocalPlayer:GetAttribute("RRShopToday")))
        or RRShopCoreOld.dayOf(workspace:GetServerTimeNow())
end

local function dailyState() -- Line: 54; upvalues: RRShopCoreOld (val), LocalPlayer (val)
    local v1, v2 = RRShopCoreOld.daily(LocalPlayer:GetAttribute("RRDailyDay"), LocalPlayer:GetAttribute("RRDailyAt"), tonumber((LocalPlayer:GetAttribute("RRShopToday"))) or RRShopCoreOld.dayOf(workspace:GetServerTimeNow()))
    local v3 = v2 and v1 - 1
        or math.floor((tonumber((LocalPlayer:GetAttribute("RRDailyDay")))) or 0)

    return v1, v2, v3
end

local function playState(a1) -- Line: 59; upvalues: RRShopCoreOld (val), LocalPlayer (val)
    local v1 = RRShopCoreOld.hasKey(LocalPlayer:GetAttribute("RRPlayGot"), a1.key)
    local v2 = tonumber((LocalPlayer:GetAttribute("RRPlayDate")))
    local v3 = tonumber((LocalPlayer:GetAttribute("RRShopToday")))
        or RRShopCoreOld.dayOf(workspace:GetServerTimeNow())
    local v4 = v2 == v3 and (tonumber((LocalPlayer:GetAttribute("RRPlayToday"))) or 0) or 0

    return v1, v4, not v1 and a1.seconds <= v4
end

local function owedCount() -- Line: 64; upvalues: RRShopCoreOld (val), LocalPlayer (val)
    local v1 = 0

    for i, j in RRShopCoreOld.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
        v1 = v1 + j[2]
    end

    return v1
end

local function claimable() -- Line: 69; upvalues: LocalPlayer (val), RRShopCoreOld (val), playState (val)
    local v1

    if LocalPlayer:GetAttribute("RRDataReady") ~= true then
        return 0
    end

    local v2 = 0
    local v3, v4 = RRShopCoreOld.daily(LocalPlayer:GetAttribute("RRDailyDay"), LocalPlayer:GetAttribute("RRDailyAt"), tonumber((LocalPlayer:GetAttribute("RRShopToday"))) or RRShopCoreOld.dayOf(workspace:GetServerTimeNow()))

    if not v4 or not (v3 - 1) then
        math.floor((tonumber((LocalPlayer:GetAttribute("RRDailyDay")))) or 0)
    end

    if v4 then
        v2 = v2 + 1
    end

    for i, j in RRShopCoreOld.PLAY do
        _, _, v1 = playState(j)

        if v1 then
            v2 = v2 + 1
        end
    end

    v3 = 0

    for k, n in RRShopCoreOld.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
        v3 = v3 + n[2]
    end

    if v3 > 0 then
        v2 = v2 + 1
    end

    return v2
end

local v20 = {
    Name = "RRShopOld",
    ResetOnSpawn = false,
    DisplayOrder = 75,
    Enabled = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u2461 = Instance.new("ScreenGui")

for i, j in v20 do
    u2461[i] = j
end

u2461.Parent = v19
v20 = {
    Name = "Shop",
    BorderSizePixel = 0,
    Active = true,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(960, 540),
    BackgroundColor3 = u2447,
}
local u2437 = Instance.new("Frame")

for k, n in v20 do
    u2437[k] = n
end

u2437.Parent = u2461
local v21 = {Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u2330 or u2450}
v20 = Instance.new("UIStroke")

for m, i5 in v21 do
    v20[m] = i5
end

v20.Parent = u2437
local u2462 = Instance.new("UIScale")

for i6, i7 in {} do
    u2462[i6] = i7
end

u2462.Parent = u2437
v21 = {
    Name = "FreeMouse",
    BackgroundTransparency = 1,
    Text = "",
    Modal = true,
    Size = UDim2.fromOffset(0, 0),
}
local TextButton = Instance.new("TextButton")

for i8, i9 in v21 do
    TextButton[i8] = i9
end

TextButton.Parent = u2437
label(
    u2437,
    {
        Name = "Title",
        TextSize = 28,
        Text = "GOLD SHOP",
        Position = UDim2.fromOffset(22, 12),
        Size = UDim2.fromOffset(400, 34),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u2330,
    }
)

label(
    u2437,
    {
        Name = "Sub",
        TextSize = 14,
        Text = "Free rewards, the Robux shop and your skill points.",
        Position = UDim2.fromOffset(204, 22),
        Size = UDim2.fromOffset(500, 20),
        Font = Enum.Font.Gotham,
        TextColor3 = u2452,
    }
)

v21 = button(
    u2437,
    {
        Name = "Close",
        Text = "X",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -14, 0, 12),
        Size = UDim2.fromOffset(38, 38),
        BackgroundColor3 = u2449,
        TextColor3 = u2451,
    }
)
local v22 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u2450}
local v23 = Instance.new("UIStroke")

for i10, i11 in v22 do
    v23[i10] = i11
end

v23.Parent = v21
local u2464 = {}

local function glow(a1, a2) -- Line: 93; upvalues: u2464 (val)
    local Glow = a1:FindFirstChild("Glow")

    if not Glow then
        local v1 = {
            Name = "Glow",
            Thickness = 3,
            Enabled = false,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = Color3.fromRGB(230, 255, 150),
        }
        Glow = Instance.new("UIStroke")

        for i, j in v1 do
            Glow[i] = j
        end

        Glow.Parent = a1
    end

    Glow.Enabled = a2
    u2464[Glow] = a2 or nil
end

local function card(a1, a2, a3, a4, a5, a6)
    -- Line: 98
    -- upvalues: u2448 (val), u2437 (val), u2450 (val), label (val), u2330 (val)
    local v1 = {
        BorderSizePixel = 0,
        Name = a1,
        Position = UDim2.fromOffset(a2, a3),
        Size = UDim2.fromOffset(a4, a5),
        BackgroundColor3 = u2448,
    }
    local v2 = Instance.new("Frame")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = u2437
    local v3 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u2450}
    v1 = Instance.new("UIStroke")

    for k, n in v3 do
        v1[k] = n
    end

    v1.Parent = v2

    if a6 then
        label(
            v2,
            {
                Name = "Head",
                TextSize = 16,
                Position = UDim2.fromOffset(12, 8),
                Size = UDim2.new(1, -24, 0, 20),
                Font = Enum.Font.GothamBlack,
                TextColor3 = u2330,
                Text = a6,
            }
        )
    end

    return v2
end

local v24 = card("Daily", 20, 104, 920, 200, "DAILY REWARD")
local u2468 = label(
    v24,
    {
        Name = "Info",
        TextSize = 13,
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 18),
        Font = Enum.Font.Gotham,
        TextColor3 = u2452,
    }
)
local u2469 = {}
local v25 = #RRShopCoreOld.DAILY

for i12 = 1, v25 do
    v1 = i12 - 1
    v4 = {
        BorderSizePixel = 0,
        Name = "Day" .. i12,
        Position = UDim2.fromOffset(v1 * 64 + 12, 56),
        Size = UDim2.fromOffset(60, 70),
        BackgroundColor3 = u2449,
    }
    v3 = Instance.new("Frame")

    for i13, i14 in v4 do
        v3[i13] = i14
    end

    v3.Parent = v24
    v4 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u2450}
    v2 = Instance.new("UIStroke")

    for i15, i16 in v4 do
        v2[i15] = i16
    end

    v2.Parent = v3
    v1 = label(
        v3,
        {
            Name = "N",
            TextSize = 11,
            Position = UDim2.fromOffset(0, 5),
            Size = UDim2.new(1, 0, 0, 14),
            Font = Enum.Font.GothamBold,
            TextColor3 = u2452,
            TextXAlignment = Enum.TextXAlignment.Center,
            Text = "DAY " .. i12,
        }
    )
    v6 = {
        Name = "Cash",
        TextSize = 15,
        TextWrapped = false,
        Position = UDim2.fromOffset(0, 24),
        Size = UDim2.new(1, 0, 0, 20),
        Font = Enum.Font.GothamBlack,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
    v10 = RRShopCoreOld.DAILY[i12]
    v6.Text = "$"
        .. (v10 >= 1000 and (string.format("%g", v10 / 1000)) .. "K" or tostring(v10))
    v4 = label(v3, v6)
    v5 = label(
        v3,
        {
            Name = "Mark",
            TextSize = 11,
            Position = UDim2.fromOffset(0, 48),
            Size = UDim2.new(1, 0, 0, 16),
            Font = Enum.Font.GothamBold,
            TextXAlignment = Enum.TextXAlignment.Center,
        }
    )
    u2469[i12] = {
        frame = v3,
        edge = v2,
        day = v1,
        cash = v4,
        mark = v5,
    }
end

local u2458 = button(
    v24,
    {
        Name = "Claim",
        TextSize = 17,
        Position = UDim2.new(0, 12, 1, -58),
        Size = UDim2.new(1, -24, 0, 46),
    }
)
u2458.Activated:Connect(function() -- Line: 119; upvalues: RRShop (val)
    RRShop:FireServer("daily")
end)

v25 = card("Playtime", 20, 314, 920, 150, "PLAYTIME REWARD")
label(
    v25,
    {
        Name = "Info",
        TextSize = 13,
        Text = "Play today, claim here. Once a day each.",
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 18),
        Font = Enum.Font.Gotham,
        TextColor3 = u2452,
    }
)

local u2470 = {}
v1 = nil
v2 = nil

for i17, i18 in RRShopCoreOld.PLAY, v1, v2 do
    v5 = 54 + (i17 - 1) * 46
    v6 = label(
        v25,
        {
            TextSize = 15,
            Name = i18.key,
            Position = UDim2.fromOffset(12, v5 + 2),
            Size = UDim2.fromOffset(200, 18),
            Font = Enum.Font.GothamBlack,
            Text = i18.name .. "   " .. "$" .. Loot.number((math.floor(i18.cash))),
        }
    )
    v8 = {
        BorderSizePixel = 0,
        Name = i18.key .. "Bar",
        Position = UDim2.fromOffset(12, v5 + 24),
        Size = UDim2.new(1, -166, 0, 8),
        BackgroundColor3 = u2449,
    }
    v7 = Instance.new("Frame")

    for i19, i20 in v8 do
        v7[i19] = i20
    end

    v7.Parent = v25
    v9 = {
        Name = "Fill",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = u2330,
    }
    v8 = Instance.new("Frame")

    for i21, i22 in v9 do
        v8[i21] = i22
    end

    v8.Parent = v7
    v7 = button(
        v25,
        {
            TextSize = 14,
            Name = i18.key .. "Claim",
            Position = UDim2.new(1, -142, 0, v5),
            Size = UDim2.fromOffset(130, 36),
        }
    )

    v7.Activated:Connect(function() -- Line: 130; upvalues: RRShop (val), i18 (val)
        RRShop:FireServer("play", i18.key)
    end)

    u2470[i17] = {e = i18, name = v6, bar = v8, btn = v7}
end

local v26 = card("VIP", 20, 104, 380, 168, "VIP")
label(
    v26,
    {
        Name = "Perks",
        TextSize = 13,
        Position = UDim2.fromOffset(12, 32),
        Size = UDim2.new(1, -24, 0, 70),
        Font = Enum.Font.Gotham,
        Text = "+"
            .. (math.floor(RRShopCoreOld.VIP.sell * 100 + 0.5))
                .. " % cash on every Fence sale\n+"
                    .. (math.floor(RRShopCoreOld.VIP.wash * 100 + 0.5))
                        .. " % faster money cleaning\nYours forever. A wipe does not take it.",
    }
)

local u2114 = button(
    v26,
    {
        Name = "Buy",
        TextSize = 17,
        Position = UDim2.new(0, 12, 1, -52),
        Size = UDim2.new(1, -24, 0, 40),
    }
)
u2114.Activated:Connect(function() -- Line: 139; upvalues: RRShop (val)
    RRShop:FireServer("buy", "vip")
end)

v2 = card("Pack", 20, 282, 380, 168, "STARTER PACK")
v3 = {}
v5 = nil
v6 = nil

for i23, i24 in RRShopCoreOld.PACK.items, v5, v6 do
    v9 = Loot.ITEMS[i24[1]]
    table.insert(v3, (1 < i24[2] and i24[2] .. "x " or "") .. (v9 and v9.name or i24[1]))
end

label(
    v2,
    {
        Name = "Items",
        TextSize = 12,
        Position = UDim2.fromOffset(12, 32),
        Size = UDim2.new(1, -24, 0, 70),
        Font = Enum.Font.Gotham,
        Text = (table.concat(v3, ", ")) .. ".\nOnce per wipe.",
    }
)

local u1835 = button(
    v2,
    {
        Name = "Buy",
        TextSize = 17,
        Position = UDim2.new(0, 12, 1, -52),
        Size = UDim2.new(1, -24, 0, 40),
    }
)
u1835.Activated:Connect(function() -- Line: 151; upvalues: RRShop (val)
    RRShop:FireServer("buy", "pack")
end)

v4 = card("Gear", 414, 104, 526, 222, "BEGINNER GEAR")
label(
    v4,
    {
        Name = "Info",
        TextSize = 12,
        Position = UDim2.fromOffset(160, 10),
        Size = UDim2.new(1, -172, 0, 18),
        Font = Enum.Font.Gotham,
        TextColor3 = u2452,
        TextXAlignment = Enum.TextXAlignment.Right,
        Text = "Each buy of the same item triples its price. Back to "
            .. RRShopCoreOld.LADDER[1] .. " at every wipe.",
    }
)

local u1586 = {}
v7 = nil
v8 = nil

for i25, i26 in RRShopCoreOld.ITEMS, v7, v8 do
    v11 = Loot.ITEMS[i26]
    v12 = (i25 - 1) % 4
    v13 = math.floor((i25 - 1) / 4)
    v15 = {
        BorderSizePixel = 0,
        Name = i26,
        Position = UDim2.fromOffset(12 + v12 * 127, v13 * 92 + 36),
        Size = UDim2.fromOffset(121, 86),
        BackgroundColor3 = u2449,
    }
    v14 = Instance.new("Frame")

    for i27, i28 in v15 do
        v14[i27] = i28
    end

    v14.Parent = v4
    v16 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u2450}
    v15 = Instance.new("UIStroke")

    for i29, i30 in v16 do
        v15[i29] = i30
    end

    v15.Parent = v14

    if v11 and v11.rect then
        v15 = {
            Name = "Icon",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(6, 4),
            Size = UDim2.new(1, -12, 0, 30),
        }
        v16 = v11.sheet or Loot.ICONS or ""
        v15.Image = v16
        v15.ImageRectOffset = Vector2.new(v11.rect[1], v11.rect[2])
        v15.ImageRectSize = Vector2.new(v11.rect[3], v11.rect[4])
        v15.ScaleType = Enum.ScaleType.Fit
        v13 = Instance.new("ImageLabel")

        for i31, i32 in v15 do
            v13[i31] = i32
        end

        v13.Parent = v14
    end

    v17 = {
        Name = "Name",
        TextSize = 12,
        TextWrapped = false,
        Position = UDim2.fromOffset(4, 35),
        Size = UDim2.new(1, -8, 0, 15),
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
    v18 = v11 and v11.name or i26
    v17.Text = v18

    label(v14, v17)

    v12 = button(
        v14,
        {
            Name = "Buy",
            TextSize = 14,
            Position = UDim2.new(0, 6, 1, -32),
            Size = UDim2.new(1, -12, 0, 26),
        }
    )
    v12.Activated:Connect(function() -- Line: 169; upvalues: RRShop (val), i26 (val)
        RRShop:FireServer("buy", "item", i26)
    end)

    u1586[i26] = v12
end

v7 = {
    Name = "Season",
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(414, 336),
    Size = UDim2.fromOffset(526, 36),
    BackgroundColor3 = u2448,
}
v6 = Instance.new("Frame")

for i33, i34 in v7 do
    v6[i33] = i34
end

v6.Parent = u2437
v8 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u2450}
v7 = Instance.new("UIStroke")

for i35, i36 in v8 do
    v7[i35] = i36
end

v7.Parent = v6
label(
    v6,
    {
        Name = "Text",
        TextSize = 15,
        Text = "SEASON PASS     COMING SOON",
        Position = UDim2.fromOffset(12, 9),
        Size = UDim2.new(1, -24, 0, 20),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u2452,
    }
)

local u852 = button(
    u2437,
    {
        Name = "Collect",
        TextSize = 15,
        Visible = false,
        Position = UDim2.fromOffset(20, 480),
        Size = UDim2.fromOffset(380, 44),
    }
)
u852.Activated:Connect(function() -- Line: 178; upvalues: RRShop (val)
    RRShop:FireServer("collect")
end)

v7 = label(
    u2437,
    {
        Name = "Note",
        TextSize = 12,
        Text = "Gear bought here is normal gear: it goes into your bag and you can lose it when you die. Prices are in Robux.",
        Position = UDim2.fromOffset(414, 384),
        Size = UDim2.fromOffset(526, 30),
        Font = Enum.Font.Gotham,
        TextColor3 = u2452,
    }
)
local u886 = label(
    u2437,
    {
        Name = "Answer",
        TextSize = 14,
        TextWrapped = false,
        Position = UDim2.fromOffset(414, 492),
        Size = UDim2.fromOffset(526, 22),
        Font = Enum.Font.GothamBold,
        TextColor3 = u2453,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
)
local u887 = 0
local u888 = nil

pcall(function() -- Line: 188; upvalues: u888 (ref), ReplicatedStorage (val)
    u888 = require(ReplicatedStorage:WaitForChild("RRWipeUI", 5))
end)

local u907 = nil

if u888 and u888.pane then
    v12, v13 = pcall(
        u888.pane,
        u2437,
        {
            colors = {
                panel = u2447,
                cell = u2449,
                edge = u2450,
                text = u2451,
                soft = u2452,
                lime = u2330,
            },
        }
    )

    if v12 and v13 then
        v13.layout(20, 108, 920, 364)
    end
end

function v12() -- Line: 194; upvalues: u888 (ref)
    if u888 and u888.state then
        local success, v1
        success, _, v1 = pcall(u888.state)

        return success and tonumber(v1) or 0
    end

    return 0
end

local u916 = {
    {name = "REWARDS", parts = {v24, v25}},
    {name = "ROBUX SHOP", parts = {v26, v2, v4, v6, v7}},
    {name = "SKILL POINTS", parts = {}},
}
v14 = {
    Name = "Tabs",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(20, 54),
    Size = UDim2.fromOffset(920, 36),
}
v7 = Instance.new("Frame")

for i37, i38 in v14 do
    v7[i37] = i38
end

v7.Parent = u2437
local u967 = 1
local u968 = {}

function v6()
    -- Line: 202
    -- upvalues: glow (val), u968 (val), u967 (ref), claimable (val), RRShopCoreOld (val), LocalPlayer (val), u888 (ref)
    local v1
    local v2 = u968[1]
    local v3 = false

    if u967 ~= 1 then
        local v4 = claimable()
        v1 = 0

        for i, j in RRShopCoreOld.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
            v1 = v1 + j[2]
        end

        v3 = 0 < v4 - (if not (v1 > 0) then 0 else 1)
    end

    glow(v2, v3)

    v2 = u968[3]
    v3 = false

    if u967 ~= 3 then
        local v5

        if not u888 then
            v5 = 0
        elseif u888.state then
            local success
            success, _, v1 = pcall(u888.state)
            v5 = success and tonumber(v1) or 0
        else
            v5 = 0
        end

        v3 = v5 > 0
    end

    glow(v2, v3)
end

local u975 = nil

local function showTab(a1)
    -- Line: 207
    -- upvalues: u967 (ref), u916 (val), u968 (val), u2330 (val), u2449 (val), u2447 (val), u2451 (val), u907 (ref)
    -- upvalues: glow (val), claimable (val), RRShopCoreOld (val), LocalPlayer (val), u888 (ref), u975 (ref)
    -- upvalues: u2461 (val)
    local v1, v2, v3, v4
    u967 = math.clamp(a1, 1, #u916)
    local v5 = nil
    local v6 = nil

    for i, j in u916, v5, v6 do
        v3 = nil
        v4 = nil

        for k, n in j.parts, v3, v4 do
            v1 = i == u967
            n.Visible = v1
        end

        v2 = u968[i]
        v2.BackgroundColor3 = not (i ~= u967) and u2330 or u2449
        v2 = u968[i]
        v2.TextColor3 = not (i ~= u967) and u2447 or u2451
    end

    if u907 then
        u907.frame.Visible = u967 == 3

        if u967 == 3 then
            u907.refresh()
        end
    end

    v5 = u968[1]
    v6 = false

    if u967 ~= 1 then
        local v7 = claimable()
        v3 = 0

        for m, i5 in RRShopCoreOld.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
            v3 = v3 + i5[2]
        end

        v6 = 0 < v7 - (if not (v3 > 0) then 0 else 1)
    end

    glow(v5, v6)

    v5 = u968[3]
    v6 = false

    if u967 ~= 3 then
        local v8

        if not u888 then
            v8 = 0
        elseif u888.state then
            local success
            success, _, v3 = pcall(u888.state)
            v8 = success and tonumber(v3) or 0
        else
            v8 = 0
        end

        v6 = v8 > 0
    end

    glow(v5, v6)

    if u975 and u2461.Enabled then
        u975()
    end
end

for i39, i40 in u916 do
    v2 = button(
        v7,
        {
            TextSize = 16,
            Name = "Tab" .. i39,
            Position = UDim2.fromOffset((i39 - 1) * 310, 0),
            Size = UDim2.fromOffset(300, 36),
            Text = i40.name,
        }
    )
    u968[i39] = v2

    v2.Activated:Connect(function() -- Line: 224; upvalues: showTab (val), i39 (val)
        showTab(i39)
    end)
end

function v7(a1, a2, a3, a4) -- Line: 227; upvalues: u2330 (val), u2449 (val), u2447 (val), u2452 (val), glow (val)
    a1.Text = a2
    a1.BackgroundColor3 = a3 and u2330 or u2449
    a1.TextColor3 = a3 and u2447 or u2452
    a1.AutoButtonColor = a3

    glow(a1, a4 == true)
end

local function refresh()
    -- Line: 234
    -- upvalues: u2461 (val), RRShopCoreOld (val), glow (val), u968 (val), u967 (ref), claimable (val)
    -- upvalues: LocalPlayer (val), u888 (ref), u2469 (val), u2449 (val), u2330 (val), u2450 (val), u2452 (val)
    -- upvalues: u2451 (val), u2453 (val), u2468 (val), u2458 (val), Loot (val), u2447 (val), u2470 (val)
    -- upvalues: playState (val), u2114 (val), u2455 (val), u1835 (val), u1586 (val), u852 (val)
    local btn, btn_2, btn_3, v1, v2, v3, v4, v5, v6, v7, v8

    if not u2461.Enabled then
        return
    end

    local v9 = RRShopCoreOld.ids()
    local v10 = u968[1]
    local v11 = false

    if u967 ~= 1 then
        v6 = claimable()
        v7 = 0

        for i, j in RRShopCoreOld.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
            v7 = v7 + j[2]
        end

        v11 = 0 < v6 - (if not (v7 > 0) then 0 else 1)
    end

    glow(v10, v11)

    v10 = u968[3]
    v11 = false

    if u967 ~= 3 then
        if not u888 then
            v5 = 0
        elseif u888.state then
            local success
            success, _, v7 = pcall(u888.state)
            v5 = success and tonumber(v7) or 0
        else
            v5 = 0
        end

        v11 = v5 > 0
    end

    glow(v10, v11)

    v5, v6 = RRShopCoreOld.daily(LocalPlayer:GetAttribute("RRDailyDay"), LocalPlayer:GetAttribute("RRDailyAt"), tonumber((LocalPlayer:GetAttribute("RRShopToday"))) or RRShopCoreOld.dayOf(workspace:GetServerTimeNow()))
    local v12 = v6 and v5 - 1
        or math.floor((tonumber((LocalPlayer:GetAttribute("RRDailyDay")))) or 0)
    local v13 = v5
    v10 = v6
    v11 = v12
    v5 = u2469
    v6 = nil
    v12 = nil

    for k, n in v5, v6, v12 do
        v8 = k <= v11
        v1 = v10 and k == v13
        n.frame.BackgroundColor3 = v1 and Color3.fromRGB(62, 84, 24) or u2449
        v3 = v1 and u2330 or u2450
        n.edge.Color = v3
        v3 = if not v1 then 1 else 2
        n.edge.Thickness = v3
        v3 = v8 and u2452 or v1 and u2330 or u2451
        n.cash.TextColor3 = v3
        v3 = if not v8 then if not v1 then "" else "TODAY" else "CLAIMED"
        n.mark.Text = v3
        v3 = v8 and u2453 or u2330
        n.mark.TextColor3 = v3
        v3 = if not v8 then 11 else 9
        n.mark.TextSize = v3

        glow(n.frame, v1)
    end

    if not v10 then
        v11 = 86400 - workspace:GetServerTimeNow() % 86400
        u2468.Text = "Claimed today. Tomorrow: day "
            .. v13
                .. ", "
                    .. ("$" .. Loot.number((math.floor(RRShopCoreOld.DAILY[v13])))) .. "."
        u2458.Text = string.format("NEXT REWARD IN %d:%02d h", math.floor(v11 / 3600), (math.floor(v11 % 3600 / 60)))
        u2458.BackgroundColor3 = u2449
        u2458.TextColor3 = u2452
        u2458.AutoButtonColor = false

        glow(u2458, false)
    else
        u2468.Text = "Log in every day. Miss a day and it starts again at day 1."
        v5 = u2458
        v5.Text = "CLAIM DAY "
            .. v13
                .. "   " .. "$" .. Loot.number((math.floor(RRShopCoreOld.DAILY[v13])))
        v5.BackgroundColor3 = u2330 or u2449
        v5.TextColor3 = u2447 or u2452
        v5.AutoButtonColor = true

        glow(v5, true)
    end

    v5 = u2470
    v6 = nil
    v12 = nil

    for m, i5 in v5, v6, v12 do
        v8, v1, v2 = playState(i5.e)
        i5.bar.Size = UDim2.fromScale(if not v8 then math.clamp(v1 / i5.e.seconds, 0, 1) else 1, 1)
        v4 = v8 and u2453 or u2330
        i5.bar.BackgroundColor3 = v4

        if v8 then
            btn = i5.btn
            btn.Text = "CLAIMED"
            btn.BackgroundColor3 = u2449
            btn.TextColor3 = u2452
            btn.AutoButtonColor = false

            glow(btn, false)
        elseif not v2 then
            btn_3 = i5.btn
            btn_3.Text = (math.max(1, (math.ceil((i5.e.seconds - v1) / 60))))
                .. " MIN LEFT"
            btn_3.BackgroundColor3 = u2449
            btn_3.TextColor3 = u2452
            btn_3.AutoButtonColor = false

            glow(btn_3, false)
        else
            btn_2 = i5.btn
            btn_2.Text = "CLAIM"
            btn_2.BackgroundColor3 = u2330 or u2449
            btn_2.TextColor3 = u2447 or u2452
            btn_2.AutoButtonColor = true

            glow(btn_2, true)
        end
    end

    if LocalPlayer:GetAttribute("RRVip") == true then
        u2114.Text = "OWNED"
        u2114.BackgroundColor3 = u2449
        u2114.TextColor3 = u2452
        u2114.AutoButtonColor = false

        glow(u2114, false)
    elseif v9.vip ~= 0 then
        v5 = u2114
        v5.Text = u2455 .. " " .. RRShopCoreOld.VIP.robux
        v5.BackgroundColor3 = u2330 or u2449
        v5.TextColor3 = u2447 or u2452
        v5.AutoButtonColor = true

        glow(v5, false)
    else
        u2114.Text = "NOT ON SALE YET"
        u2114.BackgroundColor3 = u2449
        u2114.TextColor3 = u2452
        u2114.AutoButtonColor = false

        glow(u2114, false)
    end

    if LocalPlayer:GetAttribute("RRShopPack") == true then
        u1835.Text = "BOUGHT  -  BACK AFTER THE WIPE"
        u1835.BackgroundColor3 = u2449
        u1835.TextColor3 = u2452
        u1835.AutoButtonColor = false

        glow(u1835, false)

        u1835.TextSize = 12
    else
        if v9.pack ~= 0 then
            v5 = u1835
            v5.Text = u2455 .. " " .. RRShopCoreOld.PACK.robux
            v5.BackgroundColor3 = u2330 or u2449
            v5.TextColor3 = u2447 or u2452
            v5.AutoButtonColor = true

            glow(v5, false)
        else
            u1835.Text = "NOT ON SALE YET"
            u1835.BackgroundColor3 = u2449
            u1835.TextColor3 = u2452
            u1835.AutoButtonColor = false

            glow(u1835, false)
        end

        u1835.TextSize = 17
    end

    v10 = RRShopCoreOld.readLadder(LocalPlayer:GetAttribute("RRShopLad"))
    v6 = nil
    v12 = nil

    for i6, i7 in u1586, v6, v12 do
        v13 = RRShopCoreOld.stepOf(v10[i6])

        if RRShopCoreOld.productOf(i6, v13) ~= 0 then
            i7.Text = u2455 .. " " .. RRShopCoreOld.LADDER[v13]
            i7.BackgroundColor3 = u2330 or u2449
            i7.TextColor3 = u2447 or u2452
            i7.AutoButtonColor = true
        else
            i7.Text = "SOON"
            i7.BackgroundColor3 = u2449
            i7.TextColor3 = u2452
            i7.AutoButtonColor = false
        end

        glow(i7, false)
    end

    v10 = 0

    for i8, i9 in RRShopCoreOld.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
        v10 = v10 + i9[2]
    end

    u852.Visible = v10 > 0

    if v10 > 0 then
        v5 = u852
        v5.Text = "COLLECT  "
            .. v10 .. " BOUGHT ITEM" .. (if v10 ~= 1 then "S" else "") .. " (make room in your bag)"
        v5.BackgroundColor3 = u2330 or u2449
        v5.TextColor3 = u2447 or u2452
        v5.AutoButtonColor = true

        glow(v5, true)
    end
end

local u1041 = nil

if UserInputService.TouchEnabled then
    local v27 = u907
    u1041 = require(ReplicatedStorage:WaitForChild("RR_TouchShop"))(
        u2461,
        u2437,
        u916,
        v27,
        function() -- Line: 288; upvalues: u967 (ref)
            return u967
        end
    )
end

function u975() -- Line: 290; upvalues: u1041 (ref), u2462 (val)
    if u1041 and u1041() then
        u2462.Scale = 1
        return
    end

    local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
        or Vector2.new(1280, 720)
    u2462.Scale = math.min(1, ViewportSize.X / 1000, ViewportSize.Y / 596)
end

function v25() -- Line: 295; upvalues: u2461 (val), u975 (ref)
    if u2461.Enabled then
        u975()
    end
end

;(u2461:GetPropertyChangedSignal("AbsoluteSize")):Connect(v25)

if u1041 then
    (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v25)
    ;(u852:GetPropertyChangedSignal("Visible")):Connect(v25)
    ;(u886:GetPropertyChangedSignal("Text")):Connect(v25)
end

local function setOpen(a1)
    -- Line: 304
    -- upvalues: LocalPlayer (val), u975 (ref), u2461 (val), u2446 (ref), RunService (val), UserInputService (val)
    -- upvalues: u886 (val), showTab (val), claimable (val), u888 (ref), refresh (val), GuiService (val), u968 (val)
    -- upvalues: u967 (ref)
    local success_3, v1, v2, v3

    if not a1 then
        u975()

        u2461.Enabled = a1

        if u2446 then
            pcall(u2446.set, "goldshop", a1)
        end

        pcall(function() -- Line: 309; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRShopMouse")
        end)

        if a1 then
            RunService:BindToRenderStep(
                "RRShopMouse",
                Enum.RenderPriority.Last.Value + 1,
                function() -- Line: 311; upvalues: UserInputService (upval)
                    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                end
            )

            u886.Text = ""

            if claimable() ~= 0 then
                v1 = 1
            else
                if not u888 then
                    v2 = 0
                elseif u888.state then
                    success_3, _, v3 = pcall(u888.state)
                    v2 = success_3 and tonumber(v3) or 0
                else
                    v2 = 0
                end

                v1 = if not (v2 > 0) then 1 else 3
            end

            showTab(v1)
            refresh()

            if not UserInputService:GetLastInputType().Name:find("Gamepad") then
                return
            end

            GuiService.SelectedObject = u968[u967]

            return
        end

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2461) then
            GuiService.SelectedObject = nil
        end

        return
    end

    if not LocalPlayer:GetAttribute("RRWiping") and LocalPlayer:GetAttribute("RRDataReady") == true then
        u975()

        u2461.Enabled = a1

        if u2446 then
            pcall(u2446.set, "goldshop", a1)
        end

        pcall(function() -- Line: 309; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRShopMouse")
        end)

        if not a1 then
            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2461) then
                GuiService.SelectedObject = nil
            end

            return
        end

        RunService:BindToRenderStep(
            "RRShopMouse",
            Enum.RenderPriority.Last.Value + 1,
            function() -- Line: 311; upvalues: UserInputService (upval)
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
        )

        u886.Text = ""

        if claimable() ~= 0 then
            v1 = 1
        else
            if not u888 then
                v2 = 0
            elseif u888.state then
                success_3, _, v3 = pcall(u888.state)
                v2 = success_3 and tonumber(v3) or 0
            else
                v2 = 0
            end

            v1 = if not (v2 > 0) then 1 else 3
        end

        showTab(v1)
        refresh()

        if not UserInputService:GetLastInputType().Name:find("Gamepad") then
            return
        end

        GuiService.SelectedObject = u968[u967]
    end
end

v21.Activated:Connect(function()
    -- Line: 320
    -- upvalues: u975 (ref), u2461 (val), u2446 (ref), RunService (val), GuiService (val)
    u975()

    u2461.Enabled = false

    if u2446 then
        pcall(u2446.set, "goldshop", false)
    end

    pcall(function() -- Line: 309; upvalues: RunService (upval)
        RunService:UnbindFromRenderStep("RRShopMouse")
    end)

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2461) then
        GuiService.SelectedObject = nil
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 321
    -- upvalues: u2461 (val), u975 (ref), u2446 (ref), RunService (val), GuiService (val), showTab (val), u967 (ref)
    -- upvalues: u916 (val)
    if not a2 and u2461.Enabled then
        if a1.KeyCode == Enum.KeyCode.ButtonB then
            u975()

            u2461.Enabled = false

            if u2446 then
                pcall(u2446.set, "goldshop", false)
            end

            pcall(function() -- Line: 309; upvalues: RunService (upval)
                RunService:UnbindFromRenderStep("RRShopMouse")
            end)

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2461) then
                GuiService.SelectedObject = nil
            end
        end

        if a1.KeyCode == Enum.KeyCode.ButtonR1 then
            showTab(u967 % #u916 + 1)
            return
        end

        if a1.KeyCode == Enum.KeyCode.ButtonL1 then
            showTab((u967 - 2) % #u916 + 1)
        end
    end
end)

RRShop.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 326
    -- upvalues: setOpen (val), u887 (ref), u886 (val), u2453 (val), u2454 (val), refresh (val)
    if a1 == "open" then
        if workspace:GetAttribute("RRShopMode") ~= "old" then
            return
        end

        setOpen(true)

        return
    end

    if a1 == "notice" and type(a2) == "string" then
        u887 = u887 + 1
        local u16 = u887
        local v1 = u886
        u886.Text = a2
        v1.TextColor3 = a3 and u2453 or u2454

        task.delay(
            8,
            function() -- Line: 333; upvalues: u887 (upval), u16 (val), u886 (upval)
                if u887 == u16 then
                    u886.Text = ""
                end
            end
        )

        refresh()
    end
end)

for i41, i42 in {
    "RRVip",
    "RRShopPack",
    "RRShopLad",
    "RRShopOwed",
    "RRDailyDay",
    "RRDailyAt",
    "RRShopToday",
    "RRPlayToday",
    "RRPlayGot",
    "RRPlayDate",
    "RRSkillPts",
    "RRSkillPay",
    "RRSkillEye",
    "RRSkillWash",
} do
    (LocalPlayer:GetAttributeChangedSignal(i42)):Connect(refresh)
end

;(LocalPlayer:GetAttributeChangedSignal("RRWiping")):Connect(function()
    -- Line: 340
    -- upvalues: LocalPlayer (val), u975 (ref), u2461 (val), u2446 (ref), RunService (val), GuiService (val)
    if LocalPlayer:GetAttribute("RRWiping") then
        u975()

        u2461.Enabled = false

        if u2446 then
            pcall(u2446.set, "goldshop", false)
        end

        pcall(function() -- Line: 309; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRShopMouse")
        end)

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2461) then
            GuiService.SelectedObject = nil
        end
    end
end)

local u1182 = 0
RunService.Heartbeat:Connect(function(a1)
    -- Line: 344
    -- upvalues: u2461 (val), u2464 (val), u1182 (ref), refresh (val), LocalPlayer (val), u975 (ref), u2446 (ref)
    -- upvalues: RunService (val), GuiService (val)
    if u2461.Enabled then
        local v1 = math.sin((os.clock()) * 5) * 0.5 + 0.5

        for i in u2464 do
            i.Transparency = v1 * 0.7 + 0.15
        end
    end

    u1182 = u1182 + a1

    if u1182 < 1 then
        return
    end

    u1182 = 0

    if u2461.Enabled then
        refresh()

        local LS_Homes = workspace:FindFirstChild("LS_Homes")
            and workspace.LS_Homes:FindFirstChild("T" .. (tostring((LocalPlayer:GetAttribute("Plot")))))
        local RRGoldPC = LS_Homes and LS_Homes:FindFirstChild("RRGoldPC")
        local Character = LocalPlayer.Character
            and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

        if RRGoldPC
            and RRGoldPC.PrimaryPart
            and Character
            and 22 < (Character.Position - RRGoldPC.PrimaryPart.Position).Magnitude then
            local RRGoldPC_2
            local v2 = false

            for j, k in workspace.LS_Homes:GetChildren() do
                RRGoldPC_2 = k:FindFirstChild("RRGoldPC")

                if RRGoldPC_2
                    and RRGoldPC_2.PrimaryPart
                    and (Character.Position - RRGoldPC_2.PrimaryPart.Position).Magnitude <= 22 then
                    v2 = true
                    break
                end
            end

            if not v2 then
                u975()

                u2461.Enabled = false

                if u2446 then
                    pcall(u2446.set, "goldshop", false)
                end

                pcall(function() -- Line: 309; upvalues: RunService (upval)
                    RunService:UnbindFromRenderStep("RRShopMouse")
                end)

                if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2461) then
                    GuiService.SelectedObject = nil
                end
            end
        end
    end
end)

;(workspace:GetAttributeChangedSignal("RRShopMode")):Connect(function()
    -- Line: 369
    -- upvalues: u975 (ref), u2461 (val), u2446 (ref), RunService (val), GuiService (val)
    if workspace:GetAttribute("RRShopMode") ~= "old" then
        u975()

        u2461.Enabled = false

        if u2446 then
            pcall(u2446.set, "goldshop", false)
        end

        pcall(function() -- Line: 309; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRShopMouse")
        end)

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2461) then
            GuiService.SelectedObject = nil
        end
    end
end)