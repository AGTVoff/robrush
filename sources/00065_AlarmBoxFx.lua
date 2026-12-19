-- Instance: Players.NebulaHub_041.PlayerScripts.AlarmBoxFx
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.AlarmBoxFx
-- Decompile time: 7.81 ms

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")

local function img(a1) -- Line: 20
    return "rbxassetid://" .. tostring(a1)
end

local v1 = {
    streak = "rbxassetid://" .. tostring(120639513599304),
    arcs = "rbxassetid://" .. tostring(95522268932887),
    wallGlow = "rbxassetid://" .. tostring(103312951234814),
    glow = "rbxassetid://" .. tostring(98711144104107),
}
local u34 = Random.new()

local function rgb(a1, a2, a3) -- Line: 23
    return Color3.fromRGB(a1, a2, a3)
end

local function ns(a1) -- Line: 24
    if type(a1) == "number" then
        return NumberSequence.new(a1)
    end

    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (NumberSequenceKeypoint.new(j[1], j[2], j[3] or 0)))
    end

    return NumberSequence.new(v1)
end

local function cs(a1) -- Line: 30
    if typeof(a1) == "Color3" then
        return ColorSequence.new(a1)
    end

    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (ColorSequenceKeypoint.new(j[1], j[2])))
    end

    return ColorSequence.new(v1)
end

