-- Instance: Players.NebulaHub_041.PlayerScripts.RobRushScreens
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RobRushScreens
-- Decompile time: 61.89 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9
local SandsStyle = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushUI")):WaitForChild("SandsStyle"))
local v10 = game:GetService("Players")
local v11 = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local v12 = game:GetService("Lighting")
local ProximityPromptService = game:GetService("ProximityPromptService")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = v10.LocalPlayer
v10 = UserInputService.TouchEnabled

if v10 then
    if game.PlaceId == 134478737307892 then
        v10 = v11:WaitForChild("LS_TouchInput")
    else
        v10 = false

        if game.PlaceId == 0 then
            v10 = game:GetService("RunService"):IsStudio()

            if v10 then
                v10 = false

                if workspace:GetAttribute("LSTouchRehearsal") == true then
                    v10 = v11:WaitForChild("LS_TouchInput")
                end
            end
        end
    end
end

local u5698 = v10

if u5698 then
    u5698 = require(v10)
end

function v10() -- Line: 25; upvalues: u5698 (val)
    return u5698 and u5698.active()
end

local v13 = v11:WaitForChild("RobRushWeapons")
local Hud = require(v13:WaitForChild("Hud"))
local Config = require(v13:WaitForChild("Config"))
local u5701 = (v11:WaitForChild("RobRushCharacter")):WaitForChild("CharacterEvent")
local Roles = require((v11:WaitForChild("RobRushCharacter")):WaitForChild("Roles"))
local img = Hud.img
local R = Hud.R
local v14 = Hud.colors
local white = v14.white
local dark = v14.dark
local lime = v14.lime
local blue = v14.blue
local red = v14.red
local u5710 = Color3.new(0.6, 0.6, 0.58)
v11 = Font.new(Hud.font.Family, Enum.FontWeight.Bold, Enum.FontStyle.Italic)

local function v15() -- Line: 39
    local Attribute = game:GetService("Players").LocalPlayer:GetAttribute("RRRespawnWait")
    return not (type(Attribute) ~= "number") and Attribute or 1
end

local police = SandsStyle.police
local u148 = {
    SpeakerGlobalNotifi = {0, 0, 184, 184},
    Bg_Ellipse = {187, 0, 171, 171},
    Bar_Eclipse = {361, 0, 134, 134},
    Bg_BarEclipse = {498, 0, 134, 134},
    Cry = {635, 0, 119, 117},
    SignalingLocation = {757, 0, 96, 109},
    GiveUp = {856, 0, 125, 104},
    Heal = {0, 187, 100, 100},
    Watch = {103, 187, 83, 69},
    ArrowFill = {189, 187, 54, 32},
    CallElement1 = {246, 187, 56, 14},
}

local function pimg(a1, a2, a3) -- Line: 50; upvalues: u148 (val), police (val)
    local v1 = u148[a1]
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = police
    ImageLabel.ImageRectOffset = Vector2.new(v1[1], v1[2])
    ImageLabel.ImageRectSize = Vector2.new(v1[3], v1[4])

    for i, j in a2 do
        ImageLabel[i] = j
    end

    ImageLabel.Parent = a3

    return ImageLabel
end

local function v16(a1, a2, a3) -- Line: 62
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function v17(a1, a2) -- Line: 68; upvalues: Hud (val), white (val)
    local v1 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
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

local function v18(a1) -- Line: 73
    local v1 = math.max(0, (math.ceil(a1)))
    return string.format("%02d:%02d", v1 // 60, v1 % 60)
end

local function v19(a1, a2) -- Line: 78; upvalues: LocalPlayer (val)
    local v1 = {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        Name = a1,
        DisplayOrder = a2,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local v2 = Instance.new("ScreenGui")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = PlayerGui
    local v3 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
    }
    local u37 = Instance.new("Frame")

    for k, n in v3 do
        u37[k] = n
    end

    u37.Parent = v2
    local u54 = Instance.new("UIScale")

    for m, i5 in {} do
        u54[m] = i5
    end

    u54.Parent = u37

    local function fit() -- Line: 83; upvalues: u54 (val), u37 (val)
        local ViewportSize = workspace.CurrentCamera.ViewportSize
        local v1 = math.max(0.5, ViewportSize.Y / 1080)
        u54.Scale = v1
        u37.Size = UDim2.fromOffset(ViewportSize.X / v1, ViewportSize.Y / v1)
    end

    local ViewportSize = workspace.CurrentCamera.ViewportSize
    local v4 = math.max(0.5, ViewportSize.Y / 1080)
    u54.Scale = v4
    u37.Size = UDim2.fromOffset(ViewportSize.X / v4, ViewportSize.Y / v4)

    ;(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fit)

    return v2, u37, fit
end

local root = Hud.root

local function v20(a1, a2, a3, a4) -- Line: 95; upvalues: img (val), white (val), Hud (val)
    local v1 = img(
        "Bg_Hint",
        {ImageTransparency = 0.3, Size = UDim2.fromOffset(19, 21), ImageColor3 = white},
        a4
    )

    for i, j in a3 do
        v1[i] = j
    end

    local v2 = {
        TextSize = 14,
        Size = UDim2.fromScale(1, 1),
        TextColor3 = white,
        Text = a1,
        ZIndex = v1.ZIndex + 1,
    }
    local v3 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
    local v4 = Instance.new("TextLabel")

    for k, n in v3 do
        v4[k] = n
    end

    v4.Parent = v1

    for m, i5 in v2 do
        v4[m] = i5
    end

    if a2 then
        img(
            "hold",
            {
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 0, -1),
                Size = UDim2.fromOffset(16, 8),
                ImageColor3 = white,
                ZIndex = v1.ZIndex + 1,
            },
            v1
        )
    end

    return v1
end

local v21 = {
    Name = "KillLogs",
    BackgroundTransparency = 1,
    ClipsDescendants = true,
    ZIndex = 3,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -24, 0, 104),
    Size = UDim2.fromOffset(620, 164),
}
local u232 = Instance.new("Frame")

for i, j in v21 do
    u232[i] = j
end

u232.Parent = root
v21 = {
    VerticalAlignment = Enum.VerticalAlignment.Top,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 2),
}
local v22 = Instance.new("UIListLayout")

for k, n in v21 do
    v22[k] = n
end

v22.Parent = u232
local u268 = 0

local function feedText(a1, a2, a3, a4) -- Line: 112; upvalues: Hud (val), white (val), dark (val)
    local v1 = {
        TextSize = 16,
        ZIndex = 3,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 24),
        Text = a1,
        TextColor3 = a2,
        LayoutOrder = a3,
    }
    local v2 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
    local v3 = Instance.new("TextLabel")

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = a4

    for k, n in v1 do
        v3[k] = n
    end

    local UIStroke = Instance.new("UIStroke")

    for m, i5 in {Thickness = 1, Transparency = 0.55, Color = dark} do
        UIStroke[m] = i5
    end

    UIStroke.Parent = v3

    return v3
end

local function addKillLog(a1, a2, a3, a4)
    -- Line: 117
    -- upvalues: u268 (ref), u232 (val), feedText (val), blue (val), Config (val), R (val), img (val), white (val)
    -- upvalues: red (val), RunService (val)
    u268 = u268 + 1
    local v1 = {
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.fromOffset(620, 24),
        LayoutOrder = u268,
    }
    local u16 = Instance.new("Frame")

    for i, j in v1 do
        u16[i] = j
    end

    u16.Parent = u232
    v1 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 6),
    }
    local UIListLayout = Instance.new("UIListLayout")

    for k, n in v1 do
        UIListLayout[k] = n
    end

    UIListLayout.Parent = u16
    local u53 = {}
    u53[1] = (feedText(tostring(a1), blue, 1, u16))
    local v2 = a2 and Config[a2]

    if v2 and v2.icon and R[v2.icon] then
        local v3 = R[v2.icon]
        table.insert(
            u53,
            (img(
                v2.icon,
                {
                    LayoutOrder = 2,
                    ZIndex = 3,
                    Size = UDim2.fromOffset(math.floor(v3[3] * 20 / v3[4]), 20),
                    ImageColor3 = white,
                },
                u16
            ))
        )
    end

    if a3 then
        local Icon_Knockout = R.Icon_Knockout
        table.insert(
            u53,
            (img(
                "Icon_Knockout",
                {
                    LayoutOrder = 3,
                    ZIndex = 3,
                    Size = UDim2.fromOffset(math.floor(Icon_Knockout[3] * 16 / Icon_Knockout[4]), 16),
                    ImageColor3 = white,
                },
                u16
            ))
        )
    end

    table.insert(u53, (feedText(tostring(a4), red, 4, u16)))

    local u138 = os.clock()
    local u139 = nil
    u139 = (RunService.RenderStepped:Connect(function()
        -- Line: 136
        -- upvalues: u138 (val), u53 (val), u139 (ref), u16 (val)
        local UIStroke
        local v1 = os.clock() - u138
        local v2 = v1 < 0.25 and 1 - v1 / 0.25
            or v1 > 6.5 and math.min(1, (v1 - 6.5) / 0.5) or 0

        for i, j in u53 do
            if not j:IsA("TextLabel") then
                j.ImageTransparency = v2
            else
                j.TextTransparency = v2
                UIStroke = j:FindFirstChildOfClass("UIStroke")
                UIStroke.Transparency = 0.55 + 0.45 * v2
            end
        end

        if v1 > 7 then
            u139:Disconnect()
            u16:Destroy()
        end
    end))
    local v4 = {}

    for m, i5 in u232:GetChildren() do
        if i5:IsA("Frame") then
            table.insert(v4, i5)
        end
    end

    if #v4 > 6 then
        table.sort(
            v4,
            function(a1, a2) -- Line: 147
                return a1.LayoutOrder < a2.LayoutOrder
            end
        )

        v4[1]:Destroy()
    end
end

_, v3 = v19("RRNotifications", 25)
local v23 = {
    Name = "GlobalNotification",
    BackgroundTransparency = 1,
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 210),
    Size = UDim2.new(1, 0, 0, 64),
}
local u306 = Instance.new("Frame")

for m, i5 in v23 do
    u306[m] = i5
end

u306.Parent = v3
local u333 = img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.05,
        SliceScale = 0.6,
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = Color3.new(0.15, 0.15, 0.15),
    },
    u306
)
local v24 = {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 64),
}
v23 = Instance.new("Frame")

for i6, i7 in v24 do
    v23[i6] = i7
end

v23.Parent = u306
v24 = {
    FillDirection = Enum.FillDirection.Horizontal,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    Padding = UDim.new(0, 12),
    SortOrder = Enum.SortOrder.LayoutOrder,
}
local v25 = Instance.new("UIListLayout")

for i8, i9 in v24 do
    v25[i8] = i9
end

v25.Parent = v23
local u397 = pimg(
    "SpeakerGlobalNotifi",
    {LayoutOrder = 1, Size = UDim2.fromOffset(40, 40), ImageColor3 = lime},
    v23
)
local v26 = {
    TextSize = 40,
    RichText = true,
    Text = "",
    LayoutOrder = 2,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 64),
    FontFace = v11,
}
local v27 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u412 = Instance.new("TextLabel")

for i10, i11 in v27 do
    u412[i10] = i11
end

u412.Parent = v23

for i12, i13 in v26 do
    u412[i12] = i13
end

local u436 = {}
local u437 = false

function v23(a1) -- Line: 164
    return string.format("#%02X%02X%02X", a1.R * 255, a1.G * 255, a1.B * 255)
end

local u439 = nil

