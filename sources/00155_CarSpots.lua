-- Instance: ReplicatedStorage.RobRushCars.CarSpots
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCars.CarSpots
-- Decompile time: 6.79 ms

local v1
local u0 = {}
local u1 = {}

for i = 0, 7 do
    v1 = i * 3.141592653589793 / 4
    table.insert(u1, (Vector3.new(math.cos(v1), 0, (math.sin(v1)))))
end

function u0.params(a1) -- Line: 13
    local u2 = RaycastParams.new()
    u2.FilterType = Enum.RaycastFilterType.Exclude
    u2.FilterDescendantsInstances = a1
    u2.RespectCanCollide = true

    if not pcall(function() -- Line: 20; upvalues: u2 (val)
        u2.CollisionGroup = "RRCarTop"
    end) then
        pcall(function() -- Line: 21; upvalues: u2 (val)
            u2.CollisionGroup = "RRCharacters"
        end)
    end

    return u2
end

function u0.clear(a1, a2, a3, a4) -- Line: 29; upvalues: u1 (val)
    local v1, v2, v3
    local Position = a1.Position
    local v4 = a2.X / 2
    local v5 = a2.Y / 2
    local v6 = a2.Z / 2

    if a4 and workspace:Raycast(a4, Position - a4, a3) then
        return false
    end

    local v7 = math.min(v4, v6)
    local v8 = {-v5 + 0.3, 0, v5 - 0.3}
    local v9 = nil
    local v10 = nil

    for i, j in v8, v9, v10 do
        v3 = Position + Vector3.new(0, j, 0)

        for k, n in u1 do
            if workspace:Raycast(v3 - n * v7, n * (v7 * 2), v11) then
                return false
            end
        end
    end

    v7 = {}

    for m, i5 in {
        Vector3.new(v4, 0, v6),
        Vector3.new(-v4, 0, v6),
        Vector3.new(-v4, 0, -v6),
        (Vector3.new(v4, 0, -v6)),
    } do
        v3 = v12:VectorToWorldSpace(i5)
        table.insert(v7, (Vector3.new(v3.X, 0, v3.Z)))
    end

    for i6 = 1, 4 do
        v1 = Position + v7[i6]
        v2 = Position + v7[i6 % 4 + 1]

        if not workspace:Raycast(v1, v2 - v1, v11)
            and not workspace:Raycast(v2, v1 - v2, v11) then
            continue
        end

        return false
    end

    v6 = Vector3.new(0, -2 * v5, 0)

    for i7, i8 in {Vector3.new(0, 0, 0), v7[1], v7[2], v7[3], v7[4]} do
        v4 = Position + i8 + Vector3.new(0, v5, 0)

        if not workspace:Raycast(v4, v6, v11) and not workspace:Raycast(v4 + v6, -v6, v11) then
            continue
        end

        return false
    end

    return true
end

local u32 = {Van = true, RoyalJ = true}
local u33 = nil

local function carKey(a1) -- Line: 66; upvalues: u33 (ref)
    if not u33 then
        u33 = {}

        for i, j in require(script.Parent:WaitForChild("CarData")) do
            if type(j) == "table" then
                u33[j] = i
            end
        end
    end

    return u33[a1]
end

function u0.seat(a1, a2) -- Line: 75; upvalues: u32 (val), carKey (val)
    local DriverHRP = not (a2 ~= 1) and a1.DriverHRP
        or a1.SeatHRPs and a1.SeatHRPs[a2]

    if not DriverHRP then
        return nil
    end

    local v1 = if not (DriverHRP.X < 0) then "R" else "L"
    local Z = DriverHRP.Z
    local v2 = a1.DriverHRP.Z + 1.5 < Z
    local Doors = a1.Doors or {}
    local v3 = (if not v2 then "F" else "B") .. v1
    local Z_2 = DriverHRP.Z

    if not Doors[v3] then
        v3 = nil
        Z_2 = a1.DriverHRP.Z
    elseif v2 and u32[carKey(a1) or ""] then
        v3 = nil
    end

    return DriverHRP, v3, Z_2
end

function u0.indexOf(a1) -- Line: 92
    if a1.Name == "DriverSeat" then
        return 1
    end

    local v1 = tonumber((a1.Name:match("^PassengerSeat(%d+)$")))

    return v1 and v1 + 1 or nil
