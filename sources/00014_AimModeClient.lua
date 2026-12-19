-- Instance: Players.NebulaHub_041.PlayerScripts.AimModeClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.AimModeClient
-- Decompile time: 15.99 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local u25 = ReplicatedStorage:WaitForChild("RobRushWeapons")
local Models = u25:WaitForChild("Models")
local u32 = RunService:IsStudio()
local u37 = Color3.fromRGB(255, 72, 72)
local u38 = {
    rc556 = {
        fov = 55,
        sight = "dot",
        kick = 0.025,
        give = 2,
        lag = true,
        stand = {0.095, 0.03, 0.1},
        crouch = {0.14, 0.035, 0},
    },
    kl545 = {
        fov = 45,
        sight = "holo",
        kick = 0.025,
        give = 2,
        lag = true,
        stand = {0.1, 0.01, 0.1},
        crouch = {0.11, 0.05, 0},
    },
    lmg = {
        fov = 45,
        sight = "holo",
        kick = 0.025,
        give = 2,
        lag = true,
        stand = {0.1, 0.01, 0.1},
        crouch = {0.11, 0.05, 0},
    },
    starh = {
        fov = 35,
        sight = "holo",
        kick = 0.05,
        give = 2,
        lag = true,
        stand = {0.12, 0.08, 0.1},
        crouch = {0.15, 0.1, 0.02},
    },
    srreaper = {
        fov = 55,
        sight = "holo",
        kick = 0.025,
        give = 2,
        lag = true,
        stand = {0.12, 0, 0.12},
        crouch = {0.15, 0.05, 0},
    },
    drm14 = {
        fov = 35,
        sight = "holo",
        kick = 0.05,
        give = 2,
        lag = true,
        stand = {0.105, 0, 0.12},
        crouch = {0.15, 0.05, 0},
    },
    jp7 = {
        fov = 55,
        sight = "dot",
        kick = 0.025,
        give = 2,
        lag = false,
        stand = {0.095, -0.03, 0.11},
        crouch = {0.14, 0.05, 0},
    },
    cb45 = {
        fov = 55,
        sight = "holo",
        kick = 0.025,
        give = 2,
        lag = false,
        stand = {0.1, 0.01, 0.11},
        crouch = {0.14, 0.04, 0},
    },
    pdw90 = {
        fov = 55,
        sight = "dot",
        kick = 0.02,
        give = 2.5,
        lag = true,
        stand = {0.12, -0.02, 0},
        crouch = {0.11, 0.05, 0},
    },
    apscalar = {
        fov = 50,
        sight = "holo",
        kick = 0.025,
        give = 2,
        lag = false,
        stand = {0.11, 0, 0.07},
        crouch = {0.15, 0.03, 0},
    },
    harris500 = {
        fov = 50,
        sight = "dot",
        kick = 0.125,
        give = 1,
        lag = false,
        stand = {0.11, -0.07, 0.08},
        crouch = {0.17, 0.05, 0},
    },
    ordr12 = {
        fov = 55,
        sight = "holo",
        kick = 0.09,
        give = 1.5,
        lag = true,
        stand = {0.11, -0.04, 0.12},
        crouch = {0.15, 0.05, 0.03},
    },
    tag12k = {
        fov = 50,
        sight = "dot",
        kick = 0.065,
        give = 2,
        lag = false,
        stand = {0.105, -0.05, 0.07},
        crouch = {0.17, 0.05, 0},
    },
    mc10 = {
        fov = 55,
        sight = "dot",
        kick = 0.025,
        give = 2,
        lag = false,
        stand = {0.05, -0.022, 0.14},
        crouch = {0.14, 0.05, 0},
    },
}
local u165 = {
    {"Eotech", up = 0.68, back = 0.9},
    {"OpticalSight", up = 0.6, back = 0.8},
    {"CollimatorSight", up = 0.62, back = 0.65},
    {"IronSights", up = 0.85, back = 1},
    {"SIGHT_IRON_BASIC_01_REAR", up = 0.85, back = 1},
}

