-- Instance: Players.NebulaHub_041.PlayerScripts.RoleClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RoleClient
-- Decompile time: 28.66 ms

local v1 = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushUI")):WaitForChild("SandsStyle"))
local v2 = game:GetService("Players")
local v3 = game:GetService("ReplicatedStorage")
local v4 = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = v2.LocalPlayer
v2 = game:GetService("UserInputService").TouchEnabled

if v2 then
    if game.PlaceId == 134478737307892 then
        v2 = v3:WaitForChild("RR_CityTouchContext")
    else
        v2 = false

        if game.PlaceId == 0 then
            v2 = game:GetService("RunService"):IsStudio()

            if v2 then
                v2 = false

                if workspace:GetAttribute("LSTouchRehearsal") == true then
                    v2 = v3:WaitForChild("RR_CityTouchContext")
                end
            end
        end
    end
end

local u73 = v2

if u73 then
    u73 = require(v2)
end

local u86 = require((v3:WaitForChild("RobRushWeapons")):WaitForChild("Hud"))
local v5 = v3:WaitForChild("RobRushCharacter")
local Roles = require(v5:WaitForChild("Roles"))
local AnimationIds = require(v5:WaitForChild("AnimationIds"))
local CharacterEvent = v5:WaitForChild("CharacterEvent")
local img = u86.img
local v6 = u86.colors
local white = v6.white
local dark = v6.dark
local lime = v6.lime
local v7 = v6.red
local u118 = Font.new(u86.font.Family, Enum.FontWeight.Bold, Enum.FontStyle.Italic)
local root = u86.root
local CIVILIAN = Roles.CIVILIAN
local CRIMINAL = Roles.CRIMINAL
local POLICE = Roles.POLICE
local G = Enum.KeyCode.G
local Q = Enum.KeyCode.Q
local F = Enum.KeyCode.F
local police = v1.police
local u130 = {
    Bg_Ellipse = {187, 0, 171, 171},
    Bar_Eclipse = {361, 0, 134, 134},
    Cry = {635, 0, 119, 117},
    GiveUp = {856, 0, 125, 104},
    Watch = {103, 187, 83, 69},
}

local function v8(a1, a2, a3) -- Line: 40
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function pimg(a1, a2, a3) -- Line: 46; upvalues: u130 (val), police (val)
    local v1 = u130[a1]
    local v2 = {
        BackgroundTransparency = 1,
        Image = police,
        ImageRectOffset = Vector2.new(v1[1], v1[2]),
        ImageRectSize = Vector2.new(v1[3], v1[4]),
    }
    local v3 = Instance.new("ImageLabel")

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = a3

    for k, n in a2 do
        v3[k] = n
    end

    return v3
end

local function v9(a1, a2) -- Line: 52; upvalues: u86 (val), white (val)
    local v1 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a2

    for k, n in a1 do
        v2[k] = n
    end

    return v2
end

local function keyCap(a1, a2, a3, a4) -- Line: 58; upvalues: img (val), white (val), u86 (val), u73 (val)
    local u13 = img(
        "Bg_Hint",
        {ImageTransparency = 0.3, Size = UDim2.fromOffset(18.6, 20.4), ImageColor3 = white},
        a4
    )

    for i, j in a3 do
        u13[i] = j
    end

    local v1 = {
        TextSize = 14,
        TextTransparency = 0.2,
        Size = UDim2.fromScale(1, 1),
        Text = a1,
        ZIndex = u13.ZIndex + 1,
    }
    local v2 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
    local v3 = Instance.new("TextLabel")

    for k, n in v2 do
        v3[k] = n
    end

    v3.Parent = u13

    for m, i5 in v1 do
        v3[m] = i5
    end

    if a2 then
        img(
            "hold",
            {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0, 1),
                Size = UDim2.fromOffset(16, 8),
                ImageColor3 = white,
                ZIndex = u13.ZIndex + 1,
            },
            u13
        )
    end

    if u73 then
        u73.Changed:Connect(function() -- Line: 66; upvalues: u13 (val), u73 (upval)
            u13.Visible = not u73.active()
        end)

        u13.Visible = not u73.active()
    end

    return u13
end

local v10 = {
    Name = "BecomeRobber",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 4,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -75),
    Size = UDim2.fromOffset(212, 36),
}
local u179 = Instance.new("Frame")

for i, j in v10 do
    u179[i] = j
end

u179.Parent = root
local u202 = img(
    "BgSmall_Base_Pc",
    {ImageTransparency = 0.5, ZIndex = 4, Size = UDim2.fromScale(1, 1), ImageColor3 = dark},
    u179
)
local v11 = {
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 5,
    Size = UDim2.fromScale(0, 1),
}
local u211 = Instance.new("Frame")

for k, n in v11 do
    u211[k] = n
end

u211.Parent = u179
img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.3,
        ZIndex = 5,
        Size = UDim2.fromOffset(212, 36),
        ImageColor3 = lime,
    },
    u211
)

keyCap(
    "G",
    true,
    {
        ZIndex = 6,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 10, 0.5, 0),
    },
    u179
)

local v12 = {
    BackgroundTransparency = 1,
    ZIndex = 6,
    Image = v1.roles,
    ImageRectOffset = Vector2.zero,
    ImageRectSize = Vector2.new(44, 64),
    ScaleType = Enum.ScaleType.Fit,
    ImageColor3 = white,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromOffset(191.8, 18),
    Size = UDim2.fromOffset(24, 24),
}
local u277 = Instance.new("ImageLabel")

for m, i5 in v12 do
    u277[m] = i5
end

u277.Parent = u179
v12 = {
    TextSize = 22,
    TextScaled = true,
    TextWrapped = false,
    ZIndex = 6,
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.fromOffset(36, 18),
    Size = UDim2.fromOffset(140, 30),
    Text = string.upper(Roles.TEXT.mask),
    TextXAlignment = Enum.TextXAlignment.Left,
}
local v13 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
local u316 = Instance.new("TextLabel")

for i6, i7 in v13 do
    u316[i6] = i7
end

u316.Parent = u179

