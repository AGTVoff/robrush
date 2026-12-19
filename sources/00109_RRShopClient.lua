-- Instance: Players.NebulaHub_041.PlayerScripts.RRShopClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRShopClient
-- Decompile time: 42.25 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24
local v25 = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local LocalPlayer = v25.LocalPlayer
local u4015 = LocalPlayer:WaitForChild("PlayerGui")
local RRShopCore = require(ReplicatedStorage:WaitForChild("RRShopCore"))
local Loot = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Loot"))
local RRShop = ReplicatedStorage:WaitForChild("RRShop")
local u4024 = nil

pcall(function() -- Line: 18; upvalues: u4024 (ref), ReplicatedStorage (val)
    u4024 = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Menus", 5))
end)

local u4025 = Color3.fromRGB(24, 26, 24)
local u4026 = Color3.fromRGB(35, 38, 34)
local u4027 = Color3.fromRGB(46, 49, 44)
local u3901 = Color3.fromRGB(197, 247, 53)
local u4028 = Color3.fromRGB(112, 146, 34)
local u4029 = Color3.fromRGB(249, 247, 235)
local u4030 = Color3.fromRGB(170, 172, 160)
local u4031 = Color3.fromRGB(118, 150, 84)
local u4032 = Color3.fromRGB(240, 110, 96)
local u4033 = utf8.char(57346)

local function v26(a1, a2, a3) -- Line: 26
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function v27(a1, a2, a3) -- Line: 32; upvalues: u4028 (val)
    local v1 = {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Thickness = a3 or 1,
        Color = a2 or u4028,
    }
    local v2 = Instance.new("UIStroke")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function label(a1, a2) -- Line: 33; upvalues: u4029 (val)
    local v1 = {
        BackgroundTransparency = 1,
        TextSize = 14,
        Text = "",
        TextWrapped = true,
        Font = Enum.Font.GothamBold,
        TextColor3 = u4029,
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

local function v28(a1, a2) -- Line: 39; upvalues: u3901 (val), u4025 (val)
    local v1 = {
        BorderSizePixel = 0,
        AutoButtonColor = true,
        TextSize = 15,
        Text = "",
        Selectable = true,
        BackgroundColor3 = u3901,
        Font = Enum.Font.GothamBlack,
        TextColor3 = u4025,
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

local function money(a1) -- Line: 44; upvalues: Loot (val)
    return "$" .. Loot.number((math.floor(a1)))
end

local function v29(a1) -- Line: 45
    return a1 >= 1000 and (string.format("%g", a1 / 1000)) .. "K" or tostring(a1)
end

local function num(a1) -- Line: 46; upvalues: LocalPlayer (val)
    return tonumber((LocalPlayer:GetAttribute(a1))) or 0
end

local function today() -- Line: 47; upvalues: LocalPlayer (val), RRShopCore (val)
    return tonumber((LocalPlayer:GetAttribute("RRShopToday")))
        or RRShopCore.dayOf(workspace:GetServerTimeNow())
end

local function dailyState() -- Line: 50; upvalues: RRShopCore (val), LocalPlayer (val)
    local v1, v2 = RRShopCore.daily(LocalPlayer:GetAttribute("RRDailyDay"), LocalPlayer:GetAttribute("RRDailyAt"), tonumber((LocalPlayer:GetAttribute("RRShopToday"))) or RRShopCore.dayOf(workspace:GetServerTimeNow()))
    local v3 = v2 and v1 - 1
        or math.floor((tonumber((LocalPlayer:GetAttribute("RRDailyDay")))) or 0)

    return v1, v2, v3
end

local function playState(a1) -- Line: 55; upvalues: RRShopCore (val), LocalPlayer (val)
    local v1 = RRShopCore.hasKey(LocalPlayer:GetAttribute("RRPlayGot"), a1.key)
    local v2 = tonumber((LocalPlayer:GetAttribute("RRPlayDate")))
    local v3 = tonumber((LocalPlayer:GetAttribute("RRShopToday")))
        or RRShopCore.dayOf(workspace:GetServerTimeNow())
    local v4 = v2 == v3 and (tonumber((LocalPlayer:GetAttribute("RRPlayToday"))) or 0) or 0

    return v1, v4, not v1 and a1.seconds <= v4
end

local function owedCount() -- Line: 60; upvalues: RRShopCore (val), LocalPlayer (val)
    local v1 = 0

    for i, j in RRShopCore.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
        v1 = v1 + j[2]
    end

    return v1
end

local function claimable() -- Line: 65; upvalues: LocalPlayer (val), RRShopCore (val), playState (val)
    local v1

    if LocalPlayer:GetAttribute("RRDataReady") ~= true then
        return 0
    end

    local v2 = 0
    local v3, v4 = RRShopCore.daily(LocalPlayer:GetAttribute("RRDailyDay"), LocalPlayer:GetAttribute("RRDailyAt"), tonumber((LocalPlayer:GetAttribute("RRShopToday"))) or RRShopCore.dayOf(workspace:GetServerTimeNow()))

    if not v4 or not (v3 - 1) then
        math.floor((tonumber((LocalPlayer:GetAttribute("RRDailyDay")))) or 0)
    end

    if v4 then
        v2 = v2 + 1
    end

    for i, j in RRShopCore.PLAY do
        _, _, v1 = playState(j)

        if v1 then
            v2 = v2 + 1
        end
    end

    v3 = 0

    for k, n in RRShopCore.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
        v3 = v3 + n[2]
    end

    if v3 > 0 then
        v2 = v2 + 1
    end

    return v2
end

local v30 = {
    Name = "RRShop",
    ResetOnSpawn = false,
    DisplayOrder = 75,
    Enabled = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u4038 = Instance.new("ScreenGui")

for i, j in v30 do
    u4038[i] = j
end

u4038.Parent = u4015
local v31 = {
    Name = "Shop",
    BorderSizePixel = 0,
    Active = true,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(960, 540),
    BackgroundColor3 = u4025,
}
local u4039 = Instance.new("Frame")

for k, n in v31 do
    u4039[k] = n
end

u4039.Parent = u4038
local v32 = {Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u3901 or u4028}
v31 = Instance.new("UIStroke")

for m, i5 in v32 do
    v31[m] = i5
end

v31.Parent = u4039
local u4040 = Instance.new("UIScale")

for i6, i7 in {} do
    u4040[i6] = i7
end

u4040.Parent = u4039
pcall(function() -- Line: 83; upvalues: u4039 (val)
    u4039.SelectionGroup = true
    local Stop = Enum.SelectionBehavior.Stop
    local Stop_2 = Enum.SelectionBehavior.Stop
    u4039.SelectionBehaviorUp = Stop
    u4039.SelectionBehaviorDown = Stop_2
    local Stop_3 = Enum.SelectionBehavior.Stop
    local Stop_4 = Enum.SelectionBehavior.Stop
    u4039.SelectionBehaviorLeft = Stop_3
    u4039.SelectionBehaviorRight = Stop_4
end)

v32 = {
    Name = "FreeMouse",
    BackgroundTransparency = 1,
    Text = "",
    Modal = true,
    Size = UDim2.fromOffset(0, 0),
}
local v33 = Instance.new("TextButton")

for i8, i9 in v32 do
    v33[i8] = i9
end

v33.Parent = u4039
label(
    u4039,
    {
        Name = "Title",
        TextSize = 28,
        Text = "GOLD SHOP",
        Position = UDim2.fromOffset(22, 12),
        Size = UDim2.fromOffset(400, 34),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u3901,
    }
)

label(
    u4039,
    {
        Name = "Sub",
        TextSize = 14,
        Text = "Free rewards, the Robux shop and your skill points.",
        Position = UDim2.fromOffset(204, 22),
        Size = UDim2.fromOffset(500, 20),
        Font = Enum.Font.Gotham,
        TextColor3 = u4030,
    }
)

v32 = v28(
    u4039,
    {
        Name = "Close",
        Text = "X",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -14, 0, 12),
        Size = UDim2.fromOffset(52, 40),
        BackgroundColor3 = u4027,
        TextColor3 = u4029,
    }
)
local v34 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u4028}
v33 = Instance.new("UIStroke")

for i10, i11 in v34 do
    v33[i10] = i11
end

v33.Parent = v32
local u4042 = {}

local function glow(a1, a2) -- Line: 94; upvalues: u4042 (val)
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
    u4042[Glow] = a2 or nil
end

local function v35(a1, a2, a3, a4, a5, a6)
    -- Line: 99
    -- upvalues: u4026 (val), u4039 (val), u4028 (val), label (val), u3901 (val)
    local v1 = {
        BorderSizePixel = 0,
        Name = a1,
        Position = UDim2.fromOffset(a2, a3),
        Size = UDim2.fromOffset(a4, a5),
        BackgroundColor3 = u4026,
    }
    local v2 = Instance.new("Frame")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = u4039
    local v3 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u4028}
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
                TextColor3 = u3901,
                Text = a6,
            }
        )
    end

    return v2
