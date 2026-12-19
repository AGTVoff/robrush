-- Instance: Players.NebulaHub_041.PlayerScripts.CombatClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CombatClient
-- Decompile time: 89.17 ms

local stopAll, v1, v2, v3, v4, v5, v6
local v7 = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local v8 = game:GetService("RunService")

game:GetService("Debris")

local LocalPlayer = v7.LocalPlayer
local u47 = nil

if UserInputService.TouchEnabled then
    if game.PlaceId == 134478737307892
        or game.PlaceId == 0
            and v8:IsStudio() and workspace:GetAttribute("LSTouchRehearsal") == true then
        u47 = require(ReplicatedStorage:WaitForChild("LS_TouchInput"))
    end
end

local v9 = ReplicatedStorage:WaitForChild("RobRushWeapons")
local Config = require(v9:WaitForChild("Config"))
local Combat = v9:WaitForChild("Combat")
local Models = v9:WaitForChild("Models")
local AnimationIds = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("AnimationIds"))
local u81 = CFrame.Angles(0, 3.141592653589793, 0)
local AnimationPriority = Enum.AnimationPriority
local Rig = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Rig"))
local u1803 = 1

local function gunRoot(a1, a2) -- Line: 27; upvalues: Rig (val), u81 (val)
    local v1 = Rig.grip(a1)
    local hand = a2.w.hand

    if 0.001 < (a2.sprint or 0) and a2.w.handSprint then
        hand = hand:Lerp(a2.w.handSprint, a2.sprint)
    end

    if v1 then
        return v1 * hand.Rotation * u81
    end

    return a2.hand.TransformedWorldCFrame * hand * u81
end

local Hud = require(v9:WaitForChild("Hud"))
local Vfx = require(v9:WaitForChild("Vfx"))
local Sfx = require(v9:WaitForChild("Sfx"))
local Roles = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Roles"))
local GunFeel = require(v9:WaitForChild("GunFeel"))
local AimAssist = require(v9:WaitForChild("AimAssist"))
local v10 = Instance.new("ScreenGui")
v10.Name = "RRCombatHUD"
v10.ResetOnSpawn = false
v10.IgnoreGuiInset = true
v10.DisplayOrder = 4
v10.Parent = LocalPlayer:WaitForChild("PlayerGui")
v10.Enabled = false

local function v11(a1, a2, a3) -- Line: 49
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local v12 = {
    BackgroundTransparency = 1,
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(26, 26),
}
local u1839 = Instance.new("Frame")

for i, j in v12 do
    u1839[i] = j
end

u1839.Parent = v10
v12 = {{11, 1, 0, -9}, {11, 1, 0, 9}, {1, 11, -9, 0}, {1, 11, 9, 0}}
local v13 = nil
local v14 = nil

for k, n in v12, v13, v14 do
    v1 = n[1] == 1
    v2 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, if n[4] == 0 then n[3] else 0, 0.5, n[4]),
        Size = UDim2.fromOffset(if not v1 then 2 else 6, if not v1 then 6 else 2),
        BackgroundColor3 = Color3.new(1, 1, 1),
    }
    v3 = Instance.new("Frame")

    for m, i5 in v2 do
        v3[m] = i5
    end

    v3.Parent = u1839
end

v13 = {
    BorderSizePixel = 0,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(3, 3),
    BackgroundColor3 = Color3.new(1, 1, 1),
}
v12 = Instance.new("Frame")

for i6, i7 in v13 do
    v12[i6] = i7
end

v12.Parent = u1839
v13 = {
    BackgroundTransparency = 1,
    Text = "×",
    TextSize = 34,
    TextTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(40, 40),
    Font = Enum.Font.GothamBold,
    TextColor3 = Color3.new(1, 1, 1),
}
v12 = Instance.new("TextLabel")

for i8, i9 in v13 do
    v12[i8] = i9
end

v12.Parent = v10
v13 = {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -24, 1, -24),
    Size = UDim2.fromOffset(236, 84),
}
v12 = Instance.new("Frame")

for i10, i11 in v13 do
    v12[i10] = i11
end

v12.Parent = v10
v13 = {
    BackgroundTransparency = 1,
    TextSize = 30,
    Text = "",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, 0, 0, 0),
    Size = UDim2.fromOffset(236, 34),
    Font = Enum.Font.GothamBold,
    TextColor3 = Color3.new(1, 1, 1),
    TextXAlignment = Enum.TextXAlignment.Right,
}
v10 = Instance.new("TextLabel")

for i12, i13 in v13 do
    v10[i12] = i13
end

v10.Parent = v12
v14 = Instance.new("UIStroke")

for i14, i15 in {Thickness = 1, Transparency = 0.6} do
    v14[i14] = i15
end

v14.Parent = v10
v13 = {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, 0, 1, 0),
    Size = UDim2.fromOffset(236, 38),
}
v10 = Instance.new("Frame")

for i16, i17 in v13 do
    v10[i16] = i17
end

v10.Parent = v12
v13 = {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    Padding = UDim.new(0, 6),
}
v12 = Instance.new("UIListLayout")

for i18, i19 in v13 do
    v12[i18] = i19
end

v12.Parent = v10
v13 = {}
v14 = {"Fists"}
local v15 = nil
local v16 = nil

for i20, i21 in v14, v15, v16 do
    v4 = {
        BackgroundTransparency = 0.35,
        TextSize = 13,
        Size = UDim2.fromOffset(72, 38),
        BackgroundColor3 = Color3.fromRGB(14, 16, 20),
        LayoutOrder = i20,
        Font = Enum.Font.GothamMedium,
        TextColor3 = Color3.fromRGB(200, 204, 212),
        Text = i20 .. "  " .. Config[i21].name,
    }
    v3 = Instance.new("TextLabel")

    for i22, i23 in v4 do
        v3[i22] = i23
    end

    v3.Parent = v10
    v4 = {CornerRadius = UDim.new(0, 8)}
    v5 = Instance.new("UICorner")

    for i24, i25 in v4 do
        v5[i24] = i25
    end

    v5.Parent = v3
    v4 = {frame = v3}
    v6 = {Thickness = 1.5, Transparency = 1, Color = Color3.fromRGB(255, 196, 64)}
    v5 = Instance.new("UIStroke")

    for i26, i27 in v6 do
        v5[i26] = i27
    end

    v5.Parent = v3
    v4.stroke = v5
    v13[i21] = v4
end

local Folder = Instance.new("Folder")
Folder.Name = "RRWeaponVisuals"
Folder.Parent = workspace.CurrentCamera
local u1309 = {}

function v10(a1) -- Line: 84; upvalues: u1309 (val)
    local v1 = u1309[a1]

    if v1 then
        v1.container:Destroy()

        u1309[a1] = nil
    end
end

local function buildVisual(a1) -- Line: 88; upvalues: u1309 (val), Config (val), Models (val), Folder (val), Vfx (val)
    local v1 = u1309[a1]

    if v1 then
        v1.container:Destroy()

        u1309[a1] = nil
    end

    v1 = Config[a1:GetAttribute("Weapon") or "Fists"]

    if v1 and v1.kind == "gun" then
        local v2 = Models:FindFirstChild(v1.model)
        local R_arm_3_jnt = a1:FindFirstChild("R_arm_3_jnt", true)

        if v2 and R_arm_3_jnt then
            local CFrame_2, v3
            local Model = Instance.new("Model")
            Model.Name = a1.Name
            local v4 = {}
            local Attribute = if v1.class ~= "pistol" then
                1
            else
                workspace:GetAttribute("RRPistolScale") or 1.5

            for i, j in v2:GetChildren() do
                if j:IsA("BasePart") then
                    v3 = j:Clone()
                    v3.Anchored = true
                    v3.CanCollide = false
                    v3.CanQuery = false
                    v3.CanTouch = false
                    CFrame_2 = j.CFrame

                    if Attribute ~= 1 then
                        v3.Size = j.Size * Attribute

                        for k, n in v3:GetChildren() do
                            if n:IsA("SpecialMesh") then
                                n.Scale = n.Scale * Attribute
                            end
                        end

                        CFrame_2 = (CFrame.new(CFrame_2.Position * Attribute))
                            * CFrame_2.Rotation
                    end

                    v3.Parent = Model
                    table.insert(
                        v4,
                        {part = v3, localCF = CFrame_2}
                    )
                end
            end

            Model.Parent = Folder
            local v5 = v4[1] and Vfx.attachGun(v4[1].part, v4[1].localCF, v1)
            u1309[a1] = {
                container = Model,
                parts = v4,
                hand = R_arm_3_jnt,
                w = v1,
                fx = v5,
            }
        end
    end
end

local function watchCharacter(a1) -- Line: 117; upvalues: buildVisual (val), u1309 (val)
    (a1:GetAttributeChangedSignal("Weapon")):Connect(function() -- Line: 118; upvalues: buildVisual (upval), a1 (val)
        buildVisual(a1)
    end)

    a1.AncestryChanged:Connect(function(a1_2, a2) -- Line: 119; upvalues: a1 (val), u1309 (upval)
        if not a2 then
            local v1 = u1309[a1]

            if v1 then
                v1.container:Destroy()

                u1309[a1] = nil
            end
        end
    end)

    task.defer(buildVisual, a1)
end

function v16(a1) -- Line: 122; upvalues: watchCharacter (val)
    if a1.Character then
        watchCharacter(a1.Character)
    end

    a1.CharacterAdded:Connect(watchCharacter)
end

for i28, i29 in v7:GetPlayers() do
    if i29.Character then
        watchCharacter(i29.Character)
    end

    i29.CharacterAdded:Connect(watchCharacter)
end

v7.PlayerAdded:Connect(v16)

v16 = game:GetService("CollectionService")
local u468 = {
    metal = "fall_metal",
    wood = "fall_wood",
    sand = "fall_sand",
    water = "fall_water",
    glass = "fall_glass",
}

for i30, i31 in v16:GetTagged("RRCharacter") do
    local Attribute = i31:GetAttribute("RRState")
    ;(i31:GetAttributeChangedSignal("RRState")):Connect(function()
        -- Line: 132
        -- upvalues: i31 (val), Attribute (ref), Sfx (val), Folder (val), u468 (val), LocalPlayer (val)
        local HumanoidRootPart
        local Attribute_2 = i31:GetAttribute("RRState")
        local v1 = Attribute
        Attribute = Attribute_2

        if Attribute_2 ~= "Knocked" and Attribute_2 ~= "KO" then
            if Attribute_2 == "Dead" and v1 == nil then
                HumanoidRootPart = i31:FindFirstChild("HumanoidRootPart")

                if not HumanoidRootPart then
                    return
                end

                task.delay(
                    0.45,
                    function()
                        -- Line: 139
                        -- upvalues: HumanoidRootPart (val), Sfx (upval), i31 (upval), Folder (upval), u468 (upval)
                        if not HumanoidRootPart.Parent then
                            return
                        end

                        local v1, v2 = Sfx.surfaceBelow(
                            HumanoidRootPart.Position,
                            {i31, Folder}
                        )
                        Sfx.at(u468[v1] or "fall_ground", v2)
                    end
                )

                if i31 == LocalPlayer.Character and Attribute_2 == "Knocked" then
                    Sfx.ui("knock_ui")
                end

                return
            end

            return
        end

        HumanoidRootPart = i31:FindFirstChild("HumanoidRootPart")

        if not HumanoidRootPart then
            return
        end

        task.delay(
            0.45,
            function()
                -- Line: 139
                -- upvalues: HumanoidRootPart (val), Sfx (upval), i31 (upval), Folder (upval), u468 (upval)
                if not HumanoidRootPart.Parent then
                    return
                end

                local v1, v2 = Sfx.surfaceBelow(
                    HumanoidRootPart.Position,
                    {i31, Folder}
                )
                Sfx.at(u468[v1] or "fall_ground", v2)
            end
        )

        if i31 == LocalPlayer.Character and Attribute_2 == "Knocked" then
            Sfx.ui("knock_ui")
        end
    end)
end

;(v16:GetInstanceAddedSignal("RRCharacter")):Connect(function(a1)
    -- Line: 130
    -- upvalues: Sfx (val), Folder (val), u468 (val), LocalPlayer (val)
    local Attribute = a1:GetAttribute("RRState")
    ;(a1:GetAttributeChangedSignal("RRState")):Connect(function()
        -- Line: 132
        -- upvalues: a1 (val), Attribute (ref), Sfx (upval), Folder (upval), u468 (upval), LocalPlayer (upval)
        local HumanoidRootPart
        local Attribute_2 = a1:GetAttribute("RRState")
        local v1 = Attribute
        Attribute = Attribute_2

        if Attribute_2 ~= "Knocked" and Attribute_2 ~= "KO" then
            if Attribute_2 == "Dead" and v1 == nil then
                HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

                if not HumanoidRootPart then
                    return
                end

                task.delay(
                    0.45,
                    function()
                        -- Line: 139
                        -- upvalues: HumanoidRootPart (val), Sfx (upval), a1 (upval), Folder (upval), u468 (upval)
                        if not HumanoidRootPart.Parent then
                            return
                        end

                        local v1, v2 = Sfx.surfaceBelow(
                            HumanoidRootPart.Position,
                            {a1, Folder}
                        )
                        Sfx.at(u468[v1] or "fall_ground", v2)
                    end
                )

                if a1 == LocalPlayer.Character and Attribute_2 == "Knocked" then
                    Sfx.ui("knock_ui")
                end

                return
            end

            return
        end

        HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

        if not HumanoidRootPart then
            return
        end

        task.delay(
            0.45,
            function()
                -- Line: 139
                -- upvalues: HumanoidRootPart (val), Sfx (upval), a1 (upval), Folder (upval), u468 (upval)
                if not HumanoidRootPart.Parent then
                    return
                end

                local v1, v2 = Sfx.surfaceBelow(
                    HumanoidRootPart.Position,
                    {a1, Folder}
                )
                Sfx.at(u468[v1] or "fall_ground", v2)
            end
        )

        if a1 == LocalPlayer.Character and Attribute_2 == "Knocked" then
            Sfx.ui("knock_ui")
        end
    end)
end)

function v1(a1) -- Line: 150; upvalues: u1309 (val), gunRoot (val)
    local v1 = u1309[a1]

    if v1 and v1.hand.Parent then
        return (gunRoot(a1, v1)) * v1.w.muzzle
    end

    return nil
end

local u499 = {ids = {}}
u499.kind = setmetatable(
    {},
    {__mode = "k"}
)

for i32, i33 in {"Rifle_Sprint_F", "Pistol_Sprint_F"} do
    if AnimationIds[i33] then
        u499.ids[(tostring(AnimationIds[i33]))] = true
    end
end

u499.T = 0.2
u499.was = false
u499.endAt = -10
u499.intent = nil

function u499.locked(a1, a2) -- Line: 168; upvalues: u499 (val)
    local v1

    if a1 == nil then
        v1 = a2 - u499.endAt < u499.T
    else
        v1 = true

        if a1:GetAttribute("RRSprint") ~= true then
            v1 = a2 - u499.endAt < u499.T
        end
    end

    return v1
end

function u499.share(a1, a2) -- Line: 171; upvalues: u499 (val), AnimationPriority (val)
    if a2.w.handSprint and a1 then
        local Animation, Priority, v1
        local animator = a2.animator

        if not animator or not animator.Parent then
            a2.animator = (a1:FindFirstChildOfClass("Animator"))
        end

        if not animator then
            return 0
        end

        local v2 = 0
        local v3 = 0

        for i, j in animator:GetPlayingAnimationTracks() do
            Animation = j.Animation

            if Animation then
                v1 = u499.kind[Animation]

                if v1 == nil then
                    v1 = u499.ids[string.match(Animation.AnimationId, "%d+$") or ""]
                        or false
                    u499.kind[Animation] = v1
                end

                if not v1 then
                    Priority = j.Priority

                    if Priority == AnimationPriority.Action2
                        or Priority == AnimationPriority.Action3
                        or Priority == AnimationPriority.Action4 then
                        v3 = v3 + j.WeightCurrent
                    end
                else
                    v2 = v2 + j.WeightCurrent
                end
            end
        end

        return (math.clamp(v2, 0, 1)) * (1 - math.clamp(v3, 0, 1))
    end

    return 0
end