for i8, i9 in v12 do
    u316[i8] = i9
end

v13 = Instance.new("UITextSizeConstraint")

for i10, i11 in {MaxTextSize = 22} do
    v13[i10] = i11
end

v13.Parent = u316
v13 = {
    Name = "RoleButtons",
    BackgroundTransparency = 1,
    ZIndex = 4,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -90.7),
    Size = UDim2.fromOffset(70, 86.5),
}
local u374 = Instance.new("Frame")

for i12, i13 in v13 do
    u374[i12] = i13
end

u374.Parent = root

function v13(a1, a2, a3, a4, a5)
    -- Line: 94
    -- upvalues: u374 (val), pimg (val), lime (val), img (val), dark (val), white (val), u118 (val), u86 (val)
    -- upvalues: keyCap (val)
    local v1 = {
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 4,
        Name = a1,
        Size = UDim2.fromScale(1, 1),
    }
    local v2 = Instance.new("Frame")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = u374
    v1 = pimg(
        "Bar_Eclipse",
        {
            ImageTransparency = 1,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0, 27.2),
            Size = UDim2.fromOffset(54, 54),
            ImageColor3 = lime,
        },
        v2
    )
    local v3 = img(
        "BgSmall_Base_Pc",
        {
            ImageTransparency = 0.6,
            SliceScale = 1.2,
            ZIndex = 5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0, 27.2),
            Size = UDim2.fromOffset(54, 54),
            ImageColor3 = dark,
        },
        v2
    )
    local v4 = pimg(
        a2,
        {
            ZIndex = 6,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(a3, a3),
            ScaleType = Enum.ScaleType.Fit,
            ImageColor3 = white,
        },
        v3
    )
    local v5 = {
        TextSize = 24,
        Text = "",
        Visible = false,
        ZIndex = 7,
        Size = UDim2.fromScale(1, 1),
        FontFace = u118,
    }
    local v6 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
    local v7 = Instance.new("TextLabel")

    for k, n in v6 do
        v7[k] = n
    end

    v7.Parent = v3

    for m, i5 in v5 do
        v7[m] = i5
    end

    keyCap(
        a4,
        a5,
        {
            ZIndex = 6,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 69.2),
        },
        v2
    )

    return {
        frame = v2,
        ring = v1,
        bg = v3,
        icon = v4,
        timer = v7,
    }
end

local u402 = v13("Surrender", "GiveUp", 50.3, "Q", false)
local u409 = v13("SurrenderOrder", "Cry", 46, "Q", true)
local v14 = {
    Name = "ArrestPanel",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 3,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -102),
    Size = UDim2.fromOffset(314, 96),
}
local u428 = Instance.new("Frame")

for i14, i15 in v14 do
    u428[i14] = i15
end

u428.Parent = root
img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.5,
        SliceScale = 0.6,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = dark,
    },
    u428
)

pimg(
    "Watch",
    {
        ZIndex = 4,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromOffset(8, 24),
        Size = UDim2.fromOffset(31, 26),
        ImageColor3 = white,
    },
    u428
)

v14 = {
    TextSize = 28,
    ZIndex = 4,
    Position = UDim2.fromOffset(46, 8),
    Size = UDim2.fromOffset(200, 32),
    Text = Roles.TEXT.arrestTitle,
    FontFace = u118,
    TextXAlignment = Enum.TextXAlignment.Left,
}
local v15 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
local v16 = Instance.new("TextLabel")

for i16, i17 in v15 do
    v16[i16] = i17
end

v16.Parent = u428

for i18, i19 in v14 do
    v16[i18] = i19
end

v16 = {
    Text = "",
    TextSize = 28,
    ZIndex = 4,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -8, 0, 8),
    Size = UDim2.fromOffset(90, 32),
    TextXAlignment = Enum.TextXAlignment.Right,
}
v15 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
local u538 = Instance.new("TextLabel")

for i20, i21 in v15 do
    u538[i20] = i21
end

u538.Parent = u428

for i22, i23 in v16 do
    u538[i22] = i23
end

v15 = {
    BackgroundTransparency = 1,
    ZIndex = 4,
    Position = UDim2.fromOffset(8, 46),
    Size = UDim2.new(1, -16, 0, 42),
}
v16 = Instance.new("Frame")

for i24, i25 in v15 do
    v16[i24] = i25
end

v16.Parent = u428
img(
    "BgSmall_Base_Pc",
    {SliceScale = 0.6, ZIndex = 4, Size = UDim2.fromScale(1, 1), ImageColor3 = lime},
    v16
)

local u609 = img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.78,
        SliceScale = 0.6,
        ZIndex = 5,
        Size = UDim2.fromScale(0, 1),
        ImageColor3 = dark,
    },
    v16
)
local v17 = {
    TextSize = 24,
    ZIndex = 6,
    Size = UDim2.fromScale(1, 1),
    Text = Roles.TEXT.surrender,
    TextColor3 = dark,
}
local v18 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
local v19 = Instance.new("TextLabel")

for i26, i27 in v18 do
    v19[i26] = i27
end

v19.Parent = v16

for i28, i29 in v17 do
    v19[i28] = i29
end

keyCap(
    "F",
    true,
    {
        ZIndex = 6,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 14, 0.5, 3),
    },
    v16
)

v19 = {
    TextSize = 16,
    ZIndex = 4,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 0, -6),
    Size = UDim2.fromOffset(560, 22),
    Text = Roles.TEXT.releaseIn,
}
v18 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
v17 = Instance.new("TextLabel")

for i30, i31 in v18 do
    v17[i30] = i31
end

v17.Parent = u428

for i32, i33 in v19 do
    v17[i32] = i33
end

v18 = Instance.new("UIStroke")

for i34, i35 in {Thickness = 1, Transparency = 0.5, Color = dark} do
    v18[i34] = i35
end

v18.Parent = v17
v19 = {
    BackgroundTransparency = 1,
    ZIndex = 4,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 0, -34),
    Size = UDim2.fromOffset(200, 30),
}
v17 = Instance.new("Frame")

for i36, i37 in v19 do
    v17[i36] = i37
