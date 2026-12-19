-- Instance: Players.NebulaHub_041.PlayerScripts.InteractFxClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.InteractFxClient
-- Decompile time: 13.94 ms

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Folder = Instance.new("Folder")
Folder.Name = "RRInteractFx"
Folder.Parent = workspace
local u26 = Random.new()

local function now() -- Line: 22
    return workspace:GetServerTimeNow()
end

local function fresh(a1) -- Line: 23
    return a1 and workspace:GetServerTimeNow() - a1 < 3
end

local Sfx = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushWeapons")):WaitForChild("Sfx"))
local u44 = {
    ["rbxasset://sounds/glassbreak.wav"] = "glass_break_medium",
    ["rbxasset://sounds/hit.wav"] = "box_break",
    ["rbxasset://sounds/snap.wav"] = "melee_metal",
}

local function sound(a1, a2, a3, a4) -- Line: 31; upvalues: u44 (val), Sfx (val), Debris (val)
    if u44[a1] then
        Sfx.at(u44[a1], a2, (a3 or 0.8) * 1.25)

        if a1 == "rbxasset://sounds/glassbreak.wav" then
            Sfx.at("melee_glass", a2, 1)
        end

        return
    end

    local Attachment = Instance.new("Attachment")
    Attachment.WorldPosition = a2
    Attachment.Parent = workspace.Terrain
    local Sound = Instance.new("Sound")
    Sound.SoundId = a1
    Sound.Volume = a3 or 0.8
    Sound.PlaybackSpeed = a4 or 1
    Sound.RollOffMode = Enum.RollOffMode.InverseTapered
    Sound.RollOffMinDistance = 8
    Sound.RollOffMaxDistance = 160
    Sound.Parent = Attachment

    Sound:Play()
    Debris:AddItem(Attachment, 4)
end

local function burst(a1, a2, a3, a4, a5, a6, a7) -- Line: 47; upvalues: Debris (val)
    local Attachment = Instance.new("Attachment")
    Attachment.WorldPosition = a1
    Attachment.Parent = workspace.Terrain
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Texture = a2
    ParticleEmitter.Color = ColorSequence.new(a3)
    ParticleEmitter.LightEmission = if a2 ~= "rbxasset://textures/particles/sparkles_main.dds" then 0 else 1
    ParticleEmitter.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, a7 or 0.25), (NumberSequenceKeypoint.new(1, 0))})
    ParticleEmitter.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), (NumberSequenceKeypoint.new(1, 1))})
    ParticleEmitter.Lifetime = NumberRange.new(a6 or 0.5, (a6 or 0.5) * 1.6)
    ParticleEmitter.Speed = NumberRange.new(a5 or 12, (a5 or 12) * 1.8)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Acceleration = Vector3.new(0, if a2 ~= "rbxasset://textures/particles/sparkles_main.dds" then 2 else -40, 0)
    ParticleEmitter.Enabled = false
    ParticleEmitter.Parent = Attachment

    ParticleEmitter:Emit(a4 or 24)
    Debris:AddItem(Attachment, (a6 or 0.5) * 2 + 0.5)
end

local u51 = RaycastParams.new()
u51.FilterType = Enum.RaycastFilterType.Exclude
u51.RespectCanCollide = true
local u54 = {}

