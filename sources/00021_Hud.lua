-- Instance: ReplicatedStorage.RobRushWeapons.Hud
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushWeapons.Hud
-- Decompile time: 14.87 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9
local SandsStyle = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushUI")):WaitForChild("SandsStyle"))
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

game:GetService("TweenService")

local v10 = {}
local hud = SandsStyle.hud
local u2002 = {
    Image_Vignette = {0, 0, 190, 190},
    Size_cartridges = {193, 0, 24, 116},
    Bg_size_cartridges = {220, 0, 24, 116},
    Death = {247, 0, 93, 105},
    Marker_Shot = {343, 0, 24, 92},
    Image_InnerDamage = {370, 0, 318, 92},
    rc556_m1 = {691, 0, 233, 87},
    dp9_m1 = {0, 193, 119, 87},
    Marker_Headshot = {122, 193, 18, 81},
    Bg_Glow = {143, 193, 66, 67},
    Marker_AutoGun = {212, 193, 16, 64, 0, 20, 0, 20},
    Bg_HpBar = {231, 193, 64, 64, 18, 18, 18, 18},
    Icon_Inventory = {298, 193, 73, 61},
    Loading = {374, 193, 60, 60},
    BgSmall_Base_Pc = {437, 193, 56, 56, 10, 10, 10, 10},
    Equip_QuickSlot = {496, 193, 48, 48},
    Bg__Center = {547, 193, 40, 40},
    Icon_Knockout = {590, 193, 68, 38},
    Frame = {661, 193, 32, 32, 12, 7, 12, 8},
    Wrench = {696, 193, 32, 32},
    Select_Pc = {731, 193, 28, 28, 12, 12, 12, 12},
    Bg_Hint = {762, 193, 24, 24, 8, 8, 8, 8},
    Bg_hp_Hatching = {789, 193, 4, 16},
    _PixelSmooth = {796, 193, 14, 14, 6, 6, 6, 6},
    hold = {813, 193, 16, 8},
}
v10.R = u2002
v10.ATLAS = hud
local u2027 = Color3.new(0.93, 0.91, 0.89)
local v11 = Color3.new(0.09, 0.08, 0.08)
local v12 = Color3.new(0.77, 0.98, 0.19)
local v13 = Color3.new(0, 0.65, 0.93)
local u2047 = Color3.new(1, 0.28, 0.28)
local v14 = Color3.new(1, 0.33, 0.11)
v10.colors = {
    white = u2027,
    dark = v11,
    lime = v12,
    blue = v13,
    red = u2047,
    skull = v14,
}
local u2042 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
v12 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
v10.font = u2042
v10.fontMedium = v12

local function new(a1, a2, a3) -- Line: 34
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function img(a1, a2, a3) -- Line: 40; upvalues: u2002 (val), hud (val)
    local v1 = u2002[a1]
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = hud
    ImageLabel.ImageRectOffset = Vector2.new(v1[1], v1[2])
    ImageLabel.ImageRectSize = Vector2.new(v1[3], v1[4])

    if v1[5] then
        ImageLabel.ScaleType = Enum.ScaleType.Slice
        ImageLabel.SliceCenter = Rect.new(v1[5], v1[8], v1[3] - v1[7], v1[4] - v1[6])
    end

    for i, j in a2 do
        ImageLabel[i] = j
    end

    ImageLabel.Parent = a3

    return ImageLabel
end

v10.img = img

local function v15(a1, a2) -- Line: 56; upvalues: u2042 (val), u2027 (val)
    local v1 = Instance.new("TextLabel")

    for i, j in {BackgroundTransparency = 1, TextSize = 16, FontFace = u2042, TextColor3 = u2027} do
        v1[i] = j
    end

    v1.Parent = a2

    for k, n in a1 do
        v1[k] = n
    end

    return v1
end