end

v17.Parent = u428
keyCap(
    "G",
    false,
    {
        ZIndex = 6,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
    },
    v17
)

v18 = {
    Text = "Offer Bribe",
    TextSize = 18,
    ZIndex = 5,
    Position = UDim2.fromOffset(44, 0),
    Size = UDim2.new(1, -44, 1, 0),
    TextXAlignment = Enum.TextXAlignment.Left,
}
local v20 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
local u800 = Instance.new("TextLabel")

for i38, i39 in v20 do
    u800[i38] = i39
end

u800.Parent = v17

for i40, i41 in v18 do
    u800[i40] = i41
end

v20 = Instance.new("UIStroke")

for i42, i43 in {Thickness = 1, Transparency = 0.5, Color = dark} do
    v20[i42] = i43
end

v20.Parent = u800

function v18(a1) -- Line: 132
    return "$"
        .. tostring((math.floor(a1))):reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "")
end

local v21 = {
    Name = "RoleProgress",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 4,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -182),
    Size = UDim2.fromOffset(200, 6),
}
local u860 = Instance.new("Frame")

for i44, i45 in v21 do
    u860[i44] = i45
end

u860.Parent = root
img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.6,
        SliceScale = 0.3,
        ZIndex = 4,
        Position = UDim2.fromOffset(-1, -1),
        Size = UDim2.new(1, 2, 1, 2),
        ImageColor3 = dark,
    },
    u860
)

local u899 = img(
    "BgSmall_Base_Pc",
    {SliceScale = 0.3, ZIndex = 5, Size = UDim2.fromScale(0, 1), ImageColor3 = white},
    u860
)
local v22 = {
    Text = "",
    TextSize = 18,
    ZIndex = 5,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 0, -6),
    Size = UDim2.fromOffset(214, 35),
}
local v23 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
local u921 = Instance.new("TextLabel")

for i46, i47 in v23 do
    u921[i46] = i47
end

u921.Parent = u860

for i48, i49 in v22 do
    u921[i48] = i49
end

v23 = Instance.new("UIStroke")

for i50, i51 in {Thickness = 1, Transparency = 0.5, Color = dark} do
    v23[i50] = i51
end

v23.Parent = u921
v23 = {
    Name = "RoleTip",
    TextSize = 18,
    RichText = true,
    Text = "",
    TextTransparency = 1,
    ZIndex = 6,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -232),
    Size = UDim2.fromOffset(900, 24),
}
local v24 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
local u984 = Instance.new("TextLabel")

for i52, i53 in v24 do
    u984[i52] = i53
end

u984.Parent = root

for i54, i55 in v23 do
    u984[i54] = i55
end

local u1013 = Instance.new("UIStroke")

for i56, i57 in {Thickness = 1, Transparency = 1, Color = dark} do
    u1013[i56] = i57
end

u1013.Parent = u984
local u1026 = 0
local u1027 = nil
local u1028 = 0

local function v25(a1, a2) -- Line: 150; upvalues: u1027 (ref), u1026 (ref), u1028 (ref), u984 (val)
    local v1 = os.clock()

    if a1 == u1027 and v1 < u1026 then
        u1026 = math.max(u1026, v1 + (a2 or 3))
        return
    end

    u1027 = a1
    u1028 = v1
    u984.Text = a1
    u1026 = v1 + (a2 or 3)
end

Roles.tipped:Connect(function(a1) -- Line: 160; upvalues: u1027 (ref), u1026 (ref), u1028 (ref), u984 (val)
    local v1 = os.clock()

    if a1 == u1027 and v1 < u1026 then
        u1026 = math.max(u1026, v1 + 3)
        return
    end

    u1027 = a1
    u1028 = v1
    u984.Text = a1
    u1026 = v1 + 3
end)

local u1036 = nil
local u1037 = nil
local u1038 = nil
local u1039 = -99
local u1040 = 0

local function myChar() -- Line: 166; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Character and Humanoid and 0 < Humanoid.Health then
        return Character, Humanoid
    end
end

