-- Instance: ReplicatedStorage.RRDev.RRDriveTest
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RRDev.RRDriveTest
-- Decompile time: 5.80 ms

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local v1 = {}

local function clamp(a1, a2, a3) -- Line: 10
    return (math.max(a2, (math.min(a3, a1))))
end

function v1.run(a1, a2) -- Line: 12; upvalues: Players (val), RunService (val)
    local Magnitude, v1, v2, v3, v4, v5
    local u217 = a2 or {}
    local u182 = {}
    local v6 = #a1

    for i = 1, v6, 3 do
        table.insert(u182, (Vector3.new(a1[i], a1[i + 1], a1[i + 2])))
    end

    local u211 = #u182
    local u35 = table.create(u211, 0)

    for j = 1, u211 do
        v4 = u182[(j - 7) % u211 + 1]
        v5 = u182[j]
        v1 = u182[(j + 5) % u211 + 1]
        v2 = Vector3.new(v5.X - v4.X, 0, v5.Z - v4.Z)
        v4 = Vector3.new(v1.X - v5.X, 0, v1.Z - v5.Z)
        v3 = math.abs((math.atan2(v2.X * v4.Z - v2.Z * v4.X, (v2:Dot(v4)))))
        u35[j] = v3 / ((v2.Magnitude + v4.Magnitude) / 2 + 1e-06)
    end

    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    local SeatPart = Character

    if SeatPart then
        SeatPart = Character.SeatPart
    end

    if not SeatPart then
        return {error = "not seated"}
    end

    local u228 = SeatPart:FindFirstAncestorWhichIsA("Model")
    local Chassis = u228

    if Chassis then
        Chassis = u228:FindFirstChild("Chassis")
    end

    if not Chassis then
        return {error = "no chassis"}
    end

    v4 = u217.grip or 45
    local u134 = 0.8 * v4
    local u136 = 0.6 * v4

    local function speedLimit(a1, a2) -- Line: 35; upvalues: u136 (val), u35 (val), u211 (val), u134 (val)
        local v1
        local v2 = 1000000000

        for i = 0, (math.floor((a2 * a2 / (2 * u136) + 40) / 4)) do
            v1 = math.sqrt(u134 / (math.max(u35[(a1 + i - 1) % u211 + 1], 1e-05)))
            v2 = math.min(v2, (math.sqrt(v1 * v1 + 2 * u136 * i * 4)))
        end

        return v2
    end

    local u224 = RaycastParams.new()
    u224.FilterType = Enum.RaycastFilterType.Include
    u224.FilterDescendantsInstances = {workspace.LootyMap.Collision.Roads}
    local u169 = 1
    v3 = (1 / 0)

    for k = 1, u211 do
        Magnitude = (u182[k] - Chassis.Position).Magnitude

        if Magnitude < v3 then
            u169 = k
            v3 = Magnitude
        end
    end

    local u189 = 0
    local u190 = 0
    local u191 = 0
    local u192 = 0
    local u193 = false
    local u194 = 0
    local u195 = 0
    local u196 = 0
    local u197 = 0
    local u198 = {}
    local u199 = 0
    local u200 = 0
    local u201 = false
    local u202 = nil
    local u203 = nil
    u203 = (RunService.Heartbeat:Connect(function(a1)
        -- Line: 61
        -- upvalues: u201 (ref), u190 (ref), Chassis (val), u169 (ref), u182 (val), u211 (val), u189 (ref), u195 (ref)
        -- upvalues: speedLimit (val), u197 (ref), u196 (ref), u198 (val), u217 (ref), SeatPart (val), u194 (ref)
        -- upvalues: u193 (ref), u192 (ref), u224 (val), u191 (ref), u200 (ref), u199 (ref), u228 (val), u202 (ref)
        -- upvalues: u203 (ref)
        local Magnitude, v1

        if u201 then
            return
        end

        u190 = u190 + a1
        local Position = Chassis.Position
        local v2 = u169
        local v3 = (1 / 0)
        local v4 = u169
        local v5 = u169 + 30

        for i = v4, v5 do
            v1 = u182[(i - 1) % u211 + 1]
            Magnitude = ((Vector3.new(v1.X, 0, v1.Z)) - Vector3.new(Position.X, 0, Position.Z)).Magnitude

            if Magnitude < v3 then
                v2 = i
                v3 = Magnitude
            end
        end

        if u169 < v2 then
            u189 = u189 + (v2 - u169)
            u169 = v2
        end

        u195 = math.max(u195, v3)
        local AssemblyLinearVelocity = Chassis.AssemblyLinearVelocity
        local LookVector = Chassis.CFrame.LookVector
        local RightVector = Chassis.CFrame.RightVector
        local Magnitude_2 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude
        v4 = math.max(14, (math.min(55, 10 + 0.3 * Magnitude_2)))
        v1 = u182[(u169 + math.floor(v4 / 4) - 1) % u211 + 1]
        v4 = Vector3.new(v1.X - Position.X, 0, v1.Z - Position.Z)
        local Unit = (Vector3.new(LookVector.X, 0, LookVector.Z)).Unit
        local v6 = math.atan2(v4:Dot((Vector3.new(RightVector.X, 0, RightVector.Z)).Unit), (v4:Dot(Unit)))
        local Y = Chassis.AssemblyAngularVelocity.Y
        v1 = speedLimit(u169, Magnitude_2)
        v4 = math.max(-1, (math.min(1, (v6 + Y * 0.35) / 0.3141592653589793)))
        local v7 = if not (0.85 < (math.abs(v4))) then
            if not (u190 % 0.3 / 0.3 < math.abs(v4)) then 0 else if not (v4 > 0) then -1 else 1
        else
            if not (v4 > 0) then -1 else 1
        local v8 = if not (Magnitude_2 < v1 - 2) then
            if not (v1 + 6 < Magnitude_2) then 0 else -1
        else
            1

        if v7 ~= u197 then
            u196 = u196 + 1
            u197 = v7
        end

        table.insert(
            u198,
            {u190 + (u217.reaction or 0.1), v7, v8}
        )

        while true do
            if not (#u198 > 1) or not (u198[2][1] <= u190) then
                break
            end

            table.remove(u198, 1)
        end

        v7 = u198[1][1] <= u190 and u198[1] or {0, 0, 0}
        SeatPart:SetAttribute("DbgSteer", v7[2])
        SeatPart:SetAttribute("DbgThrottle", v7[3])

        v7 = math.atan2(AssemblyLinearVelocity:Dot(RightVector), (math.max(math.abs((AssemblyLinearVelocity:Dot(LookVector))), 1)))

        if Magnitude_2 > 10 then
            u194 = math.max(u194, (math.abs(v7)))

            if not (0.8726646259971648 < (math.abs(v7))) then
                if (math.abs(v7)) < 0.3490658503988659 then
                    u193 = false
                end
            elseif not u193 then
                u192 = u192 + 1
                u193 = true
            end
        end

        if not workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -14, 0), u224) then
            u191 = u191 + a1
        end

        if not (u200 < u189) then
            u199 = u199 + a1
        else
            u200 = u189
            u199 = 0
        end

        workspace:SetAttribute("RRDriveStatus", (("%s t=%.0f prog=%d/%d spd=%.0f off=%.1f spins=%d"):format(u228.Name, u190, u189, u211, Magnitude_2, u191, u192)))

        if u211 <= u189 or u199 > 12 then
            u201 = true
            SeatPart:SetAttribute("DbgSteer", nil)
            SeatPart:SetAttribute("DbgThrottle", nil)

            u202 = {
                car = u228.Name,
                finished = u211 <= u189,
                time = math.floor(u190 * 10) / 10,
                offroad = math.floor(u191 * 10) / 10,
                spins = u192,
                maxSlip = math.floor((math.deg(u194)) * 10) / 10,
                maxTrackErr = math.floor(u195 * 10) / 10,
                steerChanges = u196,
                stuck = u199 > 12,
                avgKmh = math.floor(u189 * 4 / (math.max(u190, 0.001)) / 0.992),
            }
            u203:Disconnect()
        else
            local v9 = u190

            if (u217.maxT or 420) < v9 then
                u201 = true
                SeatPart:SetAttribute("DbgSteer", nil)
                SeatPart:SetAttribute("DbgThrottle", nil)

                u202 = {
                    car = u228.Name,
                    finished = u211 <= u189,
                    time = math.floor(u190 * 10) / 10,
                    offroad = math.floor(u191 * 10) / 10,
                    spins = u192,
                    maxSlip = math.floor((math.deg(u194)) * 10) / 10,
                    maxTrackErr = math.floor(u195 * 10) / 10,
                    steerChanges = u196,
                    stuck = u199 > 12,
                    avgKmh = math.floor(u189 * 4 / (math.max(u190, 0.001)) / 0.992),
                }
                u203:Disconnect()
            end
        end
    end))

    while not u201 do
        task.wait(0.5)
    end

    return u202
end

return v1