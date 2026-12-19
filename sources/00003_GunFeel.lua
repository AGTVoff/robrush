-- Instance: ReplicatedStorage.RobRushWeapons.GunFeel
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushWeapons.GunFeel
-- Decompile time: 18.28 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local RRData = require(script.Parent:WaitForChild("RRData"))
local v1 = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Rig"))
local u34 = {}
u34.M = 3.571428571428571 * v1.WORLD
u34.BODY = v1.HEIGHT / 6.45
local M = u34.M
u34.RR = RRData
u34.BLOCKABLE = 3.5
u34.TICK = 0.1
u34.CAM = {
    fov = 60,
    sprintFov = 62,
    aimSwitch = 0.18,
    shoulderSwitch = 0.2,
    stand = {1.3, 0.45, 0.033, 0.05, 0.28, 2},
    crouch = {0.7, 0.45, 0.02, 0.05, 0.3, 2},
    aimStand = {1.3, 0.33, 0.11, 0.2, 0.24, 1},
    aimCrouch = {0.72, 0.32, 0.1, 0.18, 0.25, 1},
    sprint = {1.3, 0, 0, 0, 0, 2.1},
}

function u34.clamp01(a1) -- Line: 47
    if a1 < 0 then
        return 0
    end

    if a1 > 1 then
        return 1
    end

    return a1
end

local u81 = Random.new()

local function uni(a1) -- Line: 50; upvalues: u81 (val)
    if a1 == 0 then
        return 0
    end

    return (u81:NextNumber(-a1, a1))
end

function u34.smoothDamp(a1, a2, a3, a4, a5) -- Line: 52
    local v1 = 2 / math.max(0.0001, a4)
    local v2 = v1 * a5
    local v3 = 1 / (1 + v2 + 0.48 * v2 * v2 + 0.235 * v2 * v2 * v2)
    v2 = a1 - a2
    local v4 = a2
    local v5 = a1 - v2
    local v6 = (a3 + v1 * v2) * a5
    local v7 = (a3 - v1 * v6) * v3
    v1 = v5 + (v2 + v6) * v3

    if 0 < v4 - a1 == (v4 < v1) then
        v7 = a5 > 0 and (v4 - v4) / a5 or 0
    end

    return v1, v7
end

function u34.curve(a1, a2) -- Line: 70
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = #a1

    if a2 <= a1[1][1] then
        return a1[1][2]
    end

    if a1[v9][1] <= a2 then
        return a1[v9][2]
    end

    local v10 = v9 - 1

    for i = 1, v10 do
        v5 = a1[i]
        v6 = a1[i + 1]

        if a2 <= v6[1] then
            v7 = v5[4] or 0
            v8 = v6[3] or 0

            if v7 ~= (1 / 0) and v7 ~= (-1 / 0) and v8 ~= (1 / 0) and v8 ~= (-1 / 0) then
                v1 = v6[1] - v5[1]
                v2 = (a2 - v5[1]) / v1
                v3 = v2 * v2
                v4 = v2 * v2 * v2

                return (2 * v4 - 3 * v3 + 1) * v5[2] + (v4 - 2 * v3 + v2) * v1 * v7
                    + (-2 * v4 + 3 * v3) * v6[2]
                    + (v4 - v3) * v1 * v8
            end

            return v5[2]
        end
    end

    return a1[v9][2]
end

local function lerpTri(a1, a2, a3) -- Line: 87
    local v1 = {}

    for i = 1, 6 do
        v1[i] = a1[i] + (a2[i] - a1[i]) * a3
    end

    return v1
end

u34.lerpTri = lerpTri

function u34.tripod(a1, a2, a3, a4) -- Line: 95; upvalues: M (val), u34 (val)
    local v1 = M * u34.BODY
    local v2 = Vector3.new(a2.X, 0, a2.Z)
    v2 = 0.0001 < v2.Magnitude and v2.Unit or Vector3.new(0, 0, -1)
    local v3 = v2:Cross((Vector3.new(0, 1, 0)))
    local v4 = v3:Cross(a2)
    local Unit_2 = 0.0001 < v4.Magnitude and v4.Unit or Vector3.new(0, 1, 0)
    local v5 = a1 + Vector3.new(0, a3[1] * v1, 0)
        + (v3 * (a3[2] * (a4 or 1)) + Vector3.new(0, 1, 0) * a3[3] + v2 * a3[4])
            * v1
        + Unit_2 * (a3[5] * v1)

    return v5 - a2 * (a3[6] * v1), v5