local function canMask() -- Line: 171; upvalues: LocalPlayer (val), Roles (val), CIVILIAN (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local v1 = if not Character then
        nil
    else
        if not Humanoid then nil else if not (0 < Humanoid.Health) then nil else Character

    if v1
        and (Roles.of(LocalPlayer)) == CIVILIAN
        and not LocalPlayer:GetAttribute("RRDetainedUntil") then
        if LocalPlayer:GetAttribute("RRMenuOpen") then
            return false
        end

        local Attribute = v1:GetAttribute("RRState")
        local v2 = true

        if Attribute ~= nil then
            v2 = Attribute == "Hidden"
        end

        return v2
    end

    return false
end

local u1048 = setmetatable(
    {},
    {__mode = "k"}
)
local u1049 = 0

local function maskTracks() -- Line: 183; upvalues: LocalPlayer (val), u1048 (val), AnimationIds (val)
    local Animation, v1
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

    if not Animator then
        return nil
    end

    local v2 = u1048[Character]

    if v2 then
        return v2
    end

    v2 = {}
    local v3 = {
        into = "Man_In_To_Bag",
        hold = "Man_Idle_Bag",
        on = "Man_Out_To_Idle",
        off = "Man_Out_To_Idle_NoMask",
    }
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        if AnimationIds[j] then
            Animation = Instance.new("Animation")
            Animation.AnimationId = "rbxassetid://" .. tostring(AnimationIds[j])
            v1 = Animator:LoadAnimation(Animation)
            v1.Priority = Enum.AnimationPriority.Action2
            v1.Looped = i == "hold"
            v2[i] = v1
        end
    end

    u1048[Character] = v2

    return v2
end

local function trackLen(a1, a2) -- Line: 204
    return a1 and 0 < a1.Length and a1.Length or a2
end

local function maskAnimStart() -- Line: 205; upvalues: LocalPlayer (val), maskTracks (val), u1049 (ref), u1036 (ref)
    local Character = LocalPlayer.Character
    local Character_2 = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")

    if Character_2 and not Character_2.SeatPart then
        local u13 = maskTracks()

        if u13 and u13.into then
            u1049 = u1049 + 1
            local u17 = u1049

            Character:SetAttribute("RRMasking", true)

            for i, j in {"on", "off"} do
                if u13[j] and u13[j].IsPlaying then
                    u13[j]:Stop(0.1)
                end
            end

            u13.into:Play(0.15)

            local delay = task.delay
            local into = u13.into

            delay(
                math.max(0.05, (into and 0 < into.Length and into.Length or 0.67) - 0.12),
                function() -- Line: 215; upvalues: u1049 (upval), u17 (val), u1036 (upval), u13 (val)
                    if u1049 == u17 and u1036 and u13.hold then
                        u13.hold:Play(0.12)
                    end
                end
            )
        end
    end
end

local function maskAnimEnd(a1) -- Line: 220; upvalues: LocalPlayer (val), u1048 (val), u1049 (ref)
    local Character = LocalPlayer.Character
    local v1 = Character and u1048[Character]

    if v1 and Character:GetAttribute("RRMasking") then
        u1049 = u1049 + 1
        local u14 = u1049

        for i, j in {"into", "hold"} do
            if v1[j] and v1[j].IsPlaying then
                v1[j]:Stop(0.15)
            end
        end

        local u30 = a1

        if u30 then
            u30 = v1[a1]
        end

        if u30 then
            u30:Play(0.12)
        end

        task.delay(
            u30 and math.max(0.1, (u30 and 0 < u30.Length and u30.Length or 1.17) - 0.15) or 0,
            function() -- Line: 229; upvalues: u1049 (upval), u14 (val), u30 (val), Character (val)
                if u1049 ~= u14 then
                    return
                end

                if u30 then
                    u30:Stop(0.25)
                end

                if Character.Parent then
                    Character:SetAttribute("RRMasking", nil)
                end
            end
        )
    end
end

local function startMask()
    -- Line: 245
    -- upvalues: canMask (val), u1036 (ref), CharacterEvent (val), maskAnimStart (val)
    if canMask() and not u1036 then
        u1036 = os.clock()
        CharacterEvent:FireServer("maskstart")
        maskAnimStart()
    end
end

local v26 = Instance.new("BindableEvent")
v26.Name = "RRTutorialMaskInput"

v26.Event:Connect(function(a1)
    -- Line: 254
    -- upvalues: u1036 (ref), CharacterEvent (val), LocalPlayer (val), maskAnimEnd (val), canMask (val)
    -- upvalues: maskAnimStart (val)
    if a1 then
        if LocalPlayer:GetAttribute("RRTutorialStep") == "mask" and canMask() and not u1036 then
            u1036 = os.clock()
            CharacterEvent:FireServer("maskstart")
            maskAnimStart()
        end

        return
    end

    if not u1036 then
        return
    end

    u1036 = nil
    CharacterEvent:FireServer("maskcancel")

    local Character = LocalPlayer.Character
    local Attribute = Character and Character:GetAttribute("RRState")

    maskAnimEnd(if Attribute == nil then "off" else if Attribute ~= "Hidden" then nil else "off")
end)

v26.Parent = script.Parent
UserInputService.WindowFocusReleased:Connect(function()
    -- Line: 235
    -- upvalues: u1036 (ref), CharacterEvent (val), LocalPlayer (val), maskAnimEnd (val)
    if u1036 then
        u1036 = nil
        CharacterEvent:FireServer("maskcancel")

        local Character = LocalPlayer.Character
        local Attribute = Character and Character:GetAttribute("RRState")

        maskAnimEnd(if Attribute == nil then "off" else if Attribute ~= "Hidden" then nil else "off")
    end
end)

require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad"))

local function roleDown(a1)
    -- Line: 261
    -- upvalues: LocalPlayer (val), canMask (val), u1036 (ref), CharacterEvent (val), maskAnimStart (val), G (val)
    -- upvalues: Q (val), Roles (val), POLICE (val), u1037 (ref), u1039 (ref), CRIMINAL (val), u1027 (ref), u1026 (ref)
    -- upvalues: u1028 (ref), u984 (val), F (val), u1038 (ref)
    local v1, v2

    if a1 == Enum.KeyCode.ButtonL3 and LocalPlayer:GetAttribute("RRTutorialStep") == "mask" then
        if canMask() and not u1036 then
            u1036 = os.clock()
            CharacterEvent:FireServer("maskstart")
            maskAnimStart()

            return
        end

        return
    end

    if a1 == G then
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        v1 = if not Character then
            nil
        else
            if not Humanoid then nil else if not (0 < Humanoid.Health) then nil else Character

        if v1 and v1:GetAttribute("RRState") == "Arrested" then
            CharacterEvent:FireServer("bribe")
            return
        end

        if canMask() and not u1036 then
            u1036 = os.clock()
            CharacterEvent:FireServer("maskstart")
            maskAnimStart()

            return
        end

        return
    end

    if a1 ~= Q then
        if a1 == F then
            local Character_3 = LocalPlayer.Character
            local Humanoid_3 = Character_3 and Character_3:FindFirstChildOfClass("Humanoid")
            v1 = if not Character_3 then
                nil
            else
                if not Humanoid_3 then
                    nil
                else
                    if not (0 < Humanoid_3.Health) then nil else Character_3

            if v1 and v1:GetAttribute("RRState") == "Arrested" then
                u1038 = os.clock()
            end
        end

        return
    end

    local Character_2 = LocalPlayer.Character
    local Humanoid_2 = Character_2 and Character_2:FindFirstChildOfClass("Humanoid")

    if not Character_2 or not Humanoid_2 or not (0 < Humanoid_2.Health) then
        v1 = nil
        v2 = nil
    else
        v1 = Character_2
        v2 = Humanoid_2
    end

    if v1 and not v2.SeatPart then
        local Attribute = v1:GetAttribute("RRState")
        local v3 = Roles.of(LocalPlayer)

        if v3 == POLICE then
            if Attribute ~= nil then
                return
            end

            u1037 = os.clock()

            return
        end

        if Attribute == "Surrender" then
            if v1:GetAttribute("ArrestingSince") then
                return
            end

            CharacterEvent:FireServer("surrender", false)

            u1039 = os.clock()

            return
        end

        if Attribute == nil and v3 == CRIMINAL then
            if not (os.clock() - u1039 < Roles.SURRENDER_COOLDOWN) then
                CharacterEvent:FireServer("surrender", true)
                return
            end

            local cooldown = Roles.TEXT.cooldown
            local v4 = os.clock()

            if cooldown == u1027 and v4 < u1026 then
                u1026 = math.max(u1026, v4 + 3)
                return
            end

            u1027 = cooldown
            u1028 = v4
            u984.Text = cooldown
            u1026 = v4 + 3
        end
    end
end

local function v27(a1)
    -- Line: 291
    -- upvalues: G (val), u1036 (ref), CharacterEvent (val), LocalPlayer (val), maskAnimEnd (val), Q (val), u1037 (ref)
    -- upvalues: F (val), u1038 (ref)
    if a1 ~= G and a1 ~= Enum.KeyCode.ButtonL3 then
        if a1 == Q then
            u1037 = nil
            return
        end

        if a1 == F then
            u1038 = nil
        end

        return
    end

    if not u1036 then
        return
    end

    u1036 = nil
    CharacterEvent:FireServer("maskcancel")

    local Character = LocalPlayer.Character
    local Attribute = Character and Character:GetAttribute("RRState")

    maskAnimEnd(if Attribute == nil then "off" else if Attribute ~= "Hidden" then nil else "off")
end

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 296; upvalues: roleDown (val)
    if not a2 then
        roleDown(require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).wrap(a1, "Mask", "Surrender").KeyCode)
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 299
    -- upvalues: G (val), u1036 (ref), CharacterEvent (val), LocalPlayer (val), maskAnimEnd (val), Q (val), u1037 (ref)
    -- upvalues: F (val), u1038 (ref)
    local KeyCode = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).wrap(a1, "Mask", "Surrender").KeyCode

    if KeyCode ~= G and KeyCode ~= Enum.KeyCode.ButtonL3 then
        if KeyCode == Q then
            u1037 = nil
            return
        end

        if KeyCode == F then
            u1038 = nil
        end

        return
    end

    if not u1036 then
        return
    end

    u1036 = nil
    CharacterEvent:FireServer("maskcancel")

    local Character = LocalPlayer.Character
    local Attribute = Character and Character:GetAttribute("RRState")

    maskAnimEnd(if Attribute == nil then "off" else if Attribute ~= "Hidden" then nil else "off")
