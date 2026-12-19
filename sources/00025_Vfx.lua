-- Instance: ReplicatedStorage.RobRushWeapons.Vfx
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushWeapons.Vfx
-- Decompile time: 21.58 ms

local v1, v2, v3, v4
local RunService = game:GetService("RunService")
local v5 = {}
local u1771 = Random.new()

local function img(a1) -- Line: 12
    return "rbxassetid://" .. tostring(a1)
end

local u1773 = {}
u1773.flameSide = "rbxassetid://" .. tostring(73229900858438)
u1773.flashCross = "rbxassetid://" .. tostring(71864586662404)
u1773.flashGlow = "rbxassetid://" .. tostring(98711144104107)
u1773.streak = "rbxassetid://" .. tostring(120639513599304)
u1773.shotBurst = "rbxassetid://" .. tostring(117306856184526)
u1773.bodySmoke = "rbxassetid://" .. tostring(139551106972020)
u1773.tracerHead = "rbxassetid://" .. tostring(70413779118647)
u1773.tracerTrail = "rbxassetid://" .. tostring(134493670642048)
u1773.wisp = "rbxassetid://" .. tostring(95887417136206)
u1773.impFront = "rbxassetid://" .. tostring(75170775591634)
u1773.impFront1 = "rbxassetid://" .. tostring(80500344766700)
u1773.impStretch = "rbxassetid://" .. tostring(111576178434172)
u1773.impThin = "rbxassetid://" .. tostring(130357499541524)
u1773.impRing = "rbxassetid://" .. tostring(99446294877800)
u1773.chipsStone = "rbxassetid://" .. tostring(78990913780296)
u1773.chipsWood = "rbxassetid://" .. tostring(80075042076597)
u1773.chipsGlass = "rbxassetid://" .. tostring(75771569410681)
u1773.grassBits = "rbxassetid://" .. tostring(79520257176149)
u1773.sandChunk = "rbxassetid://" .. tostring(111528117340776)
u1773.molten = "rbxassetid://" .. tostring(77007377247023)
u1773.decals = "rbxassetid://" .. tostring(121261493370433)
u1773.dust = "rbxassetid://" .. tostring(123125101789109)
v5.textures = u1773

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

local function rgb(a1, a2, a3) -- Line: 36
    return Color3.fromRGB(a1, a2, a3)
end

local u123 = {
    cam = Enum.ParticleOrientation.FacingCamera,
    up = Enum.ParticleOrientation.FacingCameraWorldUp,
    vp = Enum.ParticleOrientation.VelocityParallel,
    vperp = Enum.ParticleOrientation.VelocityPerpendicular,
}
local u128 = {
    [2] = Enum.ParticleFlipbookLayout.Grid2x2,
    [4] = Enum.ParticleFlipbookLayout.Grid4x4,
    [8] = Enum.ParticleFlipbookLayout.Grid8x8,
}

local function makeEmitter(a1, a2) -- Line: 43; upvalues: ns (val), cs (val), u123 (val), u128 (val)
    local ParticleEmitter = Instance.new("ParticleEmitter")
    ParticleEmitter.Name = a1.name or "E"
    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = a1.rate or 0
    ParticleEmitter.Texture = a1.tex
    ParticleEmitter.Lifetime = NumberRange.new(a1.life[1], a1.life[2] or a1.life[1])
    local speed = a1.speed or {0}
    ParticleEmitter.Speed = NumberRange.new(speed[1], speed[2] or speed[1])
    ParticleEmitter.Size = ns(a1.size or 1)
    ParticleEmitter.Transparency = ns(a1.transp or 0)
    ParticleEmitter.Color = cs(a1.color or Color3.new(1, 1, 1))
    ParticleEmitter.SpreadAngle = Vector2.new(a1.spread or 0, a1.spread or 0)
    ParticleEmitter.Drag = a1.drag or 0
    ParticleEmitter.Acceleration = (Vector3.new(0, -(a1.grav or 0), 0))
        + (a1.accel or Vector3.new(0, 0, 0))
    ParticleEmitter.Orientation = u123[a1.orient or "cam"]
    local rot = a1.rot or {0, 0}
    ParticleEmitter.Rotation = NumberRange.new(rot[1], rot[2] or rot[1])
    local rotSpeed = a1.rotSpeed or {0, 0}
    ParticleEmitter.RotSpeed = NumberRange.new(rotSpeed[1], rotSpeed[2] or rotSpeed[1])
    ParticleEmitter.LightEmission = a1.light or 0
    local infl = a1.infl or (if not (0 < (a1.light or 0)) then 1 else 0)
    ParticleEmitter.LightInfluence = infl
    ParticleEmitter.Brightness = a1.bright or 1
    ParticleEmitter.ZOffset = a1.z or 0
    local dir = a1.dir or Enum.NormalId.Front
    ParticleEmitter.EmissionDirection = dir
    ParticleEmitter.LockedToPart = a1.locked or false
    ParticleEmitter.VelocityInheritance = a1.inherit or 0

    if a1.squash then
        ParticleEmitter.Squash = ns(a1.squash)
    end

    if a1.flip then
        ParticleEmitter.FlipbookLayout = u128[a1.flip]

        if not a1.randomFrame then
            ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
        else
            ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Loop
            pcall(function() -- Line: 75; upvalues: ParticleEmitter (val)
                ParticleEmitter.FlipbookFramerate = NumberRange.new(0.01)
            end)

            ParticleEmitter.FlipbookStartRandom = true
        end
    end

    ParticleEmitter.Parent = a2

    return ParticleEmitter
end

local function count(a1) -- Line: 84; upvalues: u1771 (val)
    local n = a1.n or {1}
    local v1 = n[1]
    local v2 = n[2] or n[1]

    return u1771:NextInteger(v1, v2)
end