local function pieces(a1, a2, a3, a4, a5, a6, a7) -- Line: 71; upvalues: u51 (val), u26 (val), Folder (val), u54 (val)
    local v1, v2, v3
    local v4 = math.min(a2.X, a2.Y, a2.Z)
    local RightVector = not (a2.X ~= v4) and a1.RightVector
        or not (a2.Y ~= v4) and a1.UpVector or a1.LookVector
    v4 = workspace:Raycast(a1.Position, Vector3.new(0, -60, 0), u51)
    local Y_2 = v4 and v4.Position.Y or a1.Position.Y - a2.Y / 2

    for i = 1, a6 do
        v4 = Instance.new("Part")
        v4.Anchored = true
        v4.CanCollide = false
        v4.CanQuery = false
        v4.CanTouch = false
        v4.CastShadow = false
        v4.Material = a5
        v4.Color = a4
        v4.Transparency = if a5 ~= Enum.Material.Glass then 0 else 0.4
        v1 = u26:NextNumber(0.12, 0.45)
        v2 = u26:NextNumber(0.12, 0.45)
        v3 = not (a5 ~= Enum.Material.Glass) and Vector3.new(v1, v2, 0.04)
            or Vector3.new(v1, v2, (u26:NextNumber(0.06, 0.18)))
        v4.Size = v3
        v1 = a1:PointToWorldSpace((Vector3.new((u26:NextNumber(-0.5, 0.5)) * a2.X, (u26:NextNumber(-0.5, 0.5)) * a2.Y, (u26:NextNumber(-0.5, 0.5)) * a2.Z)))

        if a3 then
            v1 = v1:Lerp(a3, 0.45)
        end

        v4.CFrame = (CFrame.new(v1))
            * CFrame.Angles(u26:NextNumber(0, 6.28), u26:NextNumber(0, 6.28), u26:NextNumber(0, 6.28))
        v4.Parent = Folder

        table.insert(
            u54,
            {
                rest = false,
                p = v4,
                v = (a7 or (u26:NextNumber()) < 0.5 and RightVector or -RightVector)
                    * u26:NextNumber(4, 13)
                    + Vector3.new(u26:NextNumber(-4, 4), u26:NextNumber(1, 7), (u26:NextNumber(-4, 4))),
                w = Vector3.new(u26:NextNumber(-9, 9), u26:NextNumber(-9, 9), (u26:NextNumber(-9, 9))),
                floor = Y_2 + v4.Size.Z / 2 + 0.02,
                t = os.clock(),
            }
        )
    end
end

RunService.Heartbeat:Connect(function(a1) -- Line: 94; upvalues: u54 (val), u26 (val)
    local v1, v2, v3

    if #u54 == 0 then
        return
    end

    local v4 = os.clock()
    local v5 = a1

    for i = #u54, 1, -1 do
        v1 = u54[i]
        v2 = v4 - v1.t

        if v2 > 4 then
            v1.p:Destroy()
            table.remove(u54, i)
        elseif v1.p.Parent then
            if not v1.rest then
                v1.v = v1.v - Vector3.new(0, workspace.Gravity * 0.6 * v5, 0)
                v3 = v1.p.Position + v1.v * v5

                if not (v3.Y <= v1.floor) then
                    v1.p.CFrame = (CFrame.new(v3)) * (v1.p.CFrame - v1.p.Position)
                        * CFrame.Angles(v1.w.X * v5, v1.w.Y * v5, v1.w.Z * v5)
                else
                    v3 = Vector3.new(v3.X, v1.floor, v3.Z)
                    v1.rest = true
                    v1.p.CFrame = (CFrame.new(v3))
                        * CFrame.Angles(1.5707963267948966, u26:NextNumber(0, 6.28), 0)
                end
            end

            if v2 > 2.5 then
                v1.p.Transparency = math.min(1, v1.p.Transparency + v5 * 0.8)
            end
        else
            v1.p:Destroy()
            table.remove(u54, i)
        end
    end
end)

local u61 = {}
u61.glass = {
    Color3.fromRGB(196, 222, 230),
    Enum.Material.Glass,
    16,
    "rbxasset://sounds/glassbreak.wav",
}
u61.fridge = {
    Color3.fromRGB(196, 222, 230),
    Enum.Material.Glass,
    14,
    "rbxasset://sounds/glassbreak.wav",
}
u61.food = {
    Color3.fromRGB(196, 222, 230),
    Enum.Material.Glass,
    12,
    "rbxasset://sounds/glassbreak.wav",
}
u61.monitor = {
    Color3.fromRGB(30, 32, 36),
    Enum.Material.Glass,
    8,
    "rbxasset://sounds/glassbreak.wav",
}
u61.vase = {
    Color3.fromRGB(214, 206, 186),
    Enum.Material.SmoothPlastic,
    14,
    "rbxasset://sounds/glassbreak.wav",
}
u61.box = {
    Color3.fromRGB(166, 126, 82),
    Enum.Material.Cardboard,
    9,
    "rbxasset://sounds/hit.wav",
}
u61.sign = {
    Color3.fromRGB(150, 150, 150),
    Enum.Material.Metal,
    0,
    "rbxasset://sounds/hit.wav",
}
u61.cone = {
    Color3.fromRGB(235, 110, 40),
    Enum.Material.Plastic,
    0,
    "rbxasset://sounds/snap.wav",
}