end

local v36 = v35("Daily", 20, 104, 920, 200, "DAILY REWARD")
local u4046 = label(
    v36,
    {
        Name = "Info",
        TextSize = 13,
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 18),
        Font = Enum.Font.Gotham,
        TextColor3 = u4030,
    }
)
local u4047 = {}
local v37 = #RRShopCore.DAILY

for i12 = 1, v37 do
    v1 = i12 - 1
    v4 = {
        BorderSizePixel = 0,
        Name = "Day" .. i12,
        Position = UDim2.fromOffset(v1 * 64 + 12, 56),
        Size = UDim2.fromOffset(60, 70),
        BackgroundColor3 = u4027,
    }
    v3 = Instance.new("Frame")

    for i13, i14 in v4 do
        v3[i13] = i14
    end

    v3.Parent = v36
    v4 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u4028}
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
            TextColor3 = u4030,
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
    v10 = RRShopCore.DAILY[i12]
    v9 = v10 >= 1000 and (string.format("%g", v10 / 1000)) .. "K" or tostring(v10)
    v6.Text = "$" .. v9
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
    u4047[i12] = {
        frame = v3,
        edge = v2,
        day = v1,
        cash = v4,
        mark = v5,
    }
end

local u4048 = v28(
    v36,
    {
        Name = "Claim",
        TextSize = 17,
        Position = UDim2.new(0, 12, 1, -58),
        Size = UDim2.new(1, -24, 0, 46),
    }
)
u4048.Activated:Connect(function() -- Line: 120; upvalues: RRShop (val)
    RRShop:FireServer("daily")
end)

local v38 = v35("Playtime", 20, 314, 920, 150, "PLAYTIME REWARD")
label(
    v38,
    {
        Name = "Info",
        TextSize = 13,
        Text = "Play today, claim here. Once a day each.",
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 18),
        Font = Enum.Font.Gotham,
        TextColor3 = u4030,
    }
)

local u4049 = {}
v2 = nil
v3 = nil

for i17, i18 in RRShopCore.PLAY, v2, v3 do
    v6 = 54 + (i17 - 1) * 46
    v7 = label(
        v38,
        {
            TextSize = 15,
            Name = i18.key,
            Position = UDim2.fromOffset(12, v6 + 2),
            Size = UDim2.fromOffset(200, 18),
            Font = Enum.Font.GothamBlack,
            Text = i18.name .. "   " .. "$" .. Loot.number((math.floor(i18.cash))),
        }
    )
    v9 = {
        BorderSizePixel = 0,
        Name = i18.key .. "Bar",
        Position = UDim2.fromOffset(12, v6 + 24),
        Size = UDim2.new(1, -166, 0, 8),
        BackgroundColor3 = u4027,
    }
    v8 = Instance.new("Frame")

    for i19, i20 in v9 do
        v8[i19] = i20
    end

    v8.Parent = v38
    v10 = {
        Name = "Fill",
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = u3901,
    }
    v9 = Instance.new("Frame")

    for i21, i22 in v10 do
        v9[i21] = i22
    end

    v9.Parent = v8
    v8 = v28(
        v38,
        {
            TextSize = 14,
            Name = i18.key .. "Claim",
            Position = UDim2.new(1, -142, 0, v6),
            Size = UDim2.fromOffset(130, 36),
        }
    )

    v8.Activated:Connect(function() -- Line: 131; upvalues: RRShop (val), i18 (val)
        RRShop:FireServer("play", i18.key)
    end)

    u4049[i17] = {e = i18, name = v7, bar = v9, btn = v8}
end

local function itemIcon(a1, a2, a3) -- Line: 137; upvalues: Loot (val)
    if a2 and a2.rect then
        local v1 = {Name = "Icon", BackgroundTransparency = 1}
        local sheet = a2.sheet or Loot.ICONS or ""
        v1.Image = sheet
        v1.ImageRectOffset = Vector2.new(a2.rect[1], a2.rect[2])
        v1.ImageRectSize = Vector2.new(a2.rect[3], a2.rect[4])
        v1.ScaleType = Enum.ScaleType.Fit

        for i, j in a3 do
            v1[i] = j
        end

        local ImageLabel = Instance.new("ImageLabel")

        for k, n in v1 do
            ImageLabel[k] = n
        end

        ImageLabel.Parent = a1

        return ImageLabel
    end

    return nil
end

v2 = v35("VIP", 20, 104, 300, 118, "VIP")

label(
    v2,
    {
        Name = "Perks",
        TextSize = 12,
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 46),
        Font = Enum.Font.Gotham,
        Text = "+"
            .. (math.floor(RRShopCore.VIP.sell * 100 + 0.5))
                .. " % cash on every Fence sale\n+"
                    .. (math.floor(RRShopCore.VIP.wash * 100 + 0.5))
                        .. " % faster money cleaning\nPermanent VIP.",
    }
)

v4 = {
    Name = "Tap",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Selectable = false,
    Size = UDim2.fromScale(1, 1),
}
v3 = Instance.new("TextButton")

for i23, i24 in v4 do
    v3[i23] = i24
end

v3.Parent = v2
v3 = v3.Activated

v3:Connect(function() -- Line: 147; upvalues: RRShop (val)
    RRShop:FireServer("buy", "vip")
end)

local u3627 = v28(
    v2,
    {
        Name = "Buy",
        TextSize = 16,
        Position = UDim2.new(0, 12, 1, -40),
        Size = UDim2.new(1, -24, 0, 32),
    }
)
u3627.Activated:Connect(function() -- Line: 149; upvalues: RRShop (val)
    RRShop:FireServer("buy", "vip")
end)

v4 = v35("Boost", 20, 230, 300, 112, RRShopCore.BOOST.mul .. "x MONEY CLEANING")
local u3629 = label(
    v4,
    {
        Name = "Info",
        TextSize = 12,
        Position = UDim2.fromOffset(12, 30),
        Size = UDim2.new(1, -24, 0, 34),
        Font = Enum.Font.Gotham,
    }
)
v7 = {
    Name = "Tap",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Selectable = false,
    Size = UDim2.fromScale(1, 1),
}
v6 = Instance.new("TextButton")

for i25, i26 in v7 do
    v6[i25] = i26
end

v6.Parent = v4
v6 = v6.Activated

v6:Connect(function() -- Line: 153; upvalues: RRShop (val)
    RRShop:FireServer("buy", "boost")
end)

local u3630 = v28(
    v4,
    {
        Name = "Buy",
        TextSize = 16,
        Position = UDim2.new(0, 12, 1, -40),
        Size = UDim2.new(1, -24, 0, 32),
    }
)
u3630.Activated:Connect(function() -- Line: 155; upvalues: RRShop (val)
    RRShop:FireServer("buy", "boost")
end)

v7 = v35("Cash", 20, 350, 300, 120, "CASH")
label(
    v7,
    {
        Name = "Info",
        TextSize = 11,
        Text = "Clean money, straight into your account.",
        Position = UDim2.fromOffset(70, 10),
        Size = UDim2.new(1, -82, 0, 16),
        Font = Enum.Font.Gotham,
        TextColor3 = u4030,
        TextXAlignment = Enum.TextXAlignment.Right,
    }
)

local u3631 = {}
v10 = nil
local v39 = nil

