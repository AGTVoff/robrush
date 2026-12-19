-- Instance: ReplicatedStorage.RobRushCars.CarPhysics
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCars.CarPhysics
-- Decompile time: 18.23 ms

local v1
local u0 = {}
u0.__index = u0
u0.G_CAR = 60
u0.KMH = 0.992
local u3 = {
    ACCEL_K = 1.9,
    DRIVE_MU = 1.9,
    BOOST_ACCEL = 0.45,
    BOOST_TOP = 0.12,
    REAR_GRIP = 0.9,
    BOOST_REAR = 0.2,
    BETA_K = 1.6,
    BETA_BOOST = 1.3,
    RMAX_K = 1.15,
    RMAX_BOOST = 0.3,
    LIM_K = 1.2,
    LIM_BOOST = 0.4,
    WANT_BOOST = 0.3,
    BLEED = 1.7,
    BLEED_BOOST = 0.9,
    COAST = 6,
    COAST_V = 0.07,
}
u0.TUNE = u3

;(workspace:GetAttributeChangedSignal("RRCarTune")):Connect(function() -- Line: 31; upvalues: u3 (val)
    local Attribute = workspace:GetAttribute("RRCarTune")

    if type(Attribute) ~= "string" then
        return
    end

    for i, j in Attribute:gmatch("([%u_]+)=([%-%d%.]+)") do
        if type(u3[i]) == "number" then
            u3[i] = (tonumber(j))
        end
    end
end)

local function tireCurve(a1) -- Line: 39
    local v1 = math.abs(a1)
    local v2 = v1 <= 1 and v1 * 1.5 - v1 * 0.5 * v1 * v1
        or 1 - math.min(1, (v1 - 1) / 1.5) * 0.05

    return v2 * math.sign(a1)
end

function u0.derive(a1, a2) -- Line: 48
    local Stats = a1.Stats
    local v1 = {}

    local function up(a1) -- Line: 52; upvalues: a2 (val)
        return a2 and a2:GetAttribute("RRUp_" .. a1) or 0
    end

    local v2 = 1 + 0.04 * (a2 and a2:GetAttribute("RRUp_ecu") or 0)
    local v3 = v2 + 0.02 * (a2 and a2:GetAttribute("RRUp_cooling") or 0)
    local v4 = 1 + 0.08 * (a2 and a2:GetAttribute("RRUp_turbo") or 0)
    v2 = v4 + 0.03 * (a2 and a2:GetAttribute("RRUp_cooling") or 0)
    v4 = 1 + 0.06 * (a2 and a2:GetAttribute("RRUp_suspension") or 0)
    local v5 = 1 + 0.15 * (a2 and a2:GetAttribute("RRUp_steering") or 0)
    local v6 = (110 + 160 * Stats.Speed) * 0.992 * v3
    v1.vTop = Stats.Vmax and Stats.Vmax * 3.6 * 0.992 * v3 or v6
    v1.t100 = (9.6 - 6 * Stats.Accel) / v2
    v1.grip = (1.25 + 0.6 * Stats.Handling) * 35 * v4
    v1.mu = v1.grip / 60
    v1.alphaPeak = math.rad((math.clamp(Stats.Slip * 0.25, 3.5, 6)))
    v1.freq = 1.5 + 1 * Stats.Handling
    v1.zeta = 0.45
    v1.steerRate = (3.6 + 2.4 * Stats.Handling) * v5
    v1.lock = 0.5934119456780721
    v1.drive = Stats.Drive
    v1.gears = if not (0.7 < Stats.Speed) then 5 else 6
    local v7 = 0

    for i = 0, 399 do
        v7 = v7 + 0.248 / math.max(0.05, 1 - ((i + 0.5) / 400 * 99.2 / v6) ^ 2.2)
    end

    v1.a0 = v7 / v1.t100 * 1.06

    return v1
end