local function boxOf(a1) -- Line: 130
    if a1:IsA("BasePart") then
        return a1.CFrame, a1.Size
    end

    return a1:GetBoundingBox()
end

local function onBroken(a1, a2) -- Line: 134; upvalues: u61 (val), pieces (val), burst (val), sound (val)
    (a1:GetAttributeChangedSignal("RRBroken")):Connect(function()
        -- Line: 135
        -- upvalues: a1 (val), u61 (upval), a2 (val), pieces (upval), burst (upval), sound (upval)
        local CFrame_2, Size, v1
        local Attribute = a1:GetAttribute("RRBroken")

        if not (Attribute and workspace:GetServerTimeNow() - Attribute < 3) then
            return
        end

        local glass = u61[a2] or u61.glass

        if not a1:IsA("BasePart") then
            local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
            CFrame_2 = BoundingBox
            Size = BoundingBox_2
        else
            CFrame_2 = a1.CFrame
            Size = a1.Size
        end

        local Attribute_2 = a1:GetAttribute("RRBreakAt")

        if 0 < glass[3] then
            v1 = math.clamp(math.floor(glass[3] * (math.sqrt(Size.Magnitude / 6))), 6, 28)
            pieces(CFrame_2, Size, Attribute_2, glass[1], glass[2], v1)
        end

        if a2 == "monitor" then
            burst(Attribute_2 or CFrame_2.Position, "rbxasset://textures/particles/sparkles_main.dds", Color3.fromRGB(255, 196, 90), 26, 14, 0.4, 0.2)
        end

        v1 = sound
        local v2 = glass[4]
        local Position_2 = Attribute_2 or CFrame_2.Position
        local v3 = if a2 ~= "vase" then 1 else 1.25

        v1(v2, Position_2, if a2 ~= "glass" then 0.8 else 1, v3)
    end)
end

local function goalOf(a1, a2) -- Line: 152
    local Attribute = a1:GetAttribute("RRClosedCF")

    if not Attribute then
        return nil
    end

    if not a2 then
        return Attribute
    end

    if a1:GetAttribute("RRMover") == "slide" then
        return Attribute + (a1:GetAttribute("RRSlide") or Vector3.new(0, 0, 0))
    end

    local v1 = a1:GetAttribute("RRHinge")
    local Attribute_2 = a1:GetAttribute("RRAngle")

    if not v1 then
        return Attribute
    end

    return (CFrame.new(v1)) * CFrame.Angles(0, Attribute_2 or 0, 0)
        * CFrame.new(-v1)
        * Attribute
end

local function movers(a1) -- Line: 161
    local v1 = {}

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and j:GetAttribute("RRMover") then
            table.insert(v1, j)
        end
    end

    return v1
end

local u139 = {}