for i27, i28 in RRShopCore.CASH, v10, v39 do
    v12 = {
        BorderSizePixel = 0,
        Name = i28.key,
        Position = UDim2.fromOffset(12 + (i27 - 1) * 94, 34),
        Size = UDim2.fromOffset(88, 76),
        BackgroundColor3 = u4027,
    }
    v11 = Instance.new("Frame")

    for i29, i30 in v12 do
        v11[i29] = i30
    end

    v11.Parent = v7
    v13 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u4028}
    v12 = Instance.new("UIStroke")

    for i31, i32 in v13 do
        v12[i31] = i32
    end

    v12.Parent = v11
    v14 = {
        Name = "Cash",
        TextSize = 18,
        TextWrapped = false,
        Position = UDim2.fromOffset(0, 9),
        Size = UDim2.new(1, 0, 0, 22),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u3901,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
    v15 = i28.cash
    v14.Text = "$"
        .. (v15 >= 1000 and (string.format("%g", v15 / 1000)) .. "K" or tostring(v15))

    label(v11, v14)

    v13 = {
        Name = "Tap",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Selectable = false,
        Size = UDim2.fromScale(1, 1),
    }
    v12 = Instance.new("TextButton")

    for i33, i34 in v13 do
        v12[i33] = i34
    end

    v12.Parent = v11
    v12.Activated:Connect(function() -- Line: 168; upvalues: RRShop (val), i28 (val)
        RRShop:FireServer("buy", "cash", i28.key)
    end)

    v12 = v28(
        v11,
        {
            Name = "Buy",
            TextSize = 14,
            Position = UDim2.new(0, 6, 1, -32),
            Size = UDim2.new(1, -12, 0, 26),
        }
    )
    v12.Activated:Connect(function() -- Line: 170; upvalues: RRShop (val), i28 (val)
        RRShop:FireServer("buy", "cash", i28.key)
    end)

    u3631[i28.key] = v12
end

v9 = {}
local u3206 = {}
local u3207 = {}
local u816 = nil
local u3210 = nil
local u3211 = nil
v14 = nil
local v40 = nil

for i35, i36 in RRShopCore.KITS, v14, v40 do
    v29 = v35("Kit_" .. i36.key, 330, 104 + (i35 - 1) * 186, 250, 180, i36.name)
    v15 = 1
    v17 = nil
    v18 = nil

    for i37, i38 in i36.items, v17, v18 do
        v24 = Loot.ITEMS[i38[1]] or {}
        v24 = v24.rarity
        v15 = math.max(v15, v24 or 1)
    end

    v16 = {Name = "Rarity", BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 3)}
    v17 = Loot.RARITY_COLORS and Loot.RARITY_COLORS[v15] or u3901
    v16.BackgroundColor3 = v17
    v17 = Instance.new("Frame")

    for i39, i40 in v16 do
        v17[i39] = i40
    end

    v17.Parent = v29
    v15 = v28(
        v29,
        {
            Name = "Eye",
            TextSize = 18,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -8, 0, 8),
            Size = UDim2.fromOffset(60, 28),
            BackgroundColor3 = u4027,
            TextColor3 = u4029,
            Font = Enum.Font.GothamBold,
            Text = utf8.char(128065),
        }
    )
    v17 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u4028}
    v16 = Instance.new("UIStroke")

    for i41, i42 in v17 do
        v16[i41] = i42
    end

    v16.Parent = v15
    v15.Activated:Connect(function() -- Line: 184; upvalues: u816 (ref), i36 (val)
        if u816 then
            u816(i36)
        end
    end)

    u3207[i36.key] = v15
    v15 = 12

    for i43, i44 in i36.items do
        v21 = Loot.ITEMS[i44[1]]

        if v21 and v21.rect and v15 < 200 then
            itemIcon(
                v29,
                v21,
                {
                    Name = "I" .. i43,
                    Position = UDim2.fromOffset(v15, 36),
                    Size = UDim2.fromOffset(44, 40),
                }
            )

            v15 = v15 + 46
        end
    end

    label(
        v29,
        {
            Name = "Info",
            TextSize = 12,
            Text = "One-time use. Nothing is unlocked.",
            Position = UDim2.fromOffset(12, 82),
            Size = UDim2.new(1, -24, 0, 46),
            Font = Enum.Font.Gotham,
        }
    )

    v16 = {
        Name = "Tap",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Selectable = false,
        Position = UDim2.fromOffset(8, 36),
        Size = UDim2.new(1, -16, 0, 94),
    }
    v15 = Instance.new("TextButton")

    for i45, i46 in v16 do
        v15[i45] = i46
    end

    v15.Parent = v29
    v15.Activated:Connect(function() -- Line: 198; upvalues: u816 (ref), i36 (val)
        if u816 then
            u816(i36)
        end
    end)

    v15 = v28(
        v29,
        {
            Name = "Buy",
            TextSize = 16,
            Position = UDim2.new(0, 12, 1, -42),
            Size = UDim2.new(1, -24, 0, 34),
        }
    )
    v15.Activated:Connect(function() -- Line: 200; upvalues: RRShop (val), i36 (val)
        RRShop:FireServer("buy", "kit", i36.key)
    end)

    v16 = i36.key
    v9[i35] = v29
    u3206[v16] = v15
end

v13 = v35("Gear", 590, 104, 350, 282, "GEAR")
label(
    v13,
    {
        Name = "Info",
        TextSize = 11,
        Text = "",
        Position = UDim2.fromOffset(70, 10),
        Size = UDim2.new(1, -82, 0, 16),
        Font = Enum.Font.Gotham,
        TextColor3 = u4030,
        TextXAlignment = Enum.TextXAlignment.Right,
    }
)

local u2496 = {}
local v41 = nil
local v42 = nil

for i47, i48 in RRShopCore.ITEMS, v41, v42 do
    v17 = Loot.ITEMS[i48]
    v18 = (i47 - 1) % 3
    v19 = math.floor((i47 - 1) / 3)
    v21 = {
        BorderSizePixel = 0,
        Name = i48,
        Position = UDim2.fromOffset(12 + v18 * 110, v19 * 82 + 34),
        Size = UDim2.fromOffset(106, 76),
        BackgroundColor3 = u4027,
    }
    v20 = Instance.new("Frame")

    for i49, i50 in v21 do
        v20[i49] = i50
    end

    v20.Parent = v13
    v22 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u4028}
    v21 = Instance.new("UIStroke")

    for i51, i52 in v22 do
        v21[i51] = i52
    end

    v21.Parent = v20
    itemIcon(
        v20,
        v17,
        {Position = UDim2.fromOffset(6, 3), Size = UDim2.new(1, -12, 0, 26)}
    )

    v23 = {
        Name = "Name",
        TextSize = 11,
        TextWrapped = false,
        Position = UDim2.fromOffset(4, 30),
        Size = UDim2.new(1, -8, 0, 14),
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
    v24 = v17 and v17.name or i48
    v23.Text = v24

    label(v20, v23)

    v21 = {
        Name = "Tap",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Selectable = false,
        Size = UDim2.fromScale(1, 1),
    }
    v19 = Instance.new("TextButton")

    for i53, i54 in v21 do
        v19[i53] = i54
    end

    v19.Parent = v20
    v19.Activated:Connect(function() -- Line: 217; upvalues: RRShop (val), i48 (val)
        RRShop:FireServer("buy", "item", i48)
    end)

    v19 = v28(
        v20,
        {
            Name = "Buy",
            TextSize = 13,
            Position = UDim2.new(0, 6, 1, -28),
            Size = UDim2.new(1, -12, 0, 23),
        }
    )
    v19.Activated:Connect(function() -- Line: 219; upvalues: RRShop (val), i48 (val)
        RRShop:FireServer("buy", "item", i48)
    end)

    u2496[i48] = v19
end

v41 = {
    Name = "Season",
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(590, 394),
    Size = UDim2.fromOffset(350, 30),
    BackgroundColor3 = u4026,
}
v40 = Instance.new("Frame")

for i55, i56 in v41 do
    v40[i55] = i56
end

v40.Parent = u4039
v42 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u4028}
v41 = Instance.new("UIStroke")

for i57, i58 in v42 do
    v41[i57] = i58
end

v41.Parent = v40
label(
    v40,
    {
        Name = "Text",
        TextSize = 13,
        Text = "SEASON PASS     COMING SOON",
        Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -24, 0, 18),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u4030,
    }
)

local u946 = v28(
    u4039,
    {
        Name = "Collect",
        TextSize = 13,
        Visible = false,
        Position = UDim2.fromOffset(20, 480),
        Size = UDim2.fromOffset(380, 44),
    }
)
u946.Activated:Connect(function() -- Line: 228; upvalues: RRShop (val)
    RRShop:FireServer("collect")
end)