end)

if u73 then
    local v28, v29
    u73.target(
        u179,
        function() -- Line: 301; upvalues: roleDown (val), G (val)
            roleDown(G)
        end,
        function()
            -- Line: 301
            -- upvalues: G (val), u1036 (ref), CharacterEvent (val), LocalPlayer (val), maskAnimEnd (val), Q (val)
            -- upvalues: u1037 (ref), F (val), u1038 (ref)
            if G ~= G and G ~= Enum.KeyCode.ButtonL3 then
                if G == Q then
                    u1037 = nil
                    return
                end

                if G == F then
                    u1038 = nil
                end

                return
            end

            if not u1036 then
                return
            end

            u1036 = nil
            CharacterEvent:FireServer("maskcancel")

            local Character = LocalPlayer.Character
            local Attribute = Character and Character:GetAttribute("RRState")

            maskAnimEnd(if Attribute == nil then "off" else if Attribute ~= "Hidden" then nil else "off")
        end
    )

    u73.target(
        u402.frame,
        function() -- Line: 302; upvalues: roleDown (val), Q (val)
            roleDown(Q)
        end
    )

    u73.target(
        u409.frame,
        function() -- Line: 303; upvalues: roleDown (val), Q (val)
            roleDown(Q)
        end,
        function()
            -- Line: 303
            -- upvalues: Q (val), G (val), u1036 (ref), CharacterEvent (val), LocalPlayer (val), maskAnimEnd (val)
            -- upvalues: u1037 (ref), F (val), u1038 (ref)
            if Q ~= G and Q ~= Enum.KeyCode.ButtonL3 then
                if Q == Q then
                    u1037 = nil
                    return
                end

                if Q == F then
                    u1038 = nil
                end

                return
            end

            if not u1036 then
                return
            end

            u1036 = nil
            CharacterEvent:FireServer("maskcancel")

            local Character = LocalPlayer.Character
            local Attribute = Character and Character:GetAttribute("RRState")

            maskAnimEnd(if Attribute == nil then "off" else if Attribute ~= "Hidden" then nil else "off")
        end
    )

    u73.target(
        v16,
        function() -- Line: 304; upvalues: roleDown (val), F (val)
            roleDown(F)
        end,
        function()
            -- Line: 304
            -- upvalues: F (val), G (val), u1036 (ref), CharacterEvent (val), LocalPlayer (val), maskAnimEnd (val)
            -- upvalues: Q (val), u1037 (ref), u1038 (ref)
            if F ~= G and F ~= Enum.KeyCode.ButtonL3 then
                if F == Q then
                    u1037 = nil
                    return
                end

                if F == F then
                    u1038 = nil
                end

                return
            end

            if not u1036 then
                return
            end

            u1036 = nil
            CharacterEvent:FireServer("maskcancel")

            local Character = LocalPlayer.Character
            local Attribute = Character and Character:GetAttribute("RRState")

            maskAnimEnd(if Attribute == nil then "off" else if Attribute ~= "Hidden" then nil else "off")
        end
    )

    u73.target(
        v17,
        function() -- Line: 305; upvalues: roleDown (val), G (val)
            roleDown(G)
        end
    )

    local function v30(a1, a2) -- Line: 306; upvalues: u86 (val), white (val)
        local v1 = {
            Name = "TouchCaption",
            TextSize = 15,
            TextStrokeTransparency = 0.45,
            ZIndex = 7,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 55),
            Size = UDim2.fromOffset(110, 22),
            Text = a2,
        }
        local v2 = {BackgroundTransparency = 1, TextSize = 16, FontFace = u86.font, TextColor3 = white}
        local v3 = Instance.new("TextLabel")

        for i, j in v2 do
            v3[i] = j
        end

        v3.Parent = a1

        for k, n in v1 do
            v3[k] = n
        end

        return v3
    end

    local u1138 = v30(u409.frame, "Hold to order")
    local u1142 = v30(u402.frame, "Surrender")
    local u1147 = v16:FindFirstChildOfClass("TextLabel")
    local Text = u1147

    if Text then
        Text = u1147.Text
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RRCityTouchRoles"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = u86.gui.DisplayOrder + 1
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Enabled = false
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local Frame = Instance.new("Frame")
    Frame.Name = "SafeArea"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.Parent = ScreenGui
    local u1177 = {}

    for i58, i59 in {u179, u374, u428} do
        v28 = Instance.new("UIScale")
        v28.Name = "RoleTouchScale"
        v28.Parent = i59
        v29 = {
            scale = v28,
            size = i59.Size,
            pos = i59.Position,
            anchor = i59.AnchorPoint,
        }
        u1177[i59] = v29
    end

    local Text_2 = u316.Text
    local Size = u316.Size
    local Position = u316.Position
    local TextXAlignment = u316.TextXAlignment
    local ImageLabel = u211:FindFirstChildOfClass("ImageLabel")
    local Size_2 = ImageLabel

    if Size_2 then
        Size_2 = ImageLabel.Size
    end

    local LS_TouchInput = require(v3:WaitForChild("LS_TouchInput"))
    local UIScale = root:FindFirstChildOfClass("UIScale")
    local Position_2 = u860.Position
    local Position_3 = u984.Position
    local u1228 = {
        color = u202.ImageColor3,
        alpha = u202.ImageTransparency,
        text = u316.TextColor3,
        font = u316.FontFace,
        scaled = u316.TextScaled,
        size = u316.TextSize,
    }
    local v31 = ImageLabel and ImageLabel.ImageColor3
    u1228.fill = v31
    v31 = ImageLabel and ImageLabel.ImageTransparency
    u1228.fillAlpha = v31
    local u1256 = Font.new(u86.font.Family, Enum.FontWeight.Bold)

    local function v32()
        -- Line: 353
        -- upvalues: u73 (val), ScreenGui (val), u86 (val), LocalPlayer (val), UserInputService (val), Frame (val)
        -- upvalues: LS_TouchInput (val), u1177 (val), u179 (val), u374 (val), u428 (val), root (val), UIScale (val)
        -- upvalues: u860 (val), Position_2 (val), u984 (val), Position_3 (val), u202 (val), lime (val), u1228 (val)
        -- upvalues: u316 (val), dark (val), u1256 (val), ImageLabel (val), u277 (val), Text_2 (val)
        -- upvalues: TextXAlignment (val), Position (val), Size (val), Size_2 (val), u1138 (val), u1142 (val)
        -- upvalues: u1147 (val), Text (val)
        local new_3, v1, v2, v3
        local v4 = u73.active()
        ScreenGui.Enabled = v4
            and u86.gui.Enabled
                and not LocalPlayer:GetAttribute("RRMenuOpen")
                    and not LocalPlayer:GetAttribute("RRCityMapOpen")
                        and not game:GetService("GuiService").MenuIsOpen
                            and not UserInputService:GetFocusedTextBox()
        local X = Frame.AbsoluteSize.X
        local v5 = math.clamp(math.round(X * 0.1), 36, 78)
        local v6 = LS_TouchInput.promptLift()
        local v7 = math.clamp(v5 * 2 + 20, 146, 176)
        v5 = math.clamp(Frame.AbsoluteSize.Y / 420, 0.88, 1)
        local v8 = nil
        local v9 = nil

        for i, j in u1177, v8, v9 do
            if not v4 then
                i.Parent = root
                i.AnchorPoint = j.anchor
                i.Position = j.pos
                i.Size = j.size
                j.scale.Scale = 1
            else
                i.Parent = Frame
                i.AnchorPoint = Vector2.new(0.5, 1)
                j.scale.Scale = if i ~= u179 then not (i ~= u374) and v5 or 0.82 else 1
                v1 = not (i ~= u179) and v7
                    or not (i ~= u374) and v5 * 110 or 257.47999999999996
                v2 = LS_TouchInput.promptOffset(X, v1)

                if i ~= u428 then
                    v2 = math.max(v2, (math.floor((math.min(X * 0.12, 128, X * 0.5 - 165 - v1 * 0.5)))))
                end

                new_3 = UDim2.new
                v3 = not (i ~= u428) and math.max(78, v6) or v6
                i.Position = new_3(0.5, v2, 1, -v3)
            end
        end

        if v4 then
            u374.Size = UDim2.fromOffset(70, 77)
            u179.Size = UDim2.fromOffset(v7, 44)
        end

        local v10 = v6 + v5 * 77
        v7 = v10 / math.max(0.01, UIScale and UIScale.Scale or 1)
        v8 = v4 and UDim2.new(0.5, 0, 1, -math.max(182, v7 + 14)) or Position_2
        u860.Position = v8
        v8 = v4 and UDim2.new(0.5, 0, 1, -math.max(232, v7 + 64)) or Position_3
        u984.Position = v8
        u202.ImageColor3 = v4 and lime or u1228.color
        u202.ImageTransparency = if not v4 then u1228.alpha else 0
        u316.TextColor3 = v4 and dark or u1228.text
        u316.FontFace = v4 and u1256 or u1228.font
        u316.TextScaled = not v4 and u1228.scaled
        u316.TextSize = if not v4 then u1228.size else 18

        if ImageLabel then
            ImageLabel.ImageColor3 = v4 and lime or u1228.fill
            ImageLabel.ImageTransparency = if not v4 then u1228.fillAlpha else 0
        end

        u277.Visible = not v4
        u316.Text = if not v4 then Text_2 else "Hold to mask"
        u316.TextXAlignment = v4 and Enum.TextXAlignment.Center or TextXAlignment
        u316.Position = v4 and UDim2.new(0, 4, 0.5, 0) or Position
        u316.Size = v4 and UDim2.new(1, -8, 1, 0) or Size

        if ImageLabel then
            ImageLabel.Size = v4 and u179.Size or Size_2
        end

        u1138.Visible = v4
        u1142.Visible = v4

        if u1147 then
            u1147.Text = if not v4 then Text else "Hold to give up"
        end
    end

    u73.Changed:Connect(v32)
    ;(Frame:GetPropertyChangedSignal("AbsoluteSize")):Connect(v32)
    ;(u86.gui:GetPropertyChangedSignal("Enabled")):Connect(v32)

    if LS_TouchInput and LS_TouchInput.DockChanged then
        LS_TouchInput.DockChanged.Event:Connect(v32)
    end

    if UIScale then
        (UIScale:GetPropertyChangedSignal("Scale")):Connect(v32)
    end

    v32()