function u0.geometry(a1, a2, a3) -- Line: 82; upvalues: u0 (val)
    local drive, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = a1:GetAttribute("ModelOrigin") or Vector3.new(0, 0, 0)
    local v11 = u0.derive(a2, a1)
    local v12 = {}
    local v13 = (1 / 0)
    local v14 = (-1 / 0)
    local v15 = 0
    local v16 = nil
    local v17 = nil

    for i, j in a2.Wheels, v16, v17 do
        v1 = i:sub(1, 1) == "F"
        v2 = j.Pos + v10
        v3 = math.clamp(j.Radius * 0.42, 0.45, 0.85)
        v5 = 6.283185307179586 * v11.freq
        v4 = v5 * (if not v1 then 1.08 else 1)
        v5 = (v18 or 50) / 4
        v6 = v5 * v4 * v4
        v7 = v3 + 60 / (v4 * v4)
        drive = v11.drive
        v8 = {
            spin = 0,
            omega = 0,
            contact = false,
            Fz = 0,
            vL = 0,
            u = 0,
            name = i,
            front = v1,
        }
        v8.left = i:sub(2, 2) == "L"
        v9 = true

        if drive ~= "AWD" then
            if drive ~= "FWD" then
                v9 = false

                if drive == "RWD" then
                    v9 = not v1
                end
            else
                v9 = v1

                if not v9 then
                    v9 = false

                    if drive == "RWD" then
                        v9 = not v1
                    end
                end
            end
        end

        v8.driven = v9
        v8.radius = j.Radius
        v8.pivot = v2
        v8.mount = v2 + Vector3.new(0, v3, 0)
        v8.sUp = v3
        v8.travel = math.max(v3 + 0.55, v7 + 0.1)
        v8.k = v6
        v8.c = 2 * v11.zeta * math.sqrt(v6 * v5)
        v8.L0 = v7
        v8.x = v3
        v8.mC = v5
        v8.me = v5 * 0.6
        v8.fMax = v5 * 60 * 8
        v12[i] = v8

        if not v1 then
            v14 = math.max(v14, v2.Z)
        else
            v13 = math.min(v13, v2.Z)
        end

        v15 = math.max(v15, (math.abs(v2.X)) * 2)
    end

    return v12, (math.abs(v14 - v13)), v15, v11
end

local function cornerMasses(a1, a2, a3) -- Line: 113
    local Mass, RightVector, UpVector, m, size, v1, v2, v3, v4, v5, v6
    local v7 = 0
    local v8 = Vector3.new(0, 0, 0)
    local v9 = {}

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and not j.Massless then
            Mass = j:GetMass()

            if Mass > 0 then
                v1 = a2.CFrame:ToObjectSpace(j.CFrame)
                table.insert(
                    v9,
                    {m = Mass, cf = v1, size = j.Size}
                )

                v7 = v7 + Mass
                v8 = v8 + v1.Position * Mass
            end
        end
    end

    if v7 <= 0 then
        return
    end

    local v10 = v8 / v7
    local v11 = 0
    local v12 = 0

    for k, n in v9 do
        size = n.size
        m = n.m
        v3 = m * (size.Y * size.Y + size.Z * size.Z) / 12
        v4 = m * (size.X * size.X + size.Z * size.Z) / 12
        v5 = m * (size.X * size.X + size.Y * size.Y) / 12
        RightVector = n.cf.RightVector
        UpVector = n.cf.UpVector
        v6 = -n.cf.LookVector
        v2 = n.cf.Position - v10
        v11 = v11
            + (v3 * RightVector.X * RightVector.X
                + v4 * UpVector.X * UpVector.X
                + v5 * v6.X * v6.X
                + m * (v2.Y * v2.Y + v2.Z * v2.Z))
        v12 = v12
            + (v3 * RightVector.Z * RightVector.Z
                + v4 * UpVector.Z * UpVector.Z
                + v5 * v6.Z * v6.Z
                + m * (v2.X * v2.X + v2.Y * v2.Y))
    end

    for m2, i5 in a3 do
        v9 = i5.mount - v10
        v3 = 1 / v7 + v9.Z * v9.Z / math.max(v11, 0.001)
        v5 = v9.X * v9.X
        i5.me = 1 / (v3 + v5 / math.max(v12, 0.001))
    end
end