v41 = label(
    u4039,
    {
        Name = "Note",
        TextSize = 12,
        Text = "",
        Position = UDim2.fromOffset(590, 430),
        Size = UDim2.fromOffset(350, 40),
        Font = Enum.Font.Gotham,
        TextColor3 = u4030,
    }
)
local u980 = label(
    u4039,
    {
        Name = "Answer",
        TextSize = 14,
        TextWrapped = true,
        Position = UDim2.fromOffset(414, 484),
        Size = UDim2.fromOffset(526, 38),
        Font = Enum.Font.GothamBold,
        TextColor3 = u4031,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
)
local u981 = 0
local u982 = nil

pcall(function() -- Line: 238; upvalues: u982 (ref), ReplicatedStorage (val)
    u982 = require(ReplicatedStorage:WaitForChild("RRWipeUI", 5))
end)

local u1001 = nil

if u982 and u982.pane then
    v18, v19 = pcall(
        u982.pane,
        u4039,
        {
            colors = {
                panel = u4025,
                cell = u4027,
                edge = u4028,
                text = u4029,
                soft = u4030,
                lime = u3901,
            },
        }
    )

    if v18 and v19 then
        v19.layout(20, 108, 920, 364)
    end
end

function v18() -- Line: 244; upvalues: u982 (ref)
    if u982 and u982.state then
        local success, v1
        success, _, v1 = pcall(u982.state)

        return success and tonumber(v1) or 0
    end

    return 0
end

local u1010 = {}
v21 = {name = "ROBUX SHOP", parts = {v2, v4, v7, v9[1], v9[2], v13, v40, v41}}
u1010[1] = {name = "REWARDS", parts = {v36, v38}}
u1010[2] = v21
u1010[3] = {name = "SKILL POINTS", parts = {}}
v20 = {
    Name = "Tabs",
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(20, 54),
    Size = UDim2.fromOffset(920, 36),
}
v41 = Instance.new("Frame")

for i59, i60 in v20 do
    v41[i59] = i60
end

v41.Parent = u4039
local u1068 = 1
local u1069 = {}

function v40()
    -- Line: 252
    -- upvalues: glow (val), u1069 (val), u1068 (ref), claimable (val), RRShopCore (val), LocalPlayer (val), u982 (ref)
    local v1
    local v2 = u1069[1]
    local v3 = false

    if u1068 ~= 1 then
        local v4 = claimable()
        v1 = 0

        for i, j in RRShopCore.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
            v1 = v1 + j[2]
        end

        v3 = 0 < v4 - (if not (v1 > 0) then 0 else 1)
    end

    glow(v2, v3)

    v2 = u1069[3]
    v3 = false

    if u1068 ~= 3 then
        local v5

        if not u982 then
            v5 = 0
        elseif u982.state then
            local success
            success, _, v1 = pcall(u982.state)
            v5 = success and tonumber(v1) or 0
        else
            v5 = 0
        end

        v3 = v5 > 0
    end

    glow(v2, v3)
end

local u1076 = nil
local u1077 = nil
local u1078 = nil
local isSands = require(ReplicatedStorage:WaitForChild("RobRushPlace")).isSands
local u1088 = nil

local function showTab(a1)
    -- Line: 259
    -- upvalues: u1076 (ref), u4038 (val), u1077 (ref), u1068 (ref), u1010 (val), u1069 (val), u3901 (val), u4027 (val)
    -- upvalues: u4025 (val), u4029 (val), u1001 (ref), glow (val), claimable (val), RRShopCore (val), LocalPlayer (val)
    -- upvalues: u982 (ref), u1088 (ref)
    local v1, v2, v3, v4

    if a1 == 2 and u1076 and u1076.active() and u4038.Enabled then
        u1077(false)
        u1076.open()

        return
    end

    u1068 = math.clamp(a1, 1, #u1010)
    local v5 = nil
    local v6 = nil

    for i, j in u1010, v5, v6 do
        v3 = nil
        v4 = nil

        for k, n in j.parts, v3, v4 do
            v1 = i == u1068
            n.Visible = v1
        end

        v2 = u1069[i]
        v2.BackgroundColor3 = not (i ~= u1068) and u3901 or u4027
        v2 = u1069[i]
        v2.TextColor3 = not (i ~= u1068) and u4025 or u4029
    end

    if u1001 then
        u1001.frame.Visible = u1068 == 3

        if u1068 == 3 then
            u1001.refresh()
        end
    end

    v5 = u1069[1]
    v6 = false

    if u1068 ~= 1 then
        local v7 = claimable()
        v3 = 0

        for m, i5 in RRShopCore.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
            v3 = v3 + i5[2]
        end

        v6 = 0 < v7 - (if not (v3 > 0) then 0 else 1)
    end

    glow(v5, v6)

    v5 = u1069[3]
    v6 = false

    if u1068 ~= 3 then
        local v8

        if not u982 then
            v8 = 0
        elseif u982.state then
            local success
            success, _, v3 = pcall(u982.state)
            v8 = success and tonumber(v3) or 0
        else
            v8 = 0
        end

        v6 = v8 > 0
    end

    glow(v5, v6)

    if u1088 and u4038.Enabled then
        u1088()
    end
end

for i61, i62 in u1010 do
    v9 = v28(
        v41,
        {
            TextSize = 16,
            Name = "Tab" .. i61,
            Position = UDim2.fromOffset((i61 - 1) * 310, 0),
            Size = UDim2.fromOffset(300, 36),
            Text = i62.name,
        }
    )
    u1069[i61] = v9

    v9.Activated:Connect(function() -- Line: 277; upvalues: showTab (ref), i61 (val)
        showTab(i61)
    end)
end

function v41(a1, a2, a3, a4) -- Line: 280; upvalues: u3901 (val), u4027 (val), u4025 (val), u4030 (val), glow (val)
    a1.Text = a2
    a1.BackgroundColor3 = a3 and u3901 or u4027
    a1.TextColor3 = a3 and u4025 or u4030
    a1.AutoButtonColor = a3

    glow(a1, a4 == true)
end

local function refresh()
    -- Line: 287
    -- upvalues: u4038 (val), RRShopCore (val), glow (val), u1069 (val), u1068 (ref), claimable (val), LocalPlayer (val)
    -- upvalues: u982 (ref), u4047 (val), u4027 (val), u3901 (val), u4028 (val), u4030 (val), u4029 (val), u4031 (val)
    -- upvalues: u4046 (val), u4048 (val), Loot (val), u4025 (val), u4049 (val), playState (val), u3627 (val)
    -- upvalues: u4033 (val), u3629 (val), u3630 (val), u3631 (val), u3206 (val), u3210 (ref), u3211 (ref), u2496 (val)
    -- upvalues: u946 (val), isSands (val)
    local AutoButtonColor, BackgroundColor3, Text, TextColor3, btn, btn_2, btn_3, v1, v2, v3, v4, v5, v6, v7, v8, v9

    if not u4038.Enabled then
        return
    end

    local v10 = RRShopCore.ids()
    local v11 = u1069[1]
    local v12 = false

    if u1068 ~= 1 then
        v7 = claimable()
        v8 = 0

        for i, j in RRShopCore.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
            v8 = v8 + j[2]
        end

        v12 = 0 < v7 - (if not (v8 > 0) then 0 else 1)
    end

    glow(v11, v12)

    v11 = u1069[3]
    v12 = false

    if u1068 ~= 3 then
        if not u982 then
            v6 = 0
        elseif u982.state then
            local success
            success, _, v8 = pcall(u982.state)
            v6 = success and tonumber(v8) or 0
        else
            v6 = 0
        end

        v12 = v6 > 0
    end

    glow(v11, v12)

    v6, v7 = RRShopCore.daily(LocalPlayer:GetAttribute("RRDailyDay"), LocalPlayer:GetAttribute("RRDailyAt"), tonumber((LocalPlayer:GetAttribute("RRShopToday"))) or RRShopCore.dayOf(workspace:GetServerTimeNow()))
    local v13 = v7 and v6 - 1
        or math.floor((tonumber((LocalPlayer:GetAttribute("RRDailyDay")))) or 0)
    local v14 = v6
    v11 = v7
    v12 = v13
    v6 = u4047
    v7 = nil
    v13 = nil

    for k, n in v6, v7, v13 do
        v9 = k <= v12
        v1 = v11 and k == v14
        n.frame.BackgroundColor3 = v1 and Color3.fromRGB(62, 84, 24) or u4027
        v3 = v1 and u3901 or u4028
        n.edge.Color = v3
        v3 = if not v1 then 1 else 2
        n.edge.Thickness = v3
        v3 = v9 and u4030 or v1 and u3901 or u4029
        n.cash.TextColor3 = v3
        v3 = if not v9 then if not v1 then "" else "TODAY" else "CLAIMED"
        n.mark.Text = v3
        v3 = v9 and u4031 or u3901
        n.mark.TextColor3 = v3
        v3 = if not v9 then 11 else 9
        n.mark.TextSize = v3

        glow(n.frame, v1)
    end

    if not v11 then
        v12 = 86400 - workspace:GetServerTimeNow() % 86400
        u4046.Text = "Claimed today. Tomorrow: day "
            .. v14
                .. ", "
                    .. ("$" .. Loot.number((math.floor(RRShopCore.DAILY[v14])))) .. "."
        u4048.Text = string.format("NEXT REWARD IN %d:%02d h", math.floor(v12 / 3600), (math.floor(v12 % 3600 / 60)))
        u4048.BackgroundColor3 = u4027
        u4048.TextColor3 = u4030
        u4048.AutoButtonColor = false

        glow(u4048, false)
    else
        u4046.Text = "Log in every day. Miss a day and it starts again at day 1."
        v6 = u4048
        v6.Text = "CLAIM DAY "
            .. v14
                .. "   " .. "$" .. Loot.number((math.floor(RRShopCore.DAILY[v14])))
        v6.BackgroundColor3 = u3901 or u4027
        v6.TextColor3 = u4025 or u4030
        v6.AutoButtonColor = true

        glow(v6, true)
    end

    v6 = u4049
    v7 = nil
    v13 = nil

    for m, i5 in v6, v7, v13 do
        v9, v1, v2 = playState(i5.e)
        i5.bar.Size = UDim2.fromScale(if not v9 then math.clamp(v1 / i5.e.seconds, 0, 1) else 1, 1)
        v4 = v9 and u4031 or u3901
        i5.bar.BackgroundColor3 = v4

        if v9 then
            btn = i5.btn
            btn.Text = "CLAIMED"
            btn.BackgroundColor3 = u4027
            btn.TextColor3 = u4030
            btn.AutoButtonColor = false

            glow(btn, false)
        elseif not v2 then
            btn_3 = i5.btn
            btn_3.Text = (math.max(1, (math.ceil((i5.e.seconds - v1) / 60))))
                .. " MIN LEFT"
            btn_3.BackgroundColor3 = u4027
            btn_3.TextColor3 = u4030
            btn_3.AutoButtonColor = false

            glow(btn_3, false)
        else
            btn_2 = i5.btn
            btn_2.Text = "CLAIM"
            btn_2.BackgroundColor3 = u3901 or u4027
            btn_2.TextColor3 = u4025 or u4030
            btn_2.AutoButtonColor = true

            glow(btn_2, true)
        end
    end

    if LocalPlayer:GetAttribute("RRVip") == true then
        u3627.Text = "OWNED"
        u3627.BackgroundColor3 = u4027
        u3627.TextColor3 = u4030
        u3627.AutoButtonColor = false

        glow(u3627, false)
    elseif v10.vip ~= 0 then
        v6 = u3627
        v6.Text = u4033 .. " " .. RRShopCore.VIP.robux
        v6.BackgroundColor3 = u3901 or u4027
        v6.TextColor3 = u4025 or u4030
        v6.AutoButtonColor = true

        glow(v6, false)
    else
        u3627.Text = "NOT ON SALE YET"
        u3627.BackgroundColor3 = u4027
        u3627.TextColor3 = u4030
        u3627.AutoButtonColor = false

        glow(u3627, false)
    end

    v11 = (tonumber((LocalPlayer:GetAttribute("RRShopBoost"))) or 0) - workspace:GetServerTimeNow()

    if not (v11 > 0) then
        u3629.Text = "Your money cleaning desk works "
            .. RRShopCore.BOOST.mul
                .. "x as fast for " .. RRShopCore.BOOST.seconds / 3600 .. " hours. Stacks with VIP."
        u3629.TextColor3 = u4029
    else
        u3629.Text = string.format("ACTIVE: %d:%02d h left. Buy again to add %d hours.", math.floor(v11 / 3600), math.floor(v11 % 3600 / 60), RRShopCore.BOOST.seconds / 3600)
        u3629.TextColor3 = u3901
    end

    if RRShopCore.productOf("boost") ~= 0 then
        v6 = u3630
        v6.Text = u4033 .. " " .. RRShopCore.BOOST.robux
        v6.BackgroundColor3 = u3901 or u4027
        v6.TextColor3 = u4025 or u4030
        v6.AutoButtonColor = true

        glow(v6, false)
    else
        u3630.Text = "NOT ON SALE YET"
        u3630.BackgroundColor3 = u4027
        u3630.TextColor3 = u4030
        u3630.AutoButtonColor = false

        glow(u3630, false)
    end

    v7 = nil
    v13 = nil

    for i6, i7 in RRShopCore.CASH, v7, v13 do
        if RRShopCore.productOf("cash", i7.key) ~= 0 then
            v9 = u3631[i7.key]
            v9.Text = u4033 .. " " .. i7.robux
            v9.BackgroundColor3 = u3901 or u4027
            v9.TextColor3 = u4025 or u4030
            v9.AutoButtonColor = true
        else
            v9 = u3631[i7.key]
            v9.Text = "SOON"
            v9.BackgroundColor3 = u4027
            v9.TextColor3 = u4030
            v9.AutoButtonColor = false
        end

        glow(v9, false)
    end

    v11 = LocalPlayer:GetAttribute("RRShopPack")
    v11 = not (type(v11) ~= "string") and v11 or nil
    v7 = nil
    v13 = nil

    for i8, i9 in RRShopCore.KITS, v7, v13 do
        v14 = u3206[i9.key]

        if RRShopCore.hasKey(v11, i9.key) then
            v14.Text = "BOUGHT  -  BACK AFTER THE WIPE"
            v14.BackgroundColor3 = u4027
            v14.TextColor3 = u4030
            v14.AutoButtonColor = false

            glow(v14, false)

            v14.TextSize = 11
        elseif RRShopCore.productOf("kit", i9.key) ~= 0 then
            v14.Text = u4033 .. " " .. i9.robux
            v14.BackgroundColor3 = u3901 or u4027
            v14.TextColor3 = u4025 or u4030
            v14.AutoButtonColor = true

            glow(v14, false)

            v14.TextSize = 16
        else
            v14.Text = "NOT ON SALE YET"
            v14.BackgroundColor3 = u4027
            v14.TextColor3 = u4030
            v14.AutoButtonColor = false

            glow(v14, false)

            v14.TextSize = 15
        end

        if u3210 == i9 and u3211 then
            v9 = u3211
            v1 = u3211
            v2 = u3211
            v3 = u3211
            Text = v14.Text
            BackgroundColor3 = v14.BackgroundColor3
            TextColor3 = v14.TextColor3
            AutoButtonColor = v14.AutoButtonColor
            v9.Text = Text
            v1.BackgroundColor3 = BackgroundColor3
            v2.TextColor3 = TextColor3
            v3.AutoButtonColor = AutoButtonColor
        end
    end

    v7 = nil
    v13 = nil

    for i10, i11 in u2496, v7, v13 do
        if RRShopCore.productOf("item", i10) ~= 0 then
            v5 = RRShopCore.PRICE[i10]
            i11.Text = u4033 .. " " .. tostring(v5 or "?")
            i11.BackgroundColor3 = u3901 or u4027
            i11.TextColor3 = u4025 or u4030
            i11.AutoButtonColor = true
        else
            i11.Text = "SOON"
            i11.BackgroundColor3 = u4027
            i11.TextColor3 = u4030
            i11.AutoButtonColor = false
        end

        glow(i11, false)
    end

    v11 = 0

    for i12, i13 in RRShopCore.readOwed(LocalPlayer:GetAttribute("RRShopOwed")) do
        v11 = v11 + i13[2]
    end

    u946.Visible = v11 > 0

    if v11 > 0 and not isSands and workspace:GetAttribute("RRStoreActive") then
        u946.Text = "DELIVERY IN LOOTY SANDS"
        u946.BackgroundColor3 = u4027
        u946.TextColor3 = u4030
        u946.AutoButtonColor = false

        glow(u946, false)

        return
    end

    if v11 > 0 then
        v6 = u946
        v6.Text = "COLLECT  "
            .. v11 .. " BOUGHT ITEM" .. (if v11 ~= 1 then "S" else "") .. " (make room first)"
        v6.BackgroundColor3 = u3901 or u4027
        v6.TextColor3 = u4025 or u4030
        v6.AutoButtonColor = true

        glow(v6, true)
    end
end

local v43 = {
    Name = "KitShade",
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Visible = false,
    ZIndex = 19,
    Selectable = false,
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(0, 0, 0),
}
local u1154 = Instance.new("TextButton")

for i63, i64 in v43 do
    u1154[i63] = i64
end

u1154.Parent = u4039
v43 = {
    Name = "KitPanel",
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 20,
    Active = true,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(620, 372),
    BackgroundColor3 = u4025,
}
local u1184 = Instance.new("Frame")

for i65, i66 in v43 do
    u1184[i65] = i66
end

u1184.Parent = u4039
local v44 = {Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u3901 or u4028}
v43 = Instance.new("UIStroke")

for i67, i68 in v44 do
    v43[i67] = i68
end

v43.Parent = u1184
pcall(function() -- Line: 367; upvalues: u1184 (val)
    u1184.SelectionGroup = true
    local Stop = Enum.SelectionBehavior.Stop
    local Stop_2 = Enum.SelectionBehavior.Stop
    u1184.SelectionBehaviorUp = Stop
    u1184.SelectionBehaviorDown = Stop_2
    local Stop_3 = Enum.SelectionBehavior.Stop
    local Stop_4 = Enum.SelectionBehavior.Stop
    u1184.SelectionBehaviorLeft = Stop_3
    u1184.SelectionBehaviorRight = Stop_4
end)

local u1238 = label(
    u1184,
    {
        Name = "Title",
        TextSize = 22,
        ZIndex = 21,
        Position = UDim2.fromOffset(18, 12),
        Size = UDim2.new(1, -80, 0, 26),
        Font = Enum.Font.GothamBlack,
        TextColor3 = u3901,
    }
)
label(
    u1184,
    {
        Name = "Sub",
        TextSize = 13,
        ZIndex = 21,
        Text = "One-time use. Nothing is unlocked.",
        Position = UDim2.fromOffset(18, 40),
        Size = UDim2.new(1, -36, 0, 18),
        Font = Enum.Font.Gotham,
        TextColor3 = u4030,
    }
)

v36 = v28(
    u1184,
    {
        Name = "Close",
        Text = "X",
        ZIndex = 21,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 10),
        Size = UDim2.fromOffset(34, 34),
        BackgroundColor3 = u4027,
        TextColor3 = u4029,
    }
)
v44 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u4028}
v43 = Instance.new("UIStroke")