RunService.RenderStepped:Connect(function(a1) -- Line: 252; upvalues: u139 (val)
    local Attribute_2, droop, droop_2, fromAxisAngle, fwd, v1, v2, v3, v4, v5, v6, v7, v8
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local Position = CurrentCamera.CFrame.Position
    local v9 = workspace:GetServerTimeNow()
    local v10 = nil
    local v11 = nil

    for i, j in u139, v10, v11 do
        if not j.head.Parent then
            u139[i] = nil
        elseif not (220 < (j.pivot - Position).Magnitude) then
            v1 = i:GetAttribute("RRBroken") ~= nil or i:GetAttribute("RRCamOff") == true

            if j.lamp then
                v3 = if not v1 then 0 else 1
                j.lamp.Transparency = v3
                j.glow.Enabled = not v1

                if not v1 then
                    j.glow.Brightness = math.sin(v9 * 5 + ((i:GetAttribute("RRCamPhase")) or 0))
                        * 0.5
                        + 0.9
                end
            end

            droop = j.droop or (if not v1 then 0 else 1)
            j.droop = droop
            droop_2 = j.droop
            v4 = (if not v1 then 0 else 1) - j.droop
            v6 = (a1 or 0.016) * 5
            j.droop = droop_2 + v4 * math.min(1, v6)

            if not v1 then
                v8 = i:GetAttribute("RRCamSweep") or 0.6108652381980153
                v2 = i:GetAttribute("RRCamPeriod") or 10
                Attribute_2 = i:GetAttribute("RRCamPhase")
                v5 = 6.283185307179586 * v9 / v2 + (Attribute_2 or 0)
                j.yaw = v8 * math.sin(v5)
            end

            fwd = j.fwd
            v1 = Vector3.new(0, 1, 0):Cross(fwd)
            v2 = CFrame.Angles(0, j.yaw or 0, 0)
            fromAxisAngle = CFrame.fromAxisAngle
            v7 = v2
                * fromAxisAngle(0.01 < v1.Magnitude and v1.Unit or Vector3.new(1, 0, 0), 1.3264502315156905 * j.droop)
            j.head.CFrame = CFrame.new(j.pivot) * v7 * CFrame.new(-j.pivot)
                * j.base

            for k, n in j.extras do
                if n[1].Parent then
                    n[1].CFrame = j.head.CFrame * n[2]
                end
            end

            if j.lamp then
                j.lamp.CFrame = j.head.CFrame * j.lampOff
            end
        end
    end
end)

local function mainPart(a1) -- Line: 289
    local v1 = nil

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and j.Name ~= "Hitbox" then
            if not v1 or v1.Size.Magnitude < j.Size.Magnitude then
                v1 = j
            end
        end
    end

    return v1
end

local function onAtm(a1) -- Line: 361; upvalues: mainPart (val), burst (val), sound (val)
    (a1:GetAttributeChangedSignal("RRSpark")):Connect(function()
        -- Line: 362
        -- upvalues: a1 (val), mainPart (upval), burst (upval), sound (upval)
        local Attribute = a1:GetAttribute("RRSpark")

        if not (Attribute and workspace:GetServerTimeNow() - Attribute < 3) then
            return
        end

        local v1 = mainPart(a1)

        if v1 then
            burst(v1.CFrame:PointToWorldSpace((Vector3.new(0, v1.Size.Y * 0.15, v1.Size.Z / 2))), "rbxasset://textures/particles/sparkles_main.dds", Color3.fromRGB(255, 205, 110), 34, 14, 0.4, 0.2)
            sound("rbxasset://sounds/snap.wav", v1.Position, 0.8, 0.7)
        end
    end)
end

local function each(a1, a2) -- Line: 373; upvalues: CollectionService (val)
    for i, j in CollectionService:GetTagged(a1) do
        task.spawn(a2, j)
    end

    ;(CollectionService:GetInstanceAddedSignal(a1)):Connect(a2)
end

each(
    "RRMovable",
    function(a1) -- Line: 168; upvalues: movers (val), goalOf (val), TweenService (val)
        local v1
        local u3 = movers(a1)
        local u9 = a1:GetAttribute("RROpen") == true

        for i, j in u3 do
            v1 = goalOf(j, u9)

            if v1 then
                j.CFrame = v1
            end
        end

        ;(a1:GetAttributeChangedSignal("RROpen")):Connect(function()
            -- Line: 175
            -- upvalues: a1 (val), u9 (ref), u3 (val), goalOf (upval), TweenService (upval)
            local v1

            if a1:GetAttribute("RROpen") == true == u9 then
                return
            end

            u9 = v1
            local v2 = a1:GetAttribute("RROpenTime") or 0.45
            local v3 = TweenInfo.new(v2, v2 > 1 and Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, v1 and Enum.EasingDirection.Out or Enum.EasingDirection.InOut)

            for i, j in u3 do
                v2 = goalOf(j, v1)

                if v2 and j.Parent then
                    TweenService:Create(
                        j,
                        v3,
                        {CFrame = v2}
                    ):Play()
                end
            end
        end)
    end
)