for i, j in {
    rc556 = 0.15,
    starh = 0.15,
    kl545 = 0.25,
    srreaper = 0.25,
    drm14 = 0.25,
    pdw90 = 0.15,
    ordr12 = 0.15,
    lmg = 0.25,
} do
    u38[i].py = j
end

local u197 = {
    apscalar_m1 = {0.1201, 0.09},
    apscalar_m2 = {0.119, 0.05},
    apscalar_m3 = {0.119, 0.05},
    cb45_m1 = {0.154, 0.15},
    cb45_m2 = {0.173, 0.15},
    cb45_m3 = {0.173, 0.15},
    drm14_m1 = {0.141, 0.05},
    drm14_m2 = {0.179, 0},
    drm14_m3 = {0.179, 0},
    harris500_m1 = {0.065, 0.1},
    harris500_m2 = {0.101, 0.03},
    harris500_m3 = {0.101, 0.03},
    jp7_m1 = {0.139, 0.15},
    jp7_m2 = {0.155, 0.12},
    jp7_m3 = {0.155, 0.12},
    kl545_m1 = {0.137, 0.1},
    kl545_m2 = {0.175, 0.12},
    kl545_m3 = {0.175, 0.12},
    lmg_m2 = {0.187, 0.11, -3},
    mc10_m1 = {0.097, 0.19},
    mc10_m2 = {0.1185, 0.19},
    mc10_m3 = {0.1185, 0.19},
    ordr12_m1 = {0.135, 0.15},
    ordr12_m2 = {0.164, 0.05},
    ordr12_m3 = {0.164, 0.05},
    pdw90_m1 = {0.147, 0.1},
    pdw90_m2 = {0.149, 0.02},
    pdw90_m3 = {0.149, 0.02},
    rc556_m1 = {0.15, 0.07},
    rc556_m2 = {0.16, 0.04},
    rc556_m3 = {0.16, 0.04},
    srreaper_m1 = {0.1349, 0.07},
    srreaper_m2 = {0.165, 0.1},
    srreaper_m3 = {0.165, 0.1},
    starh_m1 = {0.1635, 0.12},
    starh_m2 = {0.165, 0.15},
    starh_m3 = {0.165, 0.15},
    tag12k_m1 = {0.159, 0.03},
    tag12k_m2 = {0.166, 0.02},
    tag12k_m3 = {0.166, 0.02},
}

local function familyOf(a1) -- Line: 104; upvalues: u38 (val)
    return a1
        and not (a1.kind ~= "gun")
            and a1.family and u38[string.lower(a1.family)]
        or nil
end

local function sightKind(a1) -- Line: 107; upvalues: u38 (val)
    local v1 = a1
        and not (a1.kind ~= "gun")
            and a1.family and u38[string.lower(a1.family)]
        or nil

    if v1 and not ((a1.tier or 1) < 2) then
        return v1.sight
    end

    return nil
end

local u322 = "third"
local u323 = 0
local u324 = false
local u325 = nil
local u326 = nil
local u327 = nil
local identity = CFrame.identity
local u329 = 0
local u330 = nil
local u331 = nil
local u332 = nil
local u333 = 0
local u334 = nil
local u335 = {}
local u336 = 0
local v1 = {}

local function canSwitch() -- Line: 125; upvalues: LocalPlayer (val), u38 (val)
    local Character = LocalPlayer.Character
    local RRAimModeConfig = _G.RRAimModeConfig
    local v1 = RRAimModeConfig
        and Character and RRAimModeConfig[Character:GetAttribute("Weapon") or "Fists"]

    return (v1
        and not (v1.kind ~= "gun")
            and v1.family and u38[string.lower(v1.family)]
        or nil)
        ~= nil
end