for i69, i70 in v44 do
    v43[i69] = i70
end

v43.Parent = v36
v44 = {
    Name = "Grid",
    BackgroundTransparency = 1,
    ZIndex = 21,
    Position = UDim2.fromOffset(18, 66),
    Size = UDim2.new(1, -36, 0, 236),
}
local u1310 = Instance.new("Frame")

for i71, i72 in v44 do
    u1310[i71] = i72
end

u1310.Parent = u1184
u3211 = v28(
    u1184,
    {
        Name = "Buy",
        TextSize = 17,
        ZIndex = 21,
        Position = UDim2.new(0, 18, 1, -56),
        Size = UDim2.new(1, -36, 0, 42),
    }
)

local function u1341()
    -- Line: 379
    -- upvalues: u3210 (ref), u1184 (val), u1154 (val), GuiService (val), u4038 (val), u3207 (val)
    local v1 = u3210
    u3210 = nil
    u1184.Visible = false
    u1154.Visible = false
    local SelectedObject = GuiService.SelectedObject

    if v1 and u4038.Enabled and SelectedObject and SelectedObject:IsDescendantOf(u1184) then
        GuiService.SelectedObject = u3207[v1.key]
    end
end

function u816(a1)
    -- Line: 386
    -- upvalues: u3210 (ref), u1310 (val), u1238 (val), Loot (val), u4027 (val), u4028 (val), itemIcon (val)
    -- upvalues: label (val), u4030 (val), u3901 (val), u1184 (val), u1154 (val), GuiService (val)
    -- upvalues: UserInputService (val), u4038 (val), u3211 (ref), refresh (val)
    local RARITY_COLORS, name, v1, v2, v3, v4, v5, v6, v7
    u3210 = a1

    u1310:ClearAllChildren()

    u1238.Text = a1.name .. "  -  WHAT YOU GET"
    local v8 = nil
    local v9 = nil

    for i, j in a1.items, v8, v9 do
        v4 = Loot.ITEMS[j[1]]
        v5 = (i - 1) % 5
        v6 = math.floor((i - 1) / 5)
        v1 = {
            BorderSizePixel = 0,
            ZIndex = 21,
            Name = j[1],
            Position = UDim2.fromOffset(v5 * 117, v6 * 118),
            Size = UDim2.fromOffset(113, 112),
            BackgroundColor3 = u4027,
        }
        v7 = Instance.new("Frame")

        for k, n in v1 do
            v7[k] = n
        end

        v7.Parent = u1310

        if not Loot.RARITY_COLORS then
            v1 = u4028
        else
            RARITY_COLORS = Loot.RARITY_COLORS
            v1 = RARITY_COLORS[v4 and v4.rarity or 1] or u4028
        end

        v3 = {
            Thickness = 2,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = v1 or u4028,
        }
        v2 = Instance.new("UIStroke")

        for m, i5 in v3 do
            v2[m] = i5
        end

        v2.Parent = v7

        if not itemIcon(
            v7,
            v4,
            {
                ZIndex = 22,
                Position = UDim2.fromOffset(8, 6),
                Size = UDim2.new(1, -16, 0, 58),
            }
        ) then
            v3 = {
                Name = "Kind",
                TextSize = 15,
                ZIndex = 22,
                Position = UDim2.fromOffset(0, 24),
                Size = UDim2.new(1, 0, 0, 22),
                Font = Enum.Font.GothamBlack,
                TextColor3 = u4030,
                TextXAlignment = Enum.TextXAlignment.Center,
            }
            v3.Text = string.upper((tostring(v4 and v4.type or "ITEM")))

            label(v7, v3)
        end

        v3 = {Name = "Name", TextSize = 11, ZIndex = 22}
        v3.Position = UDim2.fromOffset(4, 66)
        v3.Size = UDim2.new(1, -8, 0, 28)
        v3.Font = Enum.Font.GothamBold
        v3.TextXAlignment = Enum.TextXAlignment.Center
        name = v4 and v4.name or j[1]
        v3.Text = name

        label(v7, v3)

        label(
            v7,
            {
                Name = "Count",
                TextSize = 12,
                ZIndex = 22,
                Position = UDim2.fromOffset(4, 94),
                Size = UDim2.new(1, -8, 0, 14),
                Font = Enum.Font.GothamBlack,
                TextColor3 = u3901,
                TextXAlignment = Enum.TextXAlignment.Center,
                Text = "x" .. j[2],
            }
        )
    end

    u1184.Visible = true
    u1154.Visible = true
    local SelectedObject = GuiService.SelectedObject

    if UserInputService:GetLastInputType().Name:find("Gamepad")
        or SelectedObject and SelectedObject:IsDescendantOf(u4038) then
        GuiService.SelectedObject = u3211
    end

    refresh()