local function notify(a1, a2)
    -- Line: 166
    -- upvalues: u439 (ref), u436 (val), lime (val), u437 (ref), u412 (val), u397 (val), u306 (val), SandsStyle (val)
    -- upvalues: u333 (val), RunService (val)
    if u439 == a1 then
        return
    end

    for i, j in u436 do
        if j.msg == a1 then
            return
        end
    end

    table.insert(
        u436,
        {msg = a1, color = a2 or lime}
    )

    if u437 then
        return
    end

    u437 = true
    task.spawn(function()
        -- Line: 172
        -- upvalues: u436 (upval), u439 (upval), u412 (upval), u397 (upval), u306 (upval), SandsStyle (upval)
        -- upvalues: u333 (upval), RunService (upval), u437 (upval)
        local fadeBand, v1, v2

        while true do
            if not (#u436 > 0) then
                break
            end

            v1 = table.remove(u436, 1)
            u439 = v1.msg
            u412.Text = v1.msg
            u397.ImageColor3 = v1.color
            u306.Visible = true

            if not SandsStyle.sands then
                for i = 0, 10 do
                    v2 = 1 - i / 10
                    u333.ImageTransparency = v2 * 0.95 + 0.05
                    u412.TextTransparency = v2
                    u397.ImageTransparency = v2

                    task.wait(0.02)
                end

                task.wait(3)

                for j = 0, 10 do
                    v2 = j / 10
                    u333.ImageTransparency = v2 * 0.95 + 0.05
                    u412.TextTransparency = v2
                    u397.ImageTransparency = v2

                    task.wait(0.03)
                end
            else
                function fadeBand(a1, a2, a3)
                    -- Line: 180
                    -- upvalues: u333 (upval), u412 (upval), u397 (upval), RunService (upval)
                    local v1, v2
                    local v3 = os.clock()

                    while true do
                        v1 = math.clamp((os.clock() - v3) / a3, 0, 1)
                        v2 = a1 + (a2 - a1) * (v1 * v1 * (3 - v1 * 2))
                        u333.ImageTransparency = 0.05 + 0.95 * v2
                        u412.TextTransparency = v2
                        u397.ImageTransparency = v2

                        if v1 >= 1 then
                            break
                        end

                        RunService.RenderStepped:Wait()
                    end
                end

                fadeBand(1, 0, 0.22)
                task.wait(3)
                fadeBand(0, 1, 0.33)
            end

            u306.Visible = false
            u439 = nil
        end

        u437 = false
    end)
end

local function v28(a1) -- Line: 218
    pcall(function() -- Line: 219; upvalues: a1 (val)
        local TextChannels = (game:GetService("TextChatService")):FindFirstChild("TextChannels")
        local v1 = TextChannels
            and (TextChannels:FindFirstChild("RBXGeneral")
                or TextChannels:FindFirstChildWhichIsA("TextChannel"))

        if v1 then
            v1:DisplaySystemMessage("<font color=\"#F2C230\">" .. a1 .. "</font>")
        end
    end)
end

u5701.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 225
    -- upvalues: addKillLog (val), notify (val), red (val), LocalPlayer (val), Roles (val), lime (val)
    local DisplayName, u19

    if a1 == "arrested" then
        if typeof(a2) == "Instance" and a2:IsA("Player") then
            DisplayName = a2.DisplayName
            u19 = DisplayName .. (if a1 ~= "arrested" then " is wanted!" else " was arrested!")

            pcall(function() -- Line: 219; upvalues: u19 (val)
                local TextChannels = (game:GetService("TextChatService")):FindFirstChild("TextChannels")
                local v1 = TextChannels
                    and (TextChannels:FindFirstChild("RBXGeneral")
                        or TextChannels:FindFirstChildWhichIsA("TextChannel"))

                if v1 then
                    v1:DisplaySystemMessage("<font color=\"#F2C230\">" .. u19 .. "</font>")
                end
            end)
        end
    elseif a1 == "wanted" and typeof(a2) == "Instance" and a2:IsA("Player") then
        DisplayName = a2.DisplayName
        u19 = DisplayName .. (if a1 ~= "arrested" then " is wanted!" else " was arrested!")

        pcall(function() -- Line: 219; upvalues: u19 (val)
            local TextChannels = (game:GetService("TextChatService")):FindFirstChild("TextChannels")
            local v1 = TextChannels
                and (TextChannels:FindFirstChild("RBXGeneral")
                    or TextChannels:FindFirstChildWhichIsA("TextChannel"))

            if v1 then
                v1:DisplaySystemMessage("<font color=\"#F2C230\">" .. u19 .. "</font>")
            end
        end)
    end

    if a1 == "killlog" then
        addKillLog(a2, a3, a4, a5)
        return
    end

    if a1 == "wanted" and typeof(a2) == "Instance" then
        notify((string.upper(a2.DisplayName)) .. " IS <font color=\"" .. string.format("#%02X%02X%02X", red.R * 255, red.G * 255, red.B * 255) .. "\">WANTED</font>!", red)
        return
    end

    if a1 == "policecalled" then
        notify("POLICE CALLED", red)
        return
    end

    if a1 == "arrested" and a2 == LocalPlayer then
        notify("YOU HAVE BEEN DETAINED")
        return
    end

    if a1 == "role" and type(a2) == "string" then
        local v1 = not (a2 ~= Roles.POLICE) and Color3.fromRGB(62, 233, 253)
            or not (a2 ~= Roles.CRIMINAL) and red or lime
        notify(string.upper(Roles.TEXT.you_are[a2] or a2), v1)

        if not Roles.TEXT.tip[a2] then
            return
        end

        Roles.tip(Roles.TEXT.tip[a2])

        return
    end

    if a1 == "tip" and type(a2) == "string" then
        Roles.tip(a2)
    end
end)

local u5734, v29, u5739 = v19("RRDeathScreen", 155)
u5734.Enabled = false
local v30 = {
    BackgroundTransparency = 0.8,
    BorderSizePixel = 0,
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = dark,
}
v19 = Instance.new("Frame")

for i14, i15 in v30 do
    v19[i14] = i15
end

v19.Parent = v29
v30 = {0, 1}
local v31 = nil
local v32 = nil

for i16, i17 in v30, v31, v32 do
    v5 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(i17, 0),
        Position = UDim2.fromScale(i17, 0),
        Size = UDim2.new(0, 360, 1, 0),
        BackgroundColor3 = Color3.new(0.22, 0.22, 0.22),
    }
    v4 = Instance.new("Frame")

    for i18, i19 in v5 do
        v4[i18] = i19
    end

    v4.Parent = v29
    v5 = {}
    v6 = NumberSequence.new
    v7 = if i17 ~= 0 then 0 else 1
    v5.Transparency = v6(if i17 ~= 0 then 1 else 0, v7)
    v6 = Instance.new("UIGradient")

    for i20, i21 in v5 do
        v6[i20] = i21
    end

    v6.Parent = v4
end

v31 = {
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.fromScale(0.5, 0),
    Size = UDim2.new(0, 445, 1, 0),
    BackgroundColor3 = Color3.new(0, 0, 0),
}
v30 = Instance.new("Frame")

for i22, i23 in v31 do
    v30[i22] = i23
end

v30.Parent = v29
v31 = {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0.5, -200),
    Size = UDim2.fromOffset(358, 200),
}
v29 = Instance.new("Frame")

for i24, i25 in v31 do
    v29[i24] = i25
end

v29.Parent = v30
img(
    "Death",
    {
        ImageTransparency = 0.8,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, -48),
        Size = UDim2.fromOffset(71, 80),
        ImageColor3 = white,
    },
    v29
)

v32 = {
    Text = "YOU DIED",
    TextSize = 70,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, -11),
    Size = UDim2.fromOffset(355, 90),
    TextColor3 = red,
    FontFace = v11,
}
local v33 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u612 = Instance.new("TextLabel")

for i26, i27 in v33 do
    u612[i26] = i27
end

u612.Parent = v29

for i28, i29 in v32 do
    u612[i28] = i29
end

v33 = {
    Text = "",
    TextSize = 18,
    TextWrapped = true,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0, 149),
    Size = UDim2.fromOffset(358, 21),
}
local v34 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u658 = Instance.new("TextLabel")

for i30, i31 in v34 do
    u658[i30] = i31
end

u658.Parent = v29

for i32, i33 in v33 do
    u658[i32] = i33
end

v34 = {
    Text = "",
    TextSize = 18,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0, 174),
    Size = UDim2.fromOffset(358, 21),
    TextColor3 = red,
}
v4 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u705 = Instance.new("TextLabel")

for i34, i35 in v4 do
    u705[i34] = i35
end

u705.Parent = v29

for i36, i37 in v34 do
    u705[i36] = i37
end

v34 = {
    Text = "Respawn point:",
    TextSize = 16,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0.5, 55),
    Size = UDim2.fromOffset(356, 20),
}
v4 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
v29 = Instance.new("TextLabel")

for i38, i39 in v4 do
    v29[i38] = i39
end

v29.Parent = v30

for i40, i41 in v34 do
    v29[i40] = i41
end

v4 = {
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0.5, 90),
    Size = UDim2.fromOffset(358, 42),
}
local u793 = Instance.new("TextButton")

for i42, i43 in v4 do
    u793[i42] = i43
end

u793.Parent = v30
local u816 = img(
    "BgSmall_Base_Pc",
    {SliceScale = 0.6, Size = UDim2.fromScale(1, 1), ImageColor3 = red},
    u793
)
v6 = {
    BackgroundTransparency = 0.75,
    BorderSizePixel = 0,
    Size = UDim2.fromScale(0, 1),
    BackgroundColor3 = Color3.new(1, 1, 1),
}
local u830 = Instance.new("Frame")

for i44, i45 in v6 do
    u830[i44] = i45
end

u830.Parent = u793
v6 = {CornerRadius = UDim.new(0, 6)}
local v35 = Instance.new("UICorner")

for i46, i47 in v6 do
    v35[i46] = i47
end

v35.Parent = u830
local u884 = img(
    "Bg_Hint",
    {
        ImageTransparency = 0.2,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 12, 0.5, 0),
        Size = UDim2.fromOffset(20, 22),
        ImageColor3 = dark,
    },
    u793
)
v35 = {Text = "E", TextSize = 14, Size = UDim2.fromScale(1, 1), TextColor3 = white}
local v36 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
v7 = Instance.new("TextLabel")

for i48, i49 in v36 do
    v7[i48] = i49
end

v7.Parent = u884

for i50, i51 in v35 do
    v7[i50] = i51
end

v7 = {
    Text = "LOOTY BAY",
    TextSize = 24,
    Position = UDim2.fromOffset(-7, 0),
    Size = UDim2.fromScale(1, 1),
    TextColor3 = u5710,
}
v36 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u938 = Instance.new("TextLabel")

for i52, i53 in v36 do
    u938[i52] = i53
end

u938.Parent = u793

for i54, i55 in v7 do
    u938[i54] = i55
end

v36 = {
    Text = "",
    TextSize = 16,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0.5, 190),
    Size = UDim2.fromOffset(358, 26),
    TextColor3 = u5710,
}
local v37 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u985 = Instance.new("TextLabel")

for i56, i57 in v37 do
    u985[i56] = i57
end

u985.Parent = v30

for i58, i59 in v36 do
    u985[i58] = i59
end

v37 = {
    Text = "",
    TextSize = 16,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0.5, 216),
    Size = UDim2.fromOffset(358, 19),
    TextColor3 = u5710,
}
local v38 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u1032 = Instance.new("TextLabel")

for i60, i61 in v38 do
    u1032[i60] = i61
end

u1032.Parent = v30

for i62, i63 in v37 do
    u1032[i62] = i63
end

local u1060 = Instance.new("ColorCorrectionEffect")

for i64, i65 in {
    Name = "RRDeathGrey",
    Saturation = -1,
    Brightness = -0.04,
    Contrast = 0.05,
    Enabled = false,
} do
    u1060[i64] = i65