function u0.new(a1, a2) -- Line: 142; upvalues: u0 (val), cornerMasses (val)
    local u42, v1, v2
    local v3 = u0
    local v4 = setmetatable(
        {},
        v3
    )
    v4.model = a1
    v4.data = a2
    v4.chassis = a1:WaitForChild("Chassis")
    v4.seat = a1:WaitForChild("DriverSeat")
    v4.vforce = v4.chassis:WaitForChild("Force")
    v4.torque = v4.chassis:WaitForChild("Torque")
    local Attribute = a1:GetAttribute("CarMass") or v4.chassis.AssemblyMass
    v4.mass = Attribute
    v1, v3, v2, u42 = u0.geometry(a1, a2, v4.mass)
    v4.wheels = v1
    v4.wheelbase = v3
    v4.track = v2
    v4.p = u42

    pcall(cornerMasses, a1, v4.chassis, v1)

    a1.AttributeChanged:Connect(function(a1_2) -- Line: 153; upvalues: u0 (upval), a2 (val), a1 (val), u42 (val)
        if a1_2:sub(1, 5) == "RRUp_" then
            for i, j in u0.derive(a2, a1) do
                u42[i] = j
            end
        end
    end)

    v4.list = {v1.FL, v1.FR, v1.BL, v1.BR}
    v4.axles = {
        {v1.FL, v1.FR, kar = v1.FL.k * 0.45},
        {v1.BL, v1.BR, kar = v1.BL.k * 0.3},
    }
    v2 = a2.BodyMax - a2.BodyMin
    v4.inertia = v4.mass * (v2.X * v2.X + v2.Z * v2.Z) / 12 * 0.8
    v4.rollFactor = math.clamp(0.25 + (v2.Y - 5) * 0.07, 0.15, 0.45)
    local u97 = RaycastParams.new()
    u97.FilterType = Enum.RaycastFilterType.Exclude
    u97.FilterDescendantsInstances = {a1}
    u97.RespectCanCollide = true
    u97.IgnoreWater = true

    pcall(function() -- Line: 168; upvalues: u97 (val)
        u97.CollisionGroup = "RRWheelRay"
    end)

    v4.params = u97
    v4.steer = 0
    v4.delta = 0
    v4.gear = 1
    v4.rpm = 900
    v4.shiftT = 0
    v4.shiftCut = 1
    v4.speed = 0
    v4.vLong = 0
    v4.grounded = 0
    v4.slipping = false

    return v4
end

function u0.reset(a1) -- Line: 176
    a1.steer = 0
    a1.delta = 0
    a1.gear = 1
    a1.shiftT = 0
end