end

local u87 = nil
local u88 = {}
local u89 = {}
local u90 = {}
local u91 = {}
local u92 = {}

local function resetAll(a1) -- Line: 113; upvalues: u88 (val), u89 (val), u90 (val), u91 (val), u92 (val)
    u88.value = a1 and a1.spread.ss[1] or 0
    u88.acc = 0
    u88.shot = false
    u89.target = Vector2.zero
    u89.random = Vector2.zero
    u89.current = Vector2.zero
    u89.start = Vector2.zero
    u89.decayTs = 0
    u89.attackStart = 0
    u89.attackDur = 0
    u89.attacking = false
    u89.shot = nil
    u90.fovT = 0
    u90.fov = 0
    u90.fovV = 0
    u90.fovIn = 0
    u90.fovEnd = 0
    u90.fovOut = 0
    u90.rollT = 0
    u90.roll = 0
    u90.rollV = 0
    u90.rollIn = 0
    u90.rollEnd = 0
    u90.rollOut = 0
    u90.shotFrame = false
    u91.base = 0
    u91.target = 0
    u91.vel = 0
    u91.decayTs = 0
    u91.pulse = 0
    u91.pulseT = -10
    u91.move = 0
    u91.air = 0
    u91.last = 0
    u91.shot = false
    u92.x = 0
    u92.y = 0
    u92.vx = 0
    u92.vy = 0
end

resetAll(nil)

function u34.setWeapon(a1) -- Line: 123; upvalues: u87 (ref), resetAll (val)
    local rr = a1 and a1.rr or nil

    if rr ~= u87 then
        u87 = rr
        resetAll(rr)
    end
end

function u34.data() -- Line: 127; upvalues: u87 (ref)
    return u87
end

local function stateOf(a1) -- Line: 131
    if a1.air then
        return "air"
    end

    if a1.aimed then
        return "aim"
    end

    if a1.moving then
        if a1.crouch then
            return "mc"
        end

        return "ms"
    end

    if a1.crouch then
        return "sc"
    end

    return "ss"
end

function u34.spreadStep(a1, a2) -- Line: 137; upvalues: u87 (ref), u88 (val), u34 (val)
    if not u87 then
        return
    end

    u88.acc = u88.acc + a1
    local spread = u87.spread
    local v1 = spread[if not a2.air then if not a2.aimed then if not a2.moving then if not a2.crouch then "ss" else "sc" else if not a2.crouch then "ms" else "mc" else "aim" else "air"]

    while true do
        if not (u34.TICK <= u88.acc) then
            break
        end

        u88.acc = u88.acc - u34.TICK
        u88.value = math.clamp(u88.value + (u88.shot and u87.spread.inc or -u87.spread.dec), v1[1], v1[2])
        u88.shot = false
    end
end

function u34.spread() -- Line: 148; upvalues: u88 (val)
    return u88.value
end

u34.SPREAD_EASE = 0.9

function u34.cast(a1, a2, a3) -- Line: 158
    local v1

    for i = 1, 8 do
        v1 = workspace:Raycast(a1, a2, a3)

        if v1 and v1.Instance.Name == "HumanoidRootPart" then
            continue
        end

        return v1
    end

    return nil
end

local function rayParams(a1) -- Line: 166
    local v1 = RaycastParams.new()
    v1.FilterType = Enum.RaycastFilterType.Exclude
    v1.FilterDescendantsInstances = a1

    return v1
end