end

u1060.Parent = v12
local u1077 = Instance.new("BlurEffect")

for i66, i67 in {Name = "RRDeathBlur", Size = 10, Enabled = false} do
    u1077[i66] = i67
end

u1077.Parent = v12
local u1090 = nil
local u1091 = false
local u1092 = nil
local u1093 = nil

local function showDeath(a1)
    -- Line: 284
    -- upvalues: u1090 (ref), u1092 (ref), u612 (val), u658 (val), u705 (val), u1091 (ref), u5739 (val), u1093 (ref)
    -- upvalues: u5734 (val), u1060 (val), u1077 (val)
    if u1090 and u1092 == a1 then
        return
    end

    u1092 = a1
    local Attribute = a1 and (a1:GetAttribute("KilledBy") or a1:GetAttribute("KnockedBy"))
    u612.Text = "YOU DIED"

    if not Attribute then
        u658.Text = "You have been eliminated."
        u705.Text = ""
    else
        u658.Text = "Knocked by"
        u705.Text = Attribute
    end

    u1090 = os.clock()
    u1091 = false

    u5739()

    if u1093 then
        u1093()
    end

    u5734.Enabled = true
    u1060.Enabled = true
    u1077.Enabled = true
end

local function v39() -- Line: 296; upvalues: u1090 (ref), u1092 (ref), u5734 (val), u1060 (val), u1077 (val)
    u1090 = nil
    u1092 = nil
    u5734.Enabled = false
    u1060.Enabled = false
    u1077.Enabled = false
end

u793.Activated:Connect(function() -- Line: 300; upvalues: u1090 (ref), u1091 (ref), u5701 (val)
    if u1090 and not u1091 then
        local v1 = os.clock() - u1090
        local Attribute = game:GetService("Players").LocalPlayer:GetAttribute("RRRespawnWait")

        if not (v1 < (not (type(Attribute) ~= "number") and Attribute or 1)) then
            u1091 = true
            u5701:FireServer("respawn")
        end
    end
end)

local v40 = {
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0.5, 138),
    Size = UDim2.fromOffset(358, 42),
}
local u1128 = Instance.new("TextButton")

for i68, i69 in v40 do
    u1128[i68] = i69
end

u1128.Parent = v30
img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.1,
        SliceScale = 0.6,
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = dark,
    },
    u1128
)

v40 = {Text = "HOME", TextSize = 24, Size = UDim2.fromScale(1, 1), TextColor3 = white}
local v41 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u1164 = Instance.new("TextLabel")

for i70, i71 in v41 do
    u1164[i70] = i71
end

u1164.Parent = u1128

for i72, i73 in v40 do
    u1164[i72] = i73
end

u1128.Activated:Connect(function() -- Line: 312; upvalues: u1090 (ref), u1091 (ref), u5701 (val)
    if u1090 and not u1091 then
        local v1 = os.clock() - u1090
        local Attribute = game:GetService("Players").LocalPlayer:GetAttribute("RRRespawnWait")

        if not (v1 < (not (type(Attribute) ~= "number") and Attribute or 1)) then
            u1091 = true
            u5701:FireServer("respawn", "home")
        end
    end
end)

local u1197 = {
    btn = u793.Position,
    btnSize = u793.Size,
    home = u1128.Position,
    homeSize = u1128.Size,
    auto = u985.Position,
    cool = u1032.Position,
    textPos = u938.Position,
}

function u1093()
    -- Line: 322
    -- upvalues: u938 (val), u1128 (val), UserInputService (val), u793 (val), u1197 (val), u985 (val), u1032 (val)
    -- upvalues: u884 (val), u1164 (val)
    local v1
    u938.Text = if not (game:GetService("Players").LocalPlayer:GetAttribute("RRRole") == "Police") then
        "LOOTY BAY"
    else
        "POLICE STATION"
    u1128.Visible = not v1
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
            TouchEnabled = not UserInputService.KeyboardEnabled
        end
    end

    local btn = TouchEnabled and UDim2.new(0.5, 0, 0.5, 80) or u1197.btn
    u793.Position = btn
    local btnSize = TouchEnabled and UDim2.fromOffset(358, 84) or u1197.btnSize
    u793.Size = btnSize
    local home = TouchEnabled and UDim2.new(0.5, 0, 0.5, 176) or u1197.home
    u1128.Position = home
    local homeSize = TouchEnabled and UDim2.fromOffset(358, 84) or u1197.homeSize
    u1128.Size = homeSize
    local auto = TouchEnabled and UDim2.new(0.5, 0, 0.5, 270) or u1197.auto
    u985.Position = auto
    local cool = TouchEnabled and UDim2.new(0.5, 0, 0.5, 296) or u1197.cool
    u1032.Position = cool
    u884.Visible = not TouchEnabled
    local textPos = TouchEnabled and UDim2.fromOffset(0, 0) or u1197.textPos
    u938.Position = textPos
    u938.TextSize = if not TouchEnabled then 24 else 34
    u1164.TextSize = if not TouchEnabled then 24 else 34
end

u1093()

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function() -- Line: 340; upvalues: u1093 (ref)
    u1093()
end)

local u1223 = false
local u1224 = false
local TextWrapped = u658.TextWrapped
local TextScaled = u658.TextScaled
local Menus = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCharacter")):WaitForChild("Menus"))

u5701.OnClientEvent:Connect(function(a1, a2)
    -- Line: 355
    -- upvalues: u1223 (ref), u1224 (ref), u612 (val), u658 (val), u705 (val), u985 (val), u1032 (val), u5739 (val)
    -- upvalues: u793 (val), u1128 (val), u5734 (val), u1060 (val), u1077 (val), Menus (val), TextWrapped (val)
    -- upvalues: TextScaled (val), u1090 (ref), u1093 (ref)
    if a1 ~= "bribed" then
        if a1 == "bribedend" and u1223 then
            u1223 = false
            u658.TextWrapped = TextWrapped
            u658.TextScaled = TextScaled
            u793.Visible = true

            if not u1090 then
                u5734.Enabled = false
                u1060.Enabled = false
                u1077.Enabled = false
            end

            u1093()
            Menus.set("bribe", false)
        end

        return
    end

    u1223 = true
    u1224 = false
    u612.Text = "BRIBE"
    u658.TextWrapped = true
    u658.TextScaled = true
    u658.Text = "Police Officer "
        .. (tostring(a2))
            .. " took the bribe, and you successfully escaped from the city. All bag contents and gear have been saved."
    u705.Text = ""
    u985.Text = ""
    u1032.Text = ""

    u5739()

    u793.Visible = false
    u1128.Visible = true
    u5734.Enabled = true
    u1060.Enabled = true
    u1077.Enabled = true

    Menus.set("bribe", true)
end)

u1128.Activated:Connect(function() -- Line: 352; upvalues: u1223 (ref), u1224 (ref), u5701 (val)
    if u1223 and not u1224 then
        u1224 = true
        u5701:FireServer("bribehome")
    end
end)

UserInputService.InputBegan:Connect(function(a1) -- Line: 378; upvalues: u1223 (ref), u1224 (ref), u5701 (val)
    if u1223 then
        if a1.KeyCode == Enum.KeyCode.E then
            if u1223 and not u1224 then
                u1224 = true
                u5701:FireServer("bribehome")
            end
        elseif a1.KeyCode == Enum.KeyCode.ButtonY and u1223 and not u1224 then
            u1224 = true
            u5701:FireServer("bribehome")
        end
    end
end)

local v42 = {
    Name = "ForceLeavePanel",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 3,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -102),
    Size = UDim2.fromOffset(314, 96),
}
local u1283 = Instance.new("Frame")

for i74, i75 in v42 do
    u1283[i74] = i75
end

u1283.Parent = root
img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.5,
        SliceScale = 0.6,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = dark,
    },
    u1283
)

pimg(
    "Heal",
    {
        ZIndex = 4,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromOffset(8, 24),
        Size = UDim2.fromOffset(28, 28),
        ImageColor3 = white,
    },
    u1283
)

v42 = {
    Text = "KNOCKOUT",
    TextSize = 28,
    ZIndex = 4,
    Position = UDim2.fromOffset(44, 8),
    Size = UDim2.fromOffset(200, 32),
    FontFace = v11,
    TextXAlignment = Enum.TextXAlignment.Left,
}
local v43 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local v44 = Instance.new("TextLabel")

for i76, i77 in v43 do
    v44[i76] = i77
end

v44.Parent = u1283

for i78, i79 in v42 do
    v44[i78] = i79
end

v44 = {
    Text = "30",
    TextSize = 28,
    ZIndex = 4,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -8, 0, 8),
    Size = UDim2.fromOffset(90, 32),
    TextXAlignment = Enum.TextXAlignment.Right,
}
v43 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u1390 = Instance.new("TextLabel")

for i80, i81 in v43 do
    u1390[i80] = i81
end

u1390.Parent = u1283

for i82, i83 in v44 do
    u1390[i82] = i83
end

v43 = {
    BackgroundTransparency = 1,
    ZIndex = 4,
    Position = UDim2.fromOffset(8, 46),
    Size = UDim2.new(1, -16, 0, 42),
}
local u1428 = Instance.new("Frame")

for i84, i85 in v43 do
    u1428[i84] = i85
end

u1428.Parent = u1283
img(
    "BgSmall_Base_Pc",
    {SliceScale = 0.6, ZIndex = 4, Size = UDim2.fromScale(1, 1), ImageColor3 = lime},
    u1428
)

local u1461 = img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.78,
        SliceScale = 0.6,
        ZIndex = 5,
        Size = UDim2.fromScale(0, 1),
        ImageColor3 = dark,
    },
    u1428
)
local v45 = {
    Text = "SURRENDER",
    TextSize = 24,
    ZIndex = 6,
    Size = UDim2.fromScale(1, 1),
    TextColor3 = dark,
}
local v46 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u1474 = Instance.new("TextLabel")

for i86, i87 in v46 do
    u1474[i86] = i87
end

u1474.Parent = u1428

for i88, i89 in v45 do
    u1474[i88] = i89
end

local v47 = {ZIndex = 6, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 3)}
local u1515 = v20("F", true, v47, u1428)
local u1725 = nil