function u0.step(a1, a2, a3) -- Line: 181; upvalues: u3 (val)
    local Normal, Position, Unit, Unit_2, c, driven, k, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14,
        v15, v16, v17, v18, x

    if a2 <= 0 then
        return
    end

    local v19 = math.clamp(a2, 0.004166666666666667, 0.06666666666666667)
    local v20 = math.min(a2, 0.05)
    local v21 = math.max(v19, 0.016666666666666666)
    local chassis = a1.chassis
    local p = a1.p
    local CFrame = chassis.CFrame
    local UpVector = CFrame.UpVector
    local LookVector = CFrame.LookVector
    local RightVector = CFrame.RightVector
    local AssemblyMass = chassis.AssemblyMass
    local AssemblyCenterOfMass = chassis.AssemblyCenterOfMass
    local AssemblyLinearVelocity = chassis.AssemblyLinearVelocity
    local AssemblyAngularVelocity = chassis.AssemblyAngularVelocity
    local v22 = AssemblyLinearVelocity:Dot(LookVector)
    local v23 = math.abs(v22)
    local v24 = not (a3.parked == true) and a3.throttle or 0
    local v25 = v1 or a3.handbrake == true
    local v26 = if v1 then 0 else if a3.boost ~= true then 0 else if not (v24 > 0.05) then 0 else 1
    a1.nitro = (a1.nitro or 0) + (v26 - (a1.nitro or 0)) * math.min(1, v20 * 4)
    local nitro = a1.nitro
    local v27 = (math.max(0, v23 - 20) / 100) ^ 1.25 * 0.8 + 1
    local v28 = p.grip * v27
    local steerRate = if (math.abs(not v1 and a3.steer or 0)) < 0.01 then
        p.steerRate * 1.6 or p.steerRate
    else
        v2 * a1.steer < 0 and p.steerRate * 1.6 or p.steerRate
    a1.steer = a1.steer
        + math.clamp(v2 - a1.steer, -steerRate * v20, steerRate * v20)
    local v29 = math.min(p.lock, (math.atan(a1.wheelbase * v28 * 2.3 / (math.max(v23 * v23, 1)))))
    local v30 = math.atan2(AssemblyLinearVelocity:Dot(RightVector), (math.max(v23, 1)))

    if 0.10471975511965978 < (math.abs(v30)) and v23 > 5 then
        v29 = math.max(v29, (math.min(p.lock, (math.abs(v30)) + 0.13962634015954636)))
    end

    local v31 = a1.steer * v29
    a1.delta = v31
    local v32 = 0
    local v33 = 0

    if not (v24 > 0.05) then
        if v24 < -0.05 then
            if not (v22 > 1.5) then
                v32 = v24
            else
                v33 = -v24
            end
        end
    elseif not (v22 < -1.5) then
        v32 = v24
    else
        v33 = v24
    end

    local gears = p.gears

    local function gearTop(a1) -- Line: 233; upvalues: p (val), gears (val)
        return p.vTop * (a1 / gears) ^ 0.75
    end

    if not (v32 < 0) then
        if a1.gear < 1 then
            a1.gear = 1
        end

        if a1.gear < gears
            and p.vTop * (a1.gear / gears) ^ 0.75 * 0.96 < v22
            and v32 > 0 then
            a1.gear = a1.gear + 1
            a1.shiftT = 0.16
        end

        if 1 < a1.gear and v22 < p.vTop * ((a1.gear - 1) / gears) ^ 0.75 * 0.6 then
            a1.gear = a1.gear - 1
        end
    else
        a1.gear = -1
    end

    a1.shiftT = math.max(0, a1.shiftT - v20)
    a1.shiftCut = if not (0 < a1.shiftT) then 1 else 0.2
    local v34 = 0 < a1.gear and p.vTop * (a1.gear / gears) ^ 0.75 or 32
    v24 = math.clamp(math.abs(v22) / v34, 0, 1) * 6150 + 850

    if 0 < (math.abs(v32)) and a1.slipping then
        v24 = math.min(7000, v24 + 1500)
    end

    a1.rpm = a1.rpm + (v24 - a1.rpm) * math.min(1, 10 * v20)
    v34 = 0.00011 * AssemblyLinearVelocity.Magnitude ^ 2
    v24 = 0

    if v32 > 0 then
        v24 = AssemblyMass
            * (p.a0 * u3.ACCEL_K * (1 + u3.BOOST_ACCEL * nitro)
                * math.max(0, 1 - ((math.max(v22, 0)) / (p.vTop * (1 + u3.BOOST_TOP * nitro))) ^ 2.2)
                + v34
                + 0.5)
            * v32
            * (a1.shiftCut + (1 - a1.shiftCut) * 0.6)
    elseif v32 < 0 then
        v24 = AssemblyMass * (math.max(0, 1 - ((math.max(-v22, 0)) / 32) ^ 2) * 13 + 0.5)
            * v32
    end

    local v35 = math.max(UpVector.Y, 0) * 60
    local v36 = Vector3.new(0, 0, 0)
    local v37 = Vector3.new(0, 0, 0)
    local v38 = 0
    local v39 = 0
    local v40 = 0
    local v41 = nil
    local v42 = nil
    local v43 = a1

    for i, j in a1.list, v41, v42 do
        v3 = CFrame:PointToWorldSpace(j.mount)
        j.mountW = v3
        v4 = workspace:Raycast(v3, -UpVector * (j.travel + j.radius), v43.params)

        if not v4 then
            j.contact = false
            j.Fz = 0
            j.hit = nil
            j.u = 0
            x = j.x
            v7 = j.travel - j.x
            v10 = 12 * v20
            j.x = x + v7 * math.min(1, v10)
        else
            v5 = math.max(v4.Distance - j.radius, 0)
            v6 = -(AssemblyLinearVelocity + AssemblyAngularVelocity:Cross(v3 - AssemblyCenterOfMass)):Dot(UpVector)
            v7 = j.k * (j.L0 - v5)
            k = j.k
            c = j.c

            if v5 < 0.06 then
                v7 = v7 + j.k * 5 * (0.06 - v5)
                k = k + j.k * 5

                if v6 > 0 then
                    c = c + j.c * 2
                end
            end

            v10 = c + k * v19
            v8 = (v7 + v10 * (v6 + j.mC * v35 / j.me * v19))
                / (1 + v10 * v19 / j.me)
            j.u = v6
            j.Fz = math.clamp(v8, 0, j.fMax)
            j.x = math.min(v5, j.travel)
            j.contact = true
            j.hit = v4
            v38 = v38 + j.Fz
            v39 = v39 + 1

            if j.driven then
                v40 = v40 + 1
            end
        end
    end

    for k2, n in v43.axles do
        v3 = n[1]
        v4 = n[2]

        if v3.contact and v4.contact then
            v35 = (v3.x - v3.u * v19 - (v4.x - v4.u * v19)) * n.kar
                / (1 + 2 * n.kar * v19 * v19 / math.min(v3.me, v4.me))
            v3.Fz = math.max(0, v3.Fz - v35)
            v4.Fz = math.max(0, v4.Fz + v35)
        end
    end

    for m, i5 in v43.list do
        if i5.contact then
            v18 = UpVector * i5.Fz
            v36 = v36 + v18
            v37 = v37 + (i5.mountW - AssemblyCenterOfMass):Cross(v18)
        end
    end

    v19 = v40 > 0 and v24 / v40 or 0
    v40 = AssemblyMass * p.grip * 1.1 * v33
    v24 = false
    v41 = nil
    v42 = nil

    for i6, i7 in v43.list, v41, v42 do
        i7.slipping = false

        if i7.contact then
            Normal = i7.hit.Normal
            Position = i7.hit.Position
            v5 = LookVector
            v6 = RightVector

            if i7.front and v31 ~= 0 then
                v7 = math.cos(v31)
                v8 = math.sin(v31)
                v5 = LookVector * v7 + RightVector * v8
                v6 = RightVector * v7 - LookVector * v8
            end

            v5 = v5 - Normal * v5:Dot(Normal)
            v6 = v6 - Normal * v6:Dot(Normal)

            if 0.001 < v5.Magnitude and 0.001 < v6.Magnitude then
                Unit = v5.Unit
                Unit_2 = v6.Unit
                v3 = AssemblyLinearVelocity
                    + AssemblyAngularVelocity:Cross(Position - AssemblyCenterOfMass)
                v7 = v3:Dot(Unit)
                v8 = v3:Dot(Unit_2)
                i7.vL = v7
                v3 = AssemblyMass * (i7.Fz / math.max(v38, 0.001))
                v9 = v25 and not i7.front
                v10 = p.mu * i7.Fz
                v12 = v9 and not v1 and v10 * 0.55 or v10
                v11 = v12 * v27

                if not i7.front and not v1 then
                    v11 = v11 * (u3.REAR_GRIP - u3.BOOST_REAR * nitro)
                end

                v13 = math.abs(v8)

                if not (v13 < 1.2) then
                    v13 = -v11
                    v15 = (math.atan2(v8, (math.abs(v7)) + 3)) / p.alphaPeak
                    v16 = math.abs(v15)
                    v17 = v16 <= 1 and v16 * 1.5 - v16 * 0.5 * v16 * v16
                        or 1 - math.min(1, (v16 - 1) / 1.5) * 0.05
                    v12 = v13 * (v17 * math.sign(v15))
                    v13 = v3 * math.abs(v8) / v21

                    if v13 < math.abs(v12) then
                        v12 = -math.sign(v8) * v13
                    end
                else
                    v13 = math.abs(v7)

                    if not (v13 < 4) then
                        v13 = -v11
                        v15 = (math.atan2(v8, (math.abs(v7)) + 3)) / p.alphaPeak
                        v16 = math.abs(v15)
                        v17 = v16 <= 1 and v16 * 1.5 - v16 * 0.5 * v16 * v16
                            or 1 - math.min(1, (v16 - 1) / 1.5) * 0.05
                        v12 = v13 * (v17 * math.sign(v15))
                        v13 = v3 * math.abs(v8) / v21

                        if v13 < math.abs(v12) then
                            v12 = -math.sign(v8) * v13
                        end
                    else
                        v12 = math.clamp(-v3 * (v8 / v21 + Vector3.new(0, -60, 0):Dot(Unit_2)) * 0.9, -v11, v11)
                    end
                end

                v13 = 0
                driven = i7.driven and not v9 and v19 ~= 0

                if driven then
                    v13 = v13 + v19
                end

                if v33 > 0 then
                    v13 = v13
                        - (math.sign(v7))
                            * math.min(v40 * (if not i7.front then 0.18 else 0.32), v3 * (math.abs(v7)) / v21)
                end

                if v1 then
                    v13 = math.clamp(-v3 * (v7 / v21 + Vector3.new(0, -60, 0):Dot(Unit)) * 0.9, -v10, v10)
                elseif not v9 then
                    if v9 then
                        v13 = v13
                            - (math.sign(v7))
                                * math.min(0.8 * v10, v3 * (math.abs(v7)) / v21)
                    end
                elseif (math.abs(v7)) < 2 then
                    v13 = math.clamp(-v3 * (v7 / v21 + Vector3.new(0, -60, 0):Dot(Unit)) * 0.9, -v10, v10)
                elseif v9 then
                    v13 = v13
                        - (math.sign(v7))
                            * math.min(0.8 * v10, v3 * (math.abs(v7)) / v21)
                end

                if not v9 and not v1 and v13 ~= 0 then
                    v3 = math.min(1, (math.abs(v12)) / (math.max(v11, 0.001)))
                    v15 = v10 * math.max(0.15, (math.sqrt(1 - v3 * v3)))

                    if driven and 0 <= v13 * v7 then
                        v15 = v15 * u3.DRIVE_MU
                    end

                    if v15 < math.abs(v13) then
                        if driven then
                            i7.slipping = true
                            v24 = true
                        end

                        v13 = math.sign(v13) * v15
                    end
                end

                v10 = (v13
                    / math.max(driven and 0 <= v13 * v7 and v10 * u3.DRIVE_MU or v10, 0.001))
                    ^ 2
                    + (v12 / math.max(v11, 0.001)) ^ 2

                if v10 > 1 then
                    v11 = 1 / math.sqrt(v10)

                    if driven and v11 < 0.8 then
                        i7.slipping = true
                        v24 = true
                    end

                    v13 = v13 * v11
                    v12 = v12 * v11
                end

                if 6 < (math.abs(v8)) and v23 > 8 then
                    i7.slipping = true
                    v24 = true
                end

                v15 = Unit * v13
                v16 = Unit_2 * v12
                v14 = (AssemblyCenterOfMass - Position):Dot(UpVector)
                v13 = Position + UpVector * (v14 * v43.rollFactor)
                v12 = Position
                    + UpVector
                        * (v14
                            * (1
                                - (1 - v43.rollFactor)
                                    / (v27 * (math.max(0, v23 - 30) / 30 + 1))))
                v14 = v13 - RightVector * (v13 - AssemblyCenterOfMass):Dot(RightVector)
                v36 = v36 + (v15 + v16)
                v37 = v37
                    + (((v14 - AssemblyCenterOfMass):Cross(v15))
                        + (v12 - AssemblyCenterOfMass):Cross(v16))
            end
        end
    end

    v43.slipping = v24
    local Magnitude = AssemblyLinearVelocity.Magnitude

    if Magnitude > 0.05 then
        v36 = v36
            - AssemblyLinearVelocity.Unit * AssemblyMass
                * math.min(v34, Magnitude / v21 * 0.5)
    end

    if v39 > 0 and not v1 then
        v38 = 0.5
            + (not (v32 ~= 0) and not (v33 ~= 0) and u3.COAST + u3.COAST_V * v23 or 0)
        v36 = v36
            - LookVector * math.sign(v22) * AssemblyMass
                * math.min(v38, (math.abs(v22)) / v21 * 0.5)
    end

    v36 = v36 + Vector3.new(0, 1, 0) * AssemblyMass * (workspace.Gravity - 60)

    if UpVector.Y < 0.45 and 0.2 < (math.abs(v2)) and Magnitude < 30 then
        v37 = v37 + LookVector * (v2 * v43.inertia * 14)
        v36 = v36 + Vector3.new(0, 1, 0) * (AssemblyMass * 10)
    end

    v34 = AssemblyAngularVelocity:Dot(UpVector)

    if v39 >= 3
        and (math.abs(v2)) < 0.05
        and not v25
        and (math.abs(v30)) < 0.10471975511965978
        and v23 > 8 then
        v37 = v37 - UpVector * (v34 * v43.inertia * 1.5)
    end

    if v39 >= 3 and not v25 and v23 > 6 then
        v33 = (v28 * 1.35 / v23 + 0.15) * (u3.RMAX_K + u3.RMAX_BOOST * nitro)

        if v33 < math.abs(v34) then
            v37 = v37 - UpVector * ((v34 - math.sign(v34) * v33) * v43.inertia * 6)
        end

        v33 = (math.rad((math.clamp((v43.data.Stats.Slip or 18) * 0.3, 5, 8))))
            * (u3.BETA_K + u3.BETA_BOOST * nitro)
        v2 = math.abs(v30) - v33

        if v2 > 0 then
            v37 = v37
                - UpVector
                    * ((math.sign(v30)) * math.min(v2, 0.4363323129985824) * v43.inertia
                        * 14)

            if 0 < v34 * math.sign(v30) then
                v37 = v37 - UpVector * (v34 * v43.inertia * 3)
            end
        end
    end

    if v39 >= 3 and not v25 and v23 > 3 then
        v30 = -v22 * math.tan(v31) / v43.wheelbase
        v27 = (v28 * 1.15 / math.max(v23, 1) + 0.15)
            * (u3.LIM_K + u3.LIM_BOOST * nitro)
        v37 = v37
            + UpVector
                * ((math.clamp(v30 * (1 + u3.WANT_BOOST * nitro), -v27, v27) - v34)
                    * v43.inertia
                    * 3.5)
        v30 = AssemblyLinearVelocity:Dot(RightVector)
        v27 = u3.BLEED - u3.BLEED_BOOST * nitro
        v36 = v36
            - RightVector * AssemblyMass
                * math.clamp(v30 * v27, -math.abs(v30) / v21 * 0.5, (math.abs(v30)) / v21 * 0.5)
    end

    if v39 == 0 then
        v37 = v37 - AssemblyAngularVelocity * v43.inertia * 1.4
    elseif v39 < 3 then
        v37 = v37 - AssemblyAngularVelocity * v43.inertia * 0.25
    end

    v43.vforce.Force = v36
    v43.torque.Torque = v37
    v41 = nil
    v42 = nil

    for i8, i9 in v43.list, v41, v42 do
        if not i9.contact then
            v3 = i9.omega * (1 - math.min(1, v20 * 0.7))

            if i9.driven and v32 ~= 0 then
                v3 = v3
                    + (math.sign(v32) * 40 / i9.radius - v3)
                        * math.min(1, v20 * 2)
            end
        else
            v3 = i9.vL / i9.radius

            if i9.slipping and i9.driven and v32 ~= 0 then
                v3 = v3 + math.sign(v32) * 30 / i9.radius
            end

            if v25 and not i9.front and not v1 and v23 > 2 then
                v3 = 0
            end
        end

        i9.omega = v3
        i9.spin = (i9.spin - v3 * v20) % 6.283185307179586
    end

    v43.speed = Magnitude
    v43.vLong = v22
    v43.grounded = v39
end

return u0