local LocalPlayer = Players.LocalPlayer
local v16 = {
    Name = "RRHud",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 4,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local v17 = LocalPlayer:WaitForChild("PlayerGui")
local u2007 = Instance.new("ScreenGui")

for i, j in v16 do
    u2007[i] = j
end

u2007.Parent = v17
v17 = {
    Name = "Canvas",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
}
local u2067 = Instance.new("Frame")

for k, n in v17 do
    u2067[k] = n
end

u2067.Parent = u2007
local u2072 = Instance.new("UIScale")

for m, i5 in {} do
    u2072[m] = i5
end

u2072.Parent = u2067
local v18 = workspace.CurrentCamera.ViewportSize
local v19 = math.max(0.5, v18.Y / 1080)
u2072.Scale = v19
u2067.Size = UDim2.fromOffset(v18.X / v19, v18.Y / v19)

;(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
    -- Line: 68
    -- upvalues: u2072 (val), u2067 (val)
    local ViewportSize = workspace.CurrentCamera.ViewportSize
    local v1 = math.max(0.5, ViewportSize.Y / 1080)
    u2072.Scale = v1
    u2067.Size = UDim2.fromOffset(ViewportSize.X / v1, ViewportSize.Y / v1)
end)

v10.gui = u2007
v10.root = u2067
local u2077 = img(
    "Image_Vignette",
    {
        ImageTransparency = 1,
        ZIndex = 0,
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = Color3.new(0.48, 0.09, 0.08),
    },
    u2067
)
local u2082 = {}

for i6 = 1, 4 do
    v1 = {
        ImageTransparency = 1,
        ZIndex = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(318, 92),
        ImageColor3 = u2047,
        Position = UDim2.fromScale(0.5, 0.5),
    }
    u2082[i6] = (img("Image_InnerDamage", v1, u2067))

    u2082[i6]:SetAttribute("t0", 0)
end

local v20 = {
    Name = "Cross",
    BackgroundTransparency = 1,
    ZIndex = 5,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(0, 0),
}
local u2086 = Instance.new("Frame")

for i7, i8 in v20 do
    u2086[i7] = i8
end

u2086.Parent = u2067
local u2091 = img(
    "Bg__Center",
    {
        ZIndex = 6,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.fromOffset(5, 5),
        ImageColor3 = Color3.new(1, 1, 1),
    },
    u2086
)
local u2096 = {}

for i9, i10 in {0, 90, 180, 270} do
    v2 = {
        angle = math.rad(i10),
        ui = img(
            "Marker_AutoGun",
            {
                ImageTransparency = 0.1,
                SliceScale = 0.25,
                ZIndex = 6,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromOffset(4, 16),
                Rotation = i10,
                ImageColor3 = Color3.new(1, 1, 1),
            },
            u2086
        ),
    }
    u2096[i9] = v2
end

local u1993 = {}
local v21 = {0, 90, 180, 270}
v1 = nil
local v22 = nil

for i11, i12 in v21, v1, v22 do
    v4 = {
        BackgroundTransparency = 1,
        ZIndex = 6,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(40, 8),
        Rotation = i12,
    }
    v3 = Instance.new("Frame")
    v6 = nil

    for i13, i14 in v4, nil, v6 do
        v3[i13] = i14
    end

    v3.Parent = u2086

    for i15 = 0, 6 do
        v6 = (i15 + 0.5) * 0.1682945629189354 + -0.5890309702162739
        v7 = {
            BackgroundTransparency = 0.1,
            BorderSizePixel = 0,
            ZIndex = 6,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, math.sin(v6) * 36, 0, (1 - math.cos(v6)) * 36 + 1.5),
            Size = UDim2.fromOffset(7.05145687052042, 2),
            Rotation = math.deg(v6),
            BackgroundColor3 = Color3.new(1, 1, 1),
        }
        v8 = Instance.new("Frame")

        for i16, i17 in v7 do
            v8[i16] = i17
        end

        v8.Parent = v3
    end

    v4 = {angle = math.rad(i12), ui = v3}
    u1993[i11] = v4
end

local u1879 = {{-0.002464, 0.490631, 0, 0}, {0.078592, 1.00802, -0.072586, -0.072586}, {0.3, 0.5, 0, 0}}
local u1883 = Color3.new(1, 1, 1)
local u1887 = Color3.new(0, 0.651, 0.9255)
local u1891 = Color3.new(1, 0.2824, 0.2824)
local u491 = {}

for i18 = 1, 10 do
    v6 = {
        BackgroundTransparency = 1,
        ZIndex = 7,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(0, 0),
    }
    v5 = Instance.new("Frame")

    for i19, i20 in v6 do
        v5[i19] = i20
    end

    v5.Parent = u2086
    v6 = {}

    for i21, i22 in {0, 90, 180, 270} do
        v9 = {
            angle = math.rad(i22),
            normal = img(
                "Marker_Shot",
                {
                    ZIndex = 7,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(3, 16),
                    Rotation = i22,
                },
                v5
            ),
            head = img(
                "Marker_Headshot",
                {
                    ZIndex = 7,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromOffset(3, 26),
                    Rotation = i22,
                },
                v5
            ),
        }
        v6[i21] = v9
    end

    u491[i18] = {t0 = -10, factor = 0.2, box = v5, legs = v6}