local function toggle()
    -- Line: 131
    -- upvalues: LocalPlayer (val), u38 (val), u322 (ref), u32 (val), ReplicatedStorage (val)
    local Character = LocalPlayer.Character
    local RRAimModeConfig = _G.RRAimModeConfig
    local v1 = RRAimModeConfig
        and Character and RRAimModeConfig[Character:GetAttribute("Weapon") or "Fists"]

    if not ((v1
        and not (v1.kind ~= "gun")
            and v1.family and u38[string.lower(v1.family)]
        or nil)
        ~= nil) then
        return
    end

    u322 = if u322 ~= "first" then "first" else "third"

    if u32 then
        LocalPlayer:SetAttribute("RRAimModeTest", u322)
    end

    local Character_2 = LocalPlayer.Character

    if not Character_2 or Character_2:GetAttribute("RRAiming") ~= true then
        local RobRushCharacter = ReplicatedStorage:FindFirstChild("RobRushCharacter")
        local Roles = RobRushCharacter and RobRushCharacter:FindFirstChild("Roles")
        local success, err = pcall(require, Roles)

        if Roles and success and err.tip then
            err.tip(if u322 ~= "first" then "Aim view: third person" else "Aim view: first person")
        end
    end
end

function v1.fov(a1) -- Line: 146; upvalues: u322 (ref), u38 (val)
    local v1 = false

    if u322 == "first" then
        v1 = a1
            and not (a1.kind ~= "gun")
                and a1.family and u38[string.lower(a1.family)]
            or nil
    end

    return v1 and v1.fov or a1 and a1.aimFov
end

function v1.marker() -- Line: 150; upvalues: u324 (ref)
    return u324
end

function v1.mode() -- Line: 151; upvalues: u322 (ref)
    return u322
end

function v1.holds() -- Line: 153; upvalues: LocalPlayer (val), u38 (val)
    local Character = LocalPlayer.Character
    local RRAimModeConfig = _G.RRAimModeConfig
    local v1 = RRAimModeConfig
        and Character and RRAimModeConfig[Character:GetAttribute("Weapon") or "Fists"]

    return (v1
        and not (v1.kind ~= "gun")
            and v1.family and u38[string.lower(v1.family)]
        or nil)
        ~= nil
end

function v1.viewing() -- Line: 155; upvalues: u334 (ref)
    return u334 ~= nil
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRAimSights"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 5
local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.Position = UDim2.fromScale(0.5, 0.5)
Frame.Size = UDim2.fromOffset(100, 100)
Frame.BackgroundTransparency = 1
Frame.Visible = false
Frame.Parent = ScreenGui
local UIScale = Instance.new("UIScale")
UIScale.Parent = Frame
local u385 = (function(a1, a2, a3, a4) -- Line: 164; upvalues: u37 (val)
    local Frame = Instance.new("Frame")
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = a3 or UDim2.fromScale(0.5, 0.5)
    Frame.Size = a2
    Frame.BackgroundColor3 = u37
    Frame.BorderSizePixel = 0
    Frame.Parent = a1

    if a4 then
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(1, 0)
        UICorner.Parent = Frame
    end

    return Frame
end)(Frame, UDim2.fromOffset(10, 10), nil, true)
local Frame_2 = Instance.new("Frame")
Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
Frame_2.Position = UDim2.fromScale(0.5, 0.5)
Frame_2.Size = UDim2.fromOffset(80, 80)
Frame_2.BackgroundTransparency = 1
Frame_2.Parent = Frame
local ImageLabel = Instance.new("ImageLabel")
ImageLabel.Size = UDim2.fromScale(1, 1)
ImageLabel.BackgroundTransparency = 1
ImageLabel.Image = "rbxassetid://126066733794169"
ImageLabel.ImageColor3 = u37
ImageLabel.Parent = Frame_2
local u411 = nil
local u412 = nil
local u413 = 0