if u5698 then
    local u1518 = nil
    v47 = {
        Name = "TouchSurrender",
        Text = "",
        Visible = false,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Selectable = false,
        ZIndex = 10,
        Size = UDim2.fromScale(1, 1),
    }
    local u1527 = Instance.new("TextButton")

    for i90, i91 in v47 do
        u1527[i90] = i91
    end

    u1527.Parent = u1428

    function v47() -- Line: 403; upvalues: u1518 (ref), u1725 (ref)
        if u1518 then
            u1725 = nil
            u1518 = nil
        end
    end

    local GuiService = game:GetService("GuiService")
    local UIScale = root:FindFirstChildOfClass("UIScale")
    local Position = u1283.Position
    local Size = u1283.Size
    local AnchorPoint = u1283.AnchorPoint
    local Size_2 = u1428.Size
    local u1562 = Instance.new("UIScale")

    for i92, i93 in {} do
        u1562[i92] = i93
    end

    u1562.Parent = u1283

    local function layoutKnock()
        -- Line: 410
        -- upvalues: u1527 (val), GuiService (val), root (val), u1562 (val), UIScale (val), u1428 (val), u1283 (val)
        -- upvalues: u5698 (val)
        if not u1527.Visible then
            return
        end

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
        local AbsoluteSize = root.AbsoluteSize

        if not (AbsoluteSize.X < 1)
            and not (AbsoluteSize.Y < 1)
            and not (InsetArea.Width < 1) then
            local v1 = math.clamp(InsetArea.Width / 960, 0.67, 0.82)
            local v2 = math.ceil(46 / v1)
            u1562.Scale = v1 / math.max(0.01, UIScale and UIScale.Scale or 1)
            u1428.Size = UDim2.new(1, -16, 0, v2)
            u1283.Size = UDim2.fromOffset(314, v2 + 54)
            u1283.AnchorPoint = Vector2.new(0.5, 1)
            v1 = (Vector2.new(InsetArea.Min.X + InsetArea.Width * 0.5 + u5698.promptOffset(InsetArea.Width, v1 * 314), InsetArea.Max.Y - u5698.promptLift()))
                - root.AbsolutePosition
            u1283.Position = UDim2.fromScale(v1.X / AbsoluteSize.X, v1.Y / AbsoluteSize.Y)
        end
    end

    if u5698.DockChanged then
        u5698.DockChanged.Event:Connect(layoutKnock)
    end

    if UIScale then
        (UIScale:GetPropertyChangedSignal("Scale")):Connect(layoutKnock)
    end

    ;(root:GetPropertyChangedSignal("AbsoluteSize")):Connect(layoutKnock)
    ;(root:GetPropertyChangedSignal("AbsolutePosition")):Connect(layoutKnock)
    ;(GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(layoutKnock)

    u1527.InputBegan:Connect(function(a1)
        -- Line: 442
        -- upvalues: LocalPlayer (val), u1518 (ref), u5698 (val), u1725 (ref)
        local Character = LocalPlayer.Character

        if not u1518
            and a1.UserInputType == Enum.UserInputType.Touch
            and u5698
            and u5698.active()
            and Character
            and Character:GetAttribute("RRState") == "Knocked"
            and not LocalPlayer:GetAttribute("RRMenuOpen")
            and not LocalPlayer:GetAttribute("RRCityMapOpen")
            and not game:GetService("GuiService").MenuIsOpen then
            u1518 = a1
            u1725 = os.clock()
        end
    end)

    UserInputService.InputEnded:Connect(function(a1) -- Line: 449; upvalues: u1518 (ref), u1725 (ref)
        if a1 == u1518 and u1518 then
            u1725 = nil
            u1518 = nil
        end
    end)

    UserInputService.WindowFocusReleased:Connect(v47)

    ;(u1283:GetPropertyChangedSignal("Visible")):Connect(function()
        -- Line: 451
        -- upvalues: u1283 (val), u1518 (ref), u1725 (ref)
        if not u1283.Visible and u1518 then
            u1725 = nil
            u1518 = nil
        end
    end)

    game:GetService("GuiService").MenuOpened:Connect(v47)

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
        -- Line: 425
        -- upvalues: u1527 (val), u5698 (val), u1515 (val), u1474 (val), layoutKnock (val), u1518 (ref), u1725 (ref)
        -- upvalues: u1562 (val), u1283 (val), u1428 (val), Position (val), Size (val), AnchorPoint (val), Size_2 (val)
        u1527.Visible = u5698 and u5698.active()
        u1515.Visible = not u1527.Visible
        u1474.Text = if not u1527.Visible then "SURRENDER" else "HOLD TO SURRENDER"

        if u1527.Visible then
            layoutKnock()
            return
        end

        if u1518 then
            u1725 = nil
            u1518 = nil
        end

        u1562.Scale = 1
        u1283.Position = Position
        u1283.Size = Size
        u1283.AnchorPoint = AnchorPoint
        u1428.Size = Size_2
    end)

    v9 = u5698 and u5698.active()
    u1527.Visible = v9
    u1515.Visible = not u1527.Visible
    u1474.Text = if not u1527.Visible then "SURRENDER" else "HOLD TO SURRENDER"

    if not u1527.Visible then
        if u1518 then
            u1725 = nil
            u1518 = nil
        end

        u1562.Scale = 1
        u1283.Position = Position
        u1283.Size = Size
        u1283.AnchorPoint = AnchorPoint
        u1428.Size = Size_2
    else
        layoutKnock()
    end
end

v47 = {
    Name = "Wanted",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 3,
    Position = UDim2.fromOffset(279, 40),
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 32),
}
local u1784 = Instance.new("Frame")

for i94, i95 in v47 do
    u1784[i94] = i95
end

u1784.Parent = root
img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.1,
        SliceScale = 0.5,
        ZIndex = 3,
        Position = UDim2.fromOffset(-6, 0),
        Size = UDim2.new(1, 16, 1, 0),
        ImageColor3 = red,
    },
    u1784
)

v47 = {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 10)}
local v48 = Instance.new("UIPadding")

for i96, i97 in v47 do
    v48[i96] = i97
end

v48.Parent = u1784
v48 = {
    BackgroundTransparency = 1,
    ZIndex = 4,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 32),
}
v47 = Instance.new("Frame")

for i98, i99 in v48 do
    v47[i98] = i99
end

v47.Parent = u1784
v48 = {
    FillDirection = Enum.FillDirection.Horizontal,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    Padding = UDim.new(0, 2),
    SortOrder = Enum.SortOrder.LayoutOrder,
}
local v49 = Instance.new("UIListLayout")

for i100, i101 in v48 do
    v49[i100] = i101
end

v49.Parent = v47
local u1883 = {}

for i102 = 1, 3 do
    v8 = {ZIndex = 4, Size = UDim2.fromOffset(25, 24), ImageColor3 = white, LayoutOrder = i102}
    u1883[i102] = (pimg("Cry", v8, v47))
end

local v50 = {BackgroundTransparency = 1, LayoutOrder = 4, Size = UDim2.fromOffset(6, 1)}
local u1917 = Instance.new("Frame")

for i103, i104 in v50 do
    u1917[i103] = i104
end

u1917.Parent = v47
local v51 = {
    TextSize = 22,
    Text = "",
    LayoutOrder = 5,
    ZIndex = 4,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 32),
}
local v52 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u1943 = Instance.new("TextLabel")

for i105, i106 in v52 do
    u1943[i105] = i106
end

u1943.Parent = v47

for i107, i108 in v51 do
    u1943[i107] = i108
end

v51 = {
    Name = "HoldingCellTimer",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 3,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 124),
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 42),
}
local u1986 = Instance.new("Frame")

for i109, i110 in v51 do
    u1986[i109] = i110
end

u1986.Parent = root
img(
    "BgSmall_Base_Pc",
    {
        ImageTransparency = 0.2,
        SliceScale = 0.6,
        ZIndex = 3,
        Position = UDim2.fromOffset(-14, 0),
        Size = UDim2.new(1, 26, 1, 0),
        ImageColor3 = Color3.new(0.23, 0.23, 0.22),
    },
    u1986
)

v51 = {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 12)}
v52 = Instance.new("UIPadding")

for i111, i112 in v51 do
    v52[i111] = i112
end

v52.Parent = u1986
v52 = {
    BackgroundTransparency = 1,
    ZIndex = 4,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 42),
}
v51 = Instance.new("Frame")

for i113, i114 in v52 do
    v51[i113] = i114
end

v51.Parent = u1986
v52 = {
    FillDirection = Enum.FillDirection.Horizontal,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
}
local v53 = Instance.new("UIListLayout")

for i115, i116 in v52 do
    v53[i115] = i116
end

v53.Parent = v51
v52 = {
    TextSize = 28,
    Text = "YOU HAVE BEEN DETAINED",
    LayoutOrder = 1,
    ZIndex = 4,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 32),
    FontFace = v11,
}
v8 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
v53 = Instance.new("TextLabel")

for i117, i118 in v8 do
    v53[i117] = i118
end

v53.Parent = v51

for i119, i120 in v52 do
    v53[i119] = i120
end

v53 = {
    TextSize = 28,
    Text = "",
    LayoutOrder = 2,
    ZIndex = 4,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromOffset(0, 32),
    FontFace = v11,
    TextColor3 = red,
}
v8 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u2142 = Instance.new("TextLabel")

for i121, i122 in v8 do
    u2142[i121] = i122
end

u2142.Parent = v51

for i123, i124 in v53 do
    u2142[i123] = i124
end

pimg(
    "Watch",
    {
        ImageTransparency = 0.4,
        LayoutOrder = 3,
        ZIndex = 4,
        Size = UDim2.fromOffset(40, 33),
        ImageColor3 = dark,
    },
    v51
)

local u2178 = {}

local function radial(a1, a2, a3) -- Line: 486; upvalues: pimg (val)
    local v1, v2, v3, v4
    local u3 = {}
    local u130 = {}

    for i = 1, 2 do
        v4 = {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.fromScale(0.5, 1),
            Position = UDim2.fromScale(if i ~= 1 then 0 else 0.5, 0),
            ZIndex = v5,
        }
        v3 = Instance.new("Frame")

        for j, k in v4 do
            v3[j] = k
        end

        v3.Parent = v6
        u130[i] = v3
        v4 = pimg(
            "Bar_Eclipse",
            {
                Size = UDim2.fromScale(2, 1),
                Position = UDim2.fromScale(if i ~= 1 then 0 else -1, 0),
                ImageColor3 = v7,
                ZIndex = v5,
            },
            v3
        )
        v2 = {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.499, 0),
                NumberSequenceKeypoint.new(0.5, 1),
                (NumberSequenceKeypoint.new(1, 1)),
            }),
        }
        v1 = Instance.new("UIGradient")

        for n, m in v2 do
            v1[n] = m
        end

        v1.Parent = v4
        u3[i] = v1
    end

    return function(a1) -- Line: 496; upvalues: u130 (val), u3 (val)
        local v1 = math.clamp(a1, 0, 1)
        local v2 = math.clamp(v1 * 2, 0, 1)
        local v3 = math.clamp(v1 * 2 - 1, 0, 1)
        u130[1].Visible = v2 > 0
        u3[1].Enabled = v2 < 1
        u3[1].Rotation = v2 * 180
        u130[2].Visible = v3 > 0
        u3[2].Enabled = v3 < 1
        u3[2].Rotation = v3 * 180 + 180
    end
end

local function overheadFor(a1)
    -- Line: 504
    -- upvalues: u2178 (val), LocalPlayer (val), pimg (val), dark (val), radial (val), red (val), white (val)
    local v1 = u2178[a1]

    if v1 then
        return v1
    end

    local Head = a1:FindFirstChild("Head") or a1:FindFirstChild("HumanoidRootPart")

    if not Head then
        return nil
    end

    local v2 = {
        Name = "RRCallOverhead",
        StudsOffsetWorldSpace = Vector3.new(0, 1.899999976158142, 0),
        AlwaysOnTop = true,
        MaxDistance = 150,
        LightInfluence = 0,
        ResetOnSpawn = false,
        Adornee = Head,
        Size = UDim2.fromOffset(41, 41),
    }
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local v3 = Instance.new("BillboardGui")

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = PlayerGui
    pimg(
        "Bg_BarEclipse",
        {
            ImageTransparency = 0.5,
            ZIndex = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, 2, 1, 2),
            ImageColor3 = dark,
        },
        v3
    )

    v2 = {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)}
    local v4 = Instance.new("Frame")

    for k, n in v2 do
        v4[k] = n
    end

    v4.Parent = v3
    v2 = radial(v4, red, 2)
    v4 = pimg(
        "Bg_Ellipse",
        {
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(28, 28),
            ImageColor3 = white,
        },
        v3
    )

    pimg(
        "Cry",
        {
            ZIndex = 4,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(19, 19),
            ImageColor3 = dark,
        },
        v4
    )

    v1 = {gui = v3, set = v2}
    u2178[a1] = v1

    return v1
end

function v8(a1) -- Line: 521; upvalues: u2178 (val)
    local v1 = u2178[a1]

    if v1 then
        v1.gui:Destroy()

        u2178[a1] = nil
    end