end

CharacterEvent.OnClientEvent:Connect(function(a1, a2)
    -- Line: 416
    -- upvalues: u1040 (ref), LocalPlayer (val), Roles (val), u1027 (ref), u1026 (ref), u1028 (ref), u984 (val)
    if a1 == "ordered" and a2 then
        u1040 = os.clock()
        return
    end

    if a1 == "arrested" and a2 == LocalPlayer then
        local arrestDesc = Roles.TEXT.arrestDesc
        local v1 = os.clock()

        if arrestDesc == u1027 and v1 < u1026 then
            u1026 = math.max(u1026, v1 + 6)
            return
        end

        u1027 = arrestDesc
        u1028 = v1
        u984.Text = arrestDesc
        u1026 = v1 + 6
    end
end)

local u1490 = {}
local u1491 = {
    RRVanPrompt = true,
    RRTrunkPrompt = true,
    RRDoorUse = true,
    RRGatePrompt = true,
    RRGetOut = true,
    RRArrest = true,
    RRRelease = true,
    RRImprison = true,
    LSDoor = true,
}

function v3() -- Line: 430; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = Character:GetAttribute("RRCargo") ~= nil
    end

    return v1
end

local function applyPrompt(a1) -- Line: 434; upvalues: LocalPlayer (val), u1491 (val), u1490 (val), Roles (val)
    local Attribute = a1:GetAttribute("RRForRole")
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = Character:GetAttribute("RRCargo") ~= nil
    end

    if v1 then
        v1 = not u1491[a1.Name]
    end

    if not Attribute and not v1 and not u1490[a1] then
        return
    end

    u1490[a1] = true

    if a1:GetAttribute("RRBaseDist") == nil and 0 < a1.MaxActivationDistance then
        a1:SetAttribute("RRBaseDist", a1.MaxActivationDistance)
    end

    local Attribute_2 = a1:GetAttribute("RRBaseDist")
    local Character_2 = LocalPlayer.Character
    local v2 = not v1

    if v2 and Attribute then
        v2 = not (Character_2 and a1:IsDescendantOf(Character_2))
            and table.find(string.split(Attribute, ","), Roles.of(LocalPlayer)) ~= nil
    end

    if a1:GetAttribute("RRCargoGate") == true ~= v1 then
        a1:SetAttribute("RRCargoGate", v1 or nil)
    end

    if not v2 then
        a1.MaxActivationDistance = 0
        return
    end

    if Attribute_2 then
        a1.MaxActivationDistance = Attribute_2
    end