end

v36.Activated:Connect(function() -- Line: 409; upvalues: u1341 (ref)
    u1341()
end)

u1154.Activated:Connect(function() -- Line: 410; upvalues: u1341 (ref)
    u1341()
end)

u3211.Activated:Connect(function() -- Line: 411; upvalues: u3210 (ref), RRShop (val)
    if u3210 then
        RRShop:FireServer("buy", "kit", u3210.key)
    end
end)

;(u4038:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 412; upvalues: u4038 (val), u1341 (ref)
    if not u4038.Enabled then
        u1341()
    end
end)

local u1384 = showTab

function showTab(a1)
    -- Line: 414
    -- upvalues: GuiService (val), u1184 (val), u1341 (ref), u1384 (val), u4038 (val), u1069 (val)
    local SelectedObject = GuiService.SelectedObject
    local v1 = false

    if SelectedObject ~= nil then
        v1 = SelectedObject:IsDescendantOf(u1184)
    end

    u1341()
    u1384(a1)

    if v1 and u4038.Enabled then
        GuiService.SelectedObject = u1069[a1]
    end
end

local u1406 = nil

if UserInputService.TouchEnabled then
    local v45 = u1001
    u1406 = require(ReplicatedStorage:WaitForChild("RR_TouchShop"))(
        u4038,
        u4039,
        u1010,
        v45,
        function() -- Line: 424; upvalues: u1068 (ref)
            return u1068
        end
    )