v8:BindToRenderStep(
    "RRWeaponVisuals",
    Enum.RenderPriority.Character.Value + 5,
    function() -- Line: 198; upvalues: u1309 (val), u499 (val), gunRoot (val)
        local Humanoid, v1, v2, v3, v4, v5
        local v6 = nil
        local v7 = nil

        for i, j in u1309, v6, v7 do
            if not i.Parent then
                v2 = u1309[i]

                if v2 then
                    v2.container:Destroy()

                    u1309[i] = nil
                end
            elseif j.hand.Parent then
                Humanoid = i:FindFirstChildOfClass("Humanoid")
                v3 = Humanoid and Humanoid.SeatPart ~= nil
                j.sprint = u499.share(Humanoid, j)
                v2 = gunRoot(i, j)
                v4 = nil
                v5 = nil

                for k, n in j.parts, v4, v5 do
                    n.part.CFrame = v2 * n.localCF
                    v1 = if not v3 then 0 else 1
                    n.part.LocalTransparencyModifier = v1
                end
            else
                v2 = u1309[i]

                if v2 then
                    v2.container:Destroy()

                    u1309[i] = nil
                end
            end
        end
    end
)

local u536 = {
    Concrete = "impact_concrete",
    Default = "impact_default",
    Metal = "impact_metal",
    Wood = "impact_wood",
    Glass = "impact_glass",
    Grass = "impact_grass",
    Sand = "impact_sand",
    Ground = "impact_ground",
    Water = "impact_water",
    Body = "impact_body",
}