end

_G.RRPromptSet = u1490

for i60, i61 in workspace:GetDescendants() do
    if i61:IsA("ProximityPrompt") then
        applyPrompt(i61)
    end
end

workspace.DescendantAdded:Connect(function(a1) -- Line: 449; upvalues: applyPrompt (val)
    if a1:IsA("ProximityPrompt") then
        task.defer(applyPrompt, a1)
    end
end)

local function applyAll() -- Line: 450; upvalues: u1490 (val), applyPrompt (val)
    local _workspace

    for i in u1490 do
        _workspace = workspace

        if not i:IsDescendantOf(_workspace) then
            u1490[i] = nil
        else
            applyPrompt(i)
        end
    end
end

;(LocalPlayer:GetAttributeChangedSignal("RRRole")):Connect(applyAll)

LocalPlayer.CharacterAdded:Connect(function() -- Line: 456; upvalues: applyAll (val)
    task.defer(applyAll)
end)

local function cargoChanged() -- Line: 458; upvalues: LocalPlayer (val), applyPrompt (val), applyAll (val)
    local Character = LocalPlayer.Character
    local v1 = false

    if Character ~= nil then
        v1 = Character:GetAttribute("RRCargo") ~= nil
    end

    if not v1 then
        applyAll()
        return
    end

    for i, j in workspace:GetDescendants() do
        if j:IsA("ProximityPrompt") then
            applyPrompt(j)
        end
    end
end

if LocalPlayer.Character then
    (LocalPlayer.Character:GetAttributeChangedSignal("RRCargo")):Connect(cargoChanged)
end

LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 465; upvalues: cargoChanged (val)
    (a1:GetAttributeChangedSignal("RRCargo")):Connect(cargoChanged)
end)