end

local RR_Pad = require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad"))

local function v54(a1, a2, a3) -- Line: 530
    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("TextLabel") then
            if v.Text ~= a2 and v.Text ~= a3 then
                continue
            end

            return v
        end
    end
end

local u2203 = v54(u884, "E", "X")
local u2209 = v54(u1428, "F", "Y")

function v54() -- Line: 536; upvalues: RR_Pad (val), u2203 (val), u2209 (val), u1164 (val)
    local v1 = RR_Pad.active()

    if u2203 then
        u2203.Text = if not v1 then "E" else "X"
    end

    if u2209 then
        u2209.Text = if not v1 then "F" else "Y"
    end

    u1164.Text = if not v1 then "HOME" else "HOME  (Y)"
end

local v55 = RR_Pad.active()

if u2203 then
    u2203.Text = if not v55 then "E" else "X"
end

if u2209 then
    u2209.Text = if not v55 then "F" else "Y"
end

u1164.Text = if not v55 then "HOME" else "HOME  (Y)"
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v54)
;(workspace:GetAttributeChangedSignal("RRPadTest")):Connect(v54)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 546
    -- upvalues: u1090 (ref), u1091 (ref), u5701 (val), u1128 (val), LocalPlayer (val), u1725 (ref)
    local v1

    if a2 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.ButtonX and u1090 and u1090 and not u1091 then
        v1 = os.clock() - u1090
        local Attribute = game:GetService("Players").LocalPlayer:GetAttribute("RRRespawnWait")

        if not (v1 < (not (type(Attribute) ~= "number") and Attribute or 1)) then
            u1091 = true
            u5701:FireServer("respawn")
        end
    end

    if a1.KeyCode == Enum.KeyCode.ButtonY and u1090 and u1128.Visible and not u1091 then
        v1 = os.clock() - u1090
        local Attribute_2 = game:GetService("Players").LocalPlayer:GetAttribute("RRRespawnWait")

        if (not (type(Attribute_2) ~= "number") and Attribute_2 or 1) <= v1 then
            u1091 = true
            u5701:FireServer("respawn", "home")
        end
    end

    if a1.KeyCode == Enum.KeyCode.E and u1090 and u1090 and not u1091 then
        v1 = os.clock() - u1090
        local Attribute_3 = game:GetService("Players").LocalPlayer:GetAttribute("RRRespawnWait")

        if not (v1 < (not (type(Attribute_3) ~= "number") and Attribute_3 or 1)) then
            u1091 = true
            u5701:FireServer("respawn")
        end
    end

    if a1.KeyCode == Enum.KeyCode.F or a1.KeyCode == Enum.KeyCode.ButtonY then
        local Character = LocalPlayer.Character

        if Character and Character:GetAttribute("RRState") == "Knocked" then
            u1725 = os.clock()
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 560; upvalues: u1725 (ref)
    if a1.KeyCode == Enum.KeyCode.F or a1.KeyCode == Enum.KeyCode.ButtonY then
        u1725 = nil
    end
end)

v9 = {
    Name = "UseHints",
    BackgroundTransparency = 1,
    ZIndex = 4,
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0.5, 264, 0.5, 180),
    Size = UDim2.fromOffset(230, 261),
}
local u2327 = Instance.new("Frame")

for i125, i126 in v9 do
    u2327[i125] = i126
end

u2327.Parent = root
local v56 = {BackgroundTransparency = 1, ZIndex = 4, Size = UDim2.fromScale(1, 1)}
local u2348 = Instance.new("Frame")

for i127, i128 in v56 do
    u2348[i127] = i128
end

u2348.Parent = u2327
v56 = {
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 6),
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
}
v55 = Instance.new("UIListLayout")

for i129, i130 in v56 do
    v55[i129] = i130
end

v55.Parent = u2348
local u2383 = {}
local u2384 = false

local function syncExit() -- Line: 571; upvalues: u5698 (val), u2384 (ref), u2383 (val)
    if not u5698 then
        return
    end

    u2384 = false

    if u5698 and u5698.active() then
        for i in u2383 do
            if i.Name == "RRGetOut" then
                u2384 = true
                break
            end
        end
    end

    local v1 = nil
    local v2 = nil

    for j, k in u2383, v1, v2 do
        if not u2384 then
            if k.hiddenForExit then
                k.row.Visible = true
                k.hiddenForExit = nil
            end
        elseif j.ActionText == "Get In" then
            k.row.Visible = false
            k.hiddenForExit = true
        elseif k.hiddenForExit then
            k.row.Visible = true
            k.hiddenForExit = nil
        end
    end
end

local u2387 = nil

local function v57() -- Line: 590; upvalues: u2387 (ref)
    local v1 = u2387
    u2387 = nil

    if v1 and v1.holding and v1.prompt.Parent then
        v1.prompt:InputHoldEnd()
    end
end

local function canTouchPrompt(a1)
    -- Line: 595
    -- upvalues: u2383 (val), u5698 (val), ProximityPromptService (val), u2327 (val), Hud (val), LocalPlayer (val)
    -- upvalues: UserInputService (val)
    local v1 = u2383[a1]
    local Enabled = u5698 and u5698.active()

    if Enabled then
        Enabled = ProximityPromptService.Enabled

        if Enabled then
            Enabled = a1.Enabled

            if Enabled then
                Enabled = a1.Parent

                if Enabled then
                    Enabled = false

                    if 0 < a1.MaxActivationDistance then
                        Enabled = v1
                            and v1.row.Visible
                                and v1.touch
                                    and v1.touch.Interactable
                                        and u2327.Visible
                                            and Hud.gui.Enabled
                                                and not LocalPlayer:GetAttribute("RRMenuOpen")
                                                    and not LocalPlayer:GetAttribute("RRCityMapOpen")
                                                        and not game:GetService("GuiService").MenuIsOpen
                                                            and not UserInputService:GetFocusedTextBox()
                    end
                end
            end
        end
    end

    return Enabled
end

local function tutorialDisplay(a1) -- Line: 603; upvalues: LocalPlayer (val)
    local Attribute = LocalPlayer:GetAttribute("RRTutorialStep")
    local Attribute_2 = LocalPlayer:GetAttribute("RRTutorialDisplay")
    local Parent = a1 and a1.Parent
    local Attribute_3 = LocalPlayer:GetAttribute("RRTutorialSolo")

    if Attribute_3 then
        if Attribute == "display" then
            Attribute_3 = Parent

            if Attribute_3 then
                Attribute_3 = Parent:IsA("BasePart")

                if Attribute_3 then
                    Attribute_3 = false

                    if typeof(Attribute_2) == "Vector3" then
                        Attribute_3 = (Parent.Position - Attribute_2).Magnitude < 1
                    end
                end
            end
        else
            Attribute_3 = false

            if Attribute == "collect" then
                Attribute_3 = Parent

                if Attribute_3 then
                    Attribute_3 = Parent:IsA("BasePart")

                    if Attribute_3 then
                        Attribute_3 = false

                        if typeof(Attribute_2) == "Vector3" then
                            Attribute_3 = (Parent.Position - Attribute_2).Magnitude < 1
                        end
                    end
                end
            end
        end
    end

    return Attribute_3
end

local function lootBreak(a1) -- Line: 610; upvalues: tutorialDisplay (val), LocalPlayer (val)
    local Attribute = false

    if a1.Name == "RRLootPrompt" then
        Attribute = a1:GetAttribute("RRLoot")

        if Attribute then
            Attribute = false

            if a1.ActionText == "Break" then
                Attribute = a1.Parent

                if Attribute then
                    Attribute = a1.Parent:IsA("Attachment")

                    if Attribute then
                        Attribute = not tutorialDisplay(a1.Parent)

                        if Attribute then
                            if not a1:GetAttribute("RRNeedCriminal") then
                                Attribute = a1:GetAttribute("RRSmash") or a1:GetAttribute("RRUnlockHold")
                            else
                                Attribute = false

                                if LocalPlayer:GetAttribute("RRRole") == "Criminal" then
                                    Attribute = a1:GetAttribute("RRSmash") or a1:GetAttribute("RRUnlockHold")
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return Attribute
end

local function validPress(a1)
    -- Line: 616
    -- upvalues: canTouchPrompt (val), LocalPlayer (val), u2383 (val), tutorialDisplay (val)
    local prompt = a1.prompt
    local input = a1.input

    if input.UserInputState ~= Enum.UserInputState.Cancel
        and canTouchPrompt(prompt)
        and prompt.Parent == a1.at
        and a1.at.Parent == a1.node
        and LocalPlayer.Character == a1.char then
        local Magnitude = (input.Position - a1.origin).Magnitude

        if not ((if not a1.tap then 26 else 14) < Magnitude) then
            local char

            if not a1.tap then
                if a1.loot then
                    char = a1.char and a1.char:FindFirstChild("HumanoidRootPart")

                    if char
                        and not a1.char:GetAttribute("RRState")
                        and not tutorialDisplay(a1.at)
                        and not (prompt.MaxActivationDistance
                            < (char.Position - a1.at.WorldPosition).Magnitude) then
                        return true
                    end

                    return false
                end

                return true
            end

            local CurrentCamera = workspace.CurrentCamera
            local touch = u2383[prompt].touch
            local v1 = (Vector2.new(input.Position.X, input.Position.Y))
                - touch.AbsolutePosition

            if CurrentCamera
                and not ((CurrentCamera.CFrame.LookVector:Dot(a1.look)) < 0.99)
                and not (v1.X < 0)
                and not (v1.Y < 0)
                and not (touch.AbsoluteSize.X < v1.X)
                and not (touch.AbsoluteSize.Y < v1.Y)
                and not (0 < prompt.HoldDuration)
                and prompt.ActionText == a1.action
                and prompt.ObjectText == a1.object then
                if not a1.loot then
                    return true
                end

                char = a1.char and a1.char:FindFirstChild("HumanoidRootPart")

                if char
                    and not a1.char:GetAttribute("RRState")
                    and not tutorialDisplay(a1.at)
                    and not (prompt.MaxActivationDistance
                        < (char.Position - a1.at.WorldPosition).Magnitude) then
                    return true
                end

                return false
            end

            return false
        end
    end

    return false
end

local function tapPrompt(a1) -- Line: 636
    a1:InputHoldBegin()
    a1:InputHoldEnd()
end

local function updatePress() -- Line: 641; upvalues: u2387 (ref), validPress (val), lootBreak (val)
    local v1
    local v2 = u2387

    if not v2 then
        return
    end

    if v2.input.UserInputState == Enum.UserInputState.End then
        if not v2.tap then
            v1 = u2387
            u2387 = nil

            if v1 and v1.holding and v1.prompt.Parent then
                v1.prompt:InputHoldEnd()
            end
        end

        return
    end

    if not validPress(v2) then
        v1 = u2387
        u2387 = nil

        if v1 and v1.holding and v1.prompt.Parent then
            v1.prompt:InputHoldEnd()
        end

        return
    end

    local prompt = v2.prompt
    local v3 = os.clock() - v2.since

    if not v2.chain then
        return
    end

    if not v2.holding and v3 > 3 then
        local v4 = u2387
        u2387 = nil

        if v4 and v4.holding and v4.prompt.Parent then
            v4.prompt:InputHoldEnd()
        end

        return
    end

    if v2.tap then
        if v3 >= 0.28 and lootBreak(prompt) and prompt:GetAttribute("RRSmash") then
            v2.tap = false
            prompt:InputHoldBegin()
            prompt:InputHoldEnd()

            return
        end

        return
    end

    if not v2.waiting then
        return
    end

    if not (v3 < 0.15) and not (prompt.HoldDuration <= 0) and not prompt:GetAttribute("RRSmash") then
        local Attribute = prompt:GetAttribute("RRUnlockHold") and prompt.ActionText == "Break"

        if not Attribute and prompt.ActionText ~= "Steal" and prompt.ActionText ~= "Search" then
            return
        end

        if Attribute and v2.unlocked then
            return
        end

        v2.unlocked = Attribute
        v2.waiting = false
        v2.holding = true
        v2.chain = Attribute

        prompt:InputHoldBegin()
    end