local function shotEffects(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 219
    -- upvalues: u1309 (val), Vfx (val), u536 (val), Sfx (val)
    local v1 = a1 and u1309[a1]
    local HumanoidRootPart = a1 and a1:FindFirstChild("HumanoidRootPart")

    if v1 and v1.fx and not a7 then
        Vfx.muzzle(v1.fx, HumanoidRootPart and HumanoidRootPart.AssemblyLinearVelocity)
    end

    Vfx.tracer(a2, a3)

    local v2, v3, v4 = Vfx.impact(a3, a5, a4, a6, a2)

    if v2 then
        local v5 = workspace:FindFirstChild("Cars")
        v1 = if v2 ~= "Metal" then
            u536[v2]
        else
            if not v4 then
                u536[v2]
            else
                if not v5 then
                    u536[v2]
                else
                    if not v4:IsDescendantOf(v5) then u536[v2] else "impact_car"

        if v1 then
            Sfx.at(v1, v3 or a3)
        end
    end
end

local function casing(a1, a2, a3) -- Line: 232; upvalues: Sfx (val), Folder (val)
    if a1.shell == "None" then
        return
    end

    local v1, u11 = Sfx.surfaceBelow(
        a2,
        {a3, Folder}
    )
    local u24 = "casing_" .. a1.sfx .. "_" .. v1

    if not Sfx.has(u24) then
        u24 = "casing_" .. a1.sfx .. "_concrete"
    end

    task.delay(
        if a1.mode ~= "auto" then 0.4 else 0.25,
        function() -- Line: 237; upvalues: Sfx (upval), u24 (ref), u11 (val)
            Sfx.at(u24, u11)
        end
    )
end

local u542 = 0

local function whizz(a1, a2) -- Line: 241; upvalues: LocalPlayer (val), u542 (ref), Sfx (val)
    local Character = LocalPlayer.Character
    local Head = Character and Character:FindFirstChild("Head")

    if Head and not (os.clock() - u542 < 0.12) then
        local Position = Head.Position
        local v1 = a2 - a1
        local v2 = v1:Dot(v1)

        if v2 < 1 then
            return
        end

        local v3 = math.clamp((Position - a1):Dot(v1) / v2, 0, 1)

        if not (v3 <= 0.02) and not (v3 >= 0.98) then
            v2 = a1 + v1 * v3

            if (v2 - Position).Magnitude < 7 then
                u542 = os.clock()
                Sfx.at("whizz", v2)
            end
        end
    end
end

local function v17(a1, a2, a3, a4) -- Line: 254; upvalues: GunFeel (val), Hud (val)
    GunFeel.popup(a1, a2, a3 == "head", a4, Hud.font)
end

local u548 = nil
local u549 = nil
local u550 = nil
local u551 = nil
local u552 = {}
local u553 = "Fists"
local Loot = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Loot"))
local u565 = nil
local u566 = {}

local function v18(a1) -- Line: 265; upvalues: u565 (ref), LocalPlayer (val)
    if u565 and LocalPlayer:GetAttribute("RREq_weapon_" .. u565) == a1 then
        return u565
    end

    if LocalPlayer:GetAttribute("RREq_weapon_" .. 0) == a1 then
        return 0
    end

    if LocalPlayer:GetAttribute("RREq_weapon_" .. 1) == a1 then
        return 1
    end

    return nil
end

local v19 = {
    __index = function(a1, a2) -- Line: 272; upvalues: u565 (ref), LocalPlayer (val), u566 (val)
        local v1

        if not (if not u565 then
            if LocalPlayer:GetAttribute("RREq_weapon_" .. 0) ~= a2 then
                if LocalPlayer:GetAttribute("RREq_weapon_" .. 1) ~= a2 then nil else 1
            else
                0
        else
            if LocalPlayer:GetAttribute("RREq_weapon_" .. u565) == a2 then
                u565
            else
                if LocalPlayer:GetAttribute("RREq_weapon_" .. 0) ~= a2 then
                    if LocalPlayer:GetAttribute("RREq_weapon_" .. 1) ~= a2 then nil else 1
                else
                    0) then
            return 0
        end

        local Attribute = u566[v1]

        if not Attribute then
            Attribute = LocalPlayer:GetAttribute("RRMag_" .. v1)

            if not Attribute then
                return 0
            end
        end

        return Attribute
    end,
    __newindex = function(a1, a2, a3) -- Line: 273; upvalues: u565 (ref), LocalPlayer (val), u566 (val)
        local v1 = if not u565 then
            if LocalPlayer:GetAttribute("RREq_weapon_" .. 0) ~= a2 then
                if LocalPlayer:GetAttribute("RREq_weapon_" .. 1) ~= a2 then nil else 1
            else
                0
        else
            if LocalPlayer:GetAttribute("RREq_weapon_" .. u565) == a2 then
                u565
            else
                if LocalPlayer:GetAttribute("RREq_weapon_" .. 0) ~= a2 then
                    if LocalPlayer:GetAttribute("RREq_weapon_" .. 1) ~= a2 then nil else 1
                else
                    0

        if v1 then
            u566[v1] = a3
        end
    end,
}
local u573 = setmetatable(
    {},
    v19
)
local v20 = {
    __index = function(a1, a2) -- Line: 276; upvalues: Config (val), Loot (val), LocalPlayer (val)
        local v1 = Config[a2]
        return v1 and v1.ammo and Loot.countOf(LocalPlayer, v1.ammo) or 0
    end,
    __newindex = function() -- Line: 277
    end,
}
local u580 = setmetatable(
    {},
    v20
)
local u581 = false
local u582 = false
local u583 = false
local u584 = false
local u585 = false
local u586 = false
local u587 = false
local u588 = 0
local u589 = 0
local u590 = 1
local u591 = 0
local u592 = 0
local u593 = 0
local u594 = 0
local u595 = 0
local u596 = 0
local u597 = 0
local u598 = 0
local u599 = 0
local u600 = false
local u601 = -1
local u602 = 0
local u603 = false
local u607 = setmetatable(
    {},
    {__mode = "k"}
)
local u608 = nil
local u609 = nil
local u610 = 0
local u611 = 0
local u612 = nil
local u613 = 0
local u614 = nil

local function loadTrack(a1, a2, a3) -- Line: 297; upvalues: AnimationIds (val), u551 (ref)
    local v1 = AnimationIds[a1]

    if v1 and u551 then
        local Animation = Instance.new("Animation")
        Animation.AnimationId = "rbxassetid://" .. tostring(v1)
        v1 = u551:LoadAnimation(Animation)
        v1.Priority = a2
        v1.Looped = a3

        return v1
    end

    return nil
end

local function play(a1, a2, a3) -- Line: 304
    if a1 and not a1.IsPlaying then
        a1:Play(a2 or 0.15, a3 or 1)
    end
end

local function stop(a1, a2) -- Line: 305
    if a1 and a1.IsPlaying then
        a1:Stop(a2 or 0.15)
    end
end

local function playOver(a1, a2, a3) -- Line: 308
    if not a1 then
        return
    end

    a1:Play(a3 or 0.1)

    if a2 and not (a2 <= 0) then
        if 0 < a1.Length then
            a1:AdjustSpeed(a1.Length / a2)
            return
        end

        local u15 = nil
        u15 = (a1:GetPropertyChangedSignal("Length")):Connect(function()
            -- Line: 314
            -- upvalues: a1 (val), u15 (ref), a2 (val)
            if 0 < a1.Length then
                u15:Disconnect()

                if a1.IsPlaying then
                    a1:AdjustSpeed(a1.Length / a2)
                end
            end
        end)

        task.delay(
            3,
            function() -- Line: 317; upvalues: u15 (ref)
                if u15.Connected then
                    u15:Disconnect()
                end
            end
        )
    end
end

local function groundOf() -- Line: 320; upvalues: u548 (ref), u549 (ref), u550 (ref)
    return u548 and u548:GetAttribute("RRGround")
        or u549 and u550 and u549.HipHeight + u550.Size.Y / 2 or 3
end

function stopAll(a1) -- Line: 323; upvalues: u552 (ref), stopAll (val)
    for i, j in a1 or u552 do
        if typeof(j) ~= "Instance" then
            if type(j) == "table" then
                stopAll(j)
            end
        elseif j and j.IsPlaying then
            j:Stop(0.15)
        end
    end
end

local function updateHud()
    -- Line: 330
    -- upvalues: LocalPlayer (val), Hud (val), Config (val), u573 (val), u580 (val), u565 (ref)
    local Attribute, v1

    for i = 0, 1 do
        Attribute = LocalPlayer:GetAttribute("RREq_weapon_" .. i)
        v1 = tostring(i + 1)

        Hud.setSlotWeapon(v1, Attribute)

        if Attribute and Config[Attribute] then
            Hud.setSlotAmmo(v1, u573[Attribute], u580[Attribute])
        end
    end

    local hot = require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad")).hot
    Hud.setSelected(u565 and tostring(u565 + 1) or hot and tostring(hot + 2) or nil)
    LocalPlayer:SetAttribute("RRWeaponSlot", u565)
end

local function equip(a1, a2, a3)
    -- Line: 345
    -- upvalues: u548 (ref), LocalPlayer (val), Config (val), u553 (ref), u565 (ref), Roles (val), u612 (ref)
    -- upvalues: stopAll (val), u587 (ref), u581 (ref), u586 (ref), u566 (val), Combat (val), GunFeel (val), u595 (ref)
    -- upvalues: u596 (ref), u603 (ref), u600 (ref), playOver (val), u552 (ref), Sfx (val), updateHud (val)
    if not u548 then
        return
    end

    local v1 = if a1 == 0 then a1 or nil else not (a1 ~= 1) and a1 or nil
    local Attribute = v1 and LocalPlayer:GetAttribute("RREq_weapon_" .. v1) or "Fists"

    if not Config[Attribute] then
        Attribute = "Fists"
        v1 = nil
    end

    if Attribute == u553 and v1 == u565 and not a2 then
        return
    end

    if Attribute ~= "Fists" and LocalPlayer:GetAttribute("RRDetainedUntil") then
        return
    end

    if Attribute ~= "Fists" and not Roles.canUseWeapons(LocalPlayer) then
        Roles.tip(Roles.TEXT.tip.Civilian)
        return
    end

    local v2 = Config[u553]
    local v3 = u565

    if u612 then
        u612:Stop()

        u612 = nil
    end

    stopAll()

    u587 = false
    u581 = false
    u586 = false
    u553 = Attribute
    u565 = v1

    if v1 then
        u566[v1] = LocalPlayer:GetAttribute("RRMag_" .. v1) or 0
    end

    u548:SetAttribute("Weapon", Attribute)
    u548:SetAttribute("RRAiming", nil)
    Combat:FireServer("equip", v1 or "Fists")

    local v4 = Config[Attribute]
    GunFeel.setWeapon(not (v4.kind ~= "gun") and v4 or nil)

    u595 = os.clock()
    u596 = 0
    u603 = false
    u600 = false

    if v4.kind == "gun" then
        playOver(u552[Attribute].swap, v4.take, 0.1)

        local hold = u552[Attribute].hold

        if hold and not hold.IsPlaying then
            hold:Play(0.25, 1)
        end

        Sfx.ui("equip" .. v1 + 1)
    elseif v2 and v2.kind == "gun" and not a3 then
        Sfx.ui("unequip" .. (v3 or 0) + 1)
    end

    updateHud()
end

for i34 = 0, 1 do
    (LocalPlayer:GetAttributeChangedSignal("RRMag_" .. i34)):Connect(function()
        -- Line: 376
        -- upvalues: LocalPlayer (val), i34 (val), u588 (ref), u566 (val), updateHud (val)
        local v1 = LocalPlayer:GetAttribute("RRMag_" .. i34) or 0

        if 0.5 < os.clock() - u588 or v1 < (u566[i34] or 0) then
            u566[i34] = v1
        end

        updateHud()
    end)

    ;(LocalPlayer:GetAttributeChangedSignal("RREq_weapon_" .. i34)):Connect(function()
        -- Line: 382
        -- upvalues: u566 (val), i34 (val), LocalPlayer (val), u565 (ref), equip (val), updateHud (val)
        u566[i34] = LocalPlayer:GetAttribute("RRMag_" .. i34) or 0

        if u565 == i34 then
            equip("Fists", true, true)
        end

        updateHud()
    end)
end

;(LocalPlayer:GetAttributeChangedSignal("RRInv")):Connect(updateHud)

;(v9:WaitForChild("Holster")).Event:Connect(function() -- Line: 389; upvalues: u553 (ref), equip (val)
    if u553 ~= "Fists" then
        equip("Fists")
    end
end)

local function u688() -- Line: 391; upvalues: u587 (ref), u612 (ref), u552 (ref), u553 (ref)
    if not u587 then
        return
    end

    u587 = false

    if u612 then
        u612:Stop()

        u612 = nil
    end

    local v1 = u552[u553]

    if v1 then
        local reload = v1.reload

        if reload and reload.IsPlaying then
            reload:Stop(0.1)
        end

        local pre = v1.pre

        if pre and pre.IsPlaying then
            pre:Stop(0.1)
        end

        local cast = v1.cast

        if cast and cast.IsPlaying then
            cast:Stop(0.1)
        end
    end
end

local function reload()
    -- Line: 398
    -- upvalues: Config (val), u553 (ref), u587 (ref), u573 (val), u565 (ref), LocalPlayer (val), u580 (val), Hud (val)
    -- upvalues: u499 (val), u548 (ref), u603 (ref), u600 (ref), u594 (ref), Combat (val), u552 (ref), playOver (val)
    -- upvalues: updateHud (val), u612 (ref), Sfx (val)
    local u2 = Config[u553]

    if u2.kind == "gun" and not u587 and not (u2.mag <= u573[u553]) then
        if u565 and 3 <= (LocalPlayer:GetAttribute("RRWear_" .. u565) or 0) then
            return
        end

        if (u580[u553] or 0) <= 0 then
            Hud.noAmmo()
            return
        end

        if u499.locked(u548, os.clock()) then
            u499.intent = u553
            return
        end

        u587 = true
        u603 = false
        u600 = false
        u594 = os.clock()
        local u40 = u553
        local u41 = u565

        Combat:FireServer("reload")

        local u48 = u552[u40]

        if u2.shells then
            local shells = u2.shells
            task.spawn(function()
                -- Line: 415
                -- upvalues: playOver (upval), u48 (val), shells (val), u587 (upval), u553 (upval), u40 (val)
                -- upvalues: u565 (upval), u41 (val), u573 (upval), u2 (val), u580 (upval), u594 (upval), Combat (upval)
                -- upvalues: updateHud (upval)
                local v1
                playOver(u48.pre, shells.preTime, 0.1)
                task.wait(shells.preTime)

                while u587 do
                    if u553 ~= u40
                        or u565 ~= u41
                        or not (u573[u40] < u2.mag)
                        or not (0 < u580[u40]) then
                        break
                    end

                    playOver(u48.cast, shells.castTime, 0.05)

                    u594 = os.clock()
                    task.wait(shells.castTime * 0.8)

                    if not u587 or u553 ~= u40 or u565 ~= u41 then
                        break
                    end

                    Combat:FireServer("shell")

                    v1 = u573
                    v1[u40] = v1[u40] + 1

                    updateHud()
                    task.wait(shells.castTime * 0.2)
                end

                if u553 == u40 and u565 == u41 then
                    if u587 then
                        local post = u48.post

                        if post and not post.IsPlaying then
                            post:Play(0.05, 1)
                        end
                    end

                    u587 = false
                    updateHud()
                end
            end)

            updateHud()

            return
        end

        if u2.sfx then
            u612 = Sfx.ui(u2.sfx .. "_reload")
        end

        playOver(u48.reload, u2.reloadTime, 0.1)
        updateHud()

        task.delay(
            u2.reloadTime,
            function()
                -- Line: 440
                -- upvalues: u553 (upval), u40 (val), u565 (upval), u41 (val), u587 (upval), u2 (val), u573 (upval)
                -- upvalues: u580 (upval), updateHud (upval)
                if u553 == u40 and u565 == u41 and u587 then
                    local v1 = math.min(u2.mag - u573[u40], u580[u40] or 0)
                    local v2 = u573
                    v2[u40] = v2[u40] + v1
                    u587 = false

                    updateHud()
                end
            end
        )
    end
end

local u722 = RaycastParams.new()
u722.FilterType = Enum.RaycastFilterType.Exclude

local function v21() -- Line: 453
    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera.ViewportSize

    return CurrentCamera:ViewportPointToRay(ViewportSize.X / 2, ViewportSize.Y / 2)
end

local function fire(a1)
    -- Line: 462
    -- upvalues: Config (val), u553 (ref), u499 (val), u548 (ref), u603 (ref), u587 (ref), u573 (val), u688 (ref)
    -- upvalues: u565 (ref), LocalPlayer (val), Hud (val), u595 (ref), u588 (ref), u611 (ref), Sfx (val), u580 (val)
    -- upvalues: reload (val), u601 (ref), u600 (ref), u602 (ref), u550 (ref), u549 (ref), GunFeel (val), u598 (ref)
    -- upvalues: u596 (ref), Folder (val), u1309 (val), gunRoot (val), shotEffects (val), Combat (val), u614 (ref)
    -- upvalues: u613 (ref), u609 (ref), u610 (ref), casing (val), u591 (ref), u581 (ref), u592 (ref), updateHud (val)
    local v1 = Config[u553]
    local v2 = os.clock()

    if u499.locked(u548, v2) then
        u603 = false
        return
    end

    if u587 and v1.shells and 0 < u573[u553] then
        u688()
    end

    if u587 then
        return
    end

    if v1.kind == "gun" and u565 and 3 <= (LocalPlayer:GetAttribute("RRWear_" .. u565) or 0) then
        u603 = false

        if a1 then
            Hud.noAmmo()
        end

        return
    end

    local cd = v1.rr and v1.rr.cd or 60 / v1.rpm
    local v3 = v2 - u595

    if not (v3 < (v1.take or 0)) and not (v2 - u588 < cd) then
        local CFrame_3, Instance_2, Material, Normal, Position_2, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
        u603 = false

        if u573[u553] <= 0 then
            if 0.35 < v2 - u611 then
                u611 = v2
                Sfx.ui("dry")
            end

            if (u580[u553] or 0) <= 0 then
                Hud.noAmmo()
            end

            reload()

            return
        end

        if not v1.rr then
            return
        end

        u588 = v2 - u588 < cd * 2 and u588 + cd or v2
        local v14 = u553
        u573[v14] = u573[v14] - 1
        u601 = u600 and u601 + 1 or 0
        u600 = true
        u602 = u588 + cd
        local CurrentCamera = workspace.CurrentCamera
        local Position = u550.Position
        v3 = Position
            - Vector3.new(0, u548 and u548:GetAttribute("RRGround") or u549 and u550 and u549.HipHeight + u550.Size.Y / 2 or 3, 0)
        local computeShot = GunFeel.computeShot
        local CFrame_2 = CurrentCamera.CFrame
        local v15 = u596 >= 1
        local v16 = {u548, Folder}
        v14 = computeShot(v1, v3, u598, CFrame_2, v15, v16)
        local v17 = u548
        local v18 = u1309[v17]
        v3 = (if not v18 then
            nil
        else
            if v18.hand.Parent then (gunRoot(v17, v18)) * v18.w.muzzle else nil)
            or u550.Position + u550.CFrame.LookVector * 1.5
                + Vector3.new(0, 1.2000000476837158, 0)
        v17 = {}
        local v19 = {}
        local v20 = nil
        local v21 = {}
        local CarHit = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCharacter")):WaitForChild("CarHit"))
        local v22 = nil
        local v23 = nil

        for i, j in v14.pellets, v22, v23 do
            v4, v5 = GunFeel.castPellet(v14, j)
            v20 = v20 or v5
            Position_2 = v4 and v4.Position or v5 + j * v14.range
            Instance_2 = v4 and v4.Instance
            Normal = v4 and v4.Normal
            Material = v4 and v4.Material
            v21[i] = false
            v6, v7 = CarHit.carOf(Instance_2)

            if v6 then
                CFrame_3 = v6.Chassis.CFrame
                v8 = CFrame_3:PointToObjectSpace(v5)
                v9 = CFrame_3:VectorToObjectSpace(j)
                v21[i] = {v6, v8, v9}
                v10, v11, v12 = CarHit.cast(v6, v7, CFrame_3, v8, v9, v14.range, u548)

                if v10 == "person" then
                    Position_2 = v12.Position
                    Instance_2 = v12.Instance
                    Normal = v12.Normal
                    Material = v12.Material
                elseif v10 ~= "body" then
                    v9 = RaycastParams.new()
                    v9.FilterType = v14.params.FilterType
                    v9.RespectCanCollide = v14.params.RespectCanCollide
                    v9.CollisionGroup = v14.params.CollisionGroup
                    v8 = table.clone(v14.params.FilterDescendantsInstances)

                    table.insert(v8, v6)

                    v9.FilterDescendantsInstances = v8
                    v8 = GunFeel.cast(v5, j * v14.range, v9)
                    Position_2 = v8 and v8.Position or v5 + j * v14.range
                    Instance_2 = v8 and v8.Instance
                    Normal = v8 and v8.Normal
                    Material = v8 and v8.Material
                else
                    Position_2 = v5 + j * v11
                end
            end

            v17[i] = Position_2
            v19[i] = Instance_2 or false
            v13 = i > 1

            shotEffects(u548, v3, Position_2, Instance_2, Normal, Material, v13)
        end

        if #v17 ~= 1 then
            Combat:FireServer("shoot", v20, v17, v19, v21)
        else
            Combat:FireServer("shoot", v20, v17[1], v19[1] or nil, v21[1] or nil)
        end

        if v1.sfx then
            if v1.mode == "auto" and u614 and u614.Parent then
                v16 = u614
                v16.Volume = v16.Volume * 0.5
            end

            u614 = Sfx.shot(v1, nil, 0.93 + math.random() * 0.14, 0.97 + math.random() * 0.06)
            u613 = u609 == v1 and v2 - u610 < 60 / v1.rpm * 2 and u613 + 1 or 1
            u609 = v1
            u610 = v2

            if v1.mode ~= "auto" then
                casing(v1, u550.Position, u548)
            end
        end

        GunFeel.recoilShot(u601)
        GunFeel.kickShot()
        GunFeel.fakeShot()
        GunFeel.pointKick(v14.spreadX, v14.spreadY)
        GunFeel.bodyKick(u548, v1, u601)

        u591 = v2 + 3

        if not u581 then
            u592 = v2 + 0.6
        end

        updateHud()

        if u573[u553] <= 0 then
            task.delay(0.2, reload)
        end

        return
    end

    if a1 then
        u603 = true
    end
end

local function punch()
    -- Line: 564
    -- upvalues: Config (val), u590 (ref), u589 (ref), u591 (ref), u592 (ref), Sfx (val), u552 (ref), Combat (val)
    local v1 = os.clock()
    local v2 = Config.Fists.punches[u590]

    if v1 - u589 < v2.cooldown then
        return
    end

    u589 = v1
    u591 = v1 + 1
    u592 = v1 + 0.7

    Sfx.ui("punch_swing")

    local u16 = u590
    local u20 = u552.Fists.punches[u16]

    if u20.strike then
        u20.strike:Play(0.04)

        task.delay(
            math.max(0.05, u20.strike.Length - 0.02),
            function() -- Line: 576; upvalues: u20 (val)
                if u20.finish then
                    u20.finish:Play(0.03)
                end
            end
        )
    end

    task.delay(
        v2.hitAt,
        function() -- Line: 580; upvalues: Combat (upval), u16 (val)
            Combat:FireServer("punch", u16)
        end
    )

    u590 = u590 % #Config.Fists.punches + 1
end

local function v22(a1)
    -- Line: 584
    -- upvalues: u548 (ref), u549 (ref), u550 (ref), u551 (ref), u552 (ref), Config (val), AnimationPriority (val)
    -- upvalues: AnimationIds (val), u565 (ref), u566 (val), u553 (ref), u581 (ref), u587 (ref), u608 (ref), u586 (ref)
    -- upvalues: GunFeel (val), u596 (ref), u597 (ref), u603 (ref), u600 (ref), equip (val), stopAll (val), Roles (val)
    -- upvalues: LocalPlayer (val), updateHud (val), UserInputService (val), u1839 (val)
    local Action4, Action4_2, Animation_2, Animation_3, finish, punches_2, strike, v1, v2, v3, v4
    u548 = a1
    u549 = a1:WaitForChild("Humanoid")
    u550 = a1:WaitForChild("HumanoidRootPart")
    u551 = u549:WaitForChild("Animator")
    local v5 = {}
    local v6 = {}
    local guard = Config.Fists.anims.guard
    local Action2 = AnimationPriority.Action2
    local v7 = AnimationIds[guard]

    if not v7 then
        v2 = nil
    elseif u551 then
        local Animation = Instance.new("Animation")
        Animation.AnimationId = "rbxassetid://" .. tostring(v7)
        v7 = u551:LoadAnimation(Animation)
        v7.Priority = Action2
        v7.Looped = true
        v2 = v7
    else
        v2 = nil
    end

    v6.guard = v2
    v6.punches = {}
    v5.Fists = v6
    u552 = v5
    v6 = nil
    v2 = nil

    for i, j in Config.Fists.punches, v6, v2 do
        punches_2 = u552.Fists.punches
        v3 = {}
        strike = j.strike
        Action4 = AnimationPriority.Action4
        v1 = AnimationIds[strike]

        if not v1 then
            v4 = nil
        elseif u551 then
            Animation_2 = Instance.new("Animation")
            Animation_2.AnimationId = "rbxassetid://" .. tostring(v1)
            v1 = u551:LoadAnimation(Animation_2)
            v1.Priority = Action4
            v1.Looped = false
            v4 = v1
        else
            v4 = nil
        end

        v3.strike = v4
        finish = j.finish
        Action4_2 = AnimationPriority.Action4
        v1 = AnimationIds[finish]

        if not v1 then
            v4 = nil
        elseif u551 then
            Animation_3 = Instance.new("Animation")
            Animation_3.AnimationId = "rbxassetid://" .. tostring(v1)
            v1 = u551:LoadAnimation(Animation_3)
            v1.Priority = Action4_2
            v1.Looped = false
            v4 = v1
        else
            v4 = nil
        end

        v3.finish = v4
        punches_2[i] = v3
    end

    v6 = u552
    v2 = {
        __index = function(a1, a2)
            -- Line: 594
            -- upvalues: Config (upval), AnimationPriority (upval), AnimationIds (upval), u551 (upval)
            local v1 = Config[a2]

            if v1 and v1.kind == "gun" then
                local v2
                local v3 = {}
                local hold = v1.anims.hold
                local Action2 = AnimationPriority.Action2
                local v4 = AnimationIds[hold]

                if not v4 then
                    v2 = nil
                elseif u551 then
                    local Animation = Instance.new("Animation")
                    Animation.AnimationId = "rbxassetid://" .. tostring(v4)
                    v4 = u551:LoadAnimation(Animation)
                    v4.Priority = Action2
                    v4.Looped = true
                    v2 = v4
                else
                    v2 = nil
                end

                v3.hold = v2
                local aim = v1.anims.aim
                local Action3 = AnimationPriority.Action3
                v4 = AnimationIds[aim]

                if not v4 then
                    v2 = nil
                elseif u551 then
                    local Animation_2 = Instance.new("Animation")
                    Animation_2.AnimationId = "rbxassetid://" .. tostring(v4)
                    v4 = u551:LoadAnimation(Animation_2)
                    v4.Priority = Action3
                    v4.Looped = true
                    v2 = v4
                else
                    v2 = nil
                end

                v3.aim = v2
                local swap = v1.anims.swap
                local Action4 = AnimationPriority.Action4
                v4 = AnimationIds[swap]

                if not v4 then
                    v2 = nil
                elseif u551 then
                    local Animation_3 = Instance.new("Animation")
                    Animation_3.AnimationId = "rbxassetid://" .. tostring(v4)
                    v4 = u551:LoadAnimation(Animation_3)
                    v4.Priority = Action4
                    v4.Looped = false
                    v2 = v4
                else
                    v2 = nil
                end

                v3.swap = v2

                if v1.shells then
                    v2 = nil
                else
                    local reload = v1.anims.reload
                    local Action4_2 = AnimationPriority.Action4
                    v4 = AnimationIds[reload]

                    if not v4 then
                        v2 = nil
                    elseif u551 then
                        local Animation_4 = Instance.new("Animation")
                        Animation_4.AnimationId = "rbxassetid://" .. tostring(v4)
                        v4 = u551:LoadAnimation(Animation_4)
                        v4.Priority = Action4_2
                        v4.Looped = false
                        v2 = v4
                    else
                        v2 = nil
                    end

                    if not v2 then
                        v2 = nil
                    end
                end

                v3.reload = v2

                if v1.shells then
                    local v5, v6
                    local pre = v1.shells.pre
                    local Action4_3 = AnimationPriority.Action4
                    v4 = AnimationIds[pre]

                    if not v4 then
                        v2 = nil
                    elseif u551 then
                        local Animation_5 = Instance.new("Animation")
                        Animation_5.AnimationId = "rbxassetid://" .. tostring(v4)
                        v4 = u551:LoadAnimation(Animation_5)
                        v4.Priority = Action4_3
                        v4.Looped = false
                        v2 = v4
                    else
                        v2 = nil
                    end

                    local cast = v1.shells.cast
                    local Action4_4 = AnimationPriority.Action4
                    local v7 = AnimationIds[cast]

                    if not v7 then
                        v5 = nil
                    elseif u551 then
                        local Animation_6 = Instance.new("Animation")
                        Animation_6.AnimationId = "rbxassetid://" .. tostring(v7)
                        v7 = u551:LoadAnimation(Animation_6)
                        v7.Priority = Action4_4
                        v7.Looped = false
                        v5 = v7
                    else
                        v5 = nil
                    end

                    local post = v1.shells.post
                    local Action4_5 = AnimationPriority.Action4
                    local v8 = AnimationIds[post]

                    if not v8 then
                        v6 = nil
                    elseif u551 then
                        local Animation_7 = Instance.new("Animation")
                        Animation_7.AnimationId = "rbxassetid://" .. tostring(v8)
                        v8 = u551:LoadAnimation(Animation_7)
                        v8.Priority = Action4_5
                        v8.Looped = false
                        v6 = v8
                    else
                        v6 = nil
                    end

                    v3.pre = v2
                    v3.cast = v5
                    v3.post = v6
                end

                rawset(a1, a2, v3)

                return v3
            end

            return nil
        end,
    }

    setmetatable(v6, v2)

    u565 = nil
    table.clear(u566)

    u553 = "Fists"
    u581 = false
    u587 = false
    u608 = nil
    u586 = false

    GunFeel.setWeapon(nil)

    u596 = 0
    u597 = 0
    u603 = false
    u600 = false

    a1:SetAttribute("RRAiming", nil)
    a1:SetAttribute("FaceCamera", nil)

    ;(a1:GetAttributeChangedSignal("RRState")):Connect(function()
        -- Line: 612
        -- upvalues: a1 (val), u565 (upval), u608 (upval), equip (upval), stopAll (upval), u549 (upval), u548 (upval)
        -- upvalues: Roles (upval), LocalPlayer (upval), updateHud (upval)
        if a1:GetAttribute("RRState") then
            if u565 then
                u608 = u565
            end

            equip("Fists", false, true)
            stopAll()
        elseif u608 and not u549.SeatPart then
            local u17 = u608
            u608 = nil

            task.delay(
                0.4,
                function()
                    -- Line: 619
                    -- upvalues: u548 (upval), a1 (upval), Roles (upval), LocalPlayer (upval), equip (upval), u17 (val)
                    if u548 == a1
                        and not a1:GetAttribute("RRState")
                        and Roles.canUseWeapons(LocalPlayer) then
                        equip(u17)
                    end
                end
            )
        end

        updateHud()
    end)

    u549.Seated:Connect(function(a1)
        -- Line: 625
        -- upvalues: u565 (upval), u608 (upval), equip (upval), Roles (upval), LocalPlayer (upval), updateHud (upval)
        if a1 then
            if u565 then
                u608 = u565
            end

            equip("Fists")
        elseif u608 then
            local u7 = u608
            u608 = nil

            task.delay(
                0.3,
                function() -- Line: 631; upvalues: Roles (upval), LocalPlayer (upval), equip (upval), u7 (val)
                    if Roles.canUseWeapons(LocalPlayer) then
                        equip(u7)
                    end
                end
            )
        end

        updateHud()
    end)

    u549.Died:Connect(function() -- Line: 635; upvalues: UserInputService (upval), u1839 (upval)
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        u1839.Visible = false
    end)

    updateHud()
end

if LocalPlayer.Character then
    task.spawn(v22, LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(v22)

v22 = game:GetService("ProximityPromptService")
local u815 = nil
local u816 = nil

local function v23() -- Line: 649; upvalues: u565 (ref), u553 (ref), u815 (ref), equip (val), u816 (ref)
    if u565 ~= nil and u553 ~= "Fists" then
        u815 = u565
        equip("Fists", false, true)
    end

    u816 = nil
end

local function draw(a1)
    -- Line: 656
    -- upvalues: u815 (ref), u816 (ref), u548 (ref), u549 (ref), u553 (ref), Roles (val), LocalPlayer (val), equip (val)
    if u815 == nil then
        return
    end

    local u2 = {}
    u816 = u2

    task.delay(
        a1 or 0.45,
        function()
            -- Line: 660
            -- upvalues: u816 (upval), u2 (val), u815 (upval), u548 (upval), u549 (upval), u553 (upval), Roles (upval)
            -- upvalues: LocalPlayer (upval), equip (upval)
            if u816 == u2 and u815 ~= nil then
                local v1 = u815
                u815 = nil

                if u548
                    and u549
                    and 0 < u549.Health
                    and not u549.SeatPart
                    and not u548:GetAttribute("RRState")
                    and u553 == "Fists"
                    and Roles.canUseWeapons(LocalPlayer) then
                    equip(v1)
                end
            end
        end
    )
end

v22.PromptButtonHoldBegan:Connect(function(a1)
    -- Line: 667
    -- upvalues: u565 (ref), u553 (ref), u815 (ref), equip (val), u816 (ref)
    if a1:GetAttribute("RRLoot") then
        if u565 ~= nil and u553 ~= "Fists" then
            u815 = u565
            equip("Fists", false, true)
        end

        u816 = nil
    end
end)

v22.PromptButtonHoldEnded:Connect(function(a1) -- Line: 668; upvalues: draw (val)
    if a1:GetAttribute("RRLoot") then
        draw()
    end
end)

v22.PromptHidden:Connect(function(a1) -- Line: 669; upvalues: draw (val)
    if a1:GetAttribute("RRLoot") then
        draw()
    end
end)

task.spawn(function()
    -- Line: 670
    -- upvalues: ReplicatedStorage (val), LocalPlayer (val), u565 (ref), u553 (ref), u815 (ref), equip (val), u816 (ref)
    -- upvalues: draw (val)
    local CharacterEvent = (ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("CharacterEvent", 20)

    if not CharacterEvent then
        return
    end

    CharacterEvent.OnClientEvent:Connect(function(a1, a2)
        -- Line: 673
        -- upvalues: LocalPlayer (upval), u565 (upval), u553 (upval), u815 (upval), equip (upval), u816 (upval)
        -- upvalues: draw (upval)
        if a1 == "smash" and a2 == LocalPlayer.Character then
            if u565 ~= nil and u553 ~= "Fists" then
                u815 = u565
                equip("Fists", false, true)
            end

            u816 = nil
            draw(1.3)
        end
    end)
end)

;(LocalPlayer:GetAttributeChangedSignal("RRRole")):Connect(function()
    -- Line: 679
    -- upvalues: Roles (val), LocalPlayer (val), u608 (ref), u548 (ref), u553 (ref), equip (val)
    if not Roles.canUseWeapons(LocalPlayer) then
        u608 = nil

        if u548 and u553 ~= "Fists" then
            equip("Fists", false, true)
        end
    end
end)

if LocalPlayer.Character then
    local Character = LocalPlayer.Character
    ;(Character:GetAttributeChangedSignal("RRCargo")):Connect(function()
        -- Line: 689
        -- upvalues: Character (val), LocalPlayer (val), u583 (ref), u582 (ref), u553 (ref), equip (val)
        if Character:GetAttribute("RRCargo") and Character == LocalPlayer.Character then
            u583 = false
            u582 = false

            if u553 ~= "Fists" then
                equip("Fists", false, true)
            end
        end
    end)
end

LocalPlayer.CharacterAdded:Connect(function(a1)
    -- Line: 688
    -- upvalues: LocalPlayer (val), u583 (ref), u582 (ref), u553 (ref), equip (val)
    (a1:GetAttributeChangedSignal("RRCargo")):Connect(function()
        -- Line: 689
        -- upvalues: a1 (val), LocalPlayer (upval), u583 (upval), u582 (upval), u553 (upval), equip (upval)
        if a1:GetAttribute("RRCargo") and a1 == LocalPlayer.Character then
            u583 = false
            u582 = false

            if u553 ~= "Fists" then
                equip("Fists", false, true)
            end
        end
    end)
end)

local function selectSlot(a1) -- Line: 701; upvalues: u548 (ref), ReplicatedStorage (val), equip (val), u565 (ref)
    if u548:GetAttribute("RRCargo") then
        local RobRushCargo = ReplicatedStorage:FindFirstChild("RobRushCargo")
        local CargoEvent = RobRushCargo and RobRushCargo:FindFirstChild("CargoEvent")

        if CargoEvent then
            CargoEvent:FireServer("drop")
        end

        u548:SetAttribute("RRCargo", nil)
    end

    equip(if a1 ~= u565 then a1 else "Fists")
end

if u47 then
    local function ready()
        -- Line: 712
        -- upvalues: u47 (ref), u548 (ref), LocalPlayer (val), u549 (ref), UserInputService (val)
        local v1 = u47.active()

        if v1 then
            v1 = false

            if u548 == LocalPlayer.Character then
                v1 = u549

                if v1 then
                    v1 = false

                    if 0 < u549.Health then
                        v1 = not u549.SeatPart
                            and not u548:GetAttribute("RRState")
                                and not LocalPlayer:GetAttribute("RRMenuOpen")
                                    and not LocalPlayer:GetAttribute("RRCityMapOpen")
                                        and not game:GetService("GuiService").MenuIsOpen
                                            and not UserInputService:GetFocusedTextBox()
                    end
                end
            end
        end

        return v1
    end

    function v23() -- Line: 718; upvalues: Roles (val), LocalPlayer (val)
        return Roles.canUseWeapons(LocalPlayer) and not LocalPlayer:GetAttribute("RRDetainedUntil")
    end

    u47.Slot.Event:Connect(function(a1) -- Line: 723; upvalues: ready (val), selectSlot (val)
        if ready() then
            if a1 == 0 or a1 == 1 then
                selectSlot(a1)
            end
        end
    end)

    u47.Reload.Event:Connect(function()
        -- Line: 726
        -- upvalues: ready (val), Roles (val), LocalPlayer (val), Config (val), u553 (ref), u548 (ref), reload (val)
        if ready() then
            local v1 = Roles.canUseWeapons(LocalPlayer)
                and not LocalPlayer:GetAttribute("RRDetainedUntil")
                and Config[u553].kind == "gun"

            if v1 and not u548:GetAttribute("RRCargo") and not LocalPlayer:GetAttribute("RRGearBusy") then
                reload()
            end
        end
    end)

    u47.Trigger.Event:Connect(function(a1)
        -- Line: 729
        -- upvalues: ready (val), u548 (ref), LocalPlayer (val), Roles (val), Config (val), u553 (ref), fire (val)
        -- upvalues: punch (val)
        if a1
            and ready()
            and not u548:GetAttribute("RRCargo")
            and not LocalPlayer:GetAttribute("RRGearBusy") then
            local v1 = Roles.canUseWeapons(LocalPlayer)
                and not LocalPlayer:GetAttribute("RRDetainedUntil")
                and Config[u553].kind == "gun"

            if v1 then
                fire(true)
                return
            end

            v1 = Roles.canUseWeapons(LocalPlayer) and not LocalPlayer:GetAttribute("RRDetainedUntil")
                and Config[u553].kind == "melee"

            if v1 then
                punch()
            end
        end
    end)

    u47.mount(
        function() -- Line: 721; upvalues: Roles (val), LocalPlayer (val), Config (val), u553 (ref)
            return Roles.canUseWeapons(LocalPlayer)
                and not LocalPlayer:GetAttribute("RRDetainedUntil")
                and Config[u553].kind == "gun"
        end,
        function() -- Line: 722; upvalues: Roles (val), LocalPlayer (val), Config (val), u553 (ref)
            return Roles.canUseWeapons(LocalPlayer)
                and not LocalPlayer:GetAttribute("RRDetainedUntil")
                and Config[u553].kind == "melee"
        end
    )
end

local u928 = {[Enum.KeyCode.One] = 0, [Enum.KeyCode.Two] = 1}
local RR_Pad = require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad"))

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 737
    -- upvalues: u549 (ref), u47 (ref), u548 (ref), LocalPlayer (val), u583 (ref), Roles (val), Config (val), u553 (ref)
    -- upvalues: punch (val), fire (val), u582 (ref), u928 (val), selectSlot (val), reload (val)
    if not a2 and u549 and not (u549.Health <= 0) then
        local Attribute, v1
        local v2 = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).wrap(a1, "Weapon1", "Weapon2", "Reload")

        if u47 and u47.active() then
            if v2.UserInputType ~= Enum.UserInputType.MouseButton1
                and v2.UserInputType ~= Enum.UserInputType.MouseButton2 then
                if u548 and u548:GetAttribute("RRState") then
                    return
                end

                if not LocalPlayer:GetAttribute("RRMenuOpen")
                    and not LocalPlayer:GetAttribute("RRCityMapOpen") then
                    if LocalPlayer:GetAttribute("RRGearBusy")
                        and v2.UserInputType == Enum.UserInputType.MouseButton1 then
                        return
                    end

                    v1 = u549.SeatPart ~= nil

                    if not u548 or not (u548:GetAttribute("RRCargo") ~= nil) then
                        if v2.UserInputType == Enum.UserInputType.MouseButton1 then
                            u583 = true

                            if v1 then
                                return
                            end

                            if not Roles.canUseWeapons(LocalPlayer) then
                                Roles.tip(Roles.TEXT.tip.Civilian)
                                return
                            end

                            if Config[u553].kind == "melee" then
                                punch()
                                return
                            end

                            fire(true)

                            return
                        end

                        if v2.UserInputType == Enum.UserInputType.MouseButton2 then
                            if require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).get("HoldAim") then
                                u582 = true
                                return
                            end

                            u582 = not u582

                            return
                        end

                        if u928[v2.KeyCode] and not v1 then
                            selectSlot(u928[v2.KeyCode])
                            return
                        end

                        if v2.KeyCode == Enum.KeyCode.DPadUp
                            and not v1
                            and LocalPlayer:GetAttribute("RRTutorialStep") == "equip" then
                            Attribute = LocalPlayer:GetAttribute("RRTutorialEquipSlot")

                            if Attribute ~= 1 and Attribute ~= 2 then
                                return
                            end

                            selectSlot(Attribute - 1)

                            return
                        end

                        if v2.KeyCode == Enum.KeyCode.R and not v1 then
                            reload()
                        end

                        return
                    end

                    if v2.UserInputType ~= Enum.UserInputType.MouseButton1
                        and v2.UserInputType ~= Enum.UserInputType.MouseButton2 then
                        if v2.UserInputType == Enum.UserInputType.MouseButton1 then
                            u583 = true

                            if v1 then
                                return
                            end

                            if not Roles.canUseWeapons(LocalPlayer) then
                                Roles.tip(Roles.TEXT.tip.Civilian)
                                return
                            end

                            if Config[u553].kind == "melee" then
                                punch()
                                return
                            end

                            fire(true)

                            return
                        end

                        if v2.UserInputType == Enum.UserInputType.MouseButton2 then
                            if require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).get("HoldAim") then
                                u582 = true
                                return
                            end

                            u582 = not u582

                            return
                        end

                        if u928[v2.KeyCode] and not v1 then
                            selectSlot(u928[v2.KeyCode])
                            return
                        end

                        if v2.KeyCode == Enum.KeyCode.DPadUp
                            and not v1
                            and LocalPlayer:GetAttribute("RRTutorialStep") == "equip" then
                            Attribute = LocalPlayer:GetAttribute("RRTutorialEquipSlot")

                            if Attribute ~= 1 and Attribute ~= 2 then
                                return
                            end

                            selectSlot(Attribute - 1)

                            return
                        end

                        if v2.KeyCode == Enum.KeyCode.R and not v1 then
                            reload()
                        end

                        return
                    end

                    return
                end

                return
            end

            return
        end

        if u548 and u548:GetAttribute("RRState") then
            return
        end

        if not LocalPlayer:GetAttribute("RRMenuOpen") and not LocalPlayer:GetAttribute("RRCityMapOpen") then
            if LocalPlayer:GetAttribute("RRGearBusy")
                and v2.UserInputType == Enum.UserInputType.MouseButton1 then
                return
            end

            v1 = u549.SeatPart ~= nil

            if not u548 or not (u548:GetAttribute("RRCargo") ~= nil) then
                if v2.UserInputType == Enum.UserInputType.MouseButton1 then
                    u583 = true

                    if v1 then
                        return
                    end

                    if not Roles.canUseWeapons(LocalPlayer) then
                        Roles.tip(Roles.TEXT.tip.Civilian)
                        return
                    end

                    if Config[u553].kind == "melee" then
                        punch()
                        return
                    end

                    fire(true)

                    return
                end

                if v2.UserInputType == Enum.UserInputType.MouseButton2 then
                    if require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).get("HoldAim") then
                        u582 = true
                        return
                    end

                    u582 = not u582

                    return
                end

                if u928[v2.KeyCode] and not v1 then
                    selectSlot(u928[v2.KeyCode])
                    return
                end

                if v2.KeyCode == Enum.KeyCode.DPadUp
                    and not v1
                    and LocalPlayer:GetAttribute("RRTutorialStep") == "equip" then
                    Attribute = LocalPlayer:GetAttribute("RRTutorialEquipSlot")

                    if Attribute ~= 1 and Attribute ~= 2 then
                        return
                    end

                    selectSlot(Attribute - 1)

                    return
                end

                if v2.KeyCode == Enum.KeyCode.R and not v1 then
                    reload()
                end

                return
            end

            if v2.UserInputType ~= Enum.UserInputType.MouseButton1
                and v2.UserInputType ~= Enum.UserInputType.MouseButton2 then
                if v2.UserInputType == Enum.UserInputType.MouseButton1 then
                    u583 = true

                    if v1 then
                        return
                    end

                    if not Roles.canUseWeapons(LocalPlayer) then
                        Roles.tip(Roles.TEXT.tip.Civilian)
                        return
                    end

                    if Config[u553].kind == "melee" then
                        punch()
                        return
                    end

                    fire(true)

                    return
                end

                if v2.UserInputType == Enum.UserInputType.MouseButton2 then
                    if require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).get("HoldAim") then
                        u582 = true
                        return
                    end

                    u582 = not u582

                    return
                end

                if u928[v2.KeyCode] and not v1 then
                    selectSlot(u928[v2.KeyCode])
                    return
                end

                if v2.KeyCode == Enum.KeyCode.DPadUp
                    and not v1
                    and LocalPlayer:GetAttribute("RRTutorialStep") == "equip" then
                    Attribute = LocalPlayer:GetAttribute("RRTutorialEquipSlot")

                    if Attribute ~= 1 and Attribute ~= 2 then
                        return
                    end

                    selectSlot(Attribute - 1)

                    return
                end

                if v2.KeyCode == Enum.KeyCode.R and not v1 then
                    reload()
                end
            end
        end
    end