local function touchUpdate(a1)
    -- Line: 193
    -- upvalues: u411 (ref), u413 (ref), LocalPlayer (val), toggle (val), u412 (ref), u322 (ref)
    if not u411 then
        if os.clock() < u413 then
            return
        end

        u413 = os.clock() + 1
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
        local LS_TouchActions = PlayerGui and PlayerGui:FindFirstChild("LS_TouchActions")
        local v1 = LS_TouchActions and LS_TouchActions:FindFirstChild("SafeArea")
        local Aim = v1 and v1:FindFirstChild("Aim")

        if not Aim then
            return
        end

        local TextButton = Instance.new("TextButton")
        TextButton.Name = "AimMode"
        TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
        TextButton.BackgroundColor3 = Color3.fromRGB(28, 33, 32)
        TextButton.BackgroundTransparency = 0.51
        TextButton.BorderSizePixel = 0
        TextButton.AutoButtonColor = false
        TextButton.Selectable = false
        TextButton.Visible = false
        TextButton.Text = "SIGHT"
        TextButton.TextColor3 = Color3.new(1, 1, 1)
        TextButton.TextSize = 10
        TextButton.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0.5, 0)
        UICorner.Parent = TextButton
        local UIStroke = Instance.new("UIStroke")
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Thickness = 1
        UIStroke.Color = Color3.fromRGB(231, 235, 227)
        UIStroke.Transparency = 0.61
        UIStroke.Parent = TextButton

        TextButton.Activated:Connect(function() -- Line: 211; upvalues: toggle (upval)
            toggle()
        end)

        TextButton.Parent = v1
        u411 = TextButton
        u412 = Aim
    end

    if not u412.Parent then
        u411:Destroy()

        u411 = nil
        u412 = nil

        return
    end

    local Attribute = u412.Parent:GetAttribute("SightCenter")
    local Attribute_2 = u412.Parent:GetAttribute("SightDiameter")
    local Visible = u412.Visible

    if Visible then
        Visible = false

        if a1 ~= nil then
            Visible = false

            if Attribute ~= nil then
                Visible = Attribute_2 ~= nil
            end
        end
    end

    if u411.Visible ~= Visible then
        u411.Visible = Visible
    end

    if not Visible then
        return
    end

    local v2 = UDim2.fromOffset(Attribute.X, Attribute.Y)

    if u411.Position ~= v2 then
        u411.Position = v2
    end

    v2 = UDim2.fromOffset(Attribute_2, Attribute_2)

    if u411.Size ~= v2 then
        u411.Size = v2
    end

    v2 = u322 == "first"
    local v3 = u411
    local v4 = v2 and Color3.fromRGB(208, 255, 82) or Color3.new(1, 1, 1)
    v3.TextColor3 = v4
    u411.BackgroundTransparency = if not v2 then 0.51 else 0.35
end

ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 238; upvalues: LocalPlayer (val), toggle (val)
    if a2 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.B
        and not LocalPlayer:GetAttribute("RRMenuOpen")
        and not LocalPlayer:GetAttribute("RRCityMapOpen") then
        toggle()
    end
end)

local u425 = false

local function padPress(a1, a2)
    -- Line: 247
    -- upvalues: LocalPlayer (val), u38 (val), UserInputService (val), u425 (ref), toggle (val)
    if a2 ~= Enum.UserInputState.Begin then
        if u425 then
            u425 = false
            return Enum.ContextActionResult.Sink
        end

        return Enum.ContextActionResult.Pass
    end

    local Character = LocalPlayer.Character

    if Character and Character:GetAttribute("RRAiming") == true then
        local Character_2 = LocalPlayer.Character
        local RRAimModeConfig = _G.RRAimModeConfig
        local v1 = RRAimModeConfig
            and Character_2 and RRAimModeConfig[Character_2:GetAttribute("Weapon") or "Fists"]

        if (v1
                and not (v1.kind ~= "gun")
                    and v1.family and u38[string.lower(v1.family)]
                or nil)
                ~= nil
            and not UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonL3)
            and not LocalPlayer:GetAttribute("RRMenuOpen")
            and not LocalPlayer:GetAttribute("RRCityMapOpen") then
            u425 = true
            toggle()

            return Enum.ContextActionResult.Sink
        end
    end

    u425 = false

    return Enum.ContextActionResult.Pass