end

local u591 = {{0, 0}, {0.2, 1}, {0.3, 0.6}, {1, 0.6}}
local u604 = {{0, 0, 0, 2.016}, {0.16, 1, 0, 0}, {0.36, 1, 0, 0}, {0.8, 0, 0, 0}}
local u644 = img(
    "Death",
    {
        ImageTransparency = 1,
        ZIndex = 8,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(60, 81),
        ImageColor3 = v14,
    },
    u2086
)

local function curve(a1, a2) -- Line: 133
    local v1, v2, v3, v4, v5, v6
    local v7 = #a1

    if a2 <= a1[1][1] then
        return a1[1][2]
    end

    if a1[v7][1] <= a2 then
        return a1[v7][2]
    end

    local v8 = v7 - 1

    for i = 1, v8 do
        v3 = a1[i]
        v4 = a1[i + 1]

        if a2 <= v4[1] then
            v5 = v4[1] - v3[1]
            v6 = (a2 - v3[1]) / v5
            v1 = v6 * v6
            v2 = v6 * v6 * v6

            return (2 * v2 - 3 * v1 + 1) * v3[2]
                + (v2 - 2 * v1 + v6) * v5 * (v3[4] or 0)
                + (-2 * v2 + 3 * v1) * v4[2]
                + (v2 - v1) * v5 * (v4[3] or 0)
        end
    end

    return a1[v7][2]
end

local function lin(a1, a2) -- Line: 148
    local v1, v2
    local v3 = #a1

    if a2 <= a1[1][1] then
        return a1[1][2]
    end

    local v4 = v3 - 1

    for i = 1, v4 do
        v1 = a1[i]
        v2 = a1[i + 1]

        if a2 <= v2[1] then
            return v1[2] + (v2[2] - v1[2]) * (a2 - v1[1]) / (v2[1] - v1[1])
        end
    end

    return a1[v3][2]
end

v7 = {
    Text = "No ammo",
    TextSize = 30,
    TextTransparency = 1,
    ZIndex = 6,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromOffset(0, 122),
    Size = UDim2.fromOffset(200, 50),
    TextColor3 = u2047,
}
local u679 = Instance.new("TextLabel")

for i23, i24 in {BackgroundTransparency = 1, TextSize = 16, FontFace = u2042, TextColor3 = u2027} do
    u679[i23] = i24
end

u679.Parent = u2086

for i25, i26 in v7 do
    u679[i25] = i26
end

v8 = {
    BackgroundTransparency = 1,
    ZIndex = 5,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromOffset(126, 0),
    Size = UDim2.fromOffset(14.3, 82.5),
}
local u719 = Instance.new("Frame")

for i27, i28 in v8 do
    u719[i27] = i28
end

u719.Parent = u2086
img(
    "Bg_size_cartridges",
    {ImageTransparency = 0, ZIndex = 5, Size = UDim2.fromScale(1, 1)},
    u719
)

local v23 = {
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 6,
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.fromScale(0, 1),
    Size = UDim2.fromScale(1, 1),
}
local u758 = Instance.new("Frame")

for i29, i30 in v23 do
    u758[i29] = i30
end

u758.Parent = u719
local u788 = img(
    "Size_cartridges",
    {
        ZIndex = 6,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromOffset(14.3, 82.5),
    },
    u758
)
local v24 = {
    Name = "Health",
    BackgroundTransparency = 1,
    ZIndex = 3,
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 38, 1, -36),
    Size = UDim2.fromOffset(292, 54),
}
local u807 = Instance.new("Frame")

for i31, i32 in v24 do
    u807[i31] = i32
end

u807.Parent = u2067
img(
    "Bg_HpBar",
    {
        ImageTransparency = 0.45,
        ZIndex = 3,
        SliceScale = 0.3,
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = v11,
    },
    u807
)

v24 = {
    BorderSizePixel = 0,
    ZIndex = 5,
    BackgroundColor3 = Color3.fromRGB(110, 226, 76),
    Position = UDim2.fromOffset(13, 12),
    Size = UDim2.fromOffset(9, 9),
}
local v25 = Instance.new("Frame")

for i33, i34 in v24 do
    v25[i33] = i34
end