end)

;(LocalPlayer:GetAttributeChangedSignal("RRCityMapOpen")):Connect(function()
    -- Line: 765
    -- upvalues: LocalPlayer (val), u583 (ref), u582 (ref)
    if LocalPlayer:GetAttribute("RRCityMapOpen") then
        u583 = false
        u582 = false
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 768; upvalues: RR_Pad (val), u583 (ref), u582 (ref)
    local v1 = RR_Pad.wrap(a1)

    if v1.UserInputType == Enum.UserInputType.MouseButton1 then
        u583 = false
        return
    end

    if v1.UserInputType == Enum.UserInputType.MouseButton2
        and require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).get("HoldAim") then
        u582 = false
    end
end)

v8:BindToRenderStep(
    "RRRecoilUndo",
    Enum.RenderPriority.Camera.Value - 1,
    function() -- Line: 777; upvalues: u593 (ref)
        if u593 ~= 0 then
            local CurrentCamera = workspace.CurrentCamera
            CurrentCamera.CFrame = CurrentCamera.CFrame * CFrame.Angles(0, 0, -u593)
            u593 = 0
        end
    end
)

local v24 = game:GetService("StarterPlayer")
LocalPlayer.CameraMaxZoomDistance = v24.CameraMaxZoomDistance
LocalPlayer.CameraMinZoomDistance = v24.CameraMinZoomDistance
local u1003 = 1
local u1004 = 1
local u1005 = 0
local u1006 = 0
local u1007 = Vector3.new(0, 0, 0)
local u1008 = 0
local u1009 = nil
local u1011 = RaycastParams.new()
u1011.FilterType = Enum.RaycastFilterType.Exclude
u1011.RespectCanCollide = true
local u1014 = {
    headLift = Vector3.new(0, 1.5, 0),
    lastOffset = Vector3.new(0, 0, 0),
    release = false,
    hold = 0,
    narrow = false,
}