end

function u1088() -- Line: 426; upvalues: u1406 (ref), u4040 (val)
    if u1406 and u1406() then
        u4040.Scale = 1
        return
    end

    local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
        or Vector2.new(1280, 720)
    u4040.Scale = math.min(1, ViewportSize.X / 1000, ViewportSize.Y / 596)
end

function v28() -- Line: 431; upvalues: u4038 (val), u1088 (ref)
    if u4038.Enabled then
        u1088()
    end
end

;(u4038:GetPropertyChangedSignal("AbsoluteSize")):Connect(v28)

if u1406 then
    (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v28)
    ;(u946:GetPropertyChangedSignal("Visible")):Connect(v28)
    ;(u980:GetPropertyChangedSignal("Text")):Connect(v28)
end

function u1077(a1, a2)
    -- Line: 440
    -- upvalues: u1078 (ref), u1076 (ref), LocalPlayer (val), u1088 (ref), u4038 (val), u4024 (ref), RunService (val)
    -- upvalues: UserInputService (val), u980 (val), showTab (ref), claimable (val), u982 (ref), refresh (val)
    -- upvalues: GuiService (val), u1069 (val), u1068 (ref)
    local success_3, v1, v2, v3, v4

    if a1 then
        u1078 = a2

        if u1076 then
            u1076.close()
        end
    end

    if not a1 then
        u1088()

        u4038.Enabled = a1

        if u4024 then
            pcall(u4024.set, "goldshop", a1)
        end

        pcall(function() -- Line: 446; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRShopMouse")
        end)

        if a1 then
            RunService:BindToRenderStep(
                "RRShopMouse",
                Enum.RenderPriority.Last.Value + 1,
                function() -- Line: 448; upvalues: UserInputService (upval)
                    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                end
            )

            u980.Text = ""
            v1 = showTab

            if claimable() ~= 0 then
                v2 = 1
            else
                if not u982 then
                    v3 = 0
                elseif u982.state then
                    success_3, _, v4 = pcall(u982.state)
                    v3 = success_3 and tonumber(v4) or 0
                else
                    v3 = 0
                end

                v2 = if not (v3 > 0) then 1 else 3
            end

            v1(v2)
            refresh()

            if not UserInputService:GetLastInputType().Name:find("Gamepad") then
                return
            end

            GuiService.SelectedObject = u1069[u1068]

            return
        end

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u4038) then
            GuiService.SelectedObject = nil
        end

        return
    end

    if not LocalPlayer:GetAttribute("RRWiping") and LocalPlayer:GetAttribute("RRDataReady") == true then
        u1088()

        u4038.Enabled = a1

        if u4024 then
            pcall(u4024.set, "goldshop", a1)
        end

        pcall(function() -- Line: 446; upvalues: RunService (upval)
            RunService:UnbindFromRenderStep("RRShopMouse")
        end)

        if not a1 then
            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u4038) then
                GuiService.SelectedObject = nil
            end

            return
        end

        RunService:BindToRenderStep(
            "RRShopMouse",
            Enum.RenderPriority.Last.Value + 1,
            function() -- Line: 448; upvalues: UserInputService (upval)
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
        )

        u980.Text = ""
        v1 = showTab

        if claimable() ~= 0 then
            v2 = 1
        else
            if not u982 then
                v3 = 0
            elseif u982.state then
                success_3, _, v4 = pcall(u982.state)
                v3 = success_3 and tonumber(v4) or 0
            else
                v3 = 0
            end

            v2 = if not (v3 > 0) then 1 else 3
        end

        v1(v2)
        refresh()

        if not UserInputService:GetLastInputType().Name:find("Gamepad") then
            return
        end

        GuiService.SelectedObject = u1069[u1068]
    end
end

u1076 = require(ReplicatedStorage:WaitForChild("RR_StoreView"))(function() -- Line: 457; upvalues: u1077 (ref)
    u1077(true, true)
end)

;(u4015:GetAttributeChangedSignal("RROpenStore")):Connect(function() -- Line: 458; upvalues: u1076 (ref), u4038 (val)
    if u1076.active() and not u4038.Enabled then
        u1076.open()
    end
end)

;(workspace:GetAttributeChangedSignal("RRStoreActive")):Connect(function()
    -- Line: 462
    -- upvalues: u4038 (val), u1068 (ref), u1077 (ref)
    if u4038.Enabled and u1068 == 2 then
        u1077(false)
    end
end)