end

if u5698 then
    local u2404 = Instance.new("UIScale")

    for i131, i132 in {Name = "TouchScale"} do
        u2404[i131] = i132
    end

    u2404.Parent = u2327
    local UIListLayout = u2348:FindFirstChildOfClass("UIListLayout")
    local UIScale_2 = root:FindFirstChildOfClass("UIScale")
    local AnchorPoint_2 = u2327.AnchorPoint
    local Position_2 = u2327.Position

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
        -- Line: 687
        -- upvalues: u2387 (ref), u5698 (val), UIScale_2 (val), u2404 (val), u2327 (val), UIListLayout (val)
        -- upvalues: AnchorPoint_2 (val), Position_2 (val), syncExit (val)
        local v1 = u2387
        u2387 = nil

        if v1 and v1.holding and v1.prompt.Parent then
            v1.prompt:InputHoldEnd()
        end

        if not u5698 or not u5698.active() then
            u2404.Scale = 1
            u2327.AnchorPoint = AnchorPoint_2
            u2327.Position = Position_2
        else
            u2404.Scale = 1 / math.max(0.01, UIScale_2 and UIScale_2.Scale or 1)
            u2327.AnchorPoint = Vector2.zero
        end

        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
        syncExit()
    end)

    if UIScale_2 then
        (UIScale_2:GetPropertyChangedSignal("Scale")):Connect(function()
            -- Line: 675
            -- upvalues: u5698 (val), UIScale_2 (val), u2404 (val), u2327 (val), UIListLayout (val), AnchorPoint_2 (val)
            -- upvalues: Position_2 (val)
            if u5698 and u5698.active() then
                u2404.Scale = 1 / math.max(0.01, UIScale_2 and UIScale_2.Scale or 1)
                u2327.AnchorPoint = Vector2.zero
                UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left

                return
            end

            u2404.Scale = 1
            u2327.AnchorPoint = AnchorPoint_2
            u2327.Position = Position_2
            UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
        end)
    end

    v2 = u5698 and u5698.active()

    if not v2 then
        u2404.Scale = 1
        u2327.AnchorPoint = AnchorPoint_2
        u2327.Position = Position_2
    else
        u2404.Scale = 1 / math.max(0.01, UIScale_2 and UIScale_2.Scale or 1)
        u2327.AnchorPoint = Vector2.zero
    end

    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left

    local function exitPosition(a1, a2, a3) -- Line: 693; upvalues: LocalPlayer (val), root (val)
        local u17 = math.min(a1.X - 176, (math.round(a1.X * 0.54 + (math.clamp(a1.X * 0.055, 22, 56)))))
        local u31 = math.min(a3, (math.round(a1.Y * 0.55 + (math.clamp(a1.Y * 0.048, 14, 32)))))
        local PlayerGui = LocalPlayer.PlayerGui

        local function clear(a1) -- Line: 697; upvalues: root (upval), u17 (val), u31 (ref), a2 (val)
            if a1 and a1.Visible then
                local v1 = a1.AbsolutePosition - root.AbsolutePosition
                local AbsoluteSize = a1.AbsoluteSize

                if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
                    local X = v1.X

                    if not (u17 + 176 <= X) then
                        local v2 = v1.X + AbsoluteSize.X + 8

                        if not (v2 <= u17) then
                            v2 = v1.Y + AbsoluteSize.Y + 8

                            if u31 < v2 and v1.Y < u31 + a2 + 8 then
                                u31 = v1.Y - a2 - 8
                            end
                        end
                    end
                end
            end
        end

        local RRCityVehicleTouch = PlayerGui:FindFirstChild("RRCityVehicleTouch")
        local RRCityTouchRoles = PlayerGui:FindFirstChild("RRCityTouchRoles")
        local Enabled = RRCityTouchRoles
            and RRCityTouchRoles.Enabled and RRCityTouchRoles:FindFirstChild("SafeArea")

        if Enabled then
            clear(Enabled:FindFirstChild("BecomeRobber"))

            local v1 = Enabled:FindFirstChild("RoleButtons")

            if v1 and v1.Visible then
                clear(v1:FindFirstChild("SurrenderOrder"))
                clear(v1:FindFirstChild("Surrender"))
            end
        end

        local TouchGui = PlayerGui:FindFirstChild("TouchGui")
        local Enabled_2 = TouchGui
            and TouchGui.Enabled and TouchGui:FindFirstChild("TouchControlFrame")

        if Enabled_2 then
            clear(Enabled_2:FindFirstChild("JumpButton"))
        end

        if RRCityVehicleTouch and RRCityVehicleTouch.Enabled then
            clear(RRCityVehicleTouch:FindFirstChild("Brake"))
            clear(RRCityVehicleTouch:FindFirstChild("ButtonSiren"))
        end

        clear(root:FindFirstChild("ButtonSiren"))

        return (math.max(8, u17)), (math.max(60, (math.floor(u31))))
    end

    RunService.RenderStepped:Connect(function()
        -- Line: 725
        -- upvalues: updatePress (val), u5698 (val), u2383 (val), LocalPlayer (val), root (val), UIListLayout (val)
        -- upvalues: u2384 (ref), exitPosition (val), u2327 (val)
        updatePress()

        if u5698 and u5698.active() and next(u2383) then
            local v1, v2
            local CurrentCamera = workspace.CurrentCamera
            local Character = LocalPlayer.Character
                and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            local v3 = nil

            if CurrentCamera then
                local Parent, WorldPosition, v4, v5

                if not Character then
                    v1 = nil
                    v2 = nil

                    for i in u2383, v1, v2 do
                        Parent = i.Parent
                        WorldPosition = Parent
                            and (Parent:IsA("Attachment") and Parent.WorldPosition
                                or Parent:IsA("BasePart") and Parent.Position
                                    or Parent:IsA("Model") and Parent:GetPivot().Position)

                        if WorldPosition then
                            v4, v5 = CurrentCamera:WorldToViewportPoint(WorldPosition)

                            if v5 then
                                v3 = v4
                                break
                            end
                        end
                    end
                elseif not Character.SeatPart then
                    v1 = nil
                    v2 = nil

                    for j in u2383, v1, v2 do
                        Parent = j.Parent
                        WorldPosition = Parent
                            and (Parent:IsA("Attachment") and Parent.WorldPosition
                                or Parent:IsA("BasePart") and Parent.Position
                                    or Parent:IsA("Model") and Parent:GetPivot().Position)

                        if WorldPosition then
                            v4, v5 = CurrentCamera:WorldToViewportPoint(WorldPosition)

                            if v5 then
                                v3 = v4
                                break
                            end
                        end
                    end
                end
            end

            if not CurrentCamera then
                return
            end

            local AbsoluteSize = root.AbsoluteSize

            if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
                local v6, v7
                v1 = math.max(44, UIListLayout.AbsoluteContentSize.Y)
                v2 = AbsoluteSize.Y - u5698.promptLift() - v1
                local v8 = math.clamp(v3 and v3.X + 26 or AbsoluteSize.X * 0.54, 8, (math.max(8, AbsoluteSize.X - 176)))
                local v9 = math.clamp(v3 and v3.Y or AbsoluteSize.Y * 0.55, 60, (math.max(60, v2)))

                if not u2384 or not Character then
                    if u5698.placeHint then
                        v6, v7 = u5698.placeHint(168, v1, v8, v9)
                        v8 = v6
                        v9 = v7
                    end
                elseif Character.SeatPart then
                    v6, v7 = exitPosition(AbsoluteSize, v1, v2)
                    v8 = v6
                    v9 = v7
                elseif u5698.placeHint then
                    v6, v7 = u5698.placeHint(168, v1, v8, v9)
                    v8 = v6
                    v9 = v7
                end

                u2327.Position = UDim2.fromScale(v8 / AbsoluteSize.X, v9 / AbsoluteSize.Y)
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(a1) -- Line: 756; upvalues: u2387 (ref), validPress (val)
        local v1 = u2387

        if v1 and a1 == v1.input then
            local tap = v1.tap

            if tap then
                tap = false

                if a1.UserInputState == Enum.UserInputState.End then
                    tap = validPress(v1)
                end
            end

            local v2 = u2387
            u2387 = nil

            if v2 and v2.holding and v2.prompt.Parent then
                v2.prompt:InputHoldEnd()
            end

            if tap then
                local prompt = v1.prompt
                prompt:InputHoldBegin()
                prompt:InputHoldEnd()
            end
        end
    end)

    UserInputService.InputChanged:Connect(function(a1) -- Line: 763; upvalues: u2387 (ref), validPress (val)
        if u2387 and a1 == u2387.input and not validPress(u2387) then
            local v1 = u2387
            u2387 = nil

            if v1 and v1.holding and v1.prompt.Parent then
                v1.prompt:InputHoldEnd()
            end
        end
    end)

    ProximityPromptService.PromptTriggered:Connect(function(a1, a2)
        -- Line: 766
        -- upvalues: u2387 (ref), LocalPlayer (val)
        local v1 = u2387

        if a2 == LocalPlayer
            and v1
            and a1 == v1.prompt
            and not v1.tap
            and v1.chain
            and not v1.waiting then
            local v2 = os.clock()
            v1.waiting = true
            v1.since = v2

            if v1.holding then
                v1.holding = false
                a1:InputHoldEnd()
            end
        end
    end)

    UserInputService.WindowFocusReleased:Connect(v57)
    UserInputService.TextBoxFocused:Connect(v57)
    game:GetService("GuiService").MenuOpened:Connect(v57)
    LocalPlayer.CharacterRemoving:Connect(v57)

    for i133, i134 in {"RRMenuOpen", "RRCityMapOpen", "RRRole"} do
        (LocalPlayer:GetAttributeChangedSignal(i134)):Connect(v57)
    end
end

local function makeTouchRow(a1, a2)
    -- Line: 783
    -- upvalues: u5698 (val), u2387 (ref), canTouchPrompt (val), lootBreak (val), LocalPlayer (val)
    if not u5698 then
        return
    end

    local v1 = {
        Name = "Tap",
        Text = "",
        BackgroundTransparency = 1,
        ZIndex = 8,
        Selectable = false,
        Position = UDim2.fromOffset(-12, 0),
        Size = UDim2.new(1, 24, 1, 0),
    }
    local row = a2.row
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = row
    a2.touch = v2
    local label = a2.label
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")

    for k, n in {MinTextSize = 10, MaxTextSize = 16} do
        UITextSizeConstraint[k] = n
    end

    UITextSizeConstraint.Parent = label
    v2.InputBegan:Connect(function(a1_2)
        -- Line: 789
        -- upvalues: u2387 (upval), canTouchPrompt (upval), a1 (val), lootBreak (upval), LocalPlayer (upval)
        if a1_2.UserInputType == Enum.UserInputType.Touch
            and a1_2.UserInputState == Enum.UserInputState.Begin
            and not u2387
            and canTouchPrompt(a1)
            and workspace.CurrentCamera then
            local v1 = 0 < a1.HoldDuration
            local v2 = lootBreak(a1)
            u2387 = {
                prompt = a1,
                at = a1.Parent,
                node = a1.Parent.Parent,
                char = LocalPlayer.Character,
                input = a1_2,
                origin = a1_2.Position,
                look = workspace.CurrentCamera.CFrame.LookVector,
                since = os.clock(),
                action = a1.ActionText,
                object = a1.ObjectText,
                tap = not v1,
                holding = v1,
                chain = v2,
                loot = v2,
                unlocked = v1,
            }

            if v1 then
                a1:InputHoldBegin()
            end
        end
    end)