local function camRange(a1, a2) -- Line: 808; upvalues: LocalPlayer (val)
    if LocalPlayer.CameraMinZoomDistance <= a2 then
        LocalPlayer.CameraMaxZoomDistance = a2
        LocalPlayer.CameraMinZoomDistance = a1

        return
    end

    LocalPlayer.CameraMinZoomDistance = a1
    LocalPlayer.CameraMaxZoomDistance = a2
end

function u1014.rest() -- Line: 815; upvalues: u1014 (val), LocalPlayer (val)
    if not u1014.narrow then
        return
    end

    u1014.narrow = false
    local StarterPlayer = game:GetService("StarterPlayer")
    local CameraMinZoomDistance = StarterPlayer.CameraMinZoomDistance
    local CameraMaxZoomDistance = StarterPlayer.CameraMaxZoomDistance

    if LocalPlayer.CameraMinZoomDistance <= CameraMaxZoomDistance then
        LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance
        LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance

        return
    end

    LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance
    LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance
end

function u1014.switch(a1) -- Line: 821; upvalues: u1014 (val)
    u1014.mode = a1
    u1014.from = nil
    u1014.release = false
    u1014.hold = if a1 ~= "rrzoom" then 0 else 3

    if not a1 then
        u1014.narrow = true
        u1014.rest()
    end
end

function u1014.zoom(a1, a2, a3, a4, a5, a6) -- Line: 827; upvalues: u1014 (val), LocalPlayer (val)
    u1014.narrow = true

    if a1 == "rr" then
        if LocalPlayer.CameraMinZoomDistance <= a2 then
            LocalPlayer.CameraMaxZoomDistance = a2
            LocalPlayer.CameraMinZoomDistance = a2

            return
        end

        LocalPlayer.CameraMinZoomDistance = a2
        LocalPlayer.CameraMaxZoomDistance = a2

        return
    end

    local v1 = math.max(a4, (game:GetService("StarterPlayer")).CameraMaxZoomDistance)

    if 0 < u1014.hold then
        u1014.hold = u1014.hold - 1

        if 0 < u1014.hold then
            if LocalPlayer.CameraMinZoomDistance <= a4 then
                LocalPlayer.CameraMaxZoomDistance = a4
                LocalPlayer.CameraMinZoomDistance = a4

                return
            end

            LocalPlayer.CameraMinZoomDistance = a4
            LocalPlayer.CameraMaxZoomDistance = a4

            return
        end

        if LocalPlayer.CameraMinZoomDistance <= v1 then
            LocalPlayer.CameraMaxZoomDistance = v1
            LocalPlayer.CameraMinZoomDistance = a4

            return
        end

        LocalPlayer.CameraMinZoomDistance = a4
        LocalPlayer.CameraMaxZoomDistance = v1

        return
    end

    if a5 > 0 then
        if not u1014.from then
            u1014.from = math.clamp((a6.CFrame.Position - a6.Focus.Position).Magnitude, a3, v1)
        end

        local v2 = a5 * a5 * (3 - 2 * a5)
        local v3 = u1014.from + (a3 - u1014.from) * v2

        if LocalPlayer.CameraMinZoomDistance <= v3 then
            LocalPlayer.CameraMaxZoomDistance = v3
            LocalPlayer.CameraMinZoomDistance = v3

            return
        end

        LocalPlayer.CameraMinZoomDistance = v3
        LocalPlayer.CameraMaxZoomDistance = v3

        return
    end

    if not u1014.from then
        if u1014.release then
            u1014.release = false

            if LocalPlayer.CameraMinZoomDistance <= v1 then
                LocalPlayer.CameraMaxZoomDistance = v1
                LocalPlayer.CameraMinZoomDistance = a4

                return
            end

            LocalPlayer.CameraMinZoomDistance = a4
            LocalPlayer.CameraMaxZoomDistance = v1
        end

        return
    end

    local from = u1014.from
    local from_2 = u1014.from

    if not (LocalPlayer.CameraMinZoomDistance <= from_2) then
        LocalPlayer.CameraMinZoomDistance = from
        LocalPlayer.CameraMaxZoomDistance = from_2
    else
        LocalPlayer.CameraMaxZoomDistance = from_2
        LocalPlayer.CameraMinZoomDistance = from
    end

    u1014.from = nil
    u1014.release = true
end

v8:BindToRenderStep(
    "RRShoulder",
    Enum.RenderPriority.Camera.Value - 2,
    function(a1)
        -- Line: 848
        -- upvalues: u549 (ref), u550 (ref), u548 (ref), u597 (ref), u581 (ref), GunFeel (val), u598 (ref), u599 (ref)
        -- upvalues: LocalPlayer (val), u1014 (val), u1007 (ref), u1011 (val), Folder (val), u1003 (ref), u1004 (ref)
        -- upvalues: u1005 (ref), u1006 (ref), u1009 (ref), u1008 (ref)
        if u549 and u550 and u548 and u548.Parent then
            local v1, v2, v3
            local CurrentCamera = workspace.CurrentCamera
            local Attribute = u548:GetAttribute("RRState")
            local v4 = false

            if 0 < u549.Health then
                v4 = not u549.SeatPart

                if v4 then
                    v4 = true

                    if Attribute ~= nil then
                        v4 = Attribute == "Surrender"
                    end
                end
            end

            local v5 = u597
            local v6 = u581 and a1 or -a1
            u597 = math.clamp(v5 + v6 / GunFeel.CAM.aimSwitch, 0, 1)
            local v7 = u598
            u598 = v7
                + ((if u548:GetAttribute("RRCrouch") ~= true then 0 else 1) - u598)
                    * math.min(1, 8 * a1)
            local v8 = false

            if u548:GetAttribute("RRSprint") == true then
                v8 = false

                if 0.1 < u549.MoveDirection.Magnitude then
                    v8 = not u581
                end
            end

            v7 = u599
            u599 = v7
                + ((if not v8 then 0 else if not v4 then 0 else 1) - u599)
                    * math.min(1, 6 * a1)
            v8 = LocalPlayer:GetAttribute("RRCamMode")

            if v8 ~= "rr" and v8 ~= "rrzoom" then
                v8 = nil
            end

            if v8 ~= u1014.mode then
                u1014.switch(v8)
            end

            if u1014.lastRootCF and CurrentCamera.CameraSubject == u549 then
                v7 = (u1014.lastRootCF:VectorToObjectSpace(CurrentCamera.Focus.Position - u1014.lastRootCF.Position))
                    - u1014.lastOffset

                if v7.Magnitude < 8 then
                    u1014.headLift = v7
                end
            end

            if v8 and v4 and not u548:GetAttribute("RRSwim") then
                u1007 = Vector3.new(0, 0, 0)
                local CAM = GunFeel.CAM
                local LookVector = CurrentCamera.CFrame.LookVector
                local lerpTri = GunFeel.lerpTri
                v3 = lerpTri(lerpTri(lerpTri(CAM.stand, CAM.crouch, u598), lerpTri(CAM.aimStand, CAM.aimCrouch, u598), u597), CAM.sprint, u599)
                v5 = GunFeel.M * GunFeel.BODY
                v6 = Vector3.new(LookVector.X, 0, LookVector.Z)
                local v9 = (0.001 < v6.Magnitude and v6.Unit or u550.CFrame.LookVector):Cross((Vector3.new(0, 1, 0)))
                v6 = v3[2] * v5

                if v6 > 0.05 then
                    u1011.FilterDescendantsInstances = {u548, Folder}
                    local Position_3 = u550.Position
                    local v10 = v3[1] * v5
                    local u248 = Position_3
                        + Vector3.new(0, v10 - (u548 and u548:GetAttribute("RRGround") or u549 and u550 and u549.HipHeight + u550.Size.Y / 2 or 3), 0)
                    local u252 = v6 + 0.6

                    local function room(a1) -- Line: 884; upvalues: u248 (val), u252 (val), u1011 (upval)
                        local v1 = workspace:Raycast(u248, a1 * u252, u1011)
                        return v1 and v1.Distance or u252
                    end

                    v10 = workspace:Raycast(u248, v9 * u252, u1011)
                    local Distance = v10 and v10.Distance or u252
                    v10 = -v9
                    local v11 = workspace:Raycast(u248, v10 * u252, u1011)
                    local Distance_2 = v11 and v11.Distance or u252

                    if not (u1003 > 0) or not (Distance < v6 * 0.6) then
                        if u1003 < 0 and u252 - 0.01 <= Distance then
                            u1003 = 1
                        end
                    elseif u252 - 0.01 <= Distance_2 then
                        u1003 = -1
                    elseif u1003 < 0 and u252 - 0.01 <= Distance then
                        u1003 = 1
                    end

                    v3[2] = math.min(v6, (math.max(0, (u1003 > 0 and Distance or Distance_2) - 0.5)))
                        / v5
                end

                v9 = a1 * 2 / CAM.shoulderSwitch
                u1004 = u1004 + math.clamp(u1003 - u1004, -v9, v9)
                _, v2 = GunFeel.tripod(u550.Position - Vector3.new(0, u548 and u548:GetAttribute("RRGround") or u549 and u550 and u549.HipHeight + u550.Size.Y / 2 or 3, 0), LookVector, v3, u1004)
                v1 = (u550.CFrame:VectorToObjectSpace(v2 - u550.Position)) - u1014.headLift
                v2 = (CAM.aimStand[6] + (CAM.aimCrouch[6] - CAM.aimStand[6]) * u598)
                    * v5

                u1014.zoom(v8, math.max(0.5, v3[6] * v5), v2, CAM.stand[6] * v5, u597, CurrentCamera)

                u549.CameraOffset = v1
                u1014.lastRootCF = u550.CFrame
                u1014.lastOffset = v1

                return
            end

            if v8 then
                u1014.rest()
            end

            v7 = if not v4 then
                Vector3.new(0, 0, 0)
            else
                if not u581 then
                    Vector3.new(1.7000000476837158, 0.44999998807907104, 0)
                else
                    Vector3.new(1.850000023841858, 0.550000011920929, 0)
            local v12 = CurrentCamera.CFrame.RightVector * Vector3.new(1, 0, 1)
            v12 = 0.1 < v12.Magnitude and v12.Unit or u550.CFrame.RightVector

            if v4 then
                u1011.FilterDescendantsInstances = {u548, Folder}
                local u577 = u550.Position + Vector3.new(0, 1.5 + v7.Y, 0)
                local u579 = v7.X + 0.6

                local function room_2(a1) -- Line: 913; upvalues: u577 (val), u579 (val), u1011 (upval)
                    local v1 = workspace:Raycast(u577, a1 * u579, u1011)
                    return v1 and v1.Distance or u579
                end

                v2 = workspace:Raycast(u577, v12 * u579, u1011)
                local Distance_3 = v2 and v2.Distance or u579
                v1 = -v12
                v2 = workspace:Raycast(u577, v1 * u579, u1011)
                local Distance_4 = v2 and v2.Distance or u579

                if not (u1003 > 0) or not (Distance_3 < v7.X * 0.6) then
                    if u1003 < 0 and u579 - 0.01 <= Distance_3 then
                        u1003 = 1
                    end
                elseif u579 - 0.01 <= Distance_4 then
                    u1003 = -1
                elseif u1003 < 0 and u579 - 0.01 <= Distance_3 then
                    u1003 = 1
                end

                v7 = Vector3.new(math.min(v7.X, (math.max(0, (u1003 > 0 and Distance_3 or Distance_4) - 0.5))), v7.Y, 0)
            end

            u1004 = u1004 + math.clamp(u1003 - u1004, -10 * a1, 10 * a1)
            v5 = math.min(1, 14 * a1)
            u1005 = u1005 + (v7.X * u1004 - u1005) * v5
            u1006 = u1006 + (v7.Y - u1006) * v5
            v5 = u550.CFrame:VectorToObjectSpace(v12 * u1005 + (Vector3.new(0, u1006, 0)))
            local SeatPart = u549.SeatPart
            local Parent = SeatPart
                and SeatPart.Parent and SeatPart.Parent:FindFirstChild("Chassis")
            v12 = Vector3.new(0, 0, 0)

            if Parent then
                v3 = u550.CFrame:PointToObjectSpace(Parent.Position)
                v12 = Vector3.new(v3.X, 0, v3.Z)
            end

            u1007 = u1007 + (v12 - u1007) * math.min(1, 8 * a1)
            v12 = u548:FindFirstChild("Head")
            v3 = v12 and v12.Position.Y - u550.Position.Y
            v12 = false

            if u548:GetAttribute("RRCrouch") == true then
                v12 = not Parent and v4
            end

            if v3
                and not v12
                and v4
                and u549.MoveDirection.Magnitude < 0.1
                and u549.FloorMaterial ~= Enum.Material.Air then
                u1009 = u1009 and u1009 + (v3 - u1009) * math.min(1, 2 * a1) or v3
            end

            v7 = v12 and v3 and u1009 and math.clamp(v3 - u1009, -2.2, 0) or 0
            u1008 = u1008 + (v7 - u1008) * math.min(1, 6 * a1)
            u549.CameraOffset = v5 + u1007 + Vector3.new(0, u1008, 0)
            local CFrame_5 = u550.CFrame
            local CameraOffset = u549.CameraOffset
            u1014.lastRootCF = CFrame_5
            u1014.lastOffset = CameraOffset
        end
    end
)