v32.Activated:Connect(function() -- Line: 465; upvalues: u1077 (ref)
    u1077(false)
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 466
    -- upvalues: u4038 (val), u3210 (ref), u1341 (ref), u1077 (ref), showTab (ref), u1068 (ref), u1010 (val)
    if not a2 and u4038.Enabled then
        if a1.KeyCode == Enum.KeyCode.ButtonB then
            if not u3210 then
                u1077(false)
            else
                u1341()
            end
        end

        if a1.KeyCode == Enum.KeyCode.ButtonR1 then
            showTab(u1068 % #u1010 + 1)
            return
        end

        if a1.KeyCode == Enum.KeyCode.ButtonL1 then
            showTab((u1068 - 2) % #u1010 + 1)
        end
    end
end)

RRShop.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 471
    -- upvalues: u1077 (ref), u981 (ref), u980 (val), u4031 (val), u4032 (val), refresh (val)
    if a1 == "open" then
        if workspace:GetAttribute("RRShopMode") == "old" then
            return
        end

        u1077(true)

        return
    end

    if a1 == "notice" and type(a2) == "string" then
        u981 = u981 + 1
        local u16 = u981
        local v1 = u980
        u980.Text = a2
        v1.TextColor3 = a3 and u4031 or u4032

        task.delay(
            8,
            function() -- Line: 478; upvalues: u981 (upval), u16 (val), u980 (upval)
                if u981 == u16 then
                    u980.Text = ""
                end
            end
        )

        refresh()
    end
end)

for i73, i74 in {
    "RRVip",
    "RRShopPack",
    "RRShopBoost",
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
    (LocalPlayer:GetAttributeChangedSignal(i74)):Connect(refresh)
end

;(LocalPlayer:GetAttributeChangedSignal("RRWiping")):Connect(function()
    -- Line: 485
    -- upvalues: LocalPlayer (val), u1077 (ref)
    if LocalPlayer:GetAttribute("RRWiping") then
        u1077(false)
    end
end)

;(workspace:GetAttributeChangedSignal("RRShopMode")):Connect(function() -- Line: 486; upvalues: u1077 (ref)
    if workspace:GetAttribute("RRShopMode") == "old" then
        u1077(false)
    end
end)

local u1596 = 0
RunService.Heartbeat:Connect(function(a1)
    -- Line: 490
    -- upvalues: u4038 (val), u4042 (val), u1596 (ref), refresh (val), LocalPlayer (val), u1078 (ref), u1077 (ref)
    if u4038.Enabled then
        local v1 = math.sin((os.clock()) * 5) * 0.5 + 0.5

        for i in u4042 do
            i.Transparency = v1 * 0.7 + 0.15
        end
    end

    u1596 = u1596 + a1

    if u1596 < 1 then
        return
    end

    u1596 = 0

    if u4038.Enabled then
        refresh()

        local LS_Homes = workspace:FindFirstChild("LS_Homes")
            and workspace.LS_Homes:FindFirstChild("T" .. (tostring((LocalPlayer:GetAttribute("Plot")))))
        local RRGoldPC = LS_Homes and LS_Homes:FindFirstChild("RRGoldPC")
        local Character = LocalPlayer.Character
            and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

        if not u1078
            and RRGoldPC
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
                u1077(false)
            end
        end
    end
end)

task.spawn(function()
    -- Line: 516
    -- upvalues: RunService (val), u4015 (val), u4038 (val), LocalPlayer (val), claimable (val), UserInputService (val)
    -- upvalues: u4028 (val)
    local LS_Homes, PrimaryPart, v1, v2, v3, v4, v5, v6, v7
    local v8 = nil
    local u333 = nil
    local v9 = nil
    local u4 = RaycastParams.new()
    u4.FilterType = Enum.RaycastFilterType.Exclude
    u4.IgnoreWater = true
    u4.RespectCanCollide = true
    local u382 = nil
    local u9 = false
    local u10 = 0

    RunService.PreRender:Connect(function()
        -- Line: 525
        -- upvalues: u333 (ref), u4015 (upval), u382 (ref), u4038 (upval), u10 (ref), u4 (val), LocalPlayer (upval)
        -- upvalues: u9 (ref)
        if not u333 then
            return
        end

        local CurrentCamera = workspace.CurrentCamera
        local RRGoldStore = u4015:FindFirstChild("RRGoldStore")

        if CurrentCamera and u382 and u382.Parent and not u4038.Enabled then
            if RRGoldStore and RRGoldStore.Enabled then
                u333.Enabled = false
                return
            end

            local v1 = u382.Position + Vector3.new(0, 0.3499999940395355, 0)
            local v2 = v1 - CurrentCamera.CFrame.Position

            if 60 < v2.Magnitude then
                u333.Enabled = false
                return
            end

            local v3, v4 = CurrentCamera:WorldToViewportPoint(v1)

            if v4 and not (v3.Y < 104) and not (v3.X < 92) then
                local X = v3.X

                if not (CurrentCamera.ViewportSize.X - 92 < X) then
                    v4 = os.clock()

                    if u10 <= v4 then
                        u10 = v4 + 0.1
                        u4.FilterDescendantsInstances = {u382.Parent, LocalPlayer.Character}
                        u9 = workspace:Raycast(CurrentCamera.CFrame.Position, v2, u4) == nil
                    end

                    u333.Enabled = u9

                    if u9 then
                        u333.Text.Position = UDim2.fromOffset(math.round(v3.X), math.round(v3.Y) - 48)
                    end

                    return
                end
            end

            u333.Enabled = false

            return
        end

        u333.Enabled = false
    end)

    while true do
        task.wait(2)

        LS_Homes = workspace:FindFirstChild("LS_Homes")
        v6 = LS_Homes and LS_Homes:FindFirstChild("T" .. (tostring((LocalPlayer:GetAttribute("Plot")))))
        v5 = v6 and v6:FindFirstChild("RRGoldPC")
        PrimaryPart = v5 and v5.PrimaryPart
        v7 = PrimaryPart and claimable() or 0

        if not PrimaryPart or not (v7 > 0) then
            if v8 then
                v8:Destroy()

                v8 = nil
            end

            if v9 then
                v9:Destroy()

                v9 = nil
            end

            if u333 then
                u333:Destroy()

                u333 = nil
                u382 = nil
            end
        else
            if not v8 then
                if v8 then
                    v8:Destroy()
                end

                v1 = {
                    Name = "RRShopGlow",
                    Range = 8,
                    Brightness = 1.1,
                    Shadows = false,
                    Color = Color3.fromRGB(255, 214, 92),
                }
                v8 = Instance.new("PointLight")

                for i, j in v1 do
                    v8[i] = j
                end

                v8.Parent = PrimaryPart
            elseif v8.Parent ~= PrimaryPart then
                if v8 then
                    v8:Destroy()
                end

                v1 = {
                    Name = "RRShopGlow",
                    Range = 8,
                    Brightness = 1.1,
                    Shadows = false,
                    Color = Color3.fromRGB(255, 214, 92),
                }
                v8 = Instance.new("PointLight")

                for k, n in v1 do
                    v8[k] = n
                end

                v8.Parent = PrimaryPart
            end

            if not v9 then
                if v9 then
                    v9:Destroy()
                end

                v1 = {
                    Name = "RRShopOutline",
                    FillTransparency = 0.72,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 214, 92),
                    OutlineColor = Color3.fromRGB(255, 240, 170),
                    DepthMode = Enum.HighlightDepthMode.Occluded,
                }
                v9 = Instance.new("Highlight")

                for m, i5 in v1 do
                    v9[m] = i5
                end

                v9.Parent = v5
            elseif v9.Parent ~= v5 then
                if v9 then
                    v9:Destroy()
                end

                v1 = {
                    Name = "RRShopOutline",
                    FillTransparency = 0.72,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 214, 92),
                    OutlineColor = Color3.fromRGB(255, 240, 170),
                    DepthMode = Enum.HighlightDepthMode.Occluded,
                }
                v9 = Instance.new("Highlight")

                for i6, i7 in v1 do
                    v9[i6] = i7
                end

                v9.Parent = v5
            end

            if not u333 then
                if u333 then
                    u333:Destroy()
                end

                u382 = PrimaryPart
                u9 = false
                u10 = 0
                v3 = u4015
                v1 = Instance.new("ScreenGui")

                for i8, i9 in {
                    Name = "RRShopMark",
                    Enabled = false,
                    IgnoreGuiInset = true,
                    ResetOnSpawn = false,
                    DisplayOrder = -1,
                } do
                    v1[i8] = i9
                end

                v1.Parent = v3
                v2 = {
                    Name = "Text",
                    BackgroundTransparency = 0.15,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                }
                v3 = UserInputService.TouchEnabled and UDim2.fromOffset(144, 30)
                    or UDim2.fromOffset(176, 34)
                v2.Size = v3
                v2.BackgroundColor3 = Color3.fromRGB(26, 22, 10)
                v2.Font = Enum.Font.GothamBlack
                v2.TextSize = if not UserInputService.TouchEnabled then 16 else 13
                v2.TextColor3 = Color3.fromRGB(255, 214, 92)
                v3 = v1
                v1 = Instance.new("TextLabel")

                for i10, i11 in v2 do
                    v1[i10] = i11
                end

                v1.Parent = v3
                v4 = {
                    Thickness = 2,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = (Color3.fromRGB(255, 214, 92)) or u4028,
                }
                v3 = Instance.new("UIStroke")

                for i12, i13 in v4 do
                    v3[i12] = i13
                end

                v3.Parent = v1
            elseif u382 ~= PrimaryPart then
                if u333 then
                    u333:Destroy()
                end

                u382 = PrimaryPart
                u9 = false
                u10 = 0
                v3 = u4015
                v1 = Instance.new("ScreenGui")

                for i14, i15 in {
                    Name = "RRShopMark",
                    Enabled = false,
                    IgnoreGuiInset = true,
                    ResetOnSpawn = false,
                    DisplayOrder = -1,
                } do
                    v1[i14] = i15
                end

                v1.Parent = v3
                v2 = {
                    Name = "Text",
                    BackgroundTransparency = 0.15,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                }
                v3 = UserInputService.TouchEnabled and UDim2.fromOffset(144, 30)
                    or UDim2.fromOffset(176, 34)
                v2.Size = v3
                v2.BackgroundColor3 = Color3.fromRGB(26, 22, 10)
                v2.Font = Enum.Font.GothamBlack
                v2.TextSize = if not UserInputService.TouchEnabled then 16 else 13
                v2.TextColor3 = Color3.fromRGB(255, 214, 92)
                v3 = v1
                v1 = Instance.new("TextLabel")

                for i16, i17 in v2 do
                    v1[i16] = i17
                end

                v1.Parent = v3
                v4 = {
                    Thickness = 2,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    Color = (Color3.fromRGB(255, 214, 92)) or u4028,
                }
                v3 = Instance.new("UIStroke")

                for i18, i19 in v4 do
                    v3[i18] = i19
                end

                v3.Parent = v1
            end

            u333.Text.Text = if v7 ~= 1 then v7 .. " REWARDS READY" else "REWARD READY"
        end
    end
end)