local v6 = {{0, 0}, {0.579, 0.137}, {1, 1}}
local u1781 = {}
u1781.Rifle = {
    {
        name = "Side",
        flip = 2,
        orient = "vp",
        light = 1,
        bright = 4,
        locked = true,
        tex = u1773.flameSide,
        life = {0.12},
        speed = {0.36},
        size = {{0, 0}, {1, 3.7, 0.45}},
        transp = v6,
        color = Color3.fromRGB(255, 178, 98),
    },
    {
        name = "Cross",
        light = 1,
        bright = 4,
        locked = true,
        tex = u1773.flashCross,
        life = {0.12},
        speed = {0.36},
        size = {{0, 0}, {1, 1, 0.3}},
        transp = v6,
        color = Color3.fromRGB(255, 162, 82),
        rot = {0, 360},
        rotSpeed = {-15, 15},
    },
    {
        name = "Glow",
        light = 1,
        bright = 2,
        locked = true,
        tex = u1773.flashGlow,
        life = {0.1},
        speed = {0.36},
        size = {{0, 2.6, 0.27}, {0.636, 2.06, 0.2}, {1, 0}},
        transp = {{0, 0.145}, {1, 1}},
        color = Color3.fromRGB(255, 136, 40),
        rot = {0, 360},
    },
    {
        name = "GlowSmall",
        light = 1,
        bright = 2,
        locked = true,
        tex = u1773.flashGlow,
        life = {0.1},
        speed = {0.36},
        size = {{0, 1.43}, {0.636, 1.13}, {1, 0}},
        transp = {{0, 0}, {1, 1}},
        color = Color3.fromRGB(255, 136, 40),
        rot = {0, 360},
    },
    {
        name = "CrossSmall",
        light = 1,
        bright = 4,
        locked = true,
        tex = u1773.flashCross,
        life = {0.11},
        speed = {0.36},
        size = {{0, 0}, {1, 0.8, 0.15}},
        transp = v6,
        color = Color3.fromRGB(255, 162, 82),
        rot = {0, 260},
        rotSpeed = {-15, 15},
    },
    {
        name = "Sparks",
        spread = 15,
        orient = "vp",
        drag = 6,
        grav = 1.75,
        light = 1,
        bright = 3,
        tex = u1773.streak,
        life = {0.2},
        speed = {21, 32},
        size = {{0, 0.45}, {1, 0}},
        transp = {{0, 0}, {0.8, 0}, {1, 1}},
        color = {{0, rgb(255, 192, 0)}, {1, rgb(116, 0, 0)}},
        n = {0, 3},
    },
    {
        name = "Burst",
        flip = 4,
        spread = 2,
        tex = u1773.shotBurst,
        life = {0.12},
        speed = {3.6},
        size = {{0, 0}, {1, 6, 1}},
        transp = {{0, 1}, {0.058, 0.8}, {0.698, 0.974}, {1, 1}},
        color = Color3.fromRGB(235, 235, 235),
        rot = {0, 360},
    },
    {
        name = "BodySmoke",
        tex = u1773.bodySmoke,
        life = {0.3, 0.4},
        speed = {0},
        size = {{0, 0}, {0.057, 3.1, 0.75}, {0.333, 5.7, 1.4}, {1, 5.7, 1.4}},
        transp = {{0, 0.607}, {0.092, 0.767}, {0.297, 0.887}, {1, 1}},
        color = Color3.fromRGB(133, 144, 155),
        rot = {0, 10},
    },
}
u1781.Pistol = {
    {
        name = "Side",
        flip = 2,
        orient = "vp",
        light = 1,
        bright = 4,
        locked = true,
        tex = u1773.flameSide,
        life = {0.08},
        speed = {0.36},
        size = {{0, 0.95, 0.1}, {1, 0}},
        transp = v6,
        color = Color3.fromRGB(255, 178, 98),
        n = {5},
    },
    {
        name = "Cross",
        light = 1,
        bright = 4,
        locked = true,
        tex = u1773.flashCross,
        life = {0.08},
        speed = {0.36},
        size = {{0, 0}, {1, 0.45, 0.08}},
        transp = v6,
        color = Color3.fromRGB(255, 162, 82),
        rot = {0, 360},
        rotSpeed = {-15, 15},
    },
    {
        name = "Glow",
        light = 1,
        bright = 2,
        locked = true,
        tex = u1773.flashGlow,
        life = {0.08},
        speed = {0.36},
        size = {{0, 1.43, 0.36}, {0.636, 1.13, 0.28}, {1, 0}},
        transp = {{0, 0.145}, {1, 1}},
        color = Color3.fromRGB(255, 136, 40),
        rot = {0, 360},
    },
    {
        name = "GlowSmall",
        light = 1,
        bright = 2,
        locked = true,
        tex = u1773.flashGlow,
        life = {0.08},
        speed = {0.36},
        size = {{0, 1.43}, {0.636, 1.13}, {1, 0}},
        transp = {{0, 0}, {1, 1}},
        color = Color3.fromRGB(255, 136, 40),
        rot = {0, 360},
    },
    {
        name = "CrossSmall",
        light = 1,
        bright = 4,
        locked = true,
        tex = u1773.flashCross,
        life = {0.11},
        speed = {0.36},
        size = {{0, 0}, {1, 0.36, 0.03}},
        transp = v6,
        color = Color3.fromRGB(255, 162, 82),
        rot = {0, 260},
        rotSpeed = {-15, 15},
    },
    {
        name = "Sparks",
        spread = 15,
        orient = "vp",
        drag = 6,
        grav = 1.75,
        light = 1,
        bright = 3,
        tex = u1773.streak,
        life = {0.2},
        speed = {21, 32},
        size = {{0, 0.45}, {1, 0}},
        transp = {{0, 0}, {0.8, 0}, {1, 1}},
        color = {{0, rgb(255, 192, 0)}, {1, rgb(116, 0, 0)}},
        n = {0, 1},
    },
    {
        name = "Burst",
        flip = 4,
        spread = 2,
        tex = u1773.shotBurst,
        life = {0.12},
        speed = {3.6},
        size = {{0, 0}, {1, 4.2, 0.7}},
        transp = {{0, 1}, {0.058, 0.845}, {0.698, 0.98}, {1, 1}},
        color = Color3.fromRGB(235, 235, 235),
        rot = {0, 360},
    },
    {
        name = "BodySmoke",
        tex = u1773.bodySmoke,
        life = {0.3, 0.4},
        speed = {0},
        size = {{0, 0}, {0.057, 1.15}, {0.333, 2.14}, {1, 2.14}},
        transp = {{0, 0.488}, {0.092, 0.696}, {0.297, 0.852}, {1, 1}},
        color = Color3.fromRGB(133, 144, 155),
    },
}
local u1779 = {Rifle = {range = 9, bright = 3, life = 0.12}, Pistol = {range = 6, bright = 3, life = 0.08}}
local u1783 = {Side = {0.7}, Cross = {0.7}, Glow = {0.56, 0.38}, Sparks = {1}}