end

local function makeRow(a1)
    -- Line: 800
    -- upvalues: u2348 (val), img (val), dark (val), Hud (val), white (val), lime (val), u2383 (val), makeTouchRow (val)
    local v1 = {
        BackgroundTransparency = 1,
        ZIndex = 4,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 34),
    }
    local v2 = Instance.new("Frame")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = u2348
    v1 = {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}
    local UIPadding = Instance.new("UIPadding")

    for k, n in v1 do
        UIPadding[k] = n
    end

    UIPadding.Parent = v2
    img(
        "BgSmall_Base_Pc",
        {
            ImageTransparency = 0.2,
            SliceScale = 0.6,
            ZIndex = 4,
            Position = UDim2.fromOffset(-12, 0),
            Size = UDim2.new(1, 24, 1, 0),
            ImageColor3 = dark,
        },
        v2
    )

    local v3 = {
        TextSize = 18,
        Text = "",
        RichText = true,
        ZIndex = 5,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 34),
    }
    local v4 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
    v1 = Instance.new("TextLabel")

    for m, i5 in v4 do
        v1[m] = i5
    end

    v1.Parent = v2

    for i6, i7 in v3 do
        v1[i6] = i7
    end

    v3 = img(
        "Bg_Hint",
        {
            ZIndex = 5,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(0, -19, 0.5, 2),
            Size = UDim2.fromOffset(18, 22),
            ImageColor3 = white,
        },
        v2
    )
    local v5 = {
        TextSize = 14,
        Text = "E",
        ZIndex = 6,
        Size = UDim2.fromScale(1, 1),
        TextColor3 = white,
    }
    local v6 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
    v4 = Instance.new("TextLabel")

    for i8, i9 in v6 do
        v4[i8] = i9
    end

    v4.Parent = v3

    for i10, i11 in v5 do
        v4[i10] = i11
    end

    v6 = {
        row = v2,
        label = v1,
        keyText = v4,
        hold = img(
            "hold",
            {
                ZIndex = 6,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 0, -1),
                Size = UDim2.fromOffset(16, 8),
                ImageColor3 = white,
            },
            v3
        ),
        frame = img(
            "Frame",
            {
                Visible = false,
                ZIndex = 6,
                Position = UDim2.fromOffset(-13, -1),
                Size = UDim2.new(1, 26, 1, 2),
                ImageColor3 = lime,
            },
            v2
        ),
    }
    u2383[a1] = v6

    makeTouchRow(a1, v6)

    return v6
end

local function haveItem(a1) -- Line: 814; upvalues: LocalPlayer (val)
    local v1, v2
    local v3 = 0

    for i in ((tostring((LocalPlayer:GetAttribute("RRInv")) or "")) .. ","):gmatch("([^,]*),") do
        v1, v2 = i:match("^(.-)%*(%d+)$")

        if (v1 or i) == a1 then
            v3 = v3 + (tonumber(v2) or 1)
        end
    end

    return v3
end

local function refreshRow(a1, a2)
    -- Line: 822
    -- upvalues: haveItem (val), UserInputService (val), RR_Pad (val), LocalPlayer (val), u5698 (val), lootBreak (val)
    local ActionText = not (a1.ActionText == "") and a1.ActionText or "Use"
    local Attribute = a1:GetAttribute("RRNeedItem")
    local v1 = Attribute and haveItem(Attribute) or 0

    if Attribute then
        ActionText = ActionText .. " (" .. v1 .. ")"
    end

    a2.label.Text = not (a1.ObjectText == "")
        and ActionText .. " <font color=\"#9a9894\">" .. a1.ObjectText .. "</font>"
        or ActionText

    if Attribute == "drill_1" then
        if v1 <= 0 then
            a2.label.Text = (not (a1.ObjectText == "") and a1.ObjectText or "Safe")
                .. " <font color=\"#9a9894\">"
                    .. (if Attribute ~= "drill_1" then "Mini Drill" else "Drill") .. " required</font>"
        end
    elseif Attribute == "mini_drill_1" and v1 <= 0 then
        a2.label.Text = (not (a1.ObjectText == "") and a1.ObjectText or "Safe")
            .. " <font color=\"#9a9894\">"
                .. (if Attribute ~= "drill_1" then "Mini Drill" else "Drill") .. " required</font>"
    end

    local KeyboardKeyCode = a1.KeyboardKeyCode
    a2.keyText.Text = if KeyboardKeyCode ~= Enum.KeyCode.Unknown then
        UserInputService:GetStringForKeyCode(KeyboardKeyCode)
    else
        "?"

    if a2.keyText.Text == "" then
        a2.keyText.Text = KeyboardKeyCode.Name
    end

    if RR_Pad.active() then
        a2.keyText.Text = RR_Pad.label(a1.GamepadKeyCode)
    end

    a2.hold.Visible = 0 < a1.HoldDuration
    v1 = false

    if a1.Name == "RRSummon" then
        v1 = LocalPlayer:GetAttribute("RRCarOut") == true
    end

    if v1 then
        a2.label.Text = "<font color=\"#8a8884\">Vehicle already summoned</font>"
    end

    local v2 = if not v1 then 0 else 0.35
    a2.label.TextTransparency = v2
    v2 = if not v1 then 0 else 0.6
    a2.keyText.TextTransparency = v2

    if a2.touch then
        local v3 = u5698 and u5698.active()
        a2.keyText.Parent.Visible = not v3
        a2.row.AutomaticSize = v3 and Enum.AutomaticSize.None or Enum.AutomaticSize.X
        local row_2 = a2.row
        v2 = v3 and UDim2.fromOffset(168, 44) or UDim2.fromOffset(0, 34)
        row_2.Size = v2
        a2.label.AutomaticSize = a2.row.AutomaticSize
        local label_4 = a2.label
        v2 = v3 and UDim2.fromScale(1, 1) or UDim2.fromOffset(0, 34)
        label_4.Size = v2
        a2.label.TextScaled = v3
        a2.label.TextWrapped = v3

        if v3 then
            if 0 < a1.HoldDuration then
                if not v1 then
                    a2.label.Text = "<font color=\"#c4fa30\">HOLD</font>  " .. a2.label.Text
                end
            elseif lootBreak(a1) and not v1 then
                a2.label.Text = "<font color=\"#c4fa30\">HOLD</font>  " .. a2.label.Text
            end
        end

        a2.touch.Visible = v3
        v2 = v3 and not v1
        a2.touch.Active = v2
        v2 = v3 and not v1
        a2.touch.Interactable = v2
    end
end

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
    -- Line: 860
    -- upvalues: u2383 (val), refreshRow (val)
    for i, j in u2383 do
        refreshRow(i, j)
    end
end)

;(LocalPlayer:GetAttributeChangedSignal("RRCarOut")):Connect(function()
    -- Line: 861
    -- upvalues: u2383 (val), refreshRow (val)
    for i, j in u2383 do
        if i.Name == "RRSummon" then
            refreshRow(i, j)
        end
    end
end)

local u2730 = {}

local function fitHold(a1) -- Line: 867; upvalues: u2730 (val), LocalPlayer (val), haveItem (val)
    if not a1.Parent then
        u2730[a1] = nil
        return
    end

    local v1 = a1:GetAttribute("RRHoldTime") or 0

    if a1:GetAttribute("RRSmash")
        or a1:GetAttribute("RRNeedCriminal") and LocalPlayer:GetAttribute("RRRole") ~= "Criminal" then
        v1 = 0
    end

    local Attribute = a1:GetAttribute("RRNeedItem")

    if Attribute and (haveItem(Attribute)) <= 0 then
        v1 = 0
    end

    if a1.HoldDuration ~= v1 then
        a1.HoldDuration = v1
    end
end

;(LocalPlayer:GetAttributeChangedSignal("RRRole")):Connect(function()
    -- Line: 876
    -- upvalues: u2730 (val), fitHold (val)
    for i in u2730 do
        fitHold(i)
    end
end)

;(LocalPlayer:GetAttributeChangedSignal("RRInv")):Connect(function()
    -- Line: 877
    -- upvalues: u2730 (val), fitHold (val), u2383 (val), refreshRow (val)
    for i in u2730 do
        if i:GetAttribute("RRNeedItem") then
            fitHold(i)
        end
    end

    for j, k in u2383 do
        if j:GetAttribute("RRNeedItem") then
            refreshRow(j, k)
        end
    end
end)

function v2(a1) -- Line: 881; upvalues: u5698 (val), UserInputService (val), u2730 (val), fitHold (val)
    if a1:IsA("ProximityPrompt") then
        a1.Style = Enum.ProximityPromptStyle.Custom

        if u5698
            and a1.Name == "RRGetOut"
            and a1.Parent
            and a1.Parent.Name:match("^PassengerPrompt") then
            local Exclusivity = a1.Exclusivity

            local function priority() -- Line: 887; upvalues: a1 (val), u5698 (upval), Exclusivity (val)
                a1.Exclusivity = u5698 and u5698.active()
                    and Enum.ProximityPromptExclusivity.AlwaysShow
                    or Exclusivity
            end

            a1.Exclusivity = u5698 and u5698.active()
                and Enum.ProximityPromptExclusivity.AlwaysShow
                or Exclusivity
            local u41 = (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(priority)

            a1.Destroying:Once(function() -- Line: 892; upvalues: u41 (val)
                u41:Disconnect()
            end)
        end

        if not u2730[a1] then
            task.defer(function() -- Line: 895; upvalues: a1 (val), u2730 (upval), fitHold (upval)
                if not a1:GetAttribute("RRNeedCriminal") and not a1:GetAttribute("RRNeedItem") then
                    return
                end

                if u2730[a1] then
                    return
                end

                u2730[a1] = true
                ;(a1:GetPropertyChangedSignal("HoldDuration")):Connect(function()
                    -- Line: 898
                    -- upvalues: fitHold (upval), a1 (upval)
                    fitHold(a1)
                end)

                ;(a1:GetAttributeChangedSignal("RRSmash")):Connect(function()
                    -- Line: 899
                    -- upvalues: fitHold (upval), a1 (upval)
                    fitHold(a1)
                end)

                ;(a1:GetAttributeChangedSignal("RRHoldTime")):Connect(function()
                    -- Line: 900
                    -- upvalues: fitHold (upval), a1 (upval)
                    fitHold(a1)
                end)

                fitHold(a1)
            end)
        end
    end
end

for i135, i136 in workspace:GetDescendants() do
    v2(i136)
end

workspace.DescendantAdded:Connect(v2)

ProximityPromptService.PromptShown:Connect(function(a1)
    -- Line: 908
    -- upvalues: u2383 (val), makeRow (val), refreshRow (val), syncExit (val)
    if a1.Style ~= Enum.ProximityPromptStyle.Custom then
        return
    end

    local u7 = u2383[a1]

    if not u7 then
        u7 = makeRow(a1)
    end

    refreshRow(a1, u7)
    syncExit()

    if not u7.conns then
        u7.conns = {}

        for i, j in {"ActionText", "ObjectText", "HoldDuration"} do
            table.insert(
                u7.conns,
                ((a1:GetPropertyChangedSignal(j)):Connect(function()
                    -- Line: 917
                    -- upvalues: u2383 (upval), a1 (val), u7 (val), refreshRow (upval), j (val), syncExit (upval)
                    if u2383[a1] == u7 then
                        refreshRow(a1, u7)

                        if j == "ActionText" then
                            syncExit()
                        end
                    end
                end))
            )
        end
    end
end)

ProximityPromptService.PromptHidden:Connect(function(a1)
    -- Line: 923
    -- upvalues: u2383 (val), u2387 (ref), syncExit (val)
    local v1 = u2383[a1]

    if v1 then
        if v1.conns then
            for i, j in v1.conns do
                j:Disconnect()
            end
        end

        if u2387 and u2387.prompt == a1 then
            local v2 = u2387
            u2387 = nil

            if v2 and v2.holding and v2.prompt.Parent then
                v2.prompt:InputHoldEnd()
            end
        end

        if v1.touch then
            v1.touch:Destroy()
        end

        v1.row:Destroy()

        u2383[a1] = nil
        syncExit()
    end
end)

local v58 = {
    Name = "ProlongedAction",
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 4,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -182),
    Size = UDim2.fromOffset(200, 6),
}
local u2803 = Instance.new("Frame")