each(
    "RRCamera",
    function(a1) -- Line: 190; upvalues: u139 (val), burst (val), sound (val)
        local CFrame_2, CFrame_3, extras, v1

        if u139[a1] then
            return
        end

        local u168 = nil
        local v2 = nil

        for i, j in a1:GetDescendants() do
            if j:IsA("BasePart") then
                if j:GetAttribute("RRCamHead") then
                    u168 = j
                elseif j:GetAttribute("RRCamBracket") then
                    v2 = j
                end
            end
        end

        if not u168 then
            return
        end

        local v3 = a1:GetAttribute("RRCamFwd") or Vector3.new(0, 0, -1)
        local v4 = u168.Position - v3 * (u168.Size.Magnitude * 0.3)

        if v2 then
            v4 = v2.Position + v3 * (v2.Size.Magnitude * 0.3)
        end

        local u37 = {head = u168}
        u37.base = u168.CFrame
        u37.pivot = v4
        u37.fwd = v3
        u37.extras = {}

        for k, n in a1:GetDescendants() do
            if n:IsA("BasePart") and n:GetAttribute("RRCamPart") then
                extras = u37.extras
                v1 = {}
                CFrame_2 = u168.CFrame
                CFrame_3 = n.CFrame
                v1[1] = n
                v1[2] = CFrame_2:ToObjectSpace(CFrame_3)

                table.insert(extras, v1)
            end
        end

        u139[a1] = u37
        local Part = Instance.new("Part")
        Part.Name = "RRCamLamp"
        Part.Shape = Enum.PartType.Ball
        Part.Size = Vector3.new(0.11999999731779099, 0.11999999731779099, 0.11999999731779099)
        Part.Material = Enum.Material.Neon
        Part.Color = Color3.fromRGB(255, 30, 30)
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.CastShadow = false
        local PointLight = Instance.new("PointLight")
        PointLight.Color = Color3.fromRGB(255, 40, 40)
        PointLight.Range = 3
        PointLight.Brightness = 1.2
        PointLight.Shadows = false
        PointLight.Parent = Part
        u37.lampOff = u37.base:ToObjectSpace((CFrame.new(u37.base.Position + v3 * (math.max(u168.Size.X, u168.Size.Y, u168.Size.Z) * 0.5 * 0.92) + (Vector3.new(0, math.min(u168.Size.X, u168.Size.Y, u168.Size.Z) * 0.42, 0)))))
        Part.CFrame = u37.base * u37.lampOff
        Part.Parent = a1
        u37.lamp = Part
        u37.glow = PointLight

        local function brokenChanged()
            -- Line: 223
            -- upvalues: a1 (val), burst (upval), u168 (ref), sound (upval), u37 (val)
            local Attribute = a1:GetAttribute("RRBroken")

            if not Attribute then
                if u37.smoke then
                    u37.smoke:Destroy()

                    u37.smoke = nil
                end

                return
            end

            if Attribute and workspace:GetServerTimeNow() - Attribute < 3 then
                burst(u168.Position, "rbxasset://textures/particles/sparkles_main.dds", Color3.fromRGB(255, 200, 100), 40, 16, 0.45, 0.22)
                sound("rbxasset://sounds/snap.wav", u168.Position, 0.9, 0.8)
            end

            if u37.smoke then
                return
            end

            local Attachment = Instance.new("Attachment")
            Attachment.Parent = u168
            local ParticleEmitter = Instance.new("ParticleEmitter")
            ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds"
            ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(60, 60, 60))
            ParticleEmitter.Rate = 3
            ParticleEmitter.Size = NumberSequence.new(0.4, 1.4)
            ParticleEmitter.Transparency = NumberSequence.new(0.5, 1)
            ParticleEmitter.Lifetime = NumberRange.new(1.5, 2.5)
            ParticleEmitter.Speed = NumberRange.new(0.5, 1.2)
            ParticleEmitter.Parent = Attachment
            local ParticleEmitter_2 = Instance.new("ParticleEmitter")
            ParticleEmitter_2.Texture = "rbxasset://textures/particles/sparkles_main.dds"
            ParticleEmitter_2.LightEmission = 1
            ParticleEmitter_2.Color = ColorSequence.new(Color3.fromRGB(255, 210, 120))
            ParticleEmitter_2.Rate = 1.5
            ParticleEmitter_2.Size = NumberSequence.new(0.15, 0)
            ParticleEmitter_2.Lifetime = NumberRange.new(0.2, 0.4)
            ParticleEmitter_2.Speed = NumberRange.new(4, 8)
            ParticleEmitter_2.SpreadAngle = Vector2.new(60, 60)
            ParticleEmitter_2.Acceleration = Vector3.new(0, -30, 0)
            ParticleEmitter_2.Parent = Attachment
            u37.smoke = Attachment
        end

        ;(a1:GetAttributeChangedSignal("RRBroken")):Connect(brokenChanged)
        brokenChanged()

        a1.Destroying:Connect(function() -- Line: 250; upvalues: u139 (upval), a1 (val)
            u139[a1] = nil
        end)
    end
)