local function fpsCopy(a1, a2, a3) -- Line: 147
    local v1, v2
    local v3 = table.clone(a1)
    v3.name = a1.name .. "FPS"

    if type(a1.size) == "table" then
        v2 = {}
        local v4 = nil
        local v5 = nil
        local v6 = a2

        for i, j in a1.size, v4, v5 do
            v1 = {j[1], j[2] * v6, j[3] and j[3] * v6 or nil}
            v2[i] = v1
        end

        v3.size = v2
    end

    if a3 and type(a1.transp) == "table" then
        v2 = {}

        for k, n in a1.transp do
            v1 = {n[1], 1 - (1 - n[2]) * a3}
            v2[k] = v1
        end

        v3.transp = v2
    end

    return v3
end

local u1787 = {
    name = "Wisp",
    rate = 14,
    spread = 12,
    orient = "up",
    tex = u1773.wisp,
}
u1787.life = {0.8, 1}
u1787.speed = {0.7}
u1787.dir = Enum.NormalId.Top
u1787.size = {{0, 0.18}, {1, 0.45}}
u1787.transp = {{0, 1}, {0.224, 0.81}, {0.352, 0.73}, {0.606, 0.73}, {1, 1}}
u1787.color = Color3.fromRGB(194, 187, 180)
local u1789 = {}
u1789.Rifle = {
    size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.1899999976158142),
    up = 0.5323254218582705,
    cone = 0.4188790204786391,
    inherit = 1,
    speed = {16, 25},
    grav = {42, 140},
}
u1789.Pistol = {
    size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.11999999731779099),
    up = 0.4468042885105484,
    cone = 0.4363323129985824,
    inherit = 0,
    speed = {16, 21},
    grav = {42, 105},
}
local v7 = {{0, 1}, {0.074, 0}, {1, 1}}

local function chips(a1, a2, a3, a4, a5, a6) -- Line: 173
    local v1 = {
        name = "Chips",
        flip = 2,
        randomFrame = true,
        spread = 35,
        drag = 5,
        grav = 14,
        tex = a1,
        life = a5 or {1, 1.5},
        speed = {8, 22},
        size = {{0, a4, a4 * 0.3}, {0.256, a4, a4 * 0.3}, {1, 0}},
        color = a2,
        n = a3,
        rot = {0, 360},
        rotSpeed = {-900, 900},
    }

    for i, j in a6 or {} do
        v1[i] = j
    end

    return v1
end

local function sparks(a1, a2, a3, a4, a5, a6) -- Line: 179; upvalues: u1773 (val)
    return {
        name = "Sparks",
        orient = "vp",
        drag = 2.5,
        light = 1,
        bright = 3,
        far = true,
        tex = u1773.streak,
        life = a4,
        speed = a3,
        spread = a2,
        grav = a5,
        size = {{0, a6}, {1, a6 * 0.35}},
        transp = {{0, 1}, {0.094, 0}, {0.81, 0}, {1, 1}},
        color = Color3.fromRGB(255, 150, 72),
        n = a1,
    }
end

local function ring(a1, a2, a3, a4) -- Line: 183; upvalues: rgb (val)
    local v1 = {
        name = "Ring",
        flip = 4,
        orient = "vperp",
        z = 0.1,
        tex = a1,
        life = {0.7, 1},
        speed = {0.04},
        size = {{0, a2 * 0.345}, {0.035, a2}, {1, a2}},
        transp = {{0, a3}, {1, 1}},
    }
    local v2 = a4

    if not v2 then
        v2 = {{0, rgb(176, 176, 176)}, {1, rgb(255, 255, 255)}}
    end

    v1.color = v2
    v1.rot = {0, 360}

    return v1
end

local function front(a1, a2, a3, a4, a5, a6, a7) -- Line: 187; upvalues: u1773 (val)
    return {
        name = "Front",
        flip = 4,
        spread = 18,
        drag = 3,
        z = 0.4,
        far = true,
        tex = u1773.impFront,
        life = a5 or {0.66, 1},
        speed = a4 or {6, 14},
        grav = a6,
        size = {{0, a1 * 0.7, a1 * 0.15}, {1, a1, a1 * 0.2}},
        transp = a2,
        color = a3 or Color3.fromRGB(240, 240, 240),
        rot = {0, 360},
        rotSpeed = {-40, 40},
        n = a7 or {2},
    }
end

local function stretch(a1, a2, a3, a4, a5, a6, a7) -- Line: 192
    return {
        name = "Burst",
        flip = 4,
        orient = "vp",
        z = 0.2,
        far = true,
        tex = a1,
        life = a7 or {1, 1.5},
        speed = {0.36},
        spread = a6 or 5,
        size = {{0, a2, a2 * 0.2}, {1, a2, a2 * 0.2}},
        transp = a3,
        color = a4,
        n = a5 or {1},
        offset = a2 * 0.46,
    }
end