end

;(game:GetService("ContextActionService")):BindActionAtPriority("RRAimModePad", padPress, false, 3001, Enum.KeyCode.ButtonR3)

local u440 = {}

local function partBox(a1) -- Line: 272
    local Z, v1, v2, v3, v4, v5, v6
    local CFrame_2 = a1.CFrame
    local Size = a1.Size
    local v7 = Vector3.new(1000000000, 1000000000, 1000000000)
    local v8 = Vector3.new(-1000000000, -1000000000, -1000000000)
    local v9 = {-0.5, 0.5}
    local v10 = nil
    local v11 = nil

    for i, j in v9, v10, v11 do
        v1 = {-0.5, 0.5}
        v2 = nil
        v3 = nil

        for k, n in v1, v2, v3 do
            for m, i5 in {-0.5, 0.5} do
                v5 = j * Size.X
                v6 = n * Size.Y
                Z = Size.Z
                v4 = CFrame_2 * Vector3.new(v5, v6, i5 * Z)
                v7 = v7:Min(v4)
                v8 = v8:Max(v4)
            end
        end
    end

    return v7, v8
end

local function sightOf(a1) -- Line: 285; upvalues: u440 (val), partBox (val), u165 (val), u197 (val)
    local v1, v2, v3, v4
    local v5 = u440[a1]

    if v5 then
        return v5
    end

    local v6 = nil
    local v7 = Vector3.new(1000000000, 1000000000, 1000000000)
    local v8 = Vector3.new(-1000000000, -1000000000, -1000000000)
    local v9 = a1

    for i, j in a1:GetChildren() do
        if j:IsA("BasePart") then
            v1, v2 = partBox(j)
            v7 = v7:Min(v1)
            v8 = v8:Max(v2)
            v3 = nil
            v4 = nil

            for k, n in u165, v3, v4 do
                if string.find(j.Name, n[1], 1, true) then
                    if not v6 or k < v6.rank then
                        v6 = {
                            rank = k,
                            point = Vector3.new(0, v1.Y + (v2.Y - v1.Y) * n.up, v2.Z),
                            back = n.back,
                        }
                    end
                end
            end
        end
    end

    if not v6 then
        v6 = {
            back = 1,
            point = Vector3.new(0, v8.Y + 0.03, (v7.Z + v8.Z) / 2 + (v8.Z - v7.Z) * 0.1),
        }
    end

    v8 = u197[string.lower(v9.Name)]

    if v8 then
        local v10 = {
            point = Vector3.new(0, v8[1] * 3.571428571428571, 0),
            back = v8[2] * 3.571428571428571,
        }
        v10.rear = v6.rank and v6.point.Z or nil
        local v11 = v8[3] and CFrame.Angles(math.rad(v8[3]), 0, 0) or nil
        v10.rot = v11
        v6 = v10
    end

    u440[v9] = v6

    return v6
end