for i137, i138 in v58 do
    u2803[i137] = i138
end

u2803.Parent = root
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
    u2803
)

local u2842 = img(
    "BgSmall_Base_Pc",
    {SliceScale = 0.3, ZIndex = 5, Size = UDim2.fromScale(0, 1), ImageColor3 = white},
    u2803
)
local v59 = {
    Text = "",
    TextSize = 18,
    ZIndex = 5,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 0, -6),
    Size = UDim2.fromOffset(214, 35),
}
local v60 = {BackgroundTransparency = 1, TextSize = 16, FontFace = Hud.font, TextColor3 = white}
local u2864 = Instance.new("TextLabel")

for i139, i140 in v60 do
    u2864[i139] = i140
end

u2864.Parent = u2803

for i141, i142 in v59 do
    u2864[i141] = i142
end

v60 = Instance.new("UIStroke")

for i143, i144 in {Thickness = 1, Transparency = 0.5, Color = dark} do
    v60[i143] = i144
end

v60.Parent = u2864
local u2905 = nil

ProximityPromptService.PromptButtonHoldBegan:Connect(function(a1) -- Line: 941; upvalues: u2905 (ref), u2864 (val)
    if a1.HoldDuration <= 0 then
        return
    end

    u2905 = {prompt = a1, t0 = os.clock()}
    local Attribute = a1:GetAttribute("RRProgressText")

    if not Attribute then
        local upper = string.upper
        Attribute = (upper(not (a1.ActionText == "") and a1.ActionText or "Use")) .. "..."
    end

    u2864.Text = Attribute
end)

ProximityPromptService.PromptButtonHoldEnded:Connect(function(a1) -- Line: 946; upvalues: u2905 (ref)
    if u2905 and u2905.prompt == a1 then
        u2905 = nil
    end
end)

ProximityPromptService.PromptTriggered:Connect(function(a1) -- Line: 947; upvalues: u2905 (ref)
    if u2905 and u2905.prompt == a1 then
        u2905 = nil
    end
end)

ProximityPromptService.PromptHidden:Connect(function(a1) -- Line: 948; upvalues: u2905 (ref)
    if u2905 and u2905.prompt == a1 then
        u2905 = nil
    end
end)

function v60(a1)
    -- Line: 951
    -- upvalues: u1090 (ref), u1092 (ref), u5734 (val), u1060 (val), u1077 (val), LocalPlayer (val), showDeath (val)
    u1090 = nil
    u1092 = nil
    u5734.Enabled = false
    u1060.Enabled = false
    u1077.Enabled = false
    local Humanoid = a1:WaitForChild("Humanoid", 10)

    if Humanoid then
        Humanoid.Died:Connect(function() -- Line: 955; upvalues: LocalPlayer (upval), a1 (val), showDeath (upval)
            task.delay(
                0.6,
                function() -- Line: 956; upvalues: LocalPlayer (upval), a1 (upval), showDeath (upval)
                    if LocalPlayer.Character == a1 then
                        showDeath(a1)
                    end
                end
            )
        end)

        if Humanoid.Health <= 0 then
            task.delay(
                0.6,
                function() -- Line: 960; upvalues: LocalPlayer (upval), a1 (val), showDeath (upval)
                    if LocalPlayer.Character == a1 then
                        showDeath(a1)
                    end
                end
            )
        end
    end
end

if LocalPlayer.Character then
    task.spawn(v60, LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(v60)

local u2947 = false
local u2948 = nil

RunService.RenderStepped:Connect(function()
    -- Line: 969
    -- upvalues: LocalPlayer (val), u1090 (ref), ProximityPromptService (val), Hud (val), u2947 (ref), u1283 (val)
    -- upvalues: u1390 (val), u1725 (ref), u1461 (val), u5701 (val), u1784 (val), u1883 (val), u1917 (val), u1943 (val)
    -- upvalues: u1986 (val), u2142 (val), CollectionService (val), overheadFor (val), u2178 (val), u2383 (val)
    -- upvalues: u2327 (val), u2905 (ref), u2803 (val), u2842 (val), u2948 (ref), showDeath (val), u985 (val)
    -- upvalues: u1128 (val), u1032 (val), u816 (val), u938 (val), u5710 (val), u830 (val), u1091 (ref), dark (val)
    local Attribute_4, Parent_3, WorldPosition, v1, v2, v3, v4, v5, v6
    local v7 = os.clock()
    local ServerTimeNow = workspace:GetServerTimeNow()
    local Character = LocalPlayer.Character
    local Parent = Character and Character.Parent and Character:GetAttribute("RRState")

    if Parent == nil then
        v5 = u1090 == nil
    else
        v5 = false

        if Parent == "Hidden" then
            v5 = u1090 == nil
        end
    end

    ProximityPromptService.Enabled = v5
        and not LocalPlayer:GetAttribute("RRMenuOpen") and not LocalPlayer:GetAttribute("RRCityMapOpen")
    Hud.set("visible", u1090 == nil)

    v5 = LocalPlayer.PlayerGui:FindFirstChild("Looty Bay HUD")

    if v5 and v5:IsA("LayerCollector") then
        if not u1090 then
            if not u1090 and u2947 then
                v5.Enabled = true
                u2947 = false
            end
        elseif v5.Enabled then
            v5.Enabled = false
            u2947 = true
        elseif not u1090 and u2947 then
            v5.Enabled = true
            u2947 = false
        end
    end

    local v8 = false

    if Parent == "Knocked" then
        v8 = u1090 == nil
    end

    u1283.Visible = v8

    if Parent ~= "Knocked" then
        u1725 = nil
        u1461.Size = UDim2.fromScale(0, 1)
    else
        u1390.Text = tostring((math.max(0, (math.ceil(((Character:GetAttribute("KnockEnd")) or 0) - ServerTimeNow)))))
        v5 = u1725 and (v7 - u1725) / 1.5 or 0
        u1461.Size = UDim2.fromScale(math.clamp(v5, 0, 1), 1)

        if v5 >= 1 then
            u1725 = nil
            u5701:FireServer("giveup")
        end
    end

    local v9 = LocalPlayer:GetAttribute("RRWanted") or 0
    local v10 = false

    if v9 > 0 then
        v10 = u1090 == nil
    end

    u1784.Visible = v10

    if v9 > 0 then
        v10 = nil
        v6 = nil

        for i, j in u1883, v10, v6 do
            v3 = i <= v9
            j.Visible = v3
        end

        local Attribute_2 = LocalPlayer:GetAttribute("RRWantedUntil")
        v10 = false

        if typeof(Attribute_2) == "number" then
            v10 = ServerTimeNow < Attribute_2
        end

        u1917.Visible = v10
        u1943.Visible = v10

        if v10 then
            v2 = math.max(0, (math.ceil(Attribute_2 - ServerTimeNow)))
            u1943.Text = string.format("%02d:%02d", v2 // 60, v2 % 60)
        end
    end

    local Attribute_3 = LocalPlayer:GetAttribute("RRDetainedUntil")
    v10 = false

    if Attribute_3 ~= nil then
        v10 = u1090 == nil
    end

    u1986.Visible = v10

    if Attribute_3 then
        v6 = math.max(0, (math.ceil(Attribute_3 - ServerTimeNow)))
        u2142.Text = string.format("%02d:%02d", v6 // 60, v6 % 60)
    end

    for k, n in CollectionService:GetTagged("RRCharacter") do
        v9 = n:GetAttribute("RRCallEnd")

        if v9 then
            v3 = overheadFor(n)

            if v3 then
                Attribute_4 = n:GetAttribute("RRCallStart") or v9 - 1
                v3.set((ServerTimeNow - Attribute_4) / math.max(0.1, v9 - Attribute_4))
            end
        end
    end

    v10 = nil
    v6 = nil

    for m in u2178, v10, v6 do
        if not m.Parent or not m:GetAttribute("RRCallEnd") then
            v1 = u2178[m]

            if v1 then
                v1.gui:Destroy()

                u2178[m] = nil
            end
        end
    end

    v8 = {}
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v11 = nil
    v2 = nil

    for i5, i6 in u2383, v11, v2 do
        Parent_3 = i5.Parent
        WorldPosition = Parent_3
            and (Parent_3:IsA("Attachment") and Parent_3.WorldPosition
                or Parent_3:IsA("BasePart") and Parent_3.Position
                    or Parent_3:IsA("Model") and Parent_3:GetPivot().Position)
        v4 = {r = i6}
        v4.d = WorldPosition
            and HumanoidRootPart and (WorldPosition - HumanoidRootPart.Position).Magnitude
            or 1000000000

        table.insert(v8, v4)
    end

    table.sort(
        v8,
        function(a1, a2) -- Line: 1033
            return a1.d < a2.d
        end
    )

    v11 = nil
    v2 = nil

    for i7, i8 in v8, v11, v2 do
        i8.r.row.LayoutOrder = i7
        i8.r.frame.Visible = i7 == 1
    end

    if Parent == nil then
        v11 = u1090 == nil
    else
        v11 = false

        if Parent == "Hidden" then
            v11 = u1090 == nil
        end
    end

    u2327.Visible = v11

    if not u2905 or not u2905.prompt.Parent then
        u2803.Visible = false
        u2905 = nil
    else
        u2803.Visible = true
        u2842.Size = UDim2.fromScale(math.clamp((v7 - u2905.t0) / u2905.prompt.HoldDuration, 0, 1), 1)
    end

    local Parent_2 = Character and Character.Parent and Character:FindFirstChildOfClass("Humanoid")

    if u1090 or not Parent_2 or not (Parent_2.Health <= 0) then
        u2948 = nil
    else
        u2948 = u2948 or v7

        if 1 < v7 - u2948 then
            showDeath(Character)
        end
    end

    if u1090 then
        v10 = v7 - u1090
        local v12 = game:GetService("Players").LocalPlayer:GetAttribute("RRRespawnWait")
        v8 = not (type(v12) ~= "number") and v12 or 1
        local v13 = v8 - v10
        v2 = if not u1128.Visible then "Automatic respawn in " else "Back home in "
        local v14 = math.max(0, (math.ceil(v8 + 5 - 1 - v10)))
        u985.Text = v2 .. string.format("%02d:%02d", v14 // 60, v14 % 60)

        if v13 > 0 then
            v14 = math.max(0, (math.ceil(v13)))
            u1032.Text = "Location selection will be available in "
                .. string.format("%02d:%02d", v14 // 60, v14 % 60)
            u816.ImageTransparency = 0.45
            u938.TextColor3 = u5710
            u830.Size = UDim2.fromScale(math.clamp(v10 / v8, 0, 1), 1)
            u830.Visible = true

            return
        end

        u1032.Text = ""
        u816.ImageTransparency = 0
        u938.TextColor3 = u1091 and u5710 or dark
        u830.Visible = false
    end
end)