local function chunk(a1, a2, a3) -- Line: 197; upvalues: u1773 (val)
    return {
        name = "Chunk",
        flip = 4,
        orient = "up",
        tex = u1773.sandChunk,
        life = {1},
        speed = {0.04},
        size = {{0, a1, a1 * 0.1}, {1, a1, a1 * 0.1}},
        transp = a3 or {{0, 0}, {0.8, 0.2}, {1, 1}},
        color = a2,
        offset = a1 * 0.45,
    }
end

local v8 = {{0, rgb(189, 189, 189)}, {1, rgb(255, 255, 255)}}
local u1793 = {}
u1793.Concrete = {
    decal = {alpha = 0.6, cells = {0, 1, 2, 3}, size = {0.7, 1.1}},
    list = {
        chips(
            u1773.chipsStone,
            Color3.fromRGB(240, 234, 226),
            {10, 18},
            0.2
        ),
        sparks(
            {2, 6},
            24,
            {18, 25},
            {0.5, 1},
            10.5,
            0.7
        ),
        stretch(
            u1773.impThin,
            6,
            v7,
            v8,
            {1},
            5
        ),
        stretch(
            u1773.impThin,
            4.1,
            v7,
            v8,
            {3, 5},
            25
        ),
        front(
            3.2,
            {{0, 1}, {0.074, 0.5}, {0.465, 0.9}, {1, 1}}
        ),
        (ring(u1773.impRing, 2.6, 0.62)),
    },
}
u1793.Default = {
    decal = {alpha = 0.64, cells = {4, 5}, size = {0.7, 1.1}},
    list = {
        chips(
            u1773.chipsStone,
            Color3.fromRGB(240, 234, 226),
            {2, 4},
            0.12,
            {0.7, 1},
            {speed = {6, 16}}
        ),
        stretch(
            u1773.impStretch,
            3.1,
            {{0, 0.745}, {0.409, 0.96}, {1, 1}},
            rgb(148, 148, 148)
        ),
        front(
            2.1,
            {{0, 1}, {0.038, 0.4}, {0.415, 0.906}, {1, 1}},
            nil,
            {1, 6},
            {0.7, 1}
        ),
        (ring(u1773.impRing, 1.8, 0.824)),
    },
}
u1793.Metal = {
    decal = {alpha = 0.64, cells = {10, 11}, size = {0.7, 1.1}},
    list = {
        {
            name = "Molten",
            flip = 4,
            light = 1,
            bright = 2,
            tex = u1773.molten,
            life = {0.3, 0.4},
            speed = {1.8, 3.6},
            size = {{0, 1.8, 0.35}, {1, 2.2, 0.4}},
            transp = {{0, 0}, {0.7, 0.3}, {1, 1}},
            color = Color3.fromRGB(255, 170, 92),
            rot = {0, 360},
        },
        sparks(
            {14, 20},
            14,
            {7, 25},
            {0.2, 0.5},
            10.5,
            0.6
        ),
        sparks(
            {8},
            74,
            {7, 11},
            {0.6, 1},
            19,
            0.35
        ),
        {
            name = "Flash",
            light = 1,
            bright = 4,
            far = true,
            tex = u1773.flashCross,
            life = {0.13},
            speed = {0.04},
            size = {{0, 0.6}, {1, 0.9}},
            transp = {{0, 0}, {1, 1}},
            color = Color3.fromRGB(255, 170, 90),
            rot = {0, 360},
        },
        front(
            5.5,
            {{0, 1}, {0.074, 0.87}, {0.5, 0.95}, {1, 1}},
            Color3.fromRGB(190, 232, 255),
            {4, 9},
            {1.5, 2},
            0,
            {3}
        ),
        (ring(u1773.impRing, 1.64, 0.93)),
    },
}
u1793.Wood = {
    decal = {rect = true, alpha = 0.59, cells = {6, 7}, size = {0.7, 1.07}},
    list = {
        chips(
            u1773.chipsWood,
            Color3.fromRGB(255, 240, 222),
            {2, 5},
            0.55,
            {1, 2},
            {grav = 10, rotSpeed = {-600, 600}}
        ),
        stretch(
            u1773.impThin,
            2.5,
            v7,
            Color3.fromRGB(225, 214, 200),
            {1},
            25,
            {1}
        ),
        stretch(
            u1773.impStretch,
            3.7,
            {{0, 1}, {0.07, 0.35}, {1, 1}},
            rgb(126, 88, 62)
        ),
        front(
            3.6,
            {{0, 1}, {0.074, 0.45}, {0.465, 0.9}, {1, 1}},
            nil,
            {1, 4},
            {0.66, 1}
        ),
        (ring(u1773.impFront1, 4.5, 0.6, rgb(126, 106, 92))),
    },
}
u1793.Glass = {
    decal = {alpha = 0, cells = {12}, size = {0.7, 1.07}},
    list = {
        chips(
            u1773.chipsGlass,
            Color3.fromRGB(255, 255, 255),
            {11, 20},
            0.2,
            {1, 2},
            {transp = 0.15}
        ),
        stretch(
            u1773.impStretch,
            2.25,
            {{0, 0.894}, {1, 1}},
            rgb(168, 206, 255)
        ),
        front(
            3.5,
            {{0, 1}, {0.074, 0.84}, {0.465, 0.96}, {1, 1}},
            Color3.fromRGB(168, 206, 255),
            {1, 2},
            {1, 1.4}
        ),
        (ring(u1773.impRing, 1.4, 0.95, rgb(168, 206, 255))),
    },
}
u1793.Grass = {
    decal = {alpha = 0.55, cells = {8, 9}, size = {0.7, 1.07}},
    list = {
        {
            name = "Grass",
            flip = 2,
            randomFrame = true,
            spread = 8,
            drag = 2,
            grav = 17.5,
            tex = u1773.grassBits,
            life = {0.7, 1.2},
            speed = {4, 26},
            size = {{0, 0.77, 0.2}, {1, 0.77, 0.2}},
            transp = {{0, 0}, {0.8, 0}, {1, 1}},
            color = Color3.fromRGB(255, 255, 255),
            rot = {0, 360},
            rotSpeed = {-300, 300},
            n = {12, 16},
        },
        stretch(u1773.impStretch, 5.5, v7, rgb(56, 51, 33)),
        front(
            4.3,
            {{0, 1}, {0.074, 0.64}, {0.465, 0.93}, {1, 1}},
            Color3.fromRGB(225, 235, 205),
            {2, 6},
            {1, 1.5},
            7
        ),
        ring(u1773.impFront1, 5.4, 0.2, rgb(43, 40, 28)),
        (chunk(3.9, rgb(67, 75, 45))),
    },
}
u1793.Sand = {
    decal = {alpha = 0.165, cells = {8, 9}, size = {0.7, 1.07}, tint = Color3.fromRGB(255, 255, 255)},
    list = {
        stretch(
            u1773.impThin,
            3.8,
            {{0, 1}, {0.074, 0.5}, {1, 1}},
            rgb(242, 189, 152)
        ),
        front(
            3.2,
            {{0, 1}, {0.074, 0.37}, {0.465, 0.9}, {1, 1}},
            Color3.fromRGB(166, 140, 106),
            {2, 6},
            {1, 1.5},
            3.5
        ),
        ring(u1773.impFront1, 7, 0.83, rgb(240, 220, 180)),
        stretch(
            u1773.impStretch,
            4.7,
            {{0, 0.475}, {0.5, 0.85}, {1, 1}},
            Color3.fromRGB(148, 125, 96),
            {1},
            5,
            {1.1}
        ),
        (chunk(
            5,
            Color3.fromRGB(255, 250, 232),
            {{0, 0.45}, {0.8, 0.6}, {1, 1}}
        )),
    },
}
u1793.Ground = {
    decal = {alpha = 0.43, cells = {8, 9}, size = {1.1, 1.4}},
    list = {
        chips(
            u1773.chipsStone,
            Color3.fromRGB(168, 139, 102),
            {7, 10},
            0.22,
            {0.7, 0.9},
            {spread = 40, grav = 5}
        ),
        stretch(u1773.impStretch, 5.5, v7, rgb(56, 51, 33)),
        front(
            4.3,
            {{0, 1}, {0.074, 0.64}, {0.465, 0.93}, {1, 1}},
            Color3.fromRGB(225, 175, 175),
            {2, 6},
            {1, 1.5},
            7
        ),
        ring(u1773.impFront1, 5.4, 0.2, rgb(43, 40, 28)),
        (chunk(3.9, rgb(78, 60, 50))),
    },
}
u1793.Water = {
    list = {
        stretch(
            u1773.impThin,
            4.5,
            {{0, 1}, {0.074, 0.3}, {1, 1}},
            Color3.fromRGB(225, 240, 255),
            {2, 3},
            15,
            {0.6, 0.9}
        ),
        (ring(u1773.impRing, 2.4, 0.5, rgb(225, 240, 255))),
    },
}
u1793.Body = {
    list = {
        {
            name = "Puff",
            spread = 33,
            far = true,
            tex = u1773.dust,
            life = {0.4, 0.5},
            speed = {3.6, 7},
            size = {{0, 1.4, 0.2}, {1, 1.8, 0.2}},
            transp = {{0, 0.35}, {1, 1}},
            color = Color3.fromRGB(112, 22, 22),
            rot = {0, 360},
            n = {2, 4},
        },
    },
}
local u1792 = {}