v25.Parent = u807
v24 = {CornerRadius = UDim.new(1, 0)}
v9 = Instance.new("UICorner")

for i35, i36 in v24 do
    v9[i35] = i36
end

v9.Parent = v25
v24 = {
    TextSize = 16,
    ZIndex = 5,
    Position = UDim2.fromOffset(30, 4),
    Size = UDim2.fromOffset(246, 24),
    Text = string.lower(LocalPlayer.DisplayName),
    FontFace = v12,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}
local u903 = Instance.new("TextLabel")

for i37, i38 in {BackgroundTransparency = 1, TextSize = 16, FontFace = u2042, TextColor3 = u2027} do
    u903[i37] = i38
end

u903.Parent = u807

for i39, i40 in v24 do
    u903[i39] = i40
end

v24 = {
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    ZIndex = 4,
    BackgroundColor3 = v11,
    Position = UDim2.fromOffset(11, 33),
    Size = UDim2.fromOffset(270, 9),
}
local u940 = Instance.new("Frame")

for i41, i42 in v24 do
    u940[i41] = i42
end

u940.Parent = u807
v24 = {
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    ZIndex = 4,
    BackgroundColor3 = Color3.new(1, 0.12, 0.22),
    Size = UDim2.fromScale(1, 1),
}
local u966 = Instance.new("Frame")

for i43, i44 in v24 do
    u966[i43] = i44
end

u966.Parent = u940
v24 = {BorderSizePixel = 0, ZIndex = 5, BackgroundColor3 = u2027, Size = UDim2.fromScale(1, 1)}
local u988 = Instance.new("Frame")

for i45, i46 in v24 do
    u988[i45] = i46
end

u988.Parent = u940
v24 = {CornerRadius = UDim.new(0, 2)}
v9 = Instance.new("UICorner")

for i47, i48 in v24 do
    v9[i47] = i48
end

v9.Parent = u940
v24 = {CornerRadius = UDim.new(0, 2)}
v9 = Instance.new("UICorner")

for i49, i50 in v24 do
    v9[i49] = i50
end

v9.Parent = u966
v24 = {CornerRadius = UDim.new(0, 2)}
v9 = Instance.new("UICorner")

for i51, i52 in v24 do
    v9[i51] = i52
end

v9.Parent = u988
v24 = game:GetService("UserInputService")
v9 = true

if game.PlaceId ~= 134478737307892 then
    v9 = false

    if game.PlaceId == 0 then
        v9 = RunService:IsStudio() and workspace:GetAttribute("LSTouchRehearsal") == true
    end
end