function u34.computeShot(a1, a2, a3, a4, a5, a6)
    -- Line: 174
    -- upvalues: u34 (val), lerpTri (val), M (val), u88 (val), u81 (val), RRData (val)
    local fromEulerAnglesYXZ, v1, v2, v3, v4, v5, v6, v7
    local rr = a1.rr
    local LookVector = a4.LookVector
    local Position = a4.Position
    _, v1 = u34.tripod(a2, LookVector, (lerpTri(rr.shotPos.stand, rr.shotPos.crouch, a3)))
    local v8 = math.max(0, ((v1 - Position):Dot(LookVector)))
    local v9 = rr.dmg.range * M
    local v10 = RaycastParams.new()
    v10.FilterType = Enum.RaycastFilterType.Exclude
    v10.FilterDescendantsInstances = a6
    local v11 = Position + LookVector * v8
    local v12 = u34.cast(v11, LookVector * v9, v10)
    local Position_2 = v12 and v12.Position or v11 + LookVector * v9
    local v13 = Position
    local Unit = LookVector
    local v14 = v8
    local v15 = false
    v12 = Position_2 - v1

    if 0.05 < v12.Magnitude then
        v11 = u34.cast(v1, v12, v10)

        if v11
            and 0.05 < (v11.Position - Position_2).Magnitude
            and (v11.Position - v1).Magnitude < u34.BLOCKABLE * M then
            v13 = v1
            Unit = v12.Unit
            v14 = 0
            v15 = true
        end
    end

    local v16 = u88.value * u34.SPREAD_EASE
    v12 = Unit:Cross((Vector3.new(0, 1, 0)))
    v12 = 0.0001 < v12.Magnitude and v12.Unit or Vector3.new(1, 0, 0)
    local Unit_3 = v12:Cross(Unit).Unit
    local v17 = if v16 ~= 0 then u81:NextNumber(-v16, v16) else 0
    local v18 = if v16 ~= 0 then u81:NextNumber(-v16, v16) else 0
    local Unit_4 = (Unit + v12 * v17 + Unit_3 * v18).Unit
    local PATTERNS = RRData.PATTERNS
    local aimPattern = a5 and rr.aimPattern or rr.hipPattern
    local SingleShot = PATTERNS[aimPattern] or RRData.PATTERNS.SingleShot
    v12 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit_4)
    v1 = {}
    local v19 = nil
    local v20 = nil

    for i, j in SingleShot, v19, v20 do
        if j[1] ~= 0 or j[2] ~= 0 or j[3] ~= 0 or j[4] ~= 0 then
            fromEulerAnglesYXZ = CFrame.fromEulerAnglesYXZ
            v4 = j[2]
            v6 = j[4]
            v2 = -(v4 + (if v6 ~= 0 then u81:NextNumber(-v6, v6) else 0))
            v5 = j[1]
            v7 = j[3]
            v3 = -(v5 + (if v7 ~= 0 then u81:NextNumber(-v7, v7) else 0))
            v1[i] = (v12 * fromEulerAnglesYXZ(v2, v3, 0)).LookVector
        else
            v1[i] = Unit_4
        end
    end

    u88.shot = true

    return {
        origin = v13,
        dir = Unit_4,
        start = v14,
        pellets = v1,
        spreadX = v17,
        spreadY = v18,
        range = v9,
        blocked = v15,
        params = v10,
    }
end

function u34.castPellet(a1, a2) -- Line: 217; upvalues: u34 (val)
    local v1 = a1.origin + a2 * a1.start
    return (u34.cast(v1, a2 * a1.range, a1.params)), v1
end

function u34.recoilShot(a1) -- Line: 224; upvalues: u89 (val)
    u89.shot = a1
end