for i, j in {
    "Concrete",
    "Brick",
    "Cobblestone",
    "Slate",
    "Granite",
    "Marble",
    "Pavement",
    "Asphalt",
    "Basalt",
    "Rock",
    "Limestone",
    "Sandstone",
    "CrackedLava",
    "Pebble",
} do
    u1792[Enum.Material[j]] = "Concrete"
end

for k, n in {"Metal", "DiamondPlate", "CorrodedMetal", "Foil"} do
    u1792[Enum.Material[n]] = "Metal"
end

for m, i5 in {"Wood", "WoodPlanks"} do
    u1792[Enum.Material[i5]] = "Wood"
end

for i6, i7 in {"Glass", "Ice", "Glacier"} do
    u1792[Enum.Material[i7]] = "Glass"
end

for i8, i9 in {"Grass", "LeafyGrass"} do
    u1792[Enum.Material[i9]] = "Grass"
end

for i10, i11 in {"Ground", "Mud", "Snow"} do
    u1792[Enum.Material[i11]] = "Ground"
end

u1792[Enum.Material.Sand] = "Sand"
u1792[Enum.Material.Salt] = "Sand"
u1792[Enum.Material.Water] = "Water"
local u1791 = Instance.new("Part")
u1791.Name = "RRVfxHost"
u1791.Anchored = true
u1791.CanCollide = false
u1791.CanQuery = false
u1791.CanTouch = false
u1791.Transparency = 1
u1791.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
u1791.CFrame = CFrame.new(0, -500, 0)
u1791.Parent = workspace
local u1790 = Instance.new("Folder")
u1790.Name = "RRVfx"
u1790.Parent = workspace
local u1764 = {}
local v9 = nil
local v10 = nil

for i12, i13 in u1793, v9, v10 do
    v3 = {}

    for i14, i15 in i13.list do
        v2 = Instance.new("Attachment")
        v2.Name = i12 .. "_" .. (i15.name or i14)
        v2.Parent = u1791

        table.insert(
            v3,
            {d = i15, e = makeEmitter(i15, v2), att = v2}
        )
    end

    v4 = {list = v3, decal = i13.decal}
    u1764[i12] = v4
end

local u1712 = {}
local u1713 = {}
local u1714 = {}
local u1715 = {}
local u1716 = {}
local u1717 = {}
local u1718 = {}