each(
    "RRAlarmBell",
    function(a1) -- Line: 296; upvalues: mainPart (val)
        local u3 = mainPart(a1)

        if not u3 then
            return
        end

        local u13 = string.find(a1:GetAttribute("Kit") or "", "Vault") ~= nil
        local u14 = nil
        local u15 = nil
        local u16 = nil

        local function sync() -- Line: 301; upvalues: a1 (val), u16 (ref), u14 (ref), u13 (val), u3 (val), u15 (ref)
            local v1

            if a1:GetAttribute("RRRinging") == true and not u16 then
                u16 = true
                u14 = Instance.new("PointLight")
                local v2 = u14
                local v3 = u13 and Color3.fromRGB(255, 120, 40) or Color3.fromRGB(255, 40, 40)
                v2.Color = v3
                u14.Range = if not u13 then 7 else 12
                u14.Brightness = 0.8
                u14.Shadows = false
                u14.Parent = u3
                u15 = Instance.new("Sound")
                u15.SoundId = "rbxasset://sounds/electronicpingshort.wav"
                u15.Looped = true
                u15.Volume = if not u13 then 0.6 else 0.9
                u15.PlaybackSpeed = if not u13 then 2.2 else 1.2
                u15.RollOffMode = Enum.RollOffMode.InverseTapered
                u15.RollOffMinDistance = 10
                u15.RollOffMaxDistance = 200
                u15.Parent = u3

                u15:Play()

                task.spawn(function() -- Line: 314; upvalues: u16 (upval), u3 (upval), u14 (upval), u13 (upval)
                    local v1 = 0

                    while u16 do
                        if not u3.Parent then
                            break
                        end

                        v1 = v1 + 1

                        if u14 then
                            u14.Enabled = v1 % 2 == 0
                        end

                        task.wait(if not u13 then 0.25 else 0.5)
                    end
                end)

                return
            end

            if not v1 and u16 then
                u16 = false

                if u14 then
                    u14:Destroy()

                    u14 = nil
                end

                if u15 then
                    u15:Destroy()

                    u15 = nil
                end
            end
        end

        ;(a1:GetAttributeChangedSignal("RRRinging")):Connect(sync)
        sync()
    end
)

each(
    "RRGlass",
    function(a1) -- Line: 380; upvalues: u61 (val), pieces (val), burst (val), sound (val)
        local u1 = "glass"
        ;(a1:GetAttributeChangedSignal("RRBroken")):Connect(function()
            -- Line: 135
            -- upvalues: a1 (val), u61 (upval), u1 (val), pieces (upval), burst (upval), sound (upval)
            local CFrame_2, Size, v1
            local Attribute = a1:GetAttribute("RRBroken")

            if not (Attribute and workspace:GetServerTimeNow() - Attribute < 3) then
                return
            end

            local glass = u61[u1] or u61.glass

            if not a1:IsA("BasePart") then
                local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
                CFrame_2 = BoundingBox
                Size = BoundingBox_2
            else
                CFrame_2 = a1.CFrame
                Size = a1.Size
            end

            local Attribute_2 = a1:GetAttribute("RRBreakAt")

            if 0 < glass[3] then
                v1 = math.clamp(math.floor(glass[3] * (math.sqrt(Size.Magnitude / 6))), 6, 28)
                pieces(CFrame_2, Size, Attribute_2, glass[1], glass[2], v1)
            end

            if u1 == "monitor" then
                burst(Attribute_2 or CFrame_2.Position, "rbxasset://textures/particles/sparkles_main.dds", Color3.fromRGB(255, 196, 90), 26, 14, 0.4, 0.2)
            end

            v1 = sound
            local v2 = glass[4]
            local Position_2 = Attribute_2 or CFrame_2.Position
            local v3 = if u1 ~= "vase" then 1 else 1.25

            v1(v2, Position_2, if u1 ~= "glass" then 0.8 else 1, v3)
        end)
    end
)