local function setHidden(a1, a2) -- Line: 314; upvalues: u325 (ref), u326 (ref)
    local v1

    if not a2 then
        if u326 then
            local v2
            local Head = u325 and u325:FindFirstChild("Head")
            local CurrentCamera = workspace.CurrentCamera
            local v3 = false

            if Head ~= nil then
                v3 = false

                if CurrentCamera ~= nil then
                    v3 = (CurrentCamera.CFrame.Position - Head.Position).Magnitude < 1.5
                end
            end

            for i, v in ipairs(u326) do
                if v.Parent then
                    v2 = if not v3 then 0 else if not v:IsA("BasePart") then 0 else 1
                    v.LocalTransparencyModifier = v2
                end
            end

            u325 = nil
            u326 = nil
        end

        return
    end

    if u325 ~= a1 then
        v1 = {at = os.clock()}

        for i2, j in a1:GetDescendants() do
            if j:IsA("BasePart") or j:IsA("Decal") then
                table.insert(v1, j)
            end
        end

        u325 = a1
        u326 = v1
    elseif not u326 then
        v1 = {at = os.clock()}

        for k, n in a1:GetDescendants() do
            if n:IsA("BasePart") or n:IsA("Decal") then
                table.insert(v1, n)
            end
        end

        u325 = a1
        u326 = v1
    else
        v1 = os.clock() - u326.at

        if v1 > 1 then
            v1 = {at = os.clock()}

            for m, i5 in a1:GetDescendants() do
                if i5:IsA("BasePart") or i5:IsA("Decal") then
                    table.insert(v1, i5)
                end
            end

            u325 = a1
            u326 = v1
        end
    end

    for i3, i6 in ipairs(u326) do
        i6.LocalTransparencyModifier = 1
    end
end

local function smooth(a1) -- Line: 336
    return a1 * a1 * (3 - 2 * a1)
end