local function getShell(a1) -- Line: 306; upvalues: u1717 (val), u1789 (val), u1790 (val)
    local v1 = table.remove(u1717)

    if not v1 then
        v1 = Instance.new("Part")
        v1.Anchored = true
        v1.CanCollide = false
        v1.CanQuery = false
        v1.CanTouch = false
        v1.CastShadow = false
        v1.Material = Enum.Material.Metal
        v1.Color = Color3.fromRGB(196, 152, 74)
        local SpecialMesh = Instance.new("SpecialMesh")
        SpecialMesh.MeshType = Enum.MeshType.Cylinder
        SpecialMesh.Parent = v1
    end

    v1.Size = Vector3.new(u1789[a1].size.Z, u1789[a1].size.X, u1789[a1].size.Y)
    v1.Transparency = 0
    v1.Parent = u1790

    return v1
end

RunService.RenderStepped:Connect(function(a1)
    -- Line: 319
    -- upvalues: u1712 (val), u1713 (val), u1714 (val), u1717 (val), u1715 (val), u1716 (val), u1718 (val)
    local v1, v2, v3
    local v4 = os.clock()
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in u1712, v5, v6 do
        v3 = (v4 - j) / i.lightLife

        if v3 >= 1 then
            i.light.Enabled = false
            u1712[i] = nil
        elseif i.light.Parent then
            i.light.Brightness = i.lightBright * (1 - v3)
        else
            i.light.Enabled = false
            u1712[i] = nil
        end
    end

    v5 = nil
    v6 = nil

    for k, n in u1713, v5, v6 do
        if n < v4 or not k.wisp.Parent then
            k.wisp.Enabled = false
            u1713[k] = nil
        end
    end

    for m = #u1714, 1, -1 do
        v1 = u1714[m]
        v1.t = v1.t + v7

        if not (0.5 <= v1.t) then
            v1.vel = v1.vel * math.exp(-4 * v7)
                - Vector3.new(0, v1.grav * v7, 0)
            v1.pos = v1.pos + v1.vel * v7
            v1.rot = v1.rot * CFrame.fromAxisAngle(v1.axis, v1.spin * v7)
            v2 = 0.45 < v1.t and 1 - (v1.t - 0.45) / 0.05 or 1
            v1.part.Size = v1.size * math.max(v2, 0.01)
            v1.part.CFrame = (CFrame.new(v1.pos)) * v1.rot
        else
            v1.part.Parent = nil
            table.insert(u1717, v1.part)
            table.remove(u1714, m)
        end
    end

    for i5 = #u1715, 1, -1 do
        v1 = u1715[i5]
        v1.t = v1.t + v7
        v2 = math.min(v1.len, v1.t * 900)
        v3 = v1.from + v1.dir * v2
        v1.tip.WorldPosition = v3

        if v1.head then
            if not (v1.len <= v2) then
                v1.headTail.WorldPosition = v1.from + v1.dir * math.max(0, v2 - 3.2)
                v1.headTip.WorldPosition = v3
            else
                v1.head:Destroy()

                v1.head = nil
            end
        end

        v3 = math.clamp(v1.t / 2, 0, 1)
        v1.trail.Transparency = NumberSequence.new(v3 * 0.29 + 0.71)
        v1.trail.Width0 = v3 * 0.32 + 0.08
        v1.trail.Width1 = v3 * 0.32 + 0.08

        if 2 <= v1.t then
            v1.root:Destroy()
            table.remove(u1715, i5)
        end
    end

    for i6 = #u1716, 1, -1 do
        v1 = u1716[i6]
        v2 = v1.expire - v4

        if v2 <= 0 then
            v1.part.Parent = nil
            table.insert(u1718, v1)
            table.remove(u1716, i6)
        elseif v2 < 0.5 then
            v1.tex.Transparency = v1.alpha0 + (1 - v1.alpha0) * (1 - v2 / 0.5)
        end
    end
end)

function v5.attachGun(a1, a2, a3)
    -- Line: 371
    -- upvalues: u1781 (val), makeEmitter (val), u1783 (val), fpsCopy (val), u1779 (val), u1787 (val)
    local v1
    local v2 = a3.vfx or "Rifle"
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "RRMuzzle"
    Attachment.CFrame = (a2:Inverse()) * CFrame.new(a3.muzzle)
    Attachment.Parent = a1
    local Attachment_2 = Instance.new("Attachment")
    Attachment_2.Name = "RREject"
    Attachment_2.CFrame = (a2:Inverse())
        * CFrame.new(a3.eject or Vector3.new(0.05000000074505806, 0.30000001192092896, -0.3499999940395355))
    Attachment_2.Parent = a1
    local v3 = {}

    for i, j in u1781[v2] do
        table.insert(
            v3,
            {d = j, e = makeEmitter(j, Attachment)}
        )
    end

    local v4 = {}

    for k, n in u1781[v2] do
        v1 = u1783[n.name]

        if v1 then
            table.insert(
                v4,
                {d = n, e = makeEmitter(fpsCopy(n, v1[1], v1[2]), Attachment)}
            )
        end
    end

    local v5 = u1779[v2]
    local PointLight = Instance.new("PointLight")
    PointLight.Color = Color3.fromRGB(250, 206, 131)
    PointLight.Range = v5.range
    PointLight.Brightness = 0
    PointLight.Shadows = false
    PointLight.Enabled = false
    PointLight.Parent = Attachment

    return {
        att = Attachment,
        eject = Attachment_2,
        list = v3,
        fps = v4,
        light = PointLight,
        lightBright = v5.bright,
        lightFull = v5.bright,
        lightLife = v5.life,
        wisp = makeEmitter(u1787, Attachment),
        kind = v2,
    }
end