local u42 = CFrame.Angles(0, 3.141592653589793, 0)
local v2 = {{0, rgb(105, 97, 255)}, {0.232, rgb(207, 192, 108)}, {1, rgb(255, 44, 0)}}
local v3 = {{0, 1}, {0.103, 0}, {0.95, 0}, {1, 1}}
local v4 = {{0, rgb(62, 54, 224)}, {0.797, rgb(207, 192, 108)}, {1, rgb(207, 192, 108)}}
local v5 = {{0, rgb(105, 97, 255)}, {0.885, rgb(255, 218, 119)}, {1, rgb(255, 218, 119)}}
local u122 = {}
local v6 = {
    name = "ShortSparks",
    pos = Vector3.new(-0.009999999776482582, 0.10000000149011612, 0.14000000059604645),
    dir = Vector3.new(-0.15000000596046448, 0.6000000238418579, 0.7900000214576721),
    period = 2,
    rate = {1, 2},
    bursts = {{3, 0.01, 1, 5, 1}},
    e = {
        spread = 18.4,
        grav = 14.014285714285714,
        vp = true,
        bright = 6,
        tex = v1.streak,
        life = {0.25, 0.5},
        speed = {2.6785714285714284, 5.357142857142857},
        size = {{0, 0.12}, {1, 0}},
        color = v2,
        transp = v3,
    },
}
local v7 = {
    name = "ElectricSparksArrows",
    pos = Vector3.new(-0.009999999776482582, 0.10000000149011612, 0.14000000059604645),
    dir = Vector3.new(-0.15000000596046448, 0.8500000238418579, 0.5),
    period = 2,
    bursts = {{3, 0.01, 1, 10, 1}},
    e = {
        spread = 18.4,
        grav = 14.014285714285714,
        vp = true,
        bright = 6,
        tex = v1.streak,
        life = {0.25, 1.25},
        speed = {3.571428571428571, 7.142857142857142},
        size = {{0, 0.12}, {1, 0}},
        color = v2,
        transp = v3,
    },
}
local v8 = {
    name = "Sparks1",
    pos = Vector3.new(-0.029999999329447746, 0, 0.07000000029802322),
    dir = Vector3.new(-0.03999999910593033, 0.9700000286102295, 0.23999999463558197),
    period = 2,
    bursts = {{1, 0.01, 1, 7, 0.75}},
    e = {
        spread = 25.8,
        grav = 18.39375,
        vp = true,
        bright = 1.2,
        tex = v1.streak,
        life = {1, 1.8},
        speed = {3.571428571428571, 8.035714285714285},
        size = {{0, 0.28}, {1, 0}},
        color = v2,
        transp = v3,
    },
}
local v9 = {
    name = "Sparks2",
    pos = Vector3.new(-0.029999999329447746, 0, 0.07000000029802322),
    dir = Vector3.new(0.27000001072883606, 0.9399999976158142, 0.2199999988079071),
    period = 2,
    bursts = {{2, 0.03, 1, 10, 0.5}},
    e = {
        spread = 24.9,
        grav = 18.39375,
        vp = true,
        bright = 1.2,
        tex = v1.streak,
        life = {1, 2},
        speed = {3.571428571428571, 8.035714285714285},
        size = {{0, 0.28}, {1, 0}},
        color = v2,
        transp = v3,
    },
}
local v10 = {
    name = "BrightSparks",
    pos = Vector3.new(-0.029999999329447746, 0.20000000298023224, 0.05999999865889549),
    dir = Vector3.new(-0.05999999865889549, 0.9800000190734863, 0.20999999344348907),
    period = 2,
    bursts = {{1, 0.06, 1, 2, 0.5}},
    e = {
        spread = 45.5,
        grav = 14.014285714285714,
        vp = true,
        bright = 6,
        tex = v1.streak,
        life = {1, 2},
        speed = {2.6785714285714284, 5.357142857142857},
        size = {{0, 0.2}, {1, 0}},
        color = v2,
        transp = v3,
    },
}
local v11 = {
    name = "ElectricFlashesSmall",
    pos = Vector3.new(0, 0.029999999329447746, 0.07000000029802322),
    dir = Vector3.new(0, 0, 1),
    period = 1.29,
    delay = {0, 2},
    rate = {1, 2},
    bursts = {{3, 0.1, 1, 3, 0.75}},
    e = {
        flip = true,
        spread = 25,
        transp = 0,
        bright = 6,
        tex = v1.arcs,
        life = {0.05, 0.1},
        speed = {0.04, 0.04},
        size = {{0, 0}, {1, 0.4, 0.13}},
        color = v4,
        rot = {0, 360},
    },
}
local v12 = {
    name = "ElectricFlashes",
    pos = Vector3.new(-0.029999999329447746, 0, 0.05999999865889549),
    dir = Vector3.new(0, 0, 1),
    period = 1.29,
    delay = {0, 2},
    bursts = {{3, 0.05, 1, 3, 0.5}, {1, 0.05, 1, 1, 1}},
    e = {
        flip = true,
        spread = 0,
        transp = 0,
        bright = 6,
        tex = v1.arcs,
        life = {0.05, 0.1},
        speed = {0.04, 0.04},
        size = {{0, 0}, {1, 1.23, 0.4}},
        color = v4,
        rot = {0, 360},
    },
}
local v13 = {
    name = "VolumetricGlowSmall",
    pos = Vector3.new(-0.029999999329447746, 0.07999999821186066, 0.07000000029802322),
    dir = Vector3.new(0, 0, 1),
    period = 1.5,
    bursts = {{1, 0.01, 1, 1, 1}},
    e = {
        spread = 0,
        bright = 2,
        tex = v1.glow,
        life = {0.1, 0.1},
        speed = {0, 0},
        size = {{0, 2.7, 0.9}, {1, 2.7, 0.9}},
        color = v5,
        transp = {{0, 0.75}, {1, 1}},
    },
}
local v14 = {
    name = "VolumetricGlowBig",
    pos = Vector3.new(-0.029999999329447746, 0.07999999821186066, 0.07000000029802322),
    dir = Vector3.new(0, 0, 1),
    period = 1.5,
    bursts = {{1, 0.01, 1, 1, 1}},
    e = {
        spread = 0,
        bright = 1.5,
        tex = v1.glow,
        life = {0.1, 0.1},
        speed = {0, 0},
        size = {{0, 9.8, 2.7}, {1, 9.8, 2.7}},
        color = v5,
        transp = {{0, 0.9}, {1, 1}},
    },
}
local v15 = {
    name = "Light",
    pos = Vector3.new(-0.029999999329447746, 0, 0.05999999865889549),
    dir = Vector3.new(0, 0, 1),
    period = 1.5,
    bursts = {{1, 0.01, 1, 1, 1}},
    e = {
        spread = 0,
        size = 3.57,
        bright = 2,
        tex = v1.wallGlow,
        life = {0.1, 0.1},
        speed = {0, 0},
        color = {{0, rgb(130, 128, 171)}, {0.782, rgb(255, 218, 119)}, {1, rgb(255, 218, 119)}},
        transp = {{0, 0.7}, {1, 1}},
    },
}
u122[1] = v6
u122[2] = v7
u122[3] = v8
u122[4] = v9
u122[5] = v10
u122[6] = v11
u122[7] = v12
u122[8] = v13
u122[9] = v14
u122[10] = v15