end

local u37 = {
    Buletti = {F = {-1.09, 0.79, -0.4, 4.57}},
    Guard = {F = {-1.11, 0.4, -0, 4.45}, B = {-1.1, 0.04, -0.01, 3.75}},
    Outrider = {F = {-0.95, 0.59, -0.02, 4.24}, B = {-1.03, 0.17, -0.13, 4.09}},
    RoyalE = {F = {-1.18, 0.6, -0.01, 4.47}, B = {-1.19, 0.1, -0.04, 4.2}},
    RoyalJ = {F = {-1.15, 0.62, 0, 4.74}, B = {-1.18, 0.06, -0.02, 3.82}},
    Spark = {F = {-1.01, 0.52, -0.02, 4.68}},
    Tensa = {F = {-1.1, 0.55, -0, 4.63}, B = {-1.13, 0.03, -0.01, 3.94}},
    Titan = {F = {-1.03, 0.82, -0.02, 4.48}, B = {-1.05, 0.11, -0.02, 3.58}},
    Van = {F = {-0.94, 0.56, -0.05, 3.99}},
    Wild = {F = {-1, 0.62, -0.02, 5.11}},
}
local u128 = {-1.2, 0.8, -0.4, 5.1}
u0.BODY_R = 1.2

function u0.doorOf(a1, a2) -- Line: 120; upvalues: u32 (val), carKey (val)
    local v1 = if not (a2.X < 0) then "R" else "L"
    local Z = a2.Z
    local v2 = (if not (a1.DriverHRP.Z + 1.5 < Z) then "F" else "B") .. v1

    if a1.Doors and a1.Doors[v2] then
        local v3

        if v3 and u32[carKey(a1) or ""] then
            return nil
        end

        return v2
    end

    return nil
end

function u0.doorGap(a1, a2, a3) -- Line: 131; upvalues: u37 (val), carKey (val), u128 (val)
    local v1, v2, v3, v4, v5
    local Doors = a2 and a1.Doors and a1.Doors[a2]

    if not Doors then
        return (1 / 0)
    end

    local v6 = u37[carKey(a1) or ""] or {}
    local v7 = v6[a2:sub(1, 1)] or u128
    v6 = if a2:sub(2, 2) ~= "L" then 1 else -1
    local v8 = (a3.X - Doors.X) * v6
    local v9 = a3.Z - Doors.Z
    v6 = (1 / 0)

    for i = 0, 15 do
        v5 = i * 0.7853981633974483 / 15
        v1 = math.cos(v5)
        v2 = math.sin(v5)
        v3 = v8 * v1 - v9 * v2
        v4 = v8 * v2 + v9 * v1
        v2 = math.max(v7[1] - v3, 0, v3 - v7[2])
        v3 = math.max(v7[3] - v4, 0, v4 - v7[4])
        v6 = math.min(v6, (math.sqrt(v2 * v2 + v3 * v3)))
    end

    return v6
end