function v5.muzzle(a1, a2)
    -- Line: 391
    -- upvalues: u1771 (val), u1712 (val), u1713 (val), u1789 (val), u1714 (val), getShell (val)
    if a1 and a1.att.Parent then
        local n, v1
        local v2 = false
        local RRAimMode = _G.RRAimMode

        if RRAimMode and RRAimMode.viewing and a1.fps then
            local success, err = pcall(RRAimMode.viewing)
            local CurrentCamera = workspace.CurrentCamera
            local v3 = success

            if v3 then
                v3 = false

                if err == true then
                    v3 = false

                    if CurrentCamera ~= nil then
                        v3 = (a1.att.WorldPosition - CurrentCamera.CFrame.Position).Magnitude
                            < 8
                    end
                end
            end

            v2 = v3
        end

        local fps = v2 and a1.fps or a1.list
        local v4 = nil
        local v5 = nil

        for i, j in fps, v4, v5 do
            n = j.d.n or {1}
            v1 = u1771:NextInteger(n[1], n[2] or n[1])

            if v1 > 0 then
                j.e:Emit(v1)
            end
        end

        local lightFull = a1.lightFull or a1.lightBright
        a1.lightBright = lightFull * (if not v2 then 1 else 0.5)
        a1.light.Enabled = true
        a1.light.Brightness = a1.lightBright
        u1712[a1] = (os.clock())

        if not v2 then
            a1.wisp.Enabled = true
            u1713[a1] = os.clock() + 1.2
        end

        v2 = u1789[a1.kind]
        local WorldCFrame = a1.eject.WorldCFrame
        v4 = WorldCFrame.RightVector * math.cos(v2.up)
            + WorldCFrame.UpVector * (math.sin(v2.up))
        v5 = ((CFrame.lookAt(Vector3.new(0, 0, 0), v4)) * CFrame.Angles(0, 0, u1771:NextNumber(0, 6.283185307179586)) * (CFrame.Angles(u1771:NextNumber(0, v2.cone), 0, 0))).LookVector
            * u1771:NextNumber(v2.speed[1], v2.speed[2])
            + (a2 or Vector3.new(0, 0, 0)) * v2.inherit

        if #u1714 < 24 then
            table.insert(
                u1714,
                {
                    t = 0,
                    part = getShell(a1.kind),
                    pos = WorldCFrame.Position,
                    vel = v5,
                    grav = u1771:NextNumber(v2.grav[1], v2.grav[2]),
                    rot = WorldCFrame.Rotation * CFrame.Angles(0, 1.5707963267948966, 0),
                    axis = Vector3.new(u1771:NextNumber(-1, 1), 1, (u1771:NextNumber(-1, 1))).Unit,
                    spin = u1771:NextNumber(10.5, 21),
                    size = Vector3.new(v2.size.Z, v2.size.X, v2.size.Y),
                }
            )
        end
    end
end

function v5.tracer(a1, a2) -- Line: 422; upvalues: u1773 (val), rgb (val), u1790 (val), u1715 (val)
    local v1 = a2 - a1
    local Magnitude = v1.Magnitude

    if Magnitude < 1 then
        return
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "Tracer"
    local Terrain = workspace.Terrain
    local Attachment = Instance.new("Attachment")
    Attachment.WorldPosition = a1
    Attachment.Parent = Terrain
    local Attachment_2 = Instance.new("Attachment")
    Attachment_2.WorldPosition = a1
    Attachment_2.Parent = Terrain
    local Beam = Instance.new("Beam")
    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment_2
    Beam.Texture = u1773.tracerTrail
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.Color = ColorSequence.new(rgb(109, 130, 161))
    Beam.Transparency = NumberSequence.new(0.71)
    Beam.LightEmission = 0
    Beam.LightInfluence = 0.6
    Beam.Width0 = 0.08
    Beam.Width1 = 0.08
    Beam.FaceCamera = true
    Beam.Segments = 1
    Beam.Parent = Folder
    local Attachment_3 = Instance.new("Attachment")
    Attachment_3.WorldPosition = a1
    Attachment_3.Parent = Terrain
    local Attachment_4 = Instance.new("Attachment")
    Attachment_4.WorldPosition = a1
    Attachment_4.Parent = Terrain
    local v2 = Instance.new("Beam")
    v2.Attachment0 = Attachment_3
    v2.Attachment1 = Attachment_4
    v2.Texture = u1773.tracerHead
    v2.TextureMode = Enum.TextureMode.Stretch
    v2.Color = ColorSequence.new(rgb(255, 196, 96))
    v2.LightEmission = 1
    v2.LightInfluence = 0
    v2.Brightness = 4
    v2.Width0 = 0.16
    v2.Width1 = 0.16
    v2.FaceCamera = true
    v2.Segments = 1
    v2.Parent = Folder
    Folder.Parent = u1790

    Folder.Destroying:Connect(function()
        -- Line: 442
        -- upvalues: Attachment (val), Attachment_2 (val), Attachment_3 (val), Attachment_4 (val)
        Attachment:Destroy()
        Attachment_2:Destroy()
        Attachment_3:Destroy()
        Attachment_4:Destroy()
    end)

    table.insert(
        u1715,
        {
            t = 0,
            root = Folder,
            from = a1,
            dir = v1 / Magnitude,
            len = Magnitude,
            tip = Attachment_2,
            trail = Beam,
            head = v2,
            headTail = Attachment_3,
            headTip = Attachment_4,
        }
    )

    if #u1715 > 40 then
        table.remove(u1715, 1).root:Destroy()
    end
end

local function surfaceOf(a1, a2) -- Line: 447; upvalues: u1793 (val), u1792 (val)
    local Attribute, v1
    local Parent = a1

    while Parent do
        if Parent == workspace then
            break
        end

        Attribute = Parent:GetAttribute("RRSurface")

        if Attribute and u1793[Attribute] then
            return Attribute
        end

        Parent = Parent.Parent
    end

    if v2 then
        local v3 = v2:FindFirstAncestorOfClass("Model")

        if v3 and v3:FindFirstChildOfClass("Humanoid") then
            return "Body"
        end

        local Cars = workspace:FindFirstChild("Cars")

        if Cars and v2:IsDescendantOf(Cars) and v1 ~= Enum.Material.Glass then
            return "Metal"
        end
    end

    return u1792[v1] or "Default"
end

v5.surfaceOf = surfaceOf