local function makeEmitter(a1, a2) -- Line: 88; upvalues: ns (val), cs (val)
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.Texture = a1.tex
    ParticleEmitter.Lifetime = NumberRange.new(a1.life[1], a1.life[2])
    ParticleEmitter.Speed = NumberRange.new(a1.speed[1], a1.speed[2])
    ParticleEmitter.Size = ns(a1.size)
    ParticleEmitter.Transparency = ns(a1.transp)
    ParticleEmitter.Color = cs(a1.color)
    ParticleEmitter.SpreadAngle = Vector2.new(a1.spread, a1.spread)
    ParticleEmitter.Acceleration = Vector3.new(0, -(a1.grav or 0), 0)
    ParticleEmitter.Orientation = a1.vp and Enum.ParticleOrientation.VelocityParallel
        or Enum.ParticleOrientation.FacingCamera

    if a1.rot then
        ParticleEmitter.Rotation = NumberRange.new(a1.rot[1], a1.rot[2])
    end

    ParticleEmitter.LightEmission = 1
    ParticleEmitter.LightInfluence = 0
    ParticleEmitter.Brightness = a1.bright or 1
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front

    if a1.flip then
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Loop

        pcall(function() -- Line: 109; upvalues: ParticleEmitter (val)
            ParticleEmitter.FlipbookFramerate = NumberRange.new(0.01)
        end)

        ParticleEmitter.FlipbookStartRandom = true
    end

    ParticleEmitter.Parent = a2

    return ParticleEmitter
end

local u420 = {}

local function partsOf(a1) -- Line: 118
    local Attribute
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("BasePart") then
            Attribute = j:GetAttribute("RRBoxPart")

            if Attribute then
                v1[Attribute] = j
            end
        end
    end

    return v1
end

local function build(a1, a2) -- Line: 130; upvalues: u122 (val), u42 (val), makeEmitter (val), u34 (val)
    local Attachment, Unit, systems, v1, v2, v3, v4, v5, v6
    local v7 = os.clock()
    a1.systems = {}
    local v8 = nil
    local v9 = nil

    for i, j in u122, v8, v9 do
        Attachment = Instance.new("Attachment")
        Attachment.Name = "RRVfx_" .. j.name
        v6 = Vector3.new(-0.5569999814033508, -0.9110000133514404, 0.289000004529953) + j.pos
        Unit = j.dir.Unit
        v3 = if not (0.98 < (math.abs(Unit.Y))) then
            Vector3.new(0, 1, 0)
        else
            Vector3.new(0, 0, 1)
        Attachment.CFrame = u42 * CFrame.lookAt(v6, v6 + Unit, v3)
        Attachment.Parent = v2
        v3 = makeEmitter(j.e, Attachment)
        v3.Name = j.name
        systems = v1.systems
        v4 = {
            cycle = -1,
            carry = 0,
            s = j,
            att = Attachment,
            e = v3,
        }
        v5 = j.delay and u34:NextNumber(j.delay[1], j.delay[2]) or 0
        v4.t0 = v7 + v5 - u34:NextNumber(0, j.period)
        v4.queue = {}

        table.insert(systems, v4)
    end
end

local function clear(a1) -- Line: 147
    if not a1.systems then
        return
    end

    for i, j in a1.systems do
        j.att:Destroy()
    end

    a1.systems = nil
end