each(
    "RRBreakable",
    function(a1) -- Line: 381; upvalues: u61 (val), pieces (val), burst (val), sound (val)
        local u5 = a1:GetAttribute("BreakKind") or "glass"
        ;(a1:GetAttributeChangedSignal("RRBroken")):Connect(function()
            -- Line: 135
            -- upvalues: a1 (val), u61 (upval), u5 (val), pieces (upval), burst (upval), sound (upval)
            local CFrame_2, Size, v1
            local Attribute = a1:GetAttribute("RRBroken")

            if not (Attribute and workspace:GetServerTimeNow() - Attribute < 3) then
                return
            end

            local glass = u61[u5] or u61.glass

            if not a1:IsA("BasePart") then
                local BoundingBox, BoundingBox_2 = a1:GetBoundingBox()
                CFrame_2 = BoundingBox
                Size = BoundingBox_2
            else
                CFrame_2 = a1.CFrame
                Size = a1.Size
            end

            local Attribute_2 = a1:GetAttribute("RRBreakAt")

            if 0 < glass[3] then
                v1 = math.clamp(math.floor(glass[3] * (math.sqrt(Size.Magnitude / 6))), 6, 28)
                pieces(CFrame_2, Size, Attribute_2, glass[1], glass[2], v1)
            end

            if u5 == "monitor" then
                burst(Attribute_2 or CFrame_2.Position, "rbxasset://textures/particles/sparkles_main.dds", Color3.fromRGB(255, 196, 90), 26, 14, 0.4, 0.2)
            end

            v1 = sound
            local v2 = glass[4]
            local Position_2 = Attribute_2 or CFrame_2.Position
            local v3 = if u5 ~= "vase" then 1 else 1.25

            v1(v2, Position_2, if u5 ~= "glass" then 0.8 else 1, v3)
        end)
    end
)

each(
    "RRVault",
    function(a1) -- Line: 332
        local u1 = nil
        local u2 = nil
        local u3 = nil

        local function sync() -- Line: 334; upvalues: a1 (val), u2 (ref), u1 (ref), u3 (ref)
            local v1

            if a1:GetAttribute("RRDrilling") ~= nil and not u2 then
                local Hitbox = a1:FindFirstChild("Hitbox")
                local v2 = nil

                for i, j in a1:GetDescendants() do
                    if j:IsA("BasePart") and j:GetAttribute("RRDrillVisual") then
                        if not v2 or j.Size.Magnitude < v2.Size.Magnitude then
                            v2 = j
                        end
                    end
                end

                local Position = v2 and v2.Position
                    or Hitbox
                        and Hitbox.CFrame:PointToWorldSpace((Vector3.new(0, 0, Hitbox.Size.Z / 2)))
                        or a1:GetPivot().Position
                u1 = Instance.new("Attachment")
                u1.WorldPosition = Position
                u1.Parent = workspace.Terrain
                u2 = Instance.new("ParticleEmitter")
                u2.Texture = "rbxasset://textures/particles/sparkles_main.dds"
                u2.LightEmission = 1
                u2.Color = ColorSequence.new(Color3.fromRGB(255, 190, 90))
                u2.Rate = 40
                u2.Size = NumberSequence.new(0.18, 0)
                u2.Lifetime = NumberRange.new(0.2, 0.45)
                u2.Speed = NumberRange.new(8, 16)
                u2.SpreadAngle = Vector2.new(50, 50)
                u2.Acceleration = Vector3.new(0, -45, 0)
                u2.Parent = u1
                u3 = Instance.new("Sound")
                u3.SoundId = "rbxasset://sounds/clickfast.wav"
                u3.Looped = true
                u3.Volume = 0.7
                u3.PlaybackSpeed = 2.6
                u3.RollOffMode = Enum.RollOffMode.InverseTapered
                u3.RollOffMinDistance = 10
                u3.RollOffMaxDistance = 140
                u3.Parent = u1

                u3:Play()

                return
            end

            if not v1 and u2 then
                u1:Destroy()

                u1 = nil
                u2 = nil
                u3 = nil
            end
        end

        ;(a1:GetAttributeChangedSignal("RRDrilling")):Connect(sync)
        sync()
    end
)