local function getDecal() -- Line: 464; upvalues: u1718 (val), u1773 (val)
    local v1 = table.remove(u1718)

    if not v1 then
        local Part = Instance.new("Part")
        Part.Name = "RRMark"
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.CastShadow = false
        local Texture = Instance.new("Texture")
        Texture.Texture = u1773.decals
        Texture.Face = Enum.NormalId.Front
        Texture.Parent = Part
        v1 = {part = Part, tex = Texture}
    end

    return v1
end

local function placeDecal(a1, a2, a3, a4)
    -- Line: 474
    -- upvalues: u1771 (val), getDecal (val), u1790 (val), u1716 (val), u1718 (val)
    if a1 and a4 and a4.Anchored then
        local v1 = u1771:NextNumber(a1.size[1], a1.size[2])
        local v2 = a1.rect and v1 * 1.53 or v1
        local v3 = getDecal()
        v3.part.Size = Vector3.new(v1, v2, 0.05)
        local v4 = CFrame.lookAt(a2 + a3 * 0.03, a2 + a3 * 2, if not (0.95 < (math.abs(a3.Y))) then Vector3.new(0, 1, 0) else Vector3.new(1, 0, 0))

        if not a1.rect then
            v4 = v4 * CFrame.Angles(0, 0, u1771:NextNumber(0, 6.283185307179586))
        end

        v3.part.CFrame = v4
        v4 = a1.cells[u1771:NextInteger(1, #a1.cells)]
        v3.tex.StudsPerTileU = v1 * 4
        v3.tex.StudsPerTileV = v2 * 4
        v3.tex.OffsetStudsU = -(v4 % 4) * v1
        v3.tex.OffsetStudsV = -math.floor(v4 / 4) * v2
        local tex_2 = v3.tex
        local tint = a1.tint or Color3.new(1, 1, 1)
        tex_2.Color3 = tint
        v3.alpha0 = a1.alpha or 0.4
        v3.tex.Transparency = v3.alpha0
        v3.expire = os.clock() + u1771:NextNumber(2, 3)
        v3.part.Parent = u1790

        table.insert(u1716, v3)

        if #u1716 > 60 then
            v4 = table.remove(u1716, 1)
            v4.part.Parent = nil

            table.insert(u1718, v4)
        end
    end
end

function v5.impact(a1, a2, a3, a4, a5)
    -- Line: 497
    -- upvalues: u1790 (val), u1791 (val), surfaceOf (val), u1764 (val), u1771 (val), placeDecal (val)
    local CurrentCamera, Magnitude, lookAt, n, v1, v2, v3, v4, v5, v6, v7

    if a2 and a3 then
        v4 = surfaceOf(a3, a4 or a3 and a3:IsA("BasePart") and a3.Material or Enum.Material.Plastic)
        v5 = u1764[v4]

        if not v5 then
            return
        end

        CurrentCamera = workspace.CurrentCamera
        Magnitude = CurrentCamera and (CurrentCamera.CFrame.Position - a1).Magnitude or 0

        if Magnitude > 420 then
            return
        end

        v6 = Magnitude > 160
        lookAt = CFrame.lookAt
        v2 = if not (0.95 < (math.abs(a2.Y))) then
            Vector3.new(0, 1, 0)
        else
            Vector3.new(1, 0, 0)
        v7 = lookAt(a1, a1 + a2, v2)
        v1 = nil
        v2 = nil

        for i, j in v5.list, v1, v2 do
            if not v6 or j.d.far then
                if j.d.orient ~= "up" then
                    j.att.WorldCFrame = v7 * CFrame.new(0, 0, -(j.d.offset or 0))
                else
                    j.att.WorldCFrame = CFrame.new(a1 + a2 * (j.d.offset or 0))
                end

                n = j.d.n or {1}
                v3 = u1771:NextInteger(n[1], n[2] or n[1])

                if v3 > 0 then
                    j.e:Emit(v3)
                end
            end
        end

        if not v6 then
            placeDecal(v5.decal, a1, a2, a3)
        end

        return v4, a1, a3
    end

    v4 = RaycastParams.new()
    v4.FilterType = Enum.RaycastFilterType.Exclude
    v4.FilterDescendantsInstances = {u1790, u1791, workspace.CurrentCamera}
    local Unit = a5 and (a1 - a5).Unit or Vector3.new(0, -1, 0)
    v6 = workspace:Raycast(a1 - Unit * 0.6, Unit * 1.2, v4)

    if not v6 then
        return nil
    end

    a2 = v6.Normal
    a3 = v6.Instance
    a4 = v6.Material
    a1 = v6.Position
    v4 = surfaceOf(a3, a4 or a3 and a3:IsA("BasePart") and a3.Material or Enum.Material.Plastic)
    v5 = u1764[v4]

    if not v5 then
        return
    end

    CurrentCamera = workspace.CurrentCamera
    Magnitude = CurrentCamera and (CurrentCamera.CFrame.Position - a1).Magnitude or 0

    if Magnitude > 420 then
        return
    end

    v6 = Magnitude > 160
    lookAt = CFrame.lookAt
    v2 = if not (0.95 < (math.abs(a2.Y))) then
        Vector3.new(0, 1, 0)
    else
        Vector3.new(1, 0, 0)
    v7 = lookAt(a1, a1 + a2, v2)
    v1 = nil
    v2 = nil

    for k, n2 in v5.list, v1, v2 do
        if not v6 or n2.d.far then
            if n2.d.orient ~= "up" then
                n2.att.WorldCFrame = v7 * CFrame.new(0, 0, -(n2.d.offset or 0))
            else
                n2.att.WorldCFrame = CFrame.new(a1 + a2 * (n2.d.offset or 0))
            end

            n = n2.d.n or {1}
            v3 = u1771:NextInteger(n[1], n[2] or n[1])

            if v3 > 0 then
                n2.e:Emit(v3)
            end
        end
    end

    if not v6 then
        placeDecal(v5.decal, a1, a2, a3)
    end

    return v4, a1, a3
end

return v5