local u1051 = 70
local u1052 = {to = 3.5, release = false}
u1052.min = game:GetService("StarterPlayer").CameraMinZoomDistance
u1052.max = game:GetService("StarterPlayer").CameraMaxZoomDistance

function u1052.set(a1) -- Line: 956; upvalues: LocalPlayer (val)
    if a1 < LocalPlayer.CameraMaxZoomDistance then
        LocalPlayer.CameraMinZoomDistance = a1
        LocalPlayer.CameraMaxZoomDistance = a1

        return
    end

    LocalPlayer.CameraMaxZoomDistance = a1
    LocalPlayer.CameraMinZoomDistance = a1
end

local u1066 = false
local u1067 = 0
local u1068 = nil
local u1069 = 0
local u1070 = nil
local u1071 = nil

local function yawPitch(a1) -- Line: 966
    return (math.atan2(-a1.X, -a1.Z)), (math.asin((math.clamp(a1.Y, -1, 1))))
end

local function wrapAngle(a1) -- Line: 967
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

v8:BindToRenderStep(
    "RRCombat",
    Enum.RenderPriority.Camera.Value + 1,
    function(a1)
        -- Line: 968
        -- upvalues: u549 (ref), u548 (ref), Config (val), u553 (ref), u499 (val), u592 (ref), u47 (ref)
        -- upvalues: LocalPlayer (val), u603 (ref), u583 (ref), u582 (ref), u587 (ref), u581 (ref), Sfx (val)
        -- upvalues: u596 (ref), u1014 (val), u1052 (val), u552 (ref), u550 (ref), AnimationIds (val), u1803 (ref)
        -- upvalues: u609 (ref), u573 (val), u610 (ref), casing (val), u613 (ref), u586 (ref), u588 (ref), u1070 (ref)
        -- upvalues: u1071 (ref), GunFeel (val), RR_Pad (val), AimAssist (val), u584 (ref), u585 (ref), Roles (val)
        -- upvalues: reload (val), u597 (ref), u1051 (ref), u599 (ref), u1066 (ref), UserInputService (val), u593 (ref)
        -- upvalues: Hud (val), u595 (ref), u565 (ref), u594 (ref), u600 (ref), u602 (ref), fire (val), u1067 (ref)
        -- upvalues: u722 (val), Folder (val), u1068 (ref), u1069 (ref), Combat (val)
        local AssemblyLinearVelocity, AssemblyLinearVelocity_2, CAM, CFrame_3, CFrame_4, CurrentCamera,
            CurrentCamera_2, CurrentCamera_3, LockCenter, LookVector, LookVector_2, LookVector_3, Magnitude_2, Origin,
            RRAimMode, Unit, ViewportSize, aim, aimFov, aimFov_2, aimIn_2, firing, fov, fov_2, guard, gui, hold,
            intent, look, set, setReload, set_2, set_3, spreadStep, step, ui, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10,
            v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, zero, zero_2
        local dispatch = 0

        while true do
            if dispatch < 175 then
                if dispatch < 87 then
                    if dispatch < 43 then
                        if dispatch < 21 then
                            if dispatch < 10 then
                                if dispatch < 5 then
                                    if dispatch < 2 then
                                        dispatch = if dispatch < 1 then
                                            if not u549 then 3 else 1
                                        else
                                            if not u548 then 3 else 2
                                    elseif dispatch < 3 then
                                        dispatch = if u548.Parent then 4 else 3
                                    elseif dispatch < 4 then
                                        return
                                    else
                                        v1 = Config[u553]
                                        dispatch = if v1.kind == "gun" then 6 else 5
                                    end
                                elseif dispatch < 7 then
                                    v12 = not (dispatch < 6)
                                    dispatch = 7
                                elseif dispatch < 8 then
                                    dispatch = if u549.SeatPart ~= nil then 9 else 8
                                else
                                    v18 = not (dispatch < 9)
                                    dispatch = 10
                                end
                            elseif dispatch < 15 then
                                if dispatch < 12 then
                                    if dispatch < 11 then
                                        dispatch = if 0 < u549.Health then 12 else 11
                                    else
                                        v19 = false
                                        dispatch = 13
                                    end
                                elseif dispatch < 13 then
                                    v19 = true
                                    dispatch = 13
                                elseif dispatch < 14 then
                                    dispatch = if u548:GetAttribute("RRState") ~= nil then 15 else 14
                                else
                                    v20 = false
                                    dispatch = 16
                                end
                            elseif dispatch < 18 then
                                if dispatch < 16 then
                                    v20 = true
                                    dispatch = 16
                                elseif dispatch < 17 then
                                    v21 = os.clock()
                                    dispatch = if u548:GetAttribute("RRSprint") == true then 18 else 17
                                else
                                    v22 = false
                                    dispatch = 19
                                end
                            elseif dispatch < 19 then
                                v22 = true
                                dispatch = 19
                            elseif dispatch < 20 then
                                dispatch = if v22 == u499.was then 23 else 20
                            else
                                u499.was = v22
                                dispatch = if not v22 then 22 else 21
                            end
                        elseif dispatch < 32 then
                            if dispatch < 26 then
                                if dispatch < 23 then
                                    if dispatch < 22 then
                                        u592 = 0
                                    else
                                        u499.endAt = v21
                                    end

                                    dispatch = 23
                                elseif dispatch < 24 then
                                    v22 = u47
                                    dispatch = if not v22 then 25 else 24
                                elseif dispatch < 25 then
                                    v22 = u47.active()
                                    dispatch = 25
                                else
                                    gui = v22
                                    dispatch = if not gui then 29 else 26
                                end
                            elseif dispatch < 29 then
                                if dispatch < 27 then
                                    gui = u47.gui
                                    dispatch = if not gui then 29 else 27
                                elseif dispatch < 28 then
                                    gui = u47.gui.Enabled
                                    dispatch = if not gui then 29 else 28
                                else
                                    gui = not LocalPlayer:GetAttribute("RRGearBusy")
                                    dispatch = 29
                                end
                            elseif dispatch < 30 then
                                dispatch = if not v22 then 32 else 30
                            elseif dispatch < 31 then
                                dispatch = if gui then 32 else 31
                            else
                                u603 = false
                                dispatch = 32
                            end
                        elseif dispatch < 37 then
                            if dispatch < 34 then
                                if dispatch < 33 then
                                    firing = u583
                                    dispatch = if firing then 36 else 33
                                else
                                    dispatch = if not gui then 35 else 34
                                end
                            elseif dispatch < 35 then
                                firing = u47.firing
                                dispatch = if firing then 36 else 35
                            elseif dispatch < 36 then
                                firing = false
                                dispatch = 36
                            else
                                dispatch = if not u582 then 44 else 37
                            end
                        else
                            dispatch = if dispatch < 40 then
                                if dispatch < 38 then
                                    if not v19 then 42 else 38
                                else
                                    if dispatch < 39 then if v18 then 42 else 39 else if v20 then 42 else 40
                            else
                                if dispatch < 41 then
                                    if not v12 then 42 else 41
                                else
                                    if dispatch < 42 then
                                        if not LocalPlayer:GetAttribute("RRMenuOpen") then 44 else 42
                                    else
                                        if require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).get("HoldAim") then
                                            44
                                        else
                                            43
                        end
                    elseif dispatch < 65 then
                        if dispatch < 54 then
                            if dispatch < 48 then
                                if dispatch < 45 then
                                    if dispatch < 44 then
                                        u582 = false
                                        dispatch = 44
                                    else
                                        v2 = v19
                                        dispatch = if not v2 then 53 else 45
                                    end
                                elseif dispatch < 46 then
                                    v2 = not v18
                                    dispatch = if not v2 then 53 else 46
                                elseif dispatch < 47 then
                                    v2 = not v20
                                    dispatch = if not v2 then 53 else 47
                                else
                                    v2 = v12
                                    dispatch = if not v2 then 53 else 48
                                end
                            elseif dispatch < 51 then
                                dispatch = if dispatch < 49 then
                                    if u582 then 52 else 49
                                else
                                    if dispatch < 50 then
                                        if not gui then 51 else 50
                                    else
                                        if u47.aiming then 52 else 51
                            elseif dispatch < 52 then
                                v2 = false
                                dispatch = 53
                            elseif dispatch < 53 then
                                v2 = not u587
                                dispatch = 53
                            else
                                dispatch = if v2 == u581 then 58 else 54
                            end
                        elseif dispatch < 59 then
                            if dispatch < 56 then
                                if dispatch < 55 then
                                    ui = Sfx.ui
                                    dispatch = if not v2 then 56 else 55
                                else
                                    v4 = "aim_in"
                                    dispatch = 57
                                end
                            elseif dispatch < 57 then
                                v4 = "aim_out"
                                dispatch = 57
                            elseif dispatch < 58 then
                                ui(v4)

                                dispatch = 58
                            else
                                u581 = v2
                                dispatch = if u548:GetAttribute("RRAiming") == true then 60 else 59
                            end
                        elseif dispatch < 62 then
                            if dispatch < 60 then
                                v3 = false
                                dispatch = 61
                            elseif dispatch < 61 then
                                v3 = true
                                dispatch = 61
                            else
                                dispatch = if v3 == u581 then 63 else 62
                            end
                        elseif dispatch < 63 then
                            u548:SetAttribute("RRAiming", u581 or nil)

                            dispatch = 63
                        elseif dispatch < 64 then
                            dispatch = if not v12 then 68 else 64
                        else
                            v5 = u596
                            dispatch = if not u581 then 66 else 65
                        end
                    elseif dispatch < 76 then
                        if dispatch < 70 then
                            if dispatch < 67 then
                                if dispatch < 66 then
                                    v6 = a1 / math.max(0.01, v1.aimIn or 0.25)
                                    dispatch = if v6 then 67 else 66
                                else
                                    v6 = -a1 / math.max(0.01, v1.aimOut or 0.2)
                                    dispatch = 67
                                end
                            elseif dispatch < 68 then
                                u596 = math.clamp(v5 + v6, 0, 1)
                                dispatch = 69
                            elseif dispatch < 69 then
                                u596 = 0
                                dispatch = 69
                            else
                                dispatch = if not u1014.mode then 71 else 70
                            end
                        elseif dispatch < 73 then
                            if dispatch < 71 then
                                u1052.from = nil
                                u1052.release = false
                                dispatch = 79
                            elseif dispatch < 72 then
                                dispatch = if not (u596 > 0) then 75 else 72
                            else
                                CurrentCamera = workspace.CurrentCamera
                                dispatch = if u1052.from then 74 else 73
                            end
                        elseif dispatch < 74 then
                            u1052.from = math.clamp((CurrentCamera.CFrame.Position - CurrentCamera.Focus.Position).Magnitude, u1052.to, u1052.max)
                            dispatch = 74
                        elseif dispatch < 75 then
                            v3 = u596 * u596 * (3 - u596 * 2)
                            u1052.set(u1052.from + (u1052.to - u1052.from) * v3)

                            dispatch = 79
                        else
                            dispatch = if not u1052.from then 77 else 76
                        end
                    elseif dispatch < 81 then
                        if dispatch < 78 then
                            if dispatch < 77 then
                                u1052.set(u1052.from)

                                u1052.from = nil
                                u1052.release = true
                                dispatch = 79
                            else
                                dispatch = if not u1052.release then 79 else 78
                            end
                        elseif dispatch < 79 then
                            u1052.release = false
                            LocalPlayer.CameraMaxZoomDistance = u1052.max
                            LocalPlayer.CameraMinZoomDistance = u1052.min
                            dispatch = 79
                        elseif dispatch < 80 then
                            hold = v12
                            dispatch = if not hold then 82 else 80
                        else
                            hold = u552[u553]
                            dispatch = if not hold then 82 else 81
                        end
                    elseif not (dispatch < 84) then
                        dispatch = if dispatch < 85 then
                            if not u550 then 107 else 85
                        else
                            if dispatch < 86 then
                                if not u549 then 107 else 86
                            else
                                if v1.class == "pistol" then 88 else 87
                    elseif dispatch < 82 then
                        hold = u552[u553].hold
                        dispatch = 82
                    else
                        dispatch = if dispatch < 83 then
                            if not hold then 107 else 83
                        else
                            if not hold.IsPlaying then 107 else 84
                    end
                elseif dispatch < 131 then
                    if dispatch < 109 then
                        if dispatch < 98 then
                            if dispatch < 92 then
                                if dispatch < 89 then
                                    v4 = not (dispatch < 88)
                                    dispatch = 89
                                elseif dispatch < 90 then
                                    AssemblyLinearVelocity = u550.AssemblyLinearVelocity
                                    v6 = 1
                                    dispatch = if v2 then 106 else 90
                                else
                                    dispatch = if dispatch < 91 then
                                        if u587 then 106 else 91
                                    else
                                        if not (u592 <= v21) then 106 else 92
                                end
                            elseif dispatch < 95 then
                                if dispatch < 93 then
                                    Magnitude_2 = Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z).Magnitude
                                    dispatch = if u549.FloorMaterial ~= Enum.Material.Air then
                                        97
                                    else
                                        93
                                elseif dispatch < 94 then
                                    dispatch = if not v4 then 95 else 94
                                else
                                    v8 = 0.3
                                    dispatch = 96
                                end
                            elseif dispatch < 96 then
                                v8 = 0.8
                                dispatch = 96
                            elseif dispatch < 97 then
                                v6 = v8
                                dispatch = 102
                            else
                                dispatch = if not (Magnitude_2 > 3) then 102 else 98
                            end
                        elseif dispatch < 103 then
                            if dispatch < 100 then
                                if dispatch < 99 then
                                    dispatch = if not v4 then 100 else 99
                                else
                                    v8 = math.clamp(0.75 - (Magnitude_2 - 3) / 12, 0.22, 0.75)
                                    dispatch = if v8 then 101 else 100
                                end
                            elseif dispatch < 101 then
                                v8 = 1
                                dispatch = 101
                            elseif dispatch < 102 then
                                v6 = v8
                                dispatch = 102
                            else
                                dispatch = if u548:GetAttribute("RRSprint") ~= true then 106 else 103
                            end
                        elseif dispatch < 106 then
                            if dispatch < 104 then
                                dispatch = if not v1.anims.sprint then 106 else 104
                            elseif dispatch < 105 then
                                dispatch = if not AnimationIds[v1.anims.sprint] then 106 else 105
                            else
                                v6 = 0
                                dispatch = 106
                            end
                        elseif dispatch < 107 then
                            u1803 = u1803 + (v6 - u1803) * math.min(1, 8 * a1)
                            hold:AdjustWeight(math.max(u1803, 0.001), 0)

                            dispatch = 108
                        elseif dispatch < 108 then
                            u1803 = 1
                            dispatch = 108
                        else
                            v3 = firing
                            dispatch = if not v3 then 113 else 109
                        end
                    elseif dispatch < 120 then
                        if dispatch < 114 then
                            if dispatch < 111 then
                                if dispatch < 110 then
                                    v3 = false
                                    dispatch = if u553 == "Fists" then 113 else 110
                                else
                                    v3 = false
                                    dispatch = if Config[u553] ~= u609 then 113 else 111
                                end
                            elseif dispatch < 112 then
                                v3 = false
                                dispatch = if not (0 < (u573[u553] or 0)) then 113 else 112
                            elseif dispatch < 113 then
                                v3 = not u587
                                dispatch = 113
                            else
                                dispatch = if not u609 then 121 else 114
                            end
                        elseif dispatch < 117 then
                            if dispatch < 115 then
                                dispatch = if v3 then 121 else 115
                            elseif dispatch < 116 then
                                dispatch = if not firing then 117 else 116
                            else
                                v4 = v21 - u610
                                dispatch = if not (60 / u609.rpm + 0.05 < v4) then 121 else 117
                            end
                        elseif dispatch < 118 then
                            dispatch = if u609.mode ~= "auto" then 120 else 118
                        elseif dispatch < 119 then
                            dispatch = if not u550 then 120 else 119
                        else
                            casing(u609, u550.Position, u548)

                            dispatch = 120
                        end
                    elseif dispatch < 125 then
                        if dispatch < 122 then
                            if dispatch < 121 then
                                u609 = nil
                                u613 = 0
                                dispatch = 121
                            else
                                v3 = v2
                                dispatch = if v3 then 130 else 122
                            end
                        elseif dispatch < 123 then
                            v3 = v19
                            dispatch = if not v3 then 130 else 123
                        elseif dispatch < 124 then
                            v3 = not v18
                            dispatch = if not v3 then 130 else 124
                        else
                            v3 = not v20
                            dispatch = if not v3 then 130 else 125
                        end
                    elseif dispatch < 128 then
                        if dispatch < 126 then
                            v3 = v12
                            dispatch = if not v3 then 130 else 126
                        elseif dispatch < 127 then
                            v3 = not u587
                            dispatch = if not v3 then 130 else 127
                        else
                            dispatch = if v21 < u592 then 129 else 128
                        end
                    elseif dispatch < 129 then
                        v3 = false
                        dispatch = 130
                    elseif dispatch < 130 then
                        v3 = true
                        dispatch = 130
                    else
                        dispatch = if v3 == u586 then 144 else 131
                    end
                elseif dispatch < 153 then
                    if dispatch < 142 then
                        if dispatch < 136 then
                            if dispatch < 133 then
                                if dispatch < 132 then
                                    u586 = v3
                                    aim = u552[u553]
                                    dispatch = if not aim then 133 else 132
                                else
                                    aim = u552[u553].aim
                                    dispatch = 133
                                end
                            elseif dispatch < 134 then
                                dispatch = if not u586 then 141 else 134
                            elseif dispatch < 135 then
                                dispatch = if not v2 then 137 else 135
                            else
                                aimIn_2 = v1.aimIn
                                dispatch = if aimIn_2 then 138 else 136
                            end
                        elseif dispatch < 139 then
                            if dispatch < 137 or dispatch < 138 then
                                aimIn_2 = 0.08
                                dispatch = 138
                            else
                                dispatch = if not aim then 144 else 139
                            end
                        elseif dispatch < 140 then
                            dispatch = if aim.IsPlaying then 144 else 140
                        elseif dispatch < 141 then
                            aim:Play(aimIn_2 or 0.15, 1)

                            dispatch = 144
                        else
                            v5 = v1.aimOut or 0.2
                            dispatch = if not aim then 144 else 142
                        end
                    elseif dispatch < 147 then
                        if dispatch < 144 then
                            if dispatch < 143 then
                                dispatch = if not aim.IsPlaying then 144 else 143
                            else
                                aim:Stop(v5 or 0.15)

                                dispatch = 144
                            end
                        elseif dispatch < 145 then
                            v3 = u581
                            dispatch = if v3 then 148 else 145
                        elseif dispatch < 146 then
                            dispatch = if v21 < u592 then 147 else 146
                        else
                            v3 = false
                            dispatch = 148
                        end
                    elseif dispatch < 150 then
                        if dispatch < 148 then
                            v3 = true
                            dispatch = 148
                        elseif dispatch < 149 then
                            dispatch = if (u548:GetAttribute("FaceCamera")) == (v3 or nil) then 150 else 149
                        else
                            u548:SetAttribute("FaceCamera", v3 or nil)

                            dispatch = 150
                        end
                    elseif dispatch < 151 then
                        CurrentCamera_2 = workspace.CurrentCamera
                        dispatch = if not _G.RRAimMode then 152 else 151
                    elseif dispatch < 152 then
                        _G.RRAimMode.step(CurrentCamera_2, a1, v1, u581, u596, u588)

                        dispatch = 152
                    else
                        LookVector = CurrentCamera_2.CFrame.LookVector
                        v4 = math.atan2(-LookVector.X, -LookVector.Z)
                        v5 = math.asin((math.clamp(LookVector.Y, -1, 1)))
                        dispatch = if not u1070 then 154 else 153
                    end
                elseif dispatch < 164 then
                    if dispatch < 158 then
                        if not (dispatch < 155) then
                            dispatch = if dispatch < 156 then
                                if not v12 then 160 else 156
                            else
                                if dispatch < 157 then
                                    if not v19 then 160 else 157
                                else
                                    if v18 then 160 else 158
                        elseif dispatch < 154 then
                            zero = Vector2.new(-((v4 - u1070 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793), -(v5 - u1071))
                            dispatch = if zero then 155 else 154
                        else
                            zero = Vector2.zero
                            dispatch = 155
                        end
                    elseif dispatch < 161 then
                        if dispatch < 159 then
                            dispatch = if v20 then 160 else 159
                        elseif dispatch < 160 then
                            zero_2 = GunFeel.recoilStep(zero, a1)
                            dispatch = if zero_2 then 161 else 160
                        else
                            zero_2 = Vector2.zero
                            dispatch = 161
                        end
                    elseif dispatch < 162 then
                        dispatch = if zero_2.X ~= 0 then 163 else 162
                    elseif dispatch < 163 then
                        dispatch = if zero_2.Y == 0 then 164 else 163
                    else
                        CFrame_3 = CurrentCamera_2.CFrame
                        v8 = (math.clamp(v5 - zero_2.Y, -1.39, 1.39)) - v5
                        CurrentCamera_2.CFrame = (CFrame.new(CFrame_3.Position))
                            * CFrame.Angles(0, -zero_2.X, 0)
                            * CFrame_3.Rotation
                            * CFrame.Angles(v8, 0, 0)
                        LookVector_2 = CurrentCamera_2.CFrame.LookVector
                        v4 = (math.atan2(-LookVector_2.X, -LookVector_2.Z))
                        v5 = math.asin((math.clamp(LookVector_2.Y, -1, 1)))
                        dispatch = 164
                    end
                elseif dispatch < 169 then
                    dispatch = if dispatch < 166 then
                        if dispatch < 165 then
                            if not v12 then 179 else 165
                        else
                            if not v19 then 179 else 166
                    else
                        if dispatch < 167 then
                            if v18 then 179 else 167
                        else
                            if dispatch < 168 then if v20 then 179 else 168 else if v22 then 170 else 169
                elseif dispatch < 172 then
                    dispatch = if dispatch < 170 then
                        if not RR_Pad.active() then 179 else 170
                    else
                        if dispatch < 171 then
                            if LocalPlayer:GetAttribute("RRMenuOpen") then 179 else 171
                        else
                            if LocalPlayer:GetAttribute("RRCityMapOpen") then 179 else 172
                elseif dispatch < 173 then
                    step = AimAssist.step
                    v10 = u548
                    v11 = u553
                    v14 = -zero.X
                    v15 = -zero.Y
                    v16 = true
                    dispatch = if zero_2.X ~= 0 then 176 else 173
                elseif dispatch < 174 then
                    dispatch = if zero_2.Y ~= 0 then 175 else 174
                else
                    v16 = false
                    dispatch = 176
                end
            elseif dispatch < 263 then
                if dispatch < 219 then
                    if dispatch < 197 then
                        if dispatch < 186 then
                            if dispatch < 180 then
                                if dispatch < 177 then
                                    if dispatch < 176 then
                                        v16 = true
                                        dispatch = 176
                                    else
                                        v7, v8 = step(a1, CurrentCamera_2, v10, v11, v1, v14, v15, v16)
                                        dispatch = if v7 ~= 0 then 178 else 177
                                    end
                                elseif dispatch < 178 then
                                    dispatch = if v8 == 0 then 180 else 178
                                else
                                    if dispatch < 179 then
                                        CFrame_4 = CurrentCamera_2.CFrame
                                        v10 = (math.clamp(v5 + v8, -1.39, 1.39)) - v5
                                        CurrentCamera_2.CFrame = (CFrame.new(CFrame_4.Position))
                                            * CFrame.Angles(0, v7, 0)
                                            * CFrame_4.Rotation
                                            * CFrame.Angles(v10, 0, 0)
                                        LookVector_3 = CurrentCamera_2.CFrame.LookVector
                                        v4 = (math.atan2(-LookVector_3.X, -LookVector_3.Z))
                                        v5 = math.asin((math.clamp(LookVector_3.Y, -1, 1)))
                                    else
                                        AimAssist.reset()
                                    end

                                    dispatch = 180
                                end
                            elseif not (dispatch < 183) then
                                dispatch = if dispatch < 184 then
                                    if v20 then 191 else 184
                                else
                                    if dispatch < 185 then
                                        if not gui then 191 else 185
                                    else
                                        if u587 then 191 else 186
                            elseif dispatch < 181 then
                                u584 = false
                                u585 = false
                                dispatch = if not v12 then 191 else 181
                            else
                                dispatch = if dispatch < 182 then
                                    if not v19 then 191 else 182
                                else
                                    if v18 then 191 else 183
                            end
                        elseif dispatch < 191 then
                            if dispatch < 188 then
                                dispatch = if dispatch < 187 then
                                    if u548:GetAttribute("RRCargo") then 191 else 187
                                else
                                    if not Roles.canUseWeapons(LocalPlayer) then 191 else 188
                            elseif dispatch < 189 then
                                dispatch = if LocalPlayer:GetAttribute("RRMenuOpen") then 191 else 189
                            elseif dispatch < 190 then
                                dispatch = if LocalPlayer:GetAttribute("RRCityMapOpen") then 191 else 190
                            else
                                v7, v8 = AimAssist.autoFire(a1, CurrentCamera_2, u548, u553, v1)
                                u584 = v7
                                u585 = v8
                                dispatch = 192
                            end
                        elseif not (dispatch < 194) then
                            dispatch = if dispatch < 195 then
                                if not u585 then 200 else 195
                            else
                                if dispatch < 196 then
                                    if not v19 then 200 else 196
                                else
                                    if v18 then 200 else 197
                        elseif dispatch < 192 then
                            AimAssist.autoReset()

                            dispatch = 192
                        elseif dispatch < 193 then
                            u1070 = v4
                            u1071 = v5
                            dispatch = if firing then 195 else 193
                        else
                            dispatch = if u584 then 195 else 194
                        end
                    elseif dispatch < 208 then
                        if dispatch < 202 then
                            if dispatch < 199 then
                                dispatch = if dispatch < 198 then
                                    if v20 then 200 else 198
                                else
                                    if u548:GetAttribute("RRCargo") then 200 else 199
                            elseif dispatch < 200 then
                                v6 = Roles.canUseWeapons(LocalPlayer)
                                dispatch = if v6 then 201 else 200
                            elseif dispatch < 201 then
                                v6 = false
                                dispatch = 201
                            else
                                dispatch = if u548:GetAttribute("RRShotInput") == true then 203 else 202
                            end
                        elseif dispatch < 205 then
                            if dispatch < 203 then
                                v7 = false
                                dispatch = 204
                            elseif dispatch < 204 then
                                v7 = true
                                dispatch = 204
                            else
                                dispatch = if v7 == v6 then 206 else 205
                            end
                        elseif dispatch < 206 then
                            u548:SetAttribute("RRShotInput", v6 or nil)

                            dispatch = 206
                        elseif dispatch < 207 then
                            intent = u499.intent
                            dispatch = if not intent then 212 else 207
                        else
                            dispatch = if intent ~= u553 then 211 else 208
                        end
                    elseif dispatch < 213 then
                        if dispatch < 210 then
                            dispatch = if dispatch < 209 then
                                if not v19 then 211 else 209
                            else
                                if v18 then 211 else 210
                        elseif dispatch < 211 then
                            dispatch = if not v20 then 212 else 211
                        elseif dispatch < 212 then
                            intent = nil
                            u499.intent = nil
                            dispatch = 212
                        else
                            dispatch = if not intent then 215 else 213
                        end
                    elseif dispatch < 216 then
                        if dispatch < 214 then
                            dispatch = if u499.locked(u548, v21) then 215 else 214
                        elseif dispatch < 215 then
                            intent = nil
                            u499.intent = nil

                            reload()

                            dispatch = 215
                        else
                            v5 = u587
                            dispatch = if v5 then 219 else 216
                        end
                    elseif dispatch < 217 then
                        dispatch = if intent ~= nil then 218 else 217
                    else
                        v5 = not (dispatch < 218)
                        dispatch = 219
                    end
                elseif dispatch < 241 then
                    if dispatch < 230 then
                        if dispatch < 224 then
                            if dispatch < 221 then
                                if dispatch < 220 then
                                    dispatch = if u548:GetAttribute("RRReloading") == true then 221 else 220
                                else
                                    v7 = false
                                    dispatch = 222
                                end
                            elseif dispatch < 222 then
                                v7 = true
                                dispatch = 222
                            elseif dispatch < 223 then
                                dispatch = if v7 == v5 then 224 else 223
                            else
                                u548:SetAttribute("RRReloading", v5 or nil)

                                dispatch = 224
                            end
                        elseif dispatch < 227 then
                            if dispatch < 225 then
                                v7, v8 = GunFeel.kickStep(a1)
                                dispatch = if not u1014.mode then 231 else 225
                            else
                                dispatch = if dispatch < 226 then
                                    if v18 then 231 else 226
                                else
                                    if v20 then 231 else 227
                            end
                        elseif dispatch < 228 then
                            CAM = GunFeel.CAM
                            fov = CAM.fov
                            dispatch = if not v12 then 229 else 228
                        elseif dispatch < 229 then
                            aimFov = v1.aimFov
                            dispatch = if aimFov then 230 else 229
                        else
                            aimFov = CAM.fov
                            dispatch = 230
                        end
                    elseif dispatch < 235 then
                        if dispatch < 232 then
                            if dispatch < 231 then
                                v2 = fov + (aimFov - CAM.fov) * u597
                                u1051 = v2 + (CAM.sprintFov - v2) * u599
                                dispatch = 240
                            else
                                v9 = u1051
                                dispatch = if not u581 then 238 else 232
                            end
                        elseif dispatch < 233 then
                            v15 = 52
                            dispatch = if not v12 then 236 else 233
                        elseif dispatch < 234 then
                            dispatch = if not _G.RRAimMode then 235 else 234
                        else
                            aimFov_2 = _G.RRAimMode.fov(v1)
                            dispatch = if aimFov_2 then 237 else 235
                        end
                    elseif dispatch < 238 then
                        if dispatch < 236 then
                            aimFov_2 = v1.aimFov
                            dispatch = if aimFov_2 then 237 else 236
                        elseif dispatch < 237 then
                            aimFov_2 = 55
                            dispatch = 237
                        else
                            v13 = v15 * aimFov_2 / 55
                            dispatch = if v13 then 239 else 238
                        end
                    elseif dispatch < 239 then
                        v13 = 70
                        dispatch = 239
                    elseif dispatch < 240 then
                        u1051 = v9 + (v13 - u1051) * math.min(1, 14 * a1)
                        dispatch = 240
                    else
                        CurrentCamera_2.FieldOfView = u1051 + v7
                        look = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).look
                        v11 = u1051
                        dispatch = if not u1014.mode then 242 else 241
                    end
                elseif dispatch < 252 then
                    if dispatch < 246 then
                        if dispatch < 243 then
                            if dispatch < 242 then
                                fov_2 = GunFeel.CAM.fov
                                dispatch = if fov_2 then 243 else 242
                            else
                                fov_2 = 70
                                dispatch = 243
                            end
                        elseif dispatch < 244 then
                            v10 = v11 / fov_2
                            dispatch = if not v12 then 245 else 244
                        elseif dispatch < 245 then
                            v11 = u596
                            dispatch = if v11 then 246 else 245
                        else
                            v11 = 0
                            dispatch = 246
                        end
                    elseif dispatch < 249 then
                        if dispatch < 247 then
                            look(v10, v11)

                            v7 = LocalPlayer:GetAttribute("RRMenuOpen")
                            dispatch = if v7 then 248 else 247
                        elseif dispatch < 248 then
                            v7 = LocalPlayer:GetAttribute("RRCityMapOpen")
                            dispatch = 248
                        else
                            dispatch = if u548:GetAttribute("RRState") == "Surrender" then 250 else 249
                        end
                    elseif dispatch < 250 then
                        v23 = false
                        dispatch = 251
                    elseif dispatch < 251 then
                        v23 = true
                        dispatch = 251
                    else
                        v9 = v19
                        dispatch = if not v9 then 257 else 252
                    end
                elseif dispatch < 257 then
                    if dispatch < 254 then
                        if dispatch < 253 then
                            v9 = not v18
                            dispatch = if not v9 then 257 else 253
                        else
                            dispatch = if not v20 then 255 else 254
                        end
                    elseif dispatch < 255 then
                        v9 = v23
                        dispatch = if not v9 then 257 else 255
                    elseif dispatch < 256 then
                        v9 = not v7
                        dispatch = if not v9 then 257 else 256
                    else
                        v9 = not v22
                        dispatch = 257
                    end
                elseif dispatch < 260 then
                    if dispatch < 258 then
                        dispatch = if v9 == u1066 then 262 else 258
                    elseif dispatch < 259 then
                        u1066 = v9
                        v10 = UserInputService
                        dispatch = if not v9 then 260 else 259
                    else
                        LockCenter = Enum.MouseBehavior.LockCenter
                        dispatch = if LockCenter then 261 else 260
                    end
                elseif dispatch < 261 then
                    LockCenter = Enum.MouseBehavior.Default
                    dispatch = 261
                elseif dispatch < 262 then
                    v10.MouseBehavior = LockCenter
                    dispatch = 262
                else
                    dispatch = if not v9 then 264 else 263
                end
            elseif dispatch < 307 then
                if dispatch < 285 then
                    if dispatch < 274 then
                        if dispatch < 268 then
                            if dispatch < 265 then
                                if dispatch < 264 then
                                    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                                    dispatch = 264
                                else
                                    dispatch = if UserInputService.MouseIconEnabled ~= v9 then 266 else 265
                                end
                            elseif dispatch < 266 then
                                UserInputService.MouseIconEnabled = not v9
                                dispatch = 266
                            elseif dispatch < 267 then
                                dispatch = if v8 == 0 then 268 else 267
                            else
                                v9 = math.rad(v8)
                                CurrentCamera_2.CFrame = CurrentCamera_2.CFrame
                                    * CFrame.Angles(0, 0, v9)
                                u593 = v9
                                dispatch = 268
                            end
                        elseif dispatch < 271 then
                            if dispatch < 269 then
                                dispatch = if not u550 then 270 else 269
                            elseif dispatch < 270 then
                                AssemblyLinearVelocity_2 = u550.AssemblyLinearVelocity
                                dispatch = if AssemblyLinearVelocity_2 then 271 else 270
                            else
                                AssemblyLinearVelocity_2 = Vector3.new(0, 0, 0)
                                dispatch = 271
                            end
                        elseif dispatch < 272 then
                            dispatch = if 0.1
                                < Vector2.new(AssemblyLinearVelocity_2.X, AssemblyLinearVelocity_2.Z).Magnitude then
                                273
                            else
                                272
                        else
                            v7 = not (dispatch < 273)
                            dispatch = 274
                        end
                    elseif dispatch < 279 then
                        if dispatch < 276 then
                            if dispatch < 275 then
                                dispatch = if u549.FloorMaterial == Enum.Material.Air then
                                    276
                                else
                                    275
                            else
                                v8 = false
                                dispatch = 277
                            end
                        elseif dispatch < 277 then
                            v8 = true
                            dispatch = 277
                        elseif dispatch < 278 then
                            v10 = 0
                            v11 = 0
                            dispatch = if not v12 then 285 else 278
                        else
                            spreadStep = GunFeel.spreadStep
                            v15 = {}
                            dispatch = if u596 >= 1 then 280 else 279
                        end
                    elseif dispatch < 282 then
                        if dispatch < 280 then
                            v16 = false
                            dispatch = 281
                        elseif dispatch < 281 then
                            v16 = true
                            dispatch = 281
                        else
                            v15.aimed = v16
                            v15.moving = v7
                            dispatch = if u548:GetAttribute("RRCrouch") == true then 283 else 282
                        end
                    elseif dispatch < 283 then
                        v16 = false
                        dispatch = 284
                    elseif dispatch < 284 then
                        v16 = true
                        dispatch = 284
                    else
                        v15.crouch = v16
                        v15.air = v8

                        spreadStep(a1, v15)

                        v13, v14 = GunFeel.crosshairStep(
                            a1,
                            {moving = v7, air = v8, aim = u596}
                        )
                        v10 = v13
                        v11 = v14
                        dispatch = 285
                    end
                elseif dispatch < 296 then
                    if dispatch < 290 then
                        if dispatch < 287 then
                            if dispatch < 286 then
                                v13, v14 = GunFeel.pointStep(a1)
                                set = Hud.set
                                v16 = "crosshair"
                                v17 = v19
                                dispatch = if not v17 then 291 else 286
                            else
                                v17 = not v18
                                dispatch = if not v17 then 291 else 287
                            end
                        elseif dispatch < 288 then
                            v17 = not v20
                            dispatch = if not v17 then 291 else 288
                        elseif dispatch < 289 then
                            RRAimMode = _G.RRAimMode
                            dispatch = if not RRAimMode then 290 else 289
                        else
                            RRAimMode = _G.RRAimMode.marker()
                            dispatch = 290
                        end
                    elseif dispatch < 293 then
                        if dispatch < 291 then
                            v17 = not RRAimMode
                            dispatch = 291
                        elseif dispatch < 292 then
                            set(v16, v17)
                            Hud.set("gun", v12)
                            Hud.set("disp", v10)
                            Hud.set("aimType", v11)
                            Hud.set("dotX", v13)
                            Hud.set("dotY", v14)

                            set_2 = Hud.set
                            v17 = u587
                            dispatch = if v17 then 296 else 292
                        else
                            v17 = true
                            dispatch = if u599 > 0.5 then 296 else 293
                        end
                    elseif dispatch < 294 then
                        dispatch = if v21 - u595 < (v1.take or 0) then 295 else 294
                    else
                        v17 = not (dispatch < 295)
                        dispatch = 296
                    end
                elseif dispatch < 301 then
                    if dispatch < 298 then
                        if dispatch < 297 then
                            set_2("linesHidden", v17)

                            set_3 = Hud.set
                            v16 = "ammoFrac"
                            dispatch = if not v12 then 298 else 297
                        else
                            v17 = u573[u553] / v1.mag
                            dispatch = if v17 then 299 else 298
                        end
                    elseif dispatch < 299 then
                        v17 = 0
                        dispatch = 299
                    elseif dispatch < 300 then
                        set_3(v16, v17)

                        dispatch = if not (0 < u549.MaxHealth) then 301 else 300
                    else
                        v14 = u549.Health / u549.MaxHealth
                        dispatch = if v14 then 302 else 301
                    end
                elseif dispatch < 304 then
                    if dispatch < 302 then
                        v14 = 0
                        dispatch = 302
                    elseif dispatch < 303 then
                        dispatch = if u548:GetAttribute("RRState") ~= "Knocked" then 304 else 303
                    else
                        v14 = math.clamp(((u548:GetAttribute("KnockEnd") or 0) - workspace:GetServerTimeNow()) / 30, 0, 1)
                        dispatch = 304
                    end
                elseif dispatch < 305 then
                    Hud.set("hp", v14)
                    Hud.set("showHealth", v19)

                    setReload = Hud.setReload
                    dispatch = if not u565 then 306 else 305
                elseif dispatch < 306 then
                    v16 = tostring(u565 + 1)
                    dispatch = if v16 then 307 else 306
                else
                    v16 = nil
                    dispatch = 307
                end
            elseif dispatch < 329 then
                if dispatch < 318 then
                    if dispatch < 312 then
                        if dispatch < 309 then
                            if dispatch < 308 then
                                dispatch = if not u587 then 309 else 308
                            else
                                v17 = (v21 - u594) / v1.reloadTime
                                dispatch = if v17 then 310 else 309
                            end
                        elseif dispatch < 310 then
                            v17 = nil
                            dispatch = 310
                        elseif dispatch < 311 then
                            setReload(v16, v17)

                            dispatch = if not u552.Fists then 316 else 311
                        else
                            dispatch = if not u552.Fists.guard then 316 else 312
                        end
                    elseif dispatch < 315 then
                        if dispatch < 313 then
                            dispatch = if not u552.Fists.guard.IsPlaying then 316 else 313
                        elseif dispatch < 314 then
                            guard = u552.Fists.guard
                            dispatch = if not guard then 316 else 314
                        else
                            dispatch = if not guard.IsPlaying then 316 else 315
                        end
                    elseif dispatch < 316 then
                        guard:Stop(0.1)

                        dispatch = 316
                    else
                        dispatch = if dispatch < 317 then
                            if not u600 then 322 else 317
                        else
                            if firing then 322 else 318
                    end
                elseif not (dispatch < 323) then
                    dispatch = if dispatch < 326 then
                        if dispatch < 324 then
                            if not v19 then 333 else 324
                        else
                            if dispatch < 325 then if v18 then 333 else 325 else if v20 then 333 else 326
                    else
                        if dispatch < 327 then
                            if firing then 328 else 327
                        else
                            if dispatch < 328 then
                                if not u584 then 330 else 328
                            else
                                if v1.mode ~= "auto" then 330 else 329
                elseif dispatch < 320 then
                    dispatch = if dispatch < 319 then
                        if u584 then 322 else 319
                    else
                        if u603 then 322 else 320
                elseif dispatch < 321 then
                    dispatch = if not (u602 <= v21) then 322 else 321
                elseif dispatch < 322 then
                    u600 = false
                    dispatch = 322
                else
                    dispatch = if not v12 then 333 else 323
                end
            elseif dispatch < 340 then
                if dispatch < 334 then
                    if dispatch < 331 then
                        if dispatch < 330 then
                            fire()

                            dispatch = 334
                        else
                            dispatch = if u603 then 332 else 331
                        end
                    elseif dispatch < 332 then
                        dispatch = if not u585 then 334 else 332
                    else
                        if dispatch < 333 then
                            fire()
                        else
                            u603 = false
                        end

                        dispatch = 334
                    end
                elseif dispatch < 337 then
                    if dispatch < 335 then
                        dispatch = if not (0.15 < v21 - u1067) then 350 else 335
                    elseif dispatch < 336 then
                        u1067 = v21
                        v14 = nil
                        Unit = nil
                        Origin = nil
                        dispatch = if not v12 then 345 else 336
                    else
                        dispatch = if not v19 then 345 else 337
                    end
                elseif dispatch < 338 then
                    dispatch = if v18 then 345 else 338
                elseif dispatch < 339 then
                    dispatch = if v20 then 345 else 339
                else
                    u722.FilterDescendantsInstances = {u548, Folder}
                    CurrentCamera_3 = workspace.CurrentCamera
                    ViewportSize = CurrentCamera_3.ViewportSize
                    v13 = CurrentCamera_3:ViewportPointToRay(ViewportSize.X / 2, ViewportSize.Y / 2)
                    Unit = v13.Direction.Unit
                    Origin = v13.Origin
                    v8 = workspace:Raycast(v13.Origin, v13.Direction * 60, u722)
                    v13 = v8
                    dispatch = if not v13 then 341 else 340
                end
            elseif dispatch < 345 then
                if dispatch < 342 then
                    if dispatch < 341 then
                        v13 = v8.Instance:FindFirstAncestorWhichIsA("Model")
                        dispatch = 341
                    else
                        dispatch = if not v13 then 344 else 342
                    end
                elseif dispatch < 343 then
                    dispatch = if v13:GetAttribute("RRKind") then 344 else 343
                elseif dispatch < 344 then
                    v13 = v13:FindFirstAncestorWhichIsA("Model")
                    dispatch = 341
                else
                    v14 = v13
                    dispatch = 345
                end
            elseif dispatch < 348 then
                dispatch = if dispatch < 346 then
                    if v14 ~= u1068 then 349 else 346
                else
                    if dispatch < 347 then if v14 then 348 else 347 else if not Unit then 350 else 348
            elseif dispatch < 349 then
                dispatch = if not (0.3 < v21 - u1069) then 350 else 349
            else
                if not (dispatch < 350) then
                    return
                end

                u1068 = v14
                u1069 = v21

                Combat:FireServer("aim", v14, Unit, Origin)

                dispatch = 350
            end
        end
    end
)