local function setup(a1) -- Line: 153; upvalues: u420 (val), partsOf (val)
    if not u420[a1] and a1:IsA("BasePart") and a1.Parent then
        local Parent = a1.Parent
        local u9 = {hit = a1}
        u420[a1] = u9

        local function refresh() -- Line: 158; upvalues: partsOf (upval), Parent (val), a1 (val), u9 (val)
            local v1 = partsOf(Parent)

            if v1.doorBroken and v1.wiresBroken and v1.body then
                local v2, v3

                if a1:GetAttribute("RRAlarmOffUntil") ~= nil == u9.broken then
                    return
                end

                u9.broken = v2

                if v1.door then
                    v3 = if not v2 then 0 else 1
                    v1.door.Transparency = v3
                end

                if v1.doorDetails then
                    v3 = if not v2 then 0 else 1
                    v1.doorDetails.Transparency = v3
                end

                v3 = if not v2 then 1 else 0
                v1.doorBroken.Transparency = v3
                v3 = if not v2 then 1 else 0
                v1.wiresBroken.Transparency = v3
                local v4 = u9

                if v4.systems then
                    for i, j in v4.systems do
                        j.att:Destroy()
                    end

                    v4.systems = nil
                end

                u9.body = v2 and v1.body or nil
            end
        end

        ;(a1:GetAttributeChangedSignal("RRAlarmOffUntil")):Connect(refresh)

        Parent.ChildAdded:Connect(function() -- Line: 172; upvalues: u9 (val), refresh (val)
            u9.broken = nil
            task.defer(refresh)
        end)

        a1.Destroying:Connect(function() -- Line: 173; upvalues: u9 (val), u420 (upval), a1 (val)
            local v1 = u9

            if v1.systems then
                for i, j in v1.systems do
                    j.att:Destroy()
                end

                v1.systems = nil
            end

            u420[a1] = nil
        end)

        refresh()
    end
end

for i, j in CollectionService:GetTagged("RRAlarmBox") do
    setup(j)
end

;(CollectionService:GetInstanceAddedSignal("RRAlarmBox")):Connect(setup)

;(CollectionService:GetInstanceRemovedSignal("RRAlarmBox")):Connect(function(a1) -- Line: 178; upvalues: u420 (val)
    local v1 = u420[a1]

    if v1 and v1.systems then
        for i, j in v1.systems do
            j.att:Destroy()
        end

        v1.systems = nil
    end

    u420[a1] = nil
end)

RunService.Heartbeat:Connect(function(a1) -- Line: 182; upvalues: u420 (val), build (val), u34 (val)
    local body, carry, s, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local v12 = os.clock()
    local v13 = nil
    local v14 = nil

    for i, j in u420, v13, v14 do
        body = j.body

        if body and body.Parent then
            if (body.Position - CurrentCamera.CFrame.Position).Magnitude < 160
                and not j.systems then
                build(j, body)
            end

            if not v11 and j.systems and j.systems then
                for k, n in j.systems do
                    n.att:Destroy()
                end

                j.systems = nil
            end

            if j.systems then
                v1 = nil
                v2 = nil

                for m, i5 in j.systems, v1, v2 do
                    s = i5.s
                    v3 = v12 - i5.t0

                    if v3 >= 0 then
                        v4 = math.floor(v3 / s.period)

                        if v4 ~= i5.cycle then
                            i5.cycle = v4
                            v5 = i5.t0 + v4 * s.period
                            v6 = nil
                            v7 = nil

                            for i6, i7 in s.bursts, v6, v7 do
                                v10 = i7[1] - 1

                                for i8 = 0, v10 do
                                    if (u34:NextNumber()) <= i7[5] then
                                        table.insert(
                                            i5.queue,
                                            {
                                                v5 + i8 * i7[2],
                                                (u34:NextInteger(i7[3], i7[4])),
                                            }
                                        )
                                    end
                                end
                            end
                        end

                        for i9 = #i5.queue, 1, -1 do
                            v4 = i5.queue[i9]

                            if v4[1] <= v12 then
                                i5.e:Emit(v4[2])
                                table.remove(i5.queue, i9)
                            end
                        end

                        if s.rate then
                            carry = i5.carry
                            v8 = s.rate[1]
                            v9 = s.rate[2]
                            i5.carry = carry + u34:NextNumber(v8, v9) * a1

                            if 1 <= i5.carry then
                                i5.e:Emit(1)

                                i5.carry = i5.carry - 1
                            end
                        end
                    end
                end
            end
        end
    end
end)