if v9 and v24.TouchEnabled then
    local LS_TouchInput = require((game:GetService("ReplicatedStorage")):WaitForChild("LS_TouchInput"))
    local GuiService = game:GetService("GuiService")
    local AnchorPoint = u807.AnchorPoint
    local Position = u807.Position
    local Size = u807.Size
    local Size_2 = u903.Size
    local Size_3 = u940.Size

    require((game:GetService("ReplicatedStorage")):WaitForChild("RR_CityTouchStick")).mount(LS_TouchInput)

    local u1131 = Instance.new("UIScale")

    for i53, i54 in {Name = "TouchHealthScale"} do
        u1131[i53] = i54
    end

    u1131.Parent = u807

    local function v26()
        -- Line: 191
        -- upvalues: LS_TouchInput (val), u807 (val), u1131 (val), AnchorPoint (val), Position (val), u903 (val)
        -- upvalues: u940 (val), Size (val), Size_2 (val), Size_3 (val), GuiService (val), u2067 (val), u2072 (val)
        if not LS_TouchInput.active() then
            u807.AnchorPoint = AnchorPoint
            u807.Position = Position
            u1131.Scale = 1
            u807.Size = Size
            u903.Size = Size_2
            u940.Size = Size_3

            return
        end

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
        local AbsoluteSize = u2067.AbsoluteSize

        if not (AbsoluteSize.X < 1)
            and not (AbsoluteSize.Y < 1)
            and not (InsetArea.Width <= 16) then
            local v1 = math.min(210, (math.floor(InsetArea.Width * 0.33)))
            u1131.Scale = 0.8148148148148148 / u2072.Scale
            u807.Size = UDim2.fromOffset(v1 / 0.8148148148148148, 54)
            u903.Size = UDim2.new(1, -89, 0, 24)
            u940.Size = UDim2.new(1, -22, 0, 9)
            v1 = (Vector2.new(InsetArea.Min.X + 8, InsetArea.Max.Y - 8))
                - u2067.AbsolutePosition
            u807.AnchorPoint = Vector2.new(0, 1)
            u807.Position = UDim2.fromScale(v1.X / AbsoluteSize.X, v1.Y / AbsoluteSize.Y)
        end
    end

    ;(v24:GetPropertyChangedSignal("PreferredInput")):Connect(v26)
    ;(v24:GetPropertyChangedSignal("TouchEnabled")):Connect(v26)
    ;(GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(v26)
    ;(u2067:GetPropertyChangedSignal("AbsolutePosition")):Connect(v26)
    ;(u2067:GetPropertyChangedSignal("AbsoluteSize")):Connect(v26)
    ;(u2072:GetPropertyChangedSignal("Scale")):Connect(v26)
    v26()
end

require(script.Parent:WaitForChild("HudSlots"))(v10, u2067, u2002, hud)

local u1237 = {
    crosshair = false,
    gun = false,
    disp = 0,
    aimType = 0,
    linesHidden = false,
    dotX = 0,
    dotY = 0,
    ammoFrac = 1,
    hp = 1,
    showHealth = true,
    visible = true,
}

function v10.set(a1, a2) -- Line: 228; upvalues: u1237 (val)
    u1237[a1] = a2
end

local u1239 = -10
local u1240 = -10
local u1241 = 1
local u1242 = 1
local u1243 = 0
local u1244 = 0

function v10.hit(a1, a2, a3, a4) -- Line: 234; upvalues: u491 (val), u1891 (val), u1887 (val), u1883 (val)
    local v1 = u491[1]

    for i, j in u491 do
        if j.t0 < v1.t0 then
            v1 = j
        end
    end

    v1.t0 = os.clock()
    v1.head = a1 == "head"
    v1.factor = (tonumber(a4) or 0) * 3 * (1 + math.random() * 0.15) + 0.2
    v1.box.Rotation = 45 + (math.random() * 16 - 8)
    v1.box.Position = UDim2.fromOffset(math.random() * 4 - 2, math.random() * 4 - 2)
    local v2 = a3 and u1891 or a2 and u1887 or u1883

    for k, n in v1.legs do
        n.normal.Visible = not v1.head
        n.head.Visible = v1.head
        n.normal.ImageColor3 = v2
        n.head.ImageColor3 = v2
    end
end

function v10.kill() -- Line: 248; upvalues: u1239 (ref)
    u1239 = os.clock()
end

function v10.noAmmo() -- Line: 249; upvalues: u1240 (ref)
    u1240 = os.clock()
end

function v10.damage(a1, a2) -- Line: 251; upvalues: u1244 (ref), u2082 (val)
    local Attribute
    u1244 = math.min(1, u1244 + 0.25 + a1 / 60)

    if typeof(a2) ~= "Vector3" then
        return
    end

    local v1 = u2082[1]
    local v2 = (1 / 0)

    for i, j in u2082 do
        Attribute = j:GetAttribute("t0")

        if Attribute < v2 then
            v1 = j
            v2 = Attribute
        end
    end

    v1:SetAttribute("t0", (os.clock()))
    v1:SetAttribute("fx", a2.X)
    v1:SetAttribute("fz", a2.Z)
end

local function v27(a1) -- Line: 260
    return 1 - (1 - a1) ^ 3
end

RunService.RenderStepped:Connect(function(a1)
    -- Line: 261
    -- upvalues: u2007 (val), u1237 (val), u2086 (val), u2096 (val), u1993 (val), u2091 (val), u491 (val), curve (val)
    -- upvalues: u1879 (val), u1239 (ref), lin (val), u591 (val), u644 (val), u604 (val), u1240 (ref), u679 (val)
    -- upvalues: u719 (val), u758 (val), u788 (val), u807 (val), u1241 (ref), u1243 (ref), u1242 (ref), u988 (val)
    -- upvalues: u966 (val), u2027 (val), u2047 (val), u1244 (ref), u2077 (val), LocalPlayer (val), u2082 (val)
    local head, new, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = os.clock()
    u2007.Enabled = u1237.visible
    u2086.Visible = u1237.crosshair
    local v14 = math.max(0, u1237.disp or 0)
    local gun = u1237.gun and not u1237.linesHidden
    local v15 = u1237.aimType == 1
    local v16 = nil
    local v17 = nil

    for i, j in u2096, v16, v17 do
        v2 = v14 * 16 + 8
        j.ui.Position = UDim2.fromOffset(math.sin(j.angle) * v2, -math.cos(j.angle) * v2)
        v4 = gun and not v15
        j.ui.Visible = v4
    end

    for k, n in u1993 do
        v2 = v14 * 16 + 4
        n.ui.Position = UDim2.fromOffset(math.sin(n.angle) * v2, -math.cos(n.angle) * v2)
        n.ui.Visible = gun and v15
    end

    u2091.Position = UDim2.fromOffset(u1237.dotX or 0, u1237.dotY or 0)
    u2091.Visible = true
    v16 = nil
    v17 = nil

    for m, i5 in u491, v16, v17 do
        v15 = v13 - i5.t0

        if v15 < 0.6 then
            i5.box.Visible = true
            v12 = -0.2 + 2.2 * curve(u1879, v15) + i5.factor
            v14 = if not (v15 < 0.3) then 1 - (v15 - 0.3) / 0.3 else 1
            v3 = nil
            v4 = nil

            for i6, i7 in i5.legs, v3, v4 do
                head = i5.head and i7.head or i7.normal
                v7 = if not i5.head then 16 else 26
                v10 = v12 * 20
                v8 = v10 + (if not i5.head then 2 else -2) + v7 / 2
                head.Position = UDim2.fromOffset(math.sin(i7.angle) * v8, -math.cos(i7.angle) * v8)
                head.ImageTransparency = 1 - v14
            end
        elseif i5.box.Visible then
            i5.box.Visible = false
        end
    end

    local v18 = v13 - u1239

    if not (v18 < 1) then
        u644.ImageTransparency = 1
    else
        v16 = 1 + 0.5 * lin(u591, v18)
        u644.Size = UDim2.fromOffset(60 * v16, 81 * v16)
        u644.ImageTransparency = 1 - math.clamp(curve(u604, v18), 0, 1)
    end

    v18 = (v13 - u1240) / 1.2
    u679.TextTransparency = if not (v18 < 1) then
        1
    else
        if not (v18 < 0.6) then (v18 - 0.6) / 0.4 or 1 else 0
    local gun_2 = u1237.gun and u1237.crosshair
    u719.Visible = gun_2
    u758.Size = UDim2.fromScale(1, (math.clamp(u1237.ammoFrac, 0, 1)))
    u788.Size = UDim2.new(1, 0, 0, 82.5)
    u788.Position = UDim2.fromScale(0, 1)
    u807.Visible = u1237.showHealth
    v18 = math.clamp(u1237.hp, 0, 1)

    if v18 < u1241 then
        u1243 = v13 + 0.6
    end

    u1241 = v18

    if u1243 < v13 then
        u1242 = u1242 + (v18 - u1242) * math.min(1, 6 * v1)
    end

    if u1242 < v18 then
        u1242 = v18
    end

    u988.Size = UDim2.fromScale(v18, 1)
    u966.Size = UDim2.fromScale(u1242, 1)
    u988.BackgroundColor3 = v18 >= 0.995 and u2027 or u2047
    u1244 = math.max(0, u1244 - v1 * 1.4)
    v16 = v18 < 0.35 and (0.35 - v18) / 0.35 * (math.sin(v13 * 5) * 0.25 + 0.75) or 0
    u2077.ImageTransparency = 1 - math.clamp(math.max(u1244, v16 * 0.8), 0, 0.9)
    local LookVector = workspace.CurrentCamera.CFrame.LookVector
    v16 = math.atan2(-LookVector.X, -LookVector.Z)
    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local v19 = nil
    local v20 = nil

    for i8, i9 in u2082, v19, v20 do
        v4 = (v13 - i9:GetAttribute("t0")) / 1.2

        if not (v4 < 1) or not Character then
            i9.ImageTransparency = 1
        else
            v5 = (i9:GetAttribute("fx")) - Character.Position.X
            v6 = (i9:GetAttribute("fz")) - Character.Position.Z
            v6 = -math.deg((math.atan2(-v5, -v6)) - v16)
            i9.Rotation = v6
            new = UDim2.new
            v9 = math.sin((math.rad(v6))) * 230
            v11 = math.rad(v6)
            i9.Position = new(0.5, v9, 0.5, -math.cos(v11) * 230)
            v7 = if not (v4 < 0.4) then 0.05 + (v4 - 0.4) / 0.6 * 0.95 else 0.05
            i9.ImageTransparency = v7
        end
    end
end)

return v10