function u0.stepAside(a1, a2, a3, a4, a5, a6) -- Line: 153; upvalues: u0 (val)
    if a3 and a2.Doors and a2.Doors[a3] then
        local v1, v2, v3, v4, v5, v6, v7
        local Pivot = a1:GetPivot()
        local v8 = Pivot:PointToObjectSpace(a5)
        local BODY_R = u0.BODY_R

        if BODY_R <= u0.doorGap(a2, a3, v8) then
            return nil
        end

        local v9 = {a1, a4}
        local v10 = u0.params(v9)
        local BodyMin = a2.BodyMin
        local BodyMax = a2.BodyMax
        local v11 = {}
        local v12, v13 = a2, a3

        for i = 1, 12 do
            v2 = i * 0.4

            for j = 0, 23 do
                v3 = j * 3.141592653589793 / 12
                v4 = v8
                    + Vector3.new(math.cos(v3) * v2, 0, (math.sin(v3)) * v2)
                v3 = math.max(BodyMin.X - v4.X, 0, v4.X - BodyMax.X)
                v5 = math.max(BodyMin.Z - v4.Z, 0, v4.Z - BodyMax.Z)
                v6 = math.sqrt(v3 * v3 + v5 * v5)

                if BODY_R + 0.15 <= v6 then
                    v6 = u0.doorGap(v12, v13, v4)

                    if BODY_R + 0.1 <= v6 then
                        table.insert(
                            v11,
                            {lp = v4, d = v2}
                        )
                    end
                end
            end

            if #v11 >= 8 then
                break
            end
        end

        table.sort(
            v11,
            function(a1, a2) -- Line: 175
                return a1.d < a2.d
            end
        )

        for k, n in v11 do
            v1 = Pivot:PointToWorldSpace(n.lp)
            v9 = Vector3.new(v1.X - a5.X, 0, v1.Z - a5.Z)

            if not workspace:Raycast(a5, v9, v10) then
                v7 = workspace:Raycast(Vector3.new(v1.X, a5.Y + 1, v1.Z), Vector3.new(0, -(a6 + 3), 0), v10)

                if v7 and (math.abs(v7.Position.Y + a6 - a5.Y)) < 1.2 then
                    v8 = Vector3.new(v1.X, v7.Position.Y + a6, v1.Z)

                    if u0.clear(CFrame.new(v8), Vector3.new(1.600000023841858, 4.5, 1.600000023841858), v10) then
                        return v8
                    end
                end
            end
        end

        return nil
    end

    return nil
end

function u0.beside(a1, a2, a3, a4, a5, a6, a7) -- Line: 195; upvalues: u0 (val)
    local v1, v2, v3
    local Pivot = a1:GetPivot()
    local v4 = u0.params({a1, a5})
    local v5 = Pivot:PointToWorldSpace((Vector3.new(a3.X, a3.Y + 1.2, a3.Z)))
    local v6 = a3.X < 0 and a2.BodyMin.X - 1.3 or a2.BodyMax.X + 1.3
    local v7 = v1 and a2.BodyMax.X + 1.3 or a2.BodyMin.X - 1.3
    v1 = Pivot.LookVector * Vector3.new(1, 0, 1)
    v1 = 0.1 < v1.Magnitude and v1.Unit or Vector3.new(0, 0, -1)
    local v8 = if a7 ~= nil then a7 else u0.doorOf(a2, a3)
    local Doors = v8 and a2.Doors and a2.Doors[v8]
    local v9 = {}

    if not Doors then
        table.insert(v9, (Vector3.new(v6, 3, a4)))
    else
        local BODY_R = u0.BODY_R
        local v10 = a4

        while v10 < a2.BodyMax.Z + 2 do
            if not (u0.doorGap(a2, v8, (Vector3.new(v6, 0, v10))) < BODY_R) then
                break
            end

            v10 = v10 + 0.2
        end

        table.insert(v9, (Vector3.new(v6, 3, v10)))

        v10 = math.min(a4, Doors.Z)

        while a2.BodyMin.Z - 2 < v10 do
            if not (u0.doorGap(a2, v8, (Vector3.new(v6, 0, v10))) < BODY_R) then
                break
            end

            v10 = v10 - 0.2
        end

        table.insert(v9, (Vector3.new(v6, 3, v10)))
    end

    table.insert(v9, (Vector3.new(v7, 3, a4)))
    table.insert(v9, (Vector3.new(a3.X, 3, a2.BodyMax.Z + 2)))
    table.insert(v9, (Vector3.new(a3.X, 3, a2.BodyMin.Z - 2)))

    for i, j in v9 do
        v2 = Pivot:PointToWorldSpace(j)
        v7 = workspace:Raycast(v2 + Vector3.new(0, 0.5, 0), Vector3.new(0, -12, 0), v4)

        if v7 and v7.Position.Y < v2.Y - 1 then
            v6 = v7.Position + Vector3.new(0, a6, 0)
            v3 = CFrame.lookAt(v6, v6 + v1)

            if u0.clear(v3, Vector3.new(1.600000023841858, 4.5, 1.600000023841858), v4, v5) then
                return v3, true
            end
        end
    end

    v9 = Pivot.Position + Vector3.new(0, a2.BodyMax.Y + a6 + 0.5, 0)

    return (CFrame.lookAt(v9, v9 + v1)), false
end

return u0