function u34.recoilStep(a1, a2) -- Line: 227; upvalues: u87 (ref), u89 (val), u81 (val)
    local v1, v2, v3, v4, v5, v6, v7

    if not u87 then
        return Vector2.zero
    end

    local recoil = u87.recoil
    local v8 = os.clock()
    local current = u89.current

    if u89.shot then
        local shot = u89.shot
        u89.shot = nil

        if u89.attacking and u89.attackDur <= v8 - u89.attackStart then
            u89.current = u89.target + u89.random
        end

        v5 = shot % (#recoil.off // 2) * 2
        u89.decayTs = v8 + recoil.delay

        if shot == 0 then
            u89.target = u89.current
        end

        local new = Vector2.new
        local bullet = recoil.bullet
        local bullet_2 = recoil.bullet
        v1 = if bullet_2 ~= 0 then u81:NextNumber(-bullet_2, bullet_2) else 0
        v4 = new(if bullet ~= 0 then u81:NextNumber(-bullet, bullet) else 0, v1)
        local new_2 = Vector2.new
        local cum = recoil.cum
        local cum_2 = recoil.cum
        v1 = if cum_2 ~= 0 then u81:NextNumber(-cum_2, cum_2) else 0
        v3 = new_2(if cum ~= 0 then u81:NextNumber(-cum, cum) else 0, v1)
        u89.start = u89.current
        u89.random = v4
        u89.attackStart = v8
        u89.target = u89.target
            + (Vector2.new(recoil.off[v5 + 1], recoil.off[v5 + 2]) + v3)
        u89.attackDur = recoil.attack
        u89.attacking = true
    end

    if not u89.attacking and u89.decayTs <= v8 then
        u89.target = Vector2.zero
        u89.random = Vector2.zero
        u89.start = Vector2.zero
        u89.attackStart = 0
    end

    if a1 and 1e-07 < u89.target.Magnitude then
        local v9, v10

        local function axis(a1, a2, a3, a4, a5) -- Line: 256
            if 1e-07 < (math.abs(a1)) and 1e-07 < (math.abs(a2)) and a1 >= 0 ~= (a2 >= 0) then
                if (math.abs(a1)) < math.abs(a2) then
                    return a2 + a1, a3 + a1, a4 + a1, a5 + a1
                end

                return 0, 0, 0, 0
            end

            return a2, a3, a4, a5
        end

        local X = a1.X
        local X_2 = u89.target.X
        local X_3 = u89.current.X
        local X_4 = u89.start.X
        local X_5 = current.X

        if not (1e-07 < (math.abs(X)))
            or not (1e-07 < (math.abs(X_2)))
            or X >= 0 == (X_2 >= 0) then
            v4 = X_2
            v5 = X_3
            v6 = X_4
            v7 = X_5
        elseif not ((math.abs(X)) < math.abs(X_2)) then
            v4 = 0
            v5 = 0
            v6 = 0
            v7 = 0
        else
            v4 = X_2 + X
            v5 = X_3 + X
            v6 = X_4 + X
            v7 = X_5 + X
        end

        local Y = a1.Y
        local Y_2 = u89.target.Y
        local Y_3 = u89.current.Y
        local Y_4 = u89.start.Y
        local Y_5 = current.Y

        if not (1e-07 < (math.abs(Y)))
            or not (1e-07 < (math.abs(Y_2)))
            or Y >= 0 == (Y_2 >= 0) then
            v1 = Y_2
            v2 = Y_3
            v9 = Y_4
            v10 = Y_5
        elseif not ((math.abs(Y)) < math.abs(Y_2)) then
            v1 = 0
            v2 = 0
            v9 = 0
            v10 = 0
        else
            v1 = Y_2 + Y
            v2 = Y_3 + Y
            v9 = Y_4 + Y
            v10 = Y_5 + Y
        end

        local v11 = Vector2.new(v4, v1)
        local v12 = Vector2.new(v5, v2)
        local v13 = Vector2.new(v6, v9)
        current = Vector2.new(v7, v10)
        u89.target = v11
        u89.current = v12
        u89.start = v13
    end

    v3 = u89.target + u89.random

    if not u89.attacking then
        local current_2 = u89.current
        v7 = v3 - u89.current
        v2 = a2 * recoil.ease
        v4 = current_2 + v7 * (if not (v2 < 0) then if not (v2 > 1) then v2 else 1 else 0)
    else
        if not (0 < u89.attackDur) then
            v5 = 1
        else
            v6 = (v8 - u89.attackStart) / u89.attackDur
            v5 = (if not (v6 < 0) then if not (v6 > 1) then v6 else 1 else 0) or 1
        end

        if not (v5 >= 1) then
            v4 = u89.start + (v3 - u89.start) * (3 * v5 * v5 - 2 * v5 * v5 * v5)
        else
            v4 = v3
            u89.attacking = false
        end
    end

    u89.current = v4

    return v4 - current
end

function u34.kickShot() -- Line: 285; upvalues: u87 (ref), u90 (val), u81 (val)
    if not u87 then
        return
    end

    local cam = u87.cam
    local v1 = os.clock()
    u90.fovT = cam.fov
    u90.fovIn = cam.fovIn
    u90.fovEnd = v1 + cam.fovIn
    u90.fovOut = cam.fovOut

    if cam.fovIn <= 1e-06 then
        u90.fov = u90.fovT
    end

    local v2 = (if not (0.5 < (u81:NextNumber())) then -1 else 1) * cam.roll
    local disp = cam.disp
    u90.rollT = v2 + (if disp ~= 0 then u81:NextNumber(-disp, disp) else 0)
    u90.rollIn = cam.rollIn
    u90.rollEnd = v1 + cam.rollIn
    u90.rollOut = cam.rollOut

    if cam.rollIn <= 1e-06 then
        u90.roll = u90.rollT
    end

    u90.shotFrame = true
end

function u34.kickStep(a1) -- Line: 297; upvalues: u90 (val), u34 (val)
    local v1, v2
    local v3 = os.clock()
    local shotFrame = u90.shotFrame
    u90.shotFrame = false

    if v3 < u90.fovEnd then
        v1, v2 = u34.smoothDamp(u90.fov, u90.fovT, u90.fovV, u90.fovIn, a1)
        u90.fov = v1
        u90.fovV = v2
    elseif not shotFrame then
        v1, v2 = u34.smoothDamp(u90.fov, 0, u90.fovV, u90.fovOut, a1)
        u90.fov = v1
        u90.fovV = v2
    end

    if v3 < u90.rollEnd then
        v1, v2 = u34.smoothDamp(u90.roll, u90.rollT, u90.rollV, u90.rollIn, a1)
        u90.roll = v1
        u90.rollV = v2
    elseif not shotFrame then
        v1, v2 = u34.smoothDamp(u90.roll, 0, u90.rollV, u90.rollOut, a1)
        u90.roll = v1
        u90.rollV = v2
    end

    return u90.fov, u90.roll
end

function u34.fakeShot() -- Line: 308; upvalues: u91 (val)
    u91.shot = true
end

function u34.crosshairStep(a1, a2) -- Line: 310; upvalues: u87 (ref), u91 (val), u34 (val)
    local v1

    if not u87 then
        return 0, 0
    end

    local view = u87.view
    local v2 = os.clock()
    local v3 = u91
    local move = v3.move
    local v4 = (if not a2.moving then 0 else 1) - u91.move
    local v5 = a1 * view.moveSpeed
    v3.move = move + v4 * (if not (v5 < 0) then if not (v5 > 1) then v5 else 1 else 0)
    v3 = u91
    local air = v3.air
    v4 = (if not a2.air then 0 else 1) - u91.air
    v5 = a1 * view.airSpeed
    v3.air = air + v4 * (if not (v5 < 0) then if not (v5 > 1) then v5 else 1 else 0)

    if u91.shot then
        u91.shot = false
        u91.vel = 0
        v1 = u91.target + view.acc
        u91.target = if not (v1 < 0) then if not (v1 > 1) then v1 else 1 else 0
        v1, v4 = u34.smoothDamp(u91.base, u91.target, u91.vel, view.attack, a1)
        u91.base = v1
        u91.vel = v4
        u91.decayTs = v2 + (if not view.duringFire then u87.cd else 0) + 0.05 + view.delay
        local force = view.force
        u91.pulse = if not (force < 0) then if not (force > 1) then force else 1 else 0
        u91.pulseT = v2
    elseif v2 < u91.decayTs then
        v1, v4 = u34.smoothDamp(u91.base, u91.target, u91.vel, view.attack, a1)
        u91.base = v1
        u91.vel = v4
    elseif not (1e-06 < u91.base) then
        u91.vel = 0
        u91.target = 0
    else
        v1, v4 = u34.smoothDamp(u91.base, 0, u91.vel, view.decay, a1)
        u91.base = v1
        u91.vel = v4
        u91.target = u91.base
    end

    v3 = u91.pulse * 0.15
    v1 = 1 - (v2 - u91.pulseT) / 0.04
    local v6 = if not (v1 < 0) then if not (v1 > 1) then v1 else 1 else 0
    v1 = (1 - v3) * u91.base + v6 * v3
    u91.last = if not (v1 < 0) then if not (v1 > 1) then v1 else 1 else 0
    v1 = a2.aim or 0
    v6 = if not (v1 < 0) then if not (v1 > 1) then v1 else 1 else 0
    v3 = view.hip[1] + (view.move[1] - view.hip[1]) * u91.move
    v1 = view.hip[2] + (view.move[2] - view.hip[2]) * u91.move
    v4 = v3 + (view.aim[1] - v3) * v6
    v3 = v1 + (view.aim[2] - v1) * v6
    v1 = v4 + (view.air[1] - v4) * u91.air

    return v1 + (v3 + (view.air[2] - v3) * u91.air - v1) * v2, view.aimType
end

function u34.fakeSpread() -- Line: 345; upvalues: u91 (val)
    return u91.last
end

function u34.pointKick(a1, a2) -- Line: 347; upvalues: u92 (val)
    local v1 = a1 * 600
    local v2 = -a2 * 600
    u92.x = v1
    u92.y = v2
    u92.vx = 0
    u92.vy = 0
end

function u34.pointStep(a1) -- Line: 348; upvalues: u92 (val), u34 (val)
    local v1, v2 = u34.smoothDamp(u92.x, 0, u92.vx, 0.08, a1)
    u92.x = v1
    u92.vx = v2
    v1, v2 = u34.smoothDamp(u92.y, 0, u92.vy, 0.08, a1)
    u92.y = v1
    u92.vy = v2

    return u92.x, u92.y
end

local function slerpQ(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 356
    local v1, v2, v3, v4
    local v5 = a1 * a5 + a2 * a6 + a3 * a7 + a4 * a8

    if v5 < 0 then
        v5 = -v5
        a5 = -a5
        a6 = -a6
        a7 = -a7
        a8 = -a8
    end

    if not (v5 > 0.9995) then
        v3 = math.acos(v5)
        v4 = math.sin(v3)
        v1 = math.sin((1 - a9) * v3) / v4
        v2 = math.sin(a9 * v3) / v4
    else
        v1 = 1 - a9
        v2 = a9
    end

    v3 = a1 * v1 + a5 * v2
    v4 = a2 * v1 + a6 * v2
    local v6 = a3 * v1 + a7 * v2
    local v7 = a4 * v1 + a8 * v2
    v2 = math.sqrt(v3 * v3 + v4 * v4 + v6 * v6 + v7 * v7)

    return v3 / v2, v4 / v2, v6 / v2, v7 / v2
end

local u120 = setmetatable(
    {},
    {__mode = "k"}
)
local u124 = setmetatable(
    {},
    {__mode = "k"}
)

local function nextClip(a1, a2, a3) -- Line: 371; upvalues: u124 (val), u81 (val)
    local last, v1, v2, v3, v4, v5, v6

    if a3 == 0 and a2.ik.burst then
        return a2.ik.burst
    end

    local shots = a2.ik.shots

    if #shots == 0 then
        return nil
    end

    local v7 = u124[a1]

    if not v7 then
        v3 = table.clone(shots)

        for i2 = #v3, 2, -1 do
            v6 = u81:NextInteger(1, i2)
            v1 = v3[v6]
            v2 = v3[i2]
            v3[i2] = v1
            v3[v6] = v2
        end

        last = v7 and v7.last

        if last and v3[1] == last and #v3 > 1 then
            v4 = v3[2]
            v5 = v3[1]
            v3[1] = v4
            v3[2] = v5
        end

        u124[a1] = {i = 1, order = v3, r = a2, last = last}
    elseif v7.r ~= a2 then
        v3 = table.clone(shots)

        for j = #v3, 2, -1 do
            v6 = u81:NextInteger(1, j)
            v1 = v3[v6]
            v2 = v3[j]
            v3[j] = v1
            v3[v6] = v2
        end

        last = v7 and v7.last

        if last and v3[1] == last and #v3 > 1 then
            v4 = v3[2]
            v5 = v3[1]
            v3[1] = v4
            v3[2] = v5
        end

        u124[a1] = {i = 1, order = v3, r = a2, last = last}
    else
        local i = v7.i

        if #v7.order < i then
            v3 = table.clone(shots)

            for k = #v3, 2, -1 do
                v6 = u81:NextInteger(1, k)
                v1 = v3[v6]
                v2 = v3[k]
                v3[k] = v1
                v3[v6] = v2
            end

            last = v7 and v7.last

            if last and v3[1] == last and #v3 > 1 then
                v4 = v3[2]
                v5 = v3[1]
                v3[1] = v4
                v3[2] = v5
            end

            u124[a1] = {i = 1, order = v3, r = a2, last = last}
        end
    end

    local v8 = v7.order[v7.i]
    v7.i = v7.i + 1
    v7.last = v8

    return v8
end

function u34.bodyKick(a1, a2, a3) -- Line: 388; upvalues: nextClip (val), RRData (val), u120 (val)
    local rr = a2 and a2.rr

    if rr and a1 then
        local v1 = nextClip(a1, rr, a3 or 0)
        local v2 = v1 and RRData.IK[v1]

        if not v2 then
            return
        end

        v1 = u120[a1]

        if not v1 then
            u120[a1] = {bones = {}}
        end

        local v3 = os.clock()
        v1.clip = v2
        v1.t0 = v3
    end
end

function u34.additive(a1) -- Line: 399; upvalues: u120 (val), RRData (val), slerpQ (val)
    local v1 = u120[a1]

    if v1 and v1.clip then
        local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20
        local clip = v1.clip
        local v21 = os.clock() - v1.t0

        if clip[1] <= v21 then
            v1.clip = nil
            return nil
        end

        if not (0 < clip[2]) then
            v19 = 1
        else
            v20 = (math.min(v21, clip[1] - v21)) / clip[2]
            v19 = (if not (v20 < 0) then if not (v20 > 1) then v20 else 1 else 0) or 1
        end

        v20 = 0 < clip[1] and v21 / clip[1] or 1
        v21 = {}
        local v22 = clip[3]
        local v23 = #v22

        for i = 1, v23, 2 do
            v2 = v22[i]
            v3 = RRData.TR[v22[i + 1]]
            v12 = #v3 // 5
            v4 = nil
            v5 = nil
            v6 = nil
            v7 = nil

            if v20 <= v3[1] then
                v4 = v3[2]
                v5 = v3[3]
                v6 = v3[4]
                v7 = v3[5]
            elseif not (v3[(v12 - 1) * 5 + 1] <= v20) then
                v8 = v12 - 2

                for j = 0, v8 do
                    v11 = j * 5
                    v13 = (j + 1) * 5

                    if v20 <= v3[v13 + 1] then
                        v14 = (v20 - v3[v11 + 1])
                            / math.max(1e-06, v3[v13 + 1] - v3[v11 + 1])
                        v15, v16, v17, v18 = slerpQ(v3[v11 + 2], v3[v11 + 3], v3[v11 + 4], v3[v11 + 5], v3[v13 + 2], v3[v13 + 3], v3[v13 + 4], v3[v13 + 5], v14)
                        v4 = v15
                        v5 = v16
                        v6 = v17
                        v7 = v18
                        break
                    end
                end
            else
                v8 = (v12 - 1) * 5
                v4 = v3[v8 + 2]
                v5 = v3[v8 + 3]
                v6 = v3[v8 + 4]
                v7 = v3[v8 + 5]
            end

            if v4 and v19 < 1 then
                v8, v9, v10, v11 = slerpQ(0, 0, 0, 1, v4, v5, v6, v7, v19)
                v4 = v8
                v5 = v9
                v6 = v10
                v7 = v11
            end

            if v4 then
                v3 = v1.bones[v2]

                if v3 == nil then
                    v12 = a1:FindFirstChild("RootPart")
                    v3 = v12 and v12:FindFirstChild(v2, true) or false
                    v1.bones[v2] = v3
                end

                if v3 and v3.Parent then
                    v21[v3] = (CFrame.new(0, 0, 0, v4, -v5, -v6, v7))
                end
            end
        end

        return v21
    end

    return nil
end

local u128 = {
    {0, 0, 0, 0},
    {0.1014, 1.0007, 1.2099, (1 / 0)},
    {0.2983, 1.0007, (1 / 0), -0.1266},
    {0.5996, -0.0041, -0.3642, 0},
    {1, 0, 0, 0},
}
u34.COLORS = {
    white = Color3.new(1, 1, 1),
    red = Color3.new(1, 0.2824, 0.2824),
    blue = Color3.new(0, 0.651, 0.9255),
}
local u170 = {}
local u171 = nil

local function popupRoot() -- Line: 447; upvalues: u171 (ref), Players (val)
    if u171 and u171.Parent then
        return u171
    end

    u171 = Instance.new("ScreenGui")
    u171.Name = "RRDamagePopups"
    u171.ResetOnSpawn = false
    u171.IgnoreGuiInset = true
    u171.DisplayOrder = 5
    u171.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

    return u171
end

function u34.popup(a1, a2, a3, a4, a5)
    -- Line: 454
    -- upvalues: u171 (ref), Players (val), u34 (val), u170 (val), u81 (val)
    if typeof(a1) ~= "Vector3" then
        return
    end

    if not u171 or not u171.Parent then
        u171 = Instance.new("ScreenGui")
        u171.Name = "RRDamagePopups"
        u171.ResetOnSpawn = false
        u171.IgnoreGuiInset = true
        u171.DisplayOrder = 5
        u171.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
    end

    local v1 = math.max(0.5, workspace.CurrentCamera.ViewportSize.Y / 1080)
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(v1 * 300, v1 * 50)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.FontFace = a5
        or Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
    local v2 = v1 * 34
    TextLabel.TextSize = v2 * (if not a3 then 1 else 1.1)
    local blue = a4 and u34.COLORS.blue
        or a3 and u34.COLORS.red or u34.COLORS.white
    TextLabel.TextColor3 = blue
    TextLabel.Text = tostring((math.floor(((tonumber(a2)) or 0) + 0.5)))
    TextLabel.TextTransparency = 1
    TextLabel.Parent = Frame
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Thickness = 1.2
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel
    Frame.Visible = false
    Frame.Parent = u171

    table.insert(
        u170,
        {
            gui = Frame,
            label = TextLabel,
            stroke = UIStroke,
            pos = a1,
            t0 = os.clock(),
            right = 0.5 < (u81:NextNumber()),
            rx = 80 + u81:NextNumber() * 40,
            ry = 80 + u81:NextNumber() * 40,
            s = v1,
        }
    )

    if #u170 > 24 then
        table.remove(u170, 1).gui:Destroy()
    end
end

RunService.RenderStepped:Connect(function() -- Line: 476; upvalues: u170 (val), u34 (val), u128 (val)
    local v1, v2, v3, v4, v5

    if #u170 == 0 then
        return
    end

    local CurrentCamera = workspace.CurrentCamera
    local v6 = os.clock()

    for i = #u170, 1, -1 do
        v1 = u170[i]
        v2 = v6 - v1.t0

        if not (v2 >= 1) then
            v3, v4 = CurrentCamera:WorldToViewportPoint(v1.pos)
            v1.gui.Visible = v4
            v4 = (v1.right and v2 or -v2) * v1.rx * v1.s
            v5 = -(4 * v2 * (1 - v2)) * v1.ry * v1.s
            v1.gui.Position = UDim2.fromOffset(v3.X + v4, v3.Y + v5)
            v5 = math.clamp(u34.curve(u128, v2), 0, 1)
            v1.label.TextTransparency = 1 - v5
            v1.stroke.Transparency = 1 - v5 * 0.55
        else
            v1.gui:Destroy()
            table.remove(u170, i)
        end
    end
end)

return u34