each(
    "RRSafe",
    function(a1) -- Line: 383
        if a1.Parent and a1.Parent:IsA("Model") then
            local Parent = a1.Parent
            local u8 = nil
            local u9 = nil
            local u10 = nil

            local function sync() -- Line: 334; upvalues: Parent (val), u9 (ref), u8 (ref), u10 (ref)
                local v1

                if Parent:GetAttribute("RRDrilling") ~= nil and not u9 then
                    local Hitbox = Parent:FindFirstChild("Hitbox")
                    local v2 = nil

                    for i, j in Parent:GetDescendants() do
                        if j:IsA("BasePart") and j:GetAttribute("RRDrillVisual") then
                            if not v2 or j.Size.Magnitude < v2.Size.Magnitude then
                                v2 = j
                            end
                        end
                    end

                    local Position = v2 and v2.Position
                        or Hitbox
                            and Hitbox.CFrame:PointToWorldSpace((Vector3.new(0, 0, Hitbox.Size.Z / 2)))
                            or Parent:GetPivot().Position
                    u8 = Instance.new("Attachment")
                    u8.WorldPosition = Position
                    u8.Parent = workspace.Terrain
                    u9 = Instance.new("ParticleEmitter")
                    u9.Texture = "rbxasset://textures/particles/sparkles_main.dds"
                    u9.LightEmission = 1
                    u9.Color = ColorSequence.new(Color3.fromRGB(255, 190, 90))
                    u9.Rate = 40
                    u9.Size = NumberSequence.new(0.18, 0)
                    u9.Lifetime = NumberRange.new(0.2, 0.45)
                    u9.Speed = NumberRange.new(8, 16)
                    u9.SpreadAngle = Vector2.new(50, 50)
                    u9.Acceleration = Vector3.new(0, -45, 0)
                    u9.Parent = u8
                    u10 = Instance.new("Sound")
                    u10.SoundId = "rbxasset://sounds/clickfast.wav"
                    u10.Looped = true
                    u10.Volume = 0.7
                    u10.PlaybackSpeed = 2.6
                    u10.RollOffMode = Enum.RollOffMode.InverseTapered
                    u10.RollOffMinDistance = 10
                    u10.RollOffMaxDistance = 140
                    u10.Parent = u8

                    u10:Play()

                    return
                end

                if not v1 and u9 then
                    u8:Destroy()

                    u8 = nil
                    u9 = nil
                    u10 = nil
                end
            end

            ;(Parent:GetAttributeChangedSignal("RRDrilling")):Connect(sync)
            sync()
        end
    end
)

each(
    "RRLootNode",
    function(a1) -- Line: 384; upvalues: mainPart (val), burst (val), sound (val)
        local Parent = a1.Parent

        if Parent and Parent:IsA("Model") and Parent:GetAttribute("Kind") == "atm" then
            (Parent:GetAttributeChangedSignal("RRSpark")):Connect(function()
                -- Line: 362
                -- upvalues: Parent (val), mainPart (upval), burst (upval), sound (upval)
                local Attribute = Parent:GetAttribute("RRSpark")

                if not (Attribute and workspace:GetServerTimeNow() - Attribute < 3) then
                    return
                end

                local v1 = mainPart(Parent)

                if v1 then
                    burst(v1.CFrame:PointToWorldSpace((Vector3.new(0, v1.Size.Y * 0.15, v1.Size.Z / 2))), "rbxasset://textures/particles/sparkles_main.dds", Color3.fromRGB(255, 205, 110), 34, 14, 0.4, 0.2)
                    sound("rbxasset://sounds/snap.wav", v1.Position, 0.8, 0.7)
                end
            end)
        end
    end
)