local function step(a1, a2, a3, a4, a5, a6)
    -- Line: 341
    -- upvalues: u336 (ref), LocalPlayer (val), u38 (val), u322 (ref), u323 (ref), touchUpdate (val), u326 (ref)
    -- upvalues: setHidden (val), u324 (ref), Frame (val), u327 (ref), identity (ref), u329 (ref), u334 (ref)
    -- upvalues: u331 (ref), u333 (ref), u332 (ref), u330 (ref), u335 (val), u385 (val), Frame_2 (val), UIScale (val)
    u336 = os.clock()
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v1 = a3
        and not (a3.kind ~= "gun")
            and a3.family and u38[string.lower(a3.family)]
        or nil
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if a4 == true then
            v2 = false

            if u322 == "first" then
                v2 = false

                if Humanoid ~= nil then
                    v2 = HumanoidRootPart ~= nil
                end
            end
        end
    end

    local v3 = u323
    local v4 = v2 and a2 or -a2
    u323 = math.clamp(v3 + v4 / 0.18, 0, 1)

    touchUpdate(v1)

    if not (u323 <= 0) and v1 and Humanoid and HumanoidRootPart then
        local v5
        local v6 = u323
        v2 = v6 * v6 * (3 - 2 * v6)
        v6 = u333
        u333 = v6
            + ((if Character:GetAttribute("RRCrouch") ~= true then 0 else 1) - u333)
                * math.min(1, 10 * a2)
        local stand = v1.stand
        local crouch = v1.crouch
        v3 = stand[1] + (crouch[1] - stand[1]) * u333
        local v7 = stand[2] + (crouch[2] - stand[2]) * u333
        v4 = stand[3] + (crouch[3] - stand[3]) * u333
        local v8 = u333 * -0.6000000000000001 + 1.3
        local CFrame_2 = a1.CFrame
        local LookVector = CFrame_2.LookVector
        local v9 = Vector3.new(LookVector.X, 0, LookVector.Z)
        v9 = 0.01 < v9.Magnitude and v9.Unit or Vector3.new(0, 0, -1)

        if 0 < Humanoid.HipHeight then
            u332 = Humanoid.HipHeight
        end

        local Y = HumanoidRootPart.Position.Y
        v6 = (CFrame.new(CFrame_2.Position:Lerp((Vector3.new(HumanoidRootPart.Position.X, Y - ((u332 or Humanoid.HipHeight) + HumanoidRootPart.Size.Y / 2) + (v8 + v7) * 3.571428571428571, HumanoidRootPart.Position.Z)) + CFrame_2.RightVector * (v3 * 3.571428571428571) + v9 * (v4 * 3.571428571428571), v2)))
            * CFrame_2.Rotation
        a1.CFrame = v6

        if v2 > 0.5 then
            setHidden(Character, true)
        elseif u326 then
            setHidden(nil, false)
        end

        if u330 ~= nil and a6 ~= u330 then
            u329 = math.min(u329 + v1.kick * 3.571428571428571, v1.kick * 3.571428571428571 * 1.5)
        end

        u330 = a6
        u329 = u329 * math.exp(-v1.give * 8 * a2)
        local v10 = math.atan2(-LookVector.X, -LookVector.Z)
        local v11 = math.asin((math.clamp(LookVector.Y, -1, 1)))
        local identity_2 = CFrame.identity

        if v1.py and u327 and u331 and a2 > 0 then
            local v12 = math.deg((v10 - u327.X + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
                / a2
            v4 = math.deg(v11 - u327.Y) / a2
            local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
            v5 = AssemblyLinearVelocity:Dot(v9) / 3.571428571428571
            local v13 = -AssemblyLinearVelocity:Dot(v6.RightVector) / 3.571428571428571
            v7 = (HumanoidRootPart.Position.Y - u331) / 3.571428571428571
            v3 = math.clamp(0.002 * v4 + 0.15 * v5 - v1.py * v7, -1.5, 1.5)
            v5 = math.clamp(0.0005 * v12 + 0.2 * v13, -1.5, 1.5)
            identity_2 = CFrame.Angles(math.rad(-v3), math.rad(-v5), (math.rad(v5 * 0.5)))
        end

        identity = identity:Lerp(identity_2, (math.min(1, 7 * a2)))
        v5 = Vector2.new(v10, v11)
        local Y_6 = HumanoidRootPart.Position.Y
        u327 = v5
        u331 = Y_6
        u335.e = v2
        u335.w = a3
        u334 = u335
        v10 = a3
            and not (a3.kind ~= "gun")
                and a3.family and u38[string.lower(a3.family)]
            or nil
        local sight = if not v10 then nil else if not ((a3.tier or 1) < 2) then v10.sight else nil
        local v14 = false

        if sight ~= nil then
            v14 = u323 >= 1
        end

        if v14 ~= u324 then
            u324 = v14
            Frame.Visible = v14
        end

        if v14 then
            u385.Visible = sight == "dot"
            Frame_2.Visible = sight == "holo"
            UIScale.Scale = math.max(0.5, a1.ViewportSize.Y / 1080)
        end

        return
    end

    if u326 then
        setHidden(nil, false)
    end

    if u324 then
        u324 = false
        Frame.Visible = false
    end

    local identity_3 = CFrame.identity
    u327 = nil
    identity = identity_3
    u329 = 0
    u334 = nil
    u331 = nil
    u323 = v1 and Humanoid and HumanoidRootPart and u323 or 0
end

local function gunStep()
    -- Line: 421
    -- upvalues: u334 (ref), LocalPlayer (val), Models (val), sightOf (val), u329 (ref), identity (ref)
    local v1 = u334

    if not v1 then
        return
    end

    local Character = LocalPlayer.Character
    local CurrentCamera = workspace.CurrentCamera
    local w = v1.w
    local RRWeaponVisuals = CurrentCamera and CurrentCamera:FindFirstChild("RRWeaponVisuals")
    local v2 = RRWeaponVisuals and Character and RRWeaponVisuals:FindFirstChild(Character.Name)
    local model = w.model and Models:FindFirstChild(w.model)

    if v2 and model then
        local CFrame_2, v3, v4
        local v5 = nil
        local v6 = nil

        for i, j in v2:GetChildren() do
            if j:IsA("BasePart") then
                v4 = model:FindFirstChild(j.Name)

                if v4 and v4:IsA("BasePart") then
                    v5 = j
                    v6 = v4
                    break
                end
            end
        end

        if not v5 then
            return
        end

        local v7 = sightOf(model)
        local v8 = v5.CFrame * v6.CFrame:Inverse()
        local back = v7.back

        if v7.rear then
            back = math.max(back, v7.rear - v7.point.Z - CurrentCamera.NearPlaneZ + 0.05)
        end

        local v9 = CurrentCamera.CFrame * CFrame.new(0, 0, u329)
            * CFrame.new(-v7.point.X, -v7.point.Y, -back - v7.point.Z)
        local rot = v7.rot or CFrame.identity
        v6 = v9 * rot * identity * v8:Inverse()

        for k, n in v2:GetDescendants() do
            if n:IsA("BasePart") then
                CFrame_2 = n.CFrame
                v3 = v6 * n.CFrame
                n.CFrame = CFrame_2:Lerp(v3, v1.e)
            end
        end
    end
end

local u449 = false

RunService:BindToRenderStep(
    "RRAimModeGun",
    Enum.RenderPriority.Character.Value + 8,
    function()
        -- Line: 452
        -- upvalues: u334 (ref), u324 (ref), u326 (ref), u336 (ref), setHidden (val), u323 (ref), Frame (val)
        -- upvalues: gunStep (val), u449 (ref)
        local err, success

        if not u334 and not u324 and not u326 then
            success, err = pcall(gunStep)

            if not success and not u449 then
                u449 = true
                warn("[AimMode] gun:", err)
            end

            return
        end

        if not (0.25 < os.clock() - u336) then
            success, err = pcall(gunStep)

            if not success and not u449 then
                u449 = true
                warn("[AimMode] gun:", err)
            end

            return
        end

        if u326 then
            setHidden(nil, false)
        end

        u323 = 0
        u324 = false
        u334 = nil
        Frame.Visible = false
    end
)

local u459 = false

function v1.step(...) -- Line: 469; upvalues: step (val), u459 (ref)
    local success, err = pcall(step, ...)

    if not success and not u459 then
        u459 = true
        warn("[AimMode]", err)
    end
end

if u32 then
    (LocalPlayer:GetAttributeChangedSignal("RRAimModeSet")):Connect(function()
        -- Line: 479
        -- upvalues: LocalPlayer (val), u322 (ref)
        local Attribute = LocalPlayer:GetAttribute("RRAimModeSet")

        if Attribute == "first" or Attribute == "third" then
            LocalPlayer:SetAttribute("RRAimModeTest", Attribute)
        end
    end)

    ;(LocalPlayer:GetAttributeChangedSignal("RRAimModePad")):Connect(function()
        -- Line: 484
        -- upvalues: LocalPlayer (val), padPress (val)
        if LocalPlayer:GetAttribute("RRAimModePad") == nil then
            return
        end

        LocalPlayer:SetAttribute("RRAimModePadGot", (padPress(nil, Enum.UserInputState.Begin)).Name .. "/" .. (padPress(nil, Enum.UserInputState.End)).Name)
    end)
end

task.spawn(function() -- Line: 493; upvalues: u25 (val)
    local success, err = pcall(require, (u25:WaitForChild("Config")))

    if success then
        _G.RRAimModeConfig = err
    end
end)

LocalPlayer.CharacterAdded:Connect(function()
    -- Line: 497
    -- upvalues: u323 (ref), u324 (ref), u325 (ref), u326 (ref), u327 (ref), identity (ref), u329 (ref), u334 (ref)
    -- upvalues: u331 (ref), u332 (ref), Frame (val)
    local identity_2 = CFrame.identity
    u323 = 0
    u324 = false
    u325 = nil
    u326 = nil
    u327 = nil
    identity = identity_2
    u329 = 0
    u334 = nil
    u331 = nil
    u332 = nil
    Frame.Visible = false
end)

_G.RRAimMode = v1