v4.RenderStepped:Connect(function()
    -- Line: 470
    -- upvalues: LocalPlayer (val), Roles (val), u1036 (ref), canMask (val), CharacterEvent (val), maskAnimEnd (val)
    -- upvalues: u179 (val), u73 (val), u211 (val), u202 (val), lime (val), CRIMINAL (val), u402 (val), u409 (val)
    -- upvalues: POLICE (val), dark (val), white (val), u1039 (ref), u1027 (ref), u1026 (ref), u1028 (ref), u984 (val)
    -- upvalues: u1037 (ref), u1040 (ref), u428 (val), u538 (val), u800 (val), u1038 (ref), u609 (val), u860 (val)
    -- upvalues: u921 (val), u899 (val), u1013 (val)
    local v1, v2, v3
    local v4 = os.clock()
    local ServerTimeNow = workspace:GetServerTimeNow()
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if not Character or not Humanoid or not (0 < Humanoid.Health) then
        v2 = nil
        v3 = nil
    else
        v2 = Character
        v3 = Humanoid
    end

    local Attribute = v2 and v2:GetAttribute("RRState")
    local v5 = Roles.of(LocalPlayer)
    local v6 = v3 and v3.SeatPart ~= nil

    if u1036 and not canMask() and u1036 then
        u1036 = nil
        CharacterEvent:FireServer("maskcancel")

        local Character_2 = LocalPlayer.Character
        local Attribute_2 = Character_2 and Character_2:GetAttribute("RRState")

        maskAnimEnd(if Attribute_2 == nil then "off" else if Attribute_2 ~= "Hidden" then nil else "off")
    end

    local v7 = canMask()
        and not (u73 and u73.active() and LocalPlayer:GetAttribute("RRTutorialStep") == "mask")
    u179.Visible = v7
    local v8 = u1036 and math.clamp((v4 - u1036) / Roles.MASK_TIME, 0, 1) or 0
    u211.Size = UDim2.fromScale(v8, 1)
    local Visible = u73 and u73.active() and u179.Visible or false

    if Visible then
        u202.ImageColor3 = u1036 and Color3.new(1, 1, 1) or lime
    end

    if u1036 and v8 >= 1 then
        u1036 = nil
        CharacterEvent:FireServer("mask")
        maskAnimEnd("on")
    end

    local v9 = false

    if Attribute == nil then
        v9 = false

        if v5 == CRIMINAL then
            v9 = ServerTimeNow - (LocalPlayer:GetAttribute("RROrderedAt") or -99) < Roles.ORDER_TIME
        end
    end

    local frame = u402.frame
    local v10 = false

    if v2 ~= nil then
        v10 = false

        if v5 == CRIMINAL then
            v10 = not v6

            if v10 then
                if Attribute == "Surrender" then
                    v10 = not workspace:GetAttribute("RRNeutralZone")
                else
                    v10 = false

                    if Attribute == nil then
                        v10 = if v9 then
                            not workspace:GetAttribute("RRNeutralZone")
                        else
                            not (u73 and u73.active())
                                and not workspace:GetAttribute("RRNeutralZone")
                    end
                end
            end
        end
    end

    frame.Visible = v10
    local frame_2 = u409.frame
    v10 = false

    if v2 ~= nil then
        v10 = false

        if v5 == POLICE then
            v10 = not v6 and Attribute == nil
        end
    end

    frame_2.Visible = v10

    if u402.frame.Visible then
        v10 = Attribute == "Surrender" and lime or dark
        u402.bg.ImageColor3 = v10
        v10 = if not v6 then 0.6 else 0
        u402.bg.ImageTransparency = v10
        v10 = v6 and dark or white
        u402.icon.ImageColor3 = v10
        v5 = Roles.SURRENDER_COOLDOWN - (v4 - u1039)
        local timer = u402.timer
        v10 = not v6 and v5 > 0
        timer.Visible = v10
        u402.icon.Visible = not u402.timer.Visible

        if u402.timer.Visible then
            u402.timer.Text = tostring((math.ceil(v5)))
        end

        if not v9 then
            u402.ring.ImageTransparency = 1
        else
            v5 = v4 % 1
            u402.ring.Size = UDim2.fromOffset(54 + 80 * v5, 54 + 80 * v5)
            u402.ring.ImageTransparency = v5
        end

        if v6 then
            local surrenderNotice = Roles.TEXT.surrenderNotice
            v10 = os.clock()

            if surrenderNotice ~= u1027 or not (v10 < u1026) then
                u1027 = surrenderNotice
                u1028 = v10
                u984.Text = surrenderNotice
                u1026 = v10 + 0.6
            else
                u1026 = math.max(u1026, v10 + 0.6)
            end
        end
    end

    if not u409.frame.Visible then
        u1037 = nil
    else
        v9 = u1037 and math.clamp((v4 - u1037) / 0.4, 0, 1) or 0
        v1 = math.clamp(1 - (v4 - u1040) / 0.6, 0, 1)
        u409.bg.ImageColor3 = dark:Lerp(lime, (math.max(v9 * 0.6, v1)))
        u409.icon.ImageColor3 = white:Lerp(dark, v1)

        if u1037 and v9 >= 1 then
            u1037 = nil
            CharacterEvent:FireServer("order", workspace.CurrentCamera.CFrame.LookVector)
        end
    end

    u428.Visible = Attribute == "Arrested"

    if Attribute ~= "Arrested" then
        u1038 = nil
    else
        u538.Text = tostring((math.max(0, (math.ceil(((v2:GetAttribute("ArrestEnd")) or ServerTimeNow) - ServerTimeNow)))))
        v1 = v2:GetAttribute("RRBribe") or 0
        local v11 = v1 > 0
            and "Bribe "
                .. "$"
                    .. (tostring((math.floor(v1))):reverse():gsub("(%d%d%d)", "%1."):reverse()):gsub("^%.", "")
            or "Offer Bribe"
        u800.Text = v11
        v1 = u1038 and (v4 - u1038) / 1.5 or 0
        u609.Size = UDim2.fromScale(math.clamp(v1, 0, 1), 1)

        if v1 >= 1 then
            u1038 = nil
            CharacterEvent:FireServer("accept")
        end
    end

    local Attribute_4 = v2 and v2:GetAttribute("ArrestingSince")

    if u1036 then
        u860.Visible = not Visible
        u921.Text = Roles.TEXT.masking
        u899.Size = UDim2.fromScale(v8, 1)
    elseif not Attribute_4 or Attribute == "Arrested" then
        u860.Visible = false
    else
        u860.Visible = true
        u921.Text = "ARRESTING..."
        u899.Size = UDim2.fromScale(math.clamp((ServerTimeNow - Attribute_4) / Roles.ARREST_HOLD, 0, 1), 1)
    end

    v1 = u1026 - v4
    u984.TextTransparency = if not (v1 > 0.4) then math.clamp(1 - v1 / 0.4, 0, 1) else 0
    u1013.Transparency = 0.5 + 0.5 * v7
end)