local u1171 = {}
v8.Heartbeat:Connect(function() -- Line: 1200; upvalues: u1171 (val), casing (val)
    local shooter, v1
    local v2 = os.clock()
    local v3 = nil
    local v4 = nil

    for i, j in u1171, v3, v4 do
        v1 = v2 - j.t

        if 60 / j.w.rpm * 2 + 0.04 < v1 then
            u1171[i] = nil
            shooter = j.shooter and j.shooter:FindFirstChild("HumanoidRootPart")

            if shooter then
                casing(j.w, shooter.Position, j.shooter)
            end
        end
    end
end)

local u1181 = setmetatable(
    {},
    {__mode = "k"}
)
Combat.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 1212
    -- upvalues: LocalPlayer (val), u1309 (val), gunRoot (val), shotEffects (val), Config (val), u1181 (val)
    -- upvalues: GunFeel (val), Sfx (val), u1171 (val), casing (val), whizz (val), Hud (val), u607 (val)
    local v1

    if a1 ~= "shot" then
        if a1 == "hit" then
            if a5 == "punch" then
                Sfx.at("melee_body", a4)
            elseif a5 == "car" then
                Sfx.at("car_hit_body", a4)
            end

            if a6 == LocalPlayer then
                GunFeel.popup(a4, a3, a5 == "head", a8 == true, Hud.font)

                if a5 ~= "car" then
                    local hit = Hud.hit
                    v1 = a9 == true

                    hit(a5, a8 == true, v1, GunFeel.fakeSpread())
                end

                if a5 == "head" then
                    Sfx.ui("hit_head")
                elseif a5 == "body" then
                    Sfx.ui("hit_body")
                end

                if a9 == true and typeof(a2) == "Instance" and not u607[a2] then
                    u607[a2] = true
                    Hud.kill()

                    task.delay(
                        4,
                        function() -- Line: 1252; upvalues: u607 (upval), a2 (val)
                            u607[a2] = nil
                        end
                    )
                end

                task.delay(
                    0.15,
                    function() -- Line: 1254; upvalues: a2 (val), u607 (upval), Hud (upval)
                        if typeof(a2) == "Instance" and a2.Parent and not u607[a2] then
                            local Attribute = a2:GetAttribute("RRState")
                            local Humanoid = a2:FindFirstChildOfClass("Humanoid")

                            if Attribute == "Knocked"
                                or Attribute == "Dead"
                                or Attribute == "KO"
                                or Humanoid and Humanoid.Health <= 0 then
                                u607[a2] = true
                                Hud.kill()

                                task.delay(
                                    4,
                                    function() -- Line: 1261; upvalues: u607 (upval), a2 (upval)
                                        u607[a2] = nil
                                    end
                                )
                            end
                        end
                    end
                )
            end

            if a2 == LocalPlayer.Character then
                Hud.damage(a3, a7)
            end
        end

        return
    end

    if a2 ~= LocalPlayer then
        local v2, v3, v4
        local Character = if typeof(a2) ~= "Instance" then
            nil
        else
            a2:IsA("Player") and a2.Character or a2:IsA("Model") and a2 or nil

        if not Character then
            v2 = a4
        else
            v3 = u1309[Character]
            v2 = (if not v3 then
                nil
            else
                if v3.hand.Parent then (gunRoot(Character, v3)) * v3.w.muzzle else nil)
                or a4
        end

        v3 = not (type(a5) ~= "table") and a5 or {a5}
        local v5 = nil
        local v6 = nil

        for i, j in v3, v5, v6 do
            v4 = i > 1
            shotEffects(Character, v2, j, nil, nil, nil, v4)
        end

        v1 = Config[a3]

        if v1 and v1.rr and Character then
            v5 = u1181[Character]
            v6 = v5 and os.clock() - v5.t < v1.rr.cd * 1.6 and v5.i + 1
                or 0
            u1181[Character] = {t = os.clock(), i = v6}

            GunFeel.bodyKick(Character, v1, v6)
        end

        if v1 and v1.sfx and typeof(v2) == "Vector3" then
            Sfx.shot(v1, v2, 1, 0.97 + math.random() * 0.06)

            if v1.mode == "auto" then
                v5 = u1171[a2]
                local v7 = {w = v1, t = os.clock(), pos = v2, shooter = Character}
                v7.n = (v5 and not (v5.w ~= v1) and v5.n or 0) + 1
                u1171[a2] = v7
            elseif Character and Character:FindFirstChild("HumanoidRootPart") then
                casing(v1, Character.HumanoidRootPart.Position, Character)
            end

            if typeof(v3[1]) == "Vector3" then
                whizz(v2, v3[1])
            end
        end
    end
end)