-- Instance: Players.NebulaHub_041.PlayerScripts.RRTutorialRoute
-- Class: ModuleScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRTutorialRoute
-- Decompile time: 31.53 ms

local v1
local Players = game:GetService("Players")
local PathfindingService = game:GetService("PathfindingService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u16 = {}

local function encode(a1, a2) -- Line: 9
    return (math.round(a2 / 8) + 512) * 2048 + math.round(a1 / 8) + 512
end

local function point(a1, a2) -- Line: 12
    return (Vector3.new((a1 % 2048 - 512) * 8, a2, ((math.floor(a1 / 2048)) - 512) * 8))
end

local u19 = nil
local u20 = nil

local function loadRoads() -- Line: 16; upvalues: u19 (ref), u20 (ref)
    local v1, v2, v3, v4, v5, v6

    if u19 then
        return
    end

    local v7 = (require(script.Parent:WaitForChild("RRTutorialRoadData")))[require(game.ReplicatedStorage:WaitForChild("RobRushPlace")).kind]
    local v8 = {}
    local v9 = {}

    for i, j in v7.rows:gmatch("([%-0-9]+)=([^\n]+)") do
        for k, n, m in j:gmatch("([%-0-9]+),([%-0-9]+),([%-0-9]+)") do
            v6 = tonumber(k)
            v1 = (math.round((tonumber(i)) / 8) + 512) * 2048 + math.round(v6 / 8)
                + 512
            v6 = tonumber(n)
            v6 = (math.round((tonumber(i)) / 8) + 512) * 2048 + math.round(v6 / 8)
                + 512

            for i5 = v1, v6 do
                v8[i5] = (tonumber(m))
            end
        end
    end

    for i6, i7, i8, i9 in v7.barriers:gmatch("([%-0-9]+),([%-0-9]+),([%-0-9]+),([%-0-9]+)") do
        v4 = tonumber(i6)
        v2 = (math.round((tonumber(i7)) / 8) + 512) * 2048 + math.round(v4 / 8) + 512
        v4 = tonumber(i8)
        v3 = (math.round((tonumber(i9)) / 8) + 512) * 2048 + math.round(v4 / 8) + 512
        v4 = v9[v2] or {}
        v9[v2] = v4
        v4 = v9[v3] or {}
        v9[v3] = v4
        v4 = v9[v2]
        v5 = v9[v3]
        v4[v3] = true
        v5[v2] = true
    end

    u19 = v8
    u20 = v9
end

local function closestRoad(a1) -- Line: 38; upvalues: u19 (ref)
    local v1, v2
    local u5 = math.round(a1.X / 8)
    local u9 = math.round(a1.Z / 8)
    local u72 = nil
    local u82 = nil

    local function candidate(a1_2, a2)
        -- Line: 41
        -- upvalues: u9 (val), u5 (val), u19 (upval), a1 (val), u82 (ref), u72 (ref)
        local v1 = (u9 + a2 + 512) * 2048 + u5 + a1_2 + 512
        local v2 = u19[v1]

        if v2 then
            local v3 = Vector3.new((v1 % 2048 - 512) * 8, v2, ((math.floor(v1 / 2048)) - 512) * 8)
            local v4 = (v3.X - a1.X) ^ 2 + (v3.Z - a1.Z) ^ 2
                + 0.5 * (v3.Y - a1.Y) ^ 2

            if not u82 or v4 < u82 then
                u72 = v1
                u82 = v4
            end
        end
    end

    for i = 0, 64 do
        v2 = i

        for j = -i, v2 do
            candidate(j, -i)

            if i > 0 then
                candidate(j, i)
            end
        end

        v1 = 1 - i
        v2 = i - 1

        for k = v1, v2 do
            candidate(-i, k)
            candidate(i, k)
        end

        if u72 and u82 < (i * 8 - 4) ^ 2 and i > 0 then
            break
        end
    end

    return u72
end

local function push(a1, a2) -- Line: 61
    local v1
    local v2 = #a1 + 1

    while v2 > 1 do
        v1 = math.floor(v2 / 2)

        if a1[v1][1] <= a2[1] then
            break
        end

        a1[v2] = a1[v1]
        v2 = v1
    end

    a1[v2] = a2
end

local function pop(a1) -- Line: 71
    local v1
    local v2 = a1[1]
    local v3 = table.remove(a1)

    if #a1 == 0 then
        return v2
    end

    local v4 = 1
    local v5 = a1

    while v4 * 2 <= #v5 do
        v1 = v4 * 2

        if v1 < #v5 and v5[v1 + 1][1] < v5[v1][1] then
            v1 = v1 + 1
        end

        if v3[1] <= v5[v1][1] then
            break
        end

        v5[v4] = v5[v1]
        v4 = v1
    end

    v5[v4] = v3

    return v2
end

local u25 = {{1, 0}, {0, 1}, {-1, 0}, {0, -1}, {1, 1}, {-1, 1}, {1, -1}, {-1, -1}}

local function linked(a1, a2) -- Line: 88; upvalues: u19 (ref), u20 (ref)
    local v1 = false

    if u19[a2] ~= nil then
        v1 = false
        local v2 = math.abs(u19[a1] - u19[a2])

        if v2 <= 5 then
            v2 = u20[a1] and u20[a1][a2]
            v1 = not v2
        end
    end

    return v1
end

local function driving(a1, a2, a3)
    -- Line: 91
    -- upvalues: loadRoads (val), closestRoad (val), pop (val), u19 (ref), u25 (val), u20 (ref), push (val)
    loadRoads()

    local v1 = closestRoad(a1)
    local v2 = closestRoad(a2)

    if v1 and v2 then
        local v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
        local u547 = v2 % 2048
        local u548 = math.floor(v2 / 2048)

        local function estimate(a1) -- Line: 96; upvalues: u547 (val), u548 (val)
            local v1 = math.abs(a1 % 2048 - u547)
            local v2 = math.abs((math.floor(a1 / 2048)) - u548)

            return (math.max(v1, v2)) + math.min(v1, v2) * 0.41421356
        end

        local v17 = {[v1] = 0}
        local v18 = {}
        local v19 = {}
        local v20 = {}
        local v21 = math.abs(v1 % 2048 - u547)
        local v22 = math.abs((math.floor(v1 / 2048)) - u548)
        v20[1] = (math.max(v21, v22)) + math.min(v21, v22) * 0.41421356
        v20[2] = v1
        v20[3] = 0
        v19[1] = v20
        v1 = 0

        while #v19 > 0 do
            v20 = pop(v19)
            v3 = v20[2]
            v21 = v20[3]

            if v3 == v2 then
                v20 = {}

                while v3 do
                    v6 = u19[v3]
                    table.insert(v20, (Vector3.new((v3 % 2048 - 512) * 8, v6, ((math.floor(v3 / 2048)) - 512) * 8)))

                    v3 = v18[v3]
                end

                v22 = table.create(#v20)

                for k = #v20, 1, -1 do
                    table.insert(v22, v20[k])
                end

                return v22
            end

            if v21 == v17[v3] then
                v4 = nil
                v5 = nil

                for i, j in u25, v4, v5 do
                    v7 = j[1]
                    v8 = j[2]
                    v9 = false

                    if v7 ~= 0 then
                        v9 = v8 ~= 0
                    end

                    v10 = v3 + v7 + v8 * 2048
                    v11 = false

                    if u19[v10] ~= nil then
                        v11 = false
                        v13 = math.abs(u19[v3] - u19[v10])

                        if v13 <= 5 then
                            v13 = u20[v3] and u20[v3][v10]
                            v11 = not v13
                        end
                    end

                    if v11 then
                        if not v9 then
                            v8 = if not u19[v10 - 1] then
                                0.45
                            else
                                if not u19[v10 + 1] then
                                    0.45
                                else
                                    if not u19[v10 - 2048] then
                                        0.45
                                    else
                                        if not u19[v10 + 2048] then 0.45 else 0
                            v7 = v21 + (if not v9 then 1 else 1.41421356) + v8
                                + math.abs(u19[v10] - u19[v3]) * 0.025

                            if v7 < (v17[v10] or (1 / 0)) then
                                v18[v10] = v3
                                v17[v10] = v7
                                v13 = {}
                                v15 = math.abs(v10 % 2048 - u547)
                                v16 = math.abs((math.floor(v10 / 2048)) - u548)
                                v13[1] = v7
                                    + ((math.max(v15, v16))
                                        + math.min(v15, v16) * 0.41421356)
                                v13[2] = v10
                                v13[3] = v7

                                push(v19, v13)
                            end
                        else
                            v13 = v3 + v7
                            v11 = false

                            if u19[v13] ~= nil then
                                v11 = false
                                v14 = math.abs(u19[v3] - u19[v13])

                                if v14 <= 5 then
                                    v14 = u20[v3] and u20[v3][v13]
                                    v11 = not v14
                                end
                            end

                            if v11 then
                                v13 = v3 + v8 * 2048
                                v11 = false

                                if u19[v13] ~= nil then
                                    v11 = false
                                    v14 = math.abs(u19[v3] - u19[v13])

                                    if v14 <= 5 then
                                        v14 = u20[v3] and u20[v3][v13]
                                        v11 = not v14
                                    end
                                end

                                if v11 then
                                    v12 = v3 + v7
                                    v11 = false

                                    if u19[v10] ~= nil then
                                        v11 = false
                                        v13 = math.abs(u19[v12] - u19[v10])

                                        if v13 <= 5 then
                                            v13 = u20[v12] and u20[v12][v10]
                                            v11 = not v13
                                        end
                                    end

                                    if v11 then
                                        v12 = v3 + v8 * 2048
                                        v11 = false

                                        if u19[v10] ~= nil then
                                            v11 = false
                                            v13 = math.abs(u19[v12] - u19[v10])

                                            if v13 <= 5 then
                                                v13 = u20[v12] and u20[v12][v10]
                                                v11 = not v13
                                            end
                                        end

                                        if v11 then
                                            v8 = if not u19[v10 - 1] then
                                                0.45
                                            else
                                                if not u19[v10 + 1] then
                                                    0.45
                                                else
                                                    if not u19[v10 - 2048] then
                                                        0.45
                                                    else
                                                        if not u19[v10 + 2048] then 0.45 else 0
                                            v7 = v21 + (if not v9 then 1 else 1.41421356) + v8
                                                + math.abs(u19[v10] - u19[v3]) * 0.025

                                            if v7 < (v17[v10] or (1 / 0)) then
                                                v18[v10] = v3
                                                v17[v10] = v7
                                                v13 = {}
                                                v15 = math.abs(v10 % 2048 - u547)
                                                v16 = math.abs((math.floor(v10 / 2048)) - u548)
                                                v13[1] = v7
                                                    + ((math.max(v15, v16))
                                                        + math.min(v15, v16) * 0.41421356)
                                                v13[2] = v10
                                                v13[3] = v7

                                                push(v19, v13)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                v1 = v1 + 1

                if v1 % 900 == 0 then
                    task.wait()

                    if not a3() then
                        return {}
                    end
                end
            end
        end

        return {}
    end

    return {}
end

local u52 = nil
local u53 = nil

local function buildArrows() -- Line: 134; upvalues: u52 (ref), u53 (ref)
    local v1, v2

    if u52 then
        return
    end

    u52 = Instance.new("Model")
    u52.Name = "RRTutorialFloorArrows"
    local Highlight = Instance.new("Highlight")
    Highlight.Adornee = u52
    Highlight.FillColor = Color3.fromRGB(255, 214, 10)
    Highlight.FillTransparency = 0
    Highlight.OutlineColor = Color3.fromRGB(17, 17, 17)
    Highlight.OutlineTransparency = 0
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = u52
    u53 = {}

    for i = 1, 14 do
        v1 = {}

        for j = 1, 3 do
            v2 = Instance.new(if j ~= 3 then "WedgePart" else "Part")
            v2.Name = if j ~= 3 then "Head" else "Stem"
            v2.Color = Highlight.FillColor
            v2.Material = Enum.Material.SmoothPlastic
            v2.Anchored = true
            v2.CanCollide = false
            v2.CanTouch = false
            v2.CanQuery = false
            v2.CastShadow = false
            v1[j] = v2
        end

        u53[i] = v1
    end

    u52.Parent = workspace
end

local function filter() -- Line: 165; upvalues: LocalPlayer (val), u52 (ref)
    local v1 = {}

    for i, j in {LocalPlayer.Character, workspace:FindFirstChild("Cars"), u52} do
        if j then
            table.insert(v1, j)
        end
    end

    local v2 = RaycastParams.new()
    v2.FilterDescendantsInstances = v1
    v2.RespectCanCollide = true
    v2.IgnoreWater = false

    return v2
end

local function ground(a1, a2, a3, a4) -- Line: 174
    local v1 = workspace:Raycast(a1 + Vector3.new(0, 1, 0) * a3, Vector3.new(-0, -1, -0) * (a3 + a4), a2)

    if v1 and 0.65 <= v1.Normal.Y and v1.Material ~= Enum.Material.Water then
        return v1
    end

    return nil
end

local CarData = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCars")):WaitForChild("CarData"))
local u72 = {seat = true, city_seat = true, return_car = true, escape_car = true}

local function targetCar(a1) -- Line: 180; upvalues: u72 (val), LocalPlayer (val), CarData (val)
    local v1

    if not u72[LocalPlayer:GetAttribute("RRTutorialStep")] then
        return nil
    end

    local Cars = workspace:FindFirstChild("Cars")

    if not Cars then
        return nil
    end

    for i, j in Cars:GetChildren() do
        if j:IsA("Model") and (j:GetAttribute("RROwnerId")) == LocalPlayer.UserId then
            v1 = CarData[j:GetAttribute("CarKey")]

            if v1 and (j:GetPivot().Position - a1).Magnitude < 20 then
                return {pivot = j:GetPivot(), data = v1}
            end
        end
    end

    return nil
end

local function crossesCar(a1, a2, a3) -- Line: 197
    local v1 = a1.pivot:PointToObjectSpace(a2)
    local v2 = a1.pivot:PointToObjectSpace(a3)
    local BodyMin = a1.data.BodyMin
    local BodyMax = a1.data.BodyMax
    local v3 = math.max(v1.Y, v2.Y)

    if not (v3 < BodyMin.Y - 3) then
        v3 = math.min(v1.Y, v2.Y)

        if not (BodyMax.Y + 3 < v3) then
            local v4, v5
            local u57 = 0
            local u65 = 1

            local function slab(a1, a2, a3, a4) -- Line: 203; upvalues: u57 (ref), u65 (ref)
                local v1 = a2 - a1
                local v2 = math.abs(v1)

                if v2 < 0.0001 then
                    v2 = false

                    if a3 < a1 then
                        v2 = a1 < a4
                    end

                    return v2
                end

                v2 = (a3 - a1) / v1
                local v3 = (a4 - a1) / v1
                u57 = math.max(u57, (math.min(v2, v3)))
                u65 = math.min(u65, (math.max(v2, v3)))

                return u57 < u65
            end

            local X = v1.X
            local X_2 = v2.X
            local v6 = BodyMin.X - 0.35
            local v7 = BodyMax.X + 0.35
            local v8 = X_2 - X
            local v9 = math.abs(v8)

            if not (v9 < 0.0001) then
                v9 = (v6 - X) / v8
                v5 = (v7 - X) / v8
                u57 = math.max(u57, (math.min(v9, v5)))
                u65 = math.min(u65, (math.max(v9, v5)))
                v4 = u57 < u65
            else
                v4 = false

                if v6 < X then
                    v4 = X < v7
                end
            end

            if v4 then
                local Z = v1.Z
                local Z_2 = v2.Z
                v6 = BodyMin.Z - 0.35
                v7 = BodyMax.Z + 0.35
                v8 = Z_2 - Z
                v9 = math.abs(v8)

                if not (v9 < 0.0001) then
                    v9 = (v6 - Z) / v8
                    v5 = (v7 - Z) / v8
                    u57 = math.max(u57, (math.min(v9, v5)))
                    u65 = math.min(u65, (math.max(v9, v5)))
                    v4 = u57 < u65
                else
                    v4 = false

                    if v6 < Z then
                        v4 = Z < v7
                    end
                end
            end

            return v4
        end
    end

    return false
end

local u75 = {}
local v2 = Vector2.new(-1431, 296)
local v3 = Vector2.new(-1438, 296)
local v4 = Vector2.new(-1442, 296)
local v5 = Vector2.new(-1444, 294)
local v6 = Vector2.new(-1444, 268)
local v7 = Vector2.new(-1354, 268)
local v8 = Vector2.new(-1348, 274)
local v9 = Vector2.new(-1352, 278)
local v10 = Vector2.new(-1400, 278)
local v11 = Vector2.new(-1396, 284)
local v12 = Vector2.new(-1388, 294)
local v13 = Vector2.new(-1375, 306)
local v14 = Vector2.new(-1365, 318)
local v15 = Vector2.new(-1353, 327)
local v16 = Vector2.new(-1380.3, 333.7)
u75[1] = v2
u75[2] = v3
u75[3] = v4
u75[4] = v5
u75[5] = v6
u75[6] = v7
u75[7] = v8
u75[8] = v9
u75[9] = v10
u75[10] = v11
u75[11] = v12
u75[12] = v13
u75[13] = v14
u75[14] = v15
u75[15] = v16
u75[16] = (Vector2.new(-1371.3, 330.7))
u75[17] = Vector2.new(-1371.3, 318.7)
local u144 = {}
v3 = Vector2.new(-1455.29, 293.64)
v4 = Vector2.new(-1443.29, 313.64)
v5 = Vector2.new(-1439.29, 313.64)
v6 = Vector2.new(-1437.29, 311.64)
v7 = Vector2.new(-1435.29, 307.64)
v8 = Vector2.new(-1435.29, 309.64)
u144[1] = v3
u144[2] = v4
u144[3] = v5
u144[4] = v6
u144[5] = v7
u144[6] = v8
u144[7] = Vector2.new(-1429.29, 303.64)

local function shopWalk(a1, a2, a3, a4, a5)
    -- Line: 232
    -- upvalues: LocalPlayer (val), u75 (val), u144 (val), crossesCar (val), pop (val), push (val)
    local Attribute = LocalPlayer:GetAttribute("RRTutorialStep")

    if Attribute ~= "cashier"
        and Attribute ~= "display"
        and Attribute ~= "collect"
        and Attribute ~= "return_car" then
        return nil
    end

    local Attribute_2 = LocalPlayer:GetAttribute("RRTutorialSwitch")

    if typeof(Attribute_2) == "Vector3"
        and not (140 < (a1 - Attribute_2).Magnitude)
        and not (140 < (a2 - Attribute_2).Magnitude) then
        local v1 = nil

        for i, j in (game:GetService("CollectionService")):GetTagged("RRAlarmBox") do
            if j:IsA("BasePart") and (j.Position - Attribute_2).Magnitude < 5 then
                v1 = j
                break
            end
        end

        if not v1 then
            return nil
        end

        local v2 = v1.Position
            - Vector3.new(-1427.718017578125, 13.760000228881836, 296.3940124511719)

        local function foot(a1) -- Line: 243; upvalues: a3 (val)
            local v1 = workspace:Raycast(a1 + Vector3.new(0, 1.2999999523162842, 0), Vector3.new(-0, -11.300000190734863, -0), a3)
            local v2 = if not v1 then
                nil
            else
                if not (0.65 <= v1.Normal.Y) then
                    nil
                else
                    if v1.Material == Enum.Material.Water then nil else v1

            return v2 and v2.Position
        end

        local v3 = workspace:Raycast(a1 + Vector3.new(0, 1.2999999523162842, 0), Vector3.new(-0, -11.300000190734863, -0), a3)
        local Position = if not v3 then
            nil
        else
            if not (0.65 <= v3.Normal.Y) then
                nil
            else
                if v3.Material == Enum.Material.Water then nil else v3

        if Position then
            local v4
            Position = v4.Position
        end

        local v5 = workspace:Raycast(a2 + Vector3.new(0, 1.2999999523162842, 0), Vector3.new(-0, -11.300000190734863, -0), a3)
        local Position_2 = if not v5 then
            nil
        else
            if not (0.65 <= v5.Normal.Y) then
                nil
            else
                if v5.Material == Enum.Material.Water then nil else v5

        if Position_2 then
            Position_2 = v3.Position
        end

        if Position and Position_2 then
            local Position_6, v6, v7, v8, v9, v10, v11, v12
            local u689 = {Position, Position_2}

            local function add(a1) -- Line: 251; upvalues: a3 (val), Position (val), u689 (val)
                local v1 = workspace:Raycast(a1 + Vector3.new(0, 1.2999999523162842, 0), Vector3.new(-0, -11.300000190734863, -0), a3)
                local v2 = if not v1 then
                    nil
                else
                    if not (0.65 <= v1.Normal.Y) then
                        nil
                    else
                        if v1.Material == Enum.Material.Water then nil else v1
                local Position_2 = v2 and v2.Position

                if Position_2 and (math.abs(Position_2.Y - Position.Y)) < 4 then
                    table.insert(u689, Position_2)
                    return #u689
                end
            end

            local v13 = {}
            local v14 = nil
            local v15 = nil
            local v16, v17 = a2, a5

            for k, n in u75, v14, v15 do
                v7 = (Vector3.new(n.X, 14.47, n.Y)) + v2
                v10 = workspace:Raycast(v7 + Vector3.new(0, 1.2999999523162842, 0), Vector3.new(-0, -11.300000190734863, -0), a3)
                v9 = if not v10 then
                    nil
                else
                    if not (0.65 <= v10.Normal.Y) then
                        nil
                    else
                        if v10.Material == Enum.Material.Water then nil else v10
                Position_6 = v9 and v9.Position

                if Position_6 then
                    v9 = math.abs(Position_6.Y - Position.Y)

                    if v9 < 4 then
                        table.insert(u689, Position_6)

                        v9 = #u689
                    end
                end
            end

            if a4 then
                local Position_3, Position_4, Position_5, v18, v19, v20, v21
                v14 = nil
                v15 = nil

                for m, i5 in u144, v14, v15 do
                    v7 = (Vector3.new(i5.X, 14.47, i5.Y)) + v2
                    v10 = workspace:Raycast(v7 + Vector3.new(0, 1.2999999523162842, 0), Vector3.new(-0, -11.300000190734863, -0), a3)
                    v9 = if not v10 then
                        nil
                    else
                        if not (0.65 <= v10.Normal.Y) then
                            nil
                        else
                            if v10.Material == Enum.Material.Water then nil else v10
                    Position_5 = v9 and v9.Position

                    if Position_5 then
                        v9 = math.abs(Position_5.Y - Position.Y)

                        if v9 < 4 then
                            table.insert(u689, Position_5)

                            v9 = #u689
                        end
                    end
                end

                local BodyMin = a4.data.BodyMin
                local BodyMax = a4.data.BodyMax
                v15 = {BodyMin.X - 2.4, BodyMax.X + 2.4}
                v6 = nil
                local v22 = nil

                for i6, i7 in v15, v6, v22 do
                    v9 = {BodyMin.Z - 2.6, BodyMax.Z + 2.6}
                    v10 = nil
                    v18 = nil

                    for i8, i9 in v9, v10, v18 do
                        v19 = a4.pivot:PointToWorldSpace((Vector3.new(i7, 3, i9)))
                        v21 = workspace:Raycast(v19 + Vector3.new(0, 1.2999999523162842, 0), Vector3.new(-0, -11.300000190734863, -0), a3)
                        v20 = if not v21 then
                            nil
                        else
                            if not (0.65 <= v21.Normal.Y) then
                                nil
                            else
                                if v21.Material == Enum.Material.Water then nil else v21
                        Position_4 = v20 and v20.Position

                        if Position_4 then
                            v20 = math.abs(Position_4.Y - Position.Y)

                            if v20 < 4 then
                                table.insert(u689, Position_4)

                                v20 = #u689
                            end
                        end
                    end
                end

                v15 = {-3.5, 3.5}
                v6 = nil
                v22 = nil

                for i10, i11 in v15, v6, v22 do
                    v9 = v16 + a4.pivot.LookVector * i11
                    v18 = workspace:Raycast(v9 + Vector3.new(0, 1.2999999523162842, 0), Vector3.new(-0, -11.300000190734863, -0), a3)
                    v10 = if not v18 then
                        nil
                    else
                        if not (0.65 <= v18.Normal.Y) then
                            nil
                        else
                            if v18.Material == Enum.Material.Water then nil else v18
                    Position_3 = v10 and v10.Position

                    if not Position_3 or not ((math.abs(Position_3.Y - Position.Y)) < 4) then
                        v14 = nil
                    else
                        table.insert(u689, Position_3)

                        v14 = #u689
                    end

                    if v14 then
                        table.insert(v13, v14)
                    end
                end
            end

            local function clear(a1, a2)
                -- Line: 274
                -- upvalues: a4 (val), crossesCar (upval), a3 (val), Position_2 (val), Position (val)
                local v1, v2, v3

                if a4 and crossesCar(a4, a1, a2) then
                    return false
                end

                local v4 = a2 - a1

                if v4.Magnitude < 0.1 then
                    return true
                end

                local v5 = {1.55, 3.45}
                local v6 = nil
                local v7 = nil
                local v8, v9 = a1, a2

                for i, j in v5, v6, v7 do
                    v2 = Vector3.new(0, 1, 0) * j

                    if not workspace:Raycast(v8 + v2, v4, a3)
                        and not workspace:Raycast(v9 + v2, -v4, a3) then
                        v3 = workspace:Spherecast(v8 + v2, 1.05, v4, a3)
                        v1 = workspace:Spherecast(v9 + v2, 1.05, -v4, a3)

                        if not v3 then
                            if v1 then
                                if v8 == Position and not (v1.Distance < v4.Magnitude - 1.05) then
                                    continue
                                end

                                return false
                            end

                            continue
                        end

                        if v9 == Position_2 and not (v3.Distance < v4.Magnitude - 1.05) then
                            if not v1 then
                                continue
                            end

                            if v8 == Position and not (v1.Distance < v4.Magnitude - 1.05) then
                                continue
                            end

                            return false
                        end

                        return false
                    end

                    return false
                end

                return true
            end

            local v23 = {0}
            local u614 = {}
            v15 = {}
            v2 = {{(Position - Position_2).Magnitude, 1}}
            v6 = 0

            local function reconstruct(a1) -- Line: 294; upvalues: u689 (val), u614 (val)
                local v1 = {}
                local v2 = a1

                while v2 do
                    table.insert(v1, 1, u689[v2])

                    v2 = u614[v2]
                end

                return v1
            end

            while #v2 > 0 do
                if not v17() then
                    break
                end

                v7 = pop(v2)[2]

                if not v15[v7] then
                    if v7 == 2 then
                        v9 = v7
                        v8 = {}

                        while v9 do
                            table.insert(v8, 1, u689[v9])

                            v9 = u614[v9]
                        end

                        return v8
                    end

                    v15[v7] = true
                    v9 = nil
                    v10 = nil

                    for i12, i13 in u689, v9, v10 do
                        v12 = v23[v7] + (i13 - u689[v7]).Magnitude

                        if not v15[i12] and not ((v23[i12] or (1 / 0)) <= v12) then
                            v6 = v6 + 1

                            if v6 % 40 == 0 then
                                task.wait()

                                if not v17() then
                                    return {}
                                end
                            end

                            if clear(u689[v7], i13) then
                                v23[i12] = v12
                                u614[i12] = v7

                                push(
                                    v2,
                                    {v12 + (i13 - Position_2).Magnitude, i12}
                                )
                            end
                        end
                    end
                end
            end

            for i14, i15 in v13 do
                if v15[i15] then
                    v12 = i15
                    v11 = {}

                    while v12 do
                        table.insert(v11, 1, u689[v12])

                        v12 = u614[v12]
                    end

                    return v11
                end
            end

            return {}
        end

        return nil
    end

    return nil
end

local function walking(a1, a2, a3)
    -- Line: 321
    -- upvalues: filter (val), targetCar (val), shopWalk (val), PathfindingService (val), crossesCar (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local u513 = filter()
    local u315 = targetCar(a2)
    local v15 = workspace:Raycast(a1 + Vector3.new(0, 0.6000000238418579, 0), Vector3.new(-0, -9.600000381469727, -0), u513)
    local v16 = if not v15 then
        nil
    else
        if not (0.65 <= v15.Normal.Y) then
            nil
        else
            if v15.Material == Enum.Material.Water then nil else v15
    v16 = shopWalk(if not v16 then a1 else v16.Position + Vector3.new(0, 2, 0), a2, u513, u315, a3)

    if v16 then
        return v16
    end

    local function leg(a1, a2, a3_2)
        -- Line: 328
        -- upvalues: a3 (val), PathfindingService (upval), u315 (val), crossesCar (upval)
        if not a3() then
            return nil
        end

        local v1 = PathfindingService:CreatePath({
            AgentRadius = 1.5,
            AgentHeight = 4.5,
            AgentCanClimb = false,
            WaypointSpacing = 4,
            AgentCanJump = a3_2,
        })
        local v2 = {}

        if (pcall(v1.ComputeAsync, v1, a1, a2))
            and v1.Status == Enum.PathStatus.Success then
            for i, j in v1:GetWaypoints() do
                table.insert(v2, j.Position)
            end
        end

        v1:Destroy()

        if #v2 < 2 then
            return nil
        end

        if u315 then
            local v3 = v2[#v2]

            if 1.8 < ((v3 - a2) * Vector3.new(1, 0, 1)).Magnitude then
                return nil
            end

            if 0.1 < (v3 - a2).Magnitude then
                table.insert(v2, (Vector3.new(a2.X, v3.Y, a2.Z)))
            end

            v3 = a1

            for k, n in v2 do
                if crossesCar(u315, v3, n) then
                    return nil
                end

                v3 = n
            end
        end

        return v2
    end

    if not u315 then
        local Unit, v17
        v12 = (a1 - a2) * Vector3.new(1, 0, 1)
        v12 = (if not (0.01 < v12.Magnitude) then Vector3.new(1, 0, 0) else v12.Unit):Cross((Vector3.new(0, 1, 0)))
        v14 = {}
        v1 = {}
        v4 = Unit * 3.8
        v5 = v12 * 4.2
        local v18 = -v12 * 4.2
        v1[1] = (Vector3.new(0, 0, 0))
        v1[2] = v4
        v1[3] = v5
        v1[4] = v18
        v1[5] = -Unit * 4.2
        v2 = nil
        v3 = nil

        for i, j in v1, v2, v3 do
            v18 = a2 + j
            v17 = workspace:Raycast(v18 + Vector3.new(0, 1.399999976158142, 0), Vector3.new(-0, -13.399999618530273, -0), u513)
            v5 = if not v17 then
                nil
            else
                if not (0.65 <= v17.Normal.Y) then
                    nil
                else
                    if v17.Material == Enum.Material.Water then nil else v17

            if v5 then
                table.insert(v14, v5.Position + Vector3.new(0, 2, 0))
            end
        end

        v1 = {false, true}
        v2 = nil
        v3 = nil

        for k, n in v1, v2, v3 do
            for m, i5 in v14 do
                v13 = leg(v15, i5, n)

                if v13 then
                    return v13
                end
            end
        end

        return {}
    end

    v13 = workspace:Raycast(a2 + Vector3.new(0, 1.399999976158142, 0), Vector3.new(-0, -14.399999618530273, -0), u513)

    if not (if not v13 then
        nil
    else
        if not (0.65 <= v13.Normal.Y) then
            nil
        else
            if v13.Material == Enum.Material.Water then nil else v13) then
        return {}
    end

    v13 = v12.Position + Vector3.new(0, 2, 0)
    v12 = leg(v15, v13, false)

    if v12 then
        return v12
    end

    local BodyMin = u315.data.BodyMin
    local BodyMax = u315.data.BodyMax
    v2 = if not (u315.data.DriverHRP.X < 0) then
        BodyMax.X + 2.4
    else
        BodyMin.X - 2.4
    v3 = if not v12 then BodyMin.X - 2.4 else BodyMax.X + 2.4
    v12 = {BodyMin.Z - 2.6, BodyMax.Z + 2.6}
    v1 = u315.pivot:PointToObjectSpace(v15)
    local v19 = math.abs(v1.Z - v12[2])

    if v19 < math.abs(v1.Z - v12[1]) then
        v19 = v12[2]
        v4 = v12[1]
        v12[1] = v19
        v12[2] = v4
    end

    local function corner(a1, a2) -- Line: 367; upvalues: u315 (val), u513 (val)
        local v1 = u315.pivot:PointToWorldSpace((Vector3.new(a1, 3, a2)))
        local v2 = workspace:Raycast(v1 + Vector3.new(0, 1.399999976158142, 0), Vector3.new(-0, -14.399999618530273, -0), u513)
        local v3 = if not v2 then
            nil
        else
            if not (0.65 <= v2.Normal.Y) then
                nil
            else
                if v2.Material == Enum.Material.Water then nil else v2

        return v3 and v3.Position + Vector3.new(0, 2, 0)
    end

    v4 = nil
    v5 = nil

    for i6, i7 in v12, v4, v5 do
        v6 = u315.pivot:PointToWorldSpace((Vector3.new(v2, 3, i7)))
        v8 = workspace:Raycast(v6 + Vector3.new(0, 1.399999976158142, 0), Vector3.new(-0, -14.399999618530273, -0), u513)
        v7 = if not v8 then
            nil
        else
            if not (0.65 <= v8.Normal.Y) then
                nil
            else
                if v8.Material == Enum.Material.Water then nil else v8
        v14 = v7 and v7.Position + Vector3.new(0, 2, 0)

        if v14 then
            v6 = leg(v14, v13, false)

            if v6 then
                v7 = leg(v15, v14, false)

                if not v7 then
                    v9 = u315.pivot:PointToWorldSpace((Vector3.new(v3, 3, i7)))
                    v11 = workspace:Raycast(v9 + Vector3.new(0, 1.399999976158142, 0), Vector3.new(-0, -14.399999618530273, -0), u513)
                    v10 = if not v11 then
                        nil
                    else
                        if not (0.65 <= v11.Normal.Y) then
                            nil
                        else
                            if v11.Material == Enum.Material.Water then nil else v11
                    v8 = v10 and v10.Position + Vector3.new(0, 2, 0)

                    if v8 then
                        v9 = leg(v15, v8, false)
                        v10 = v9 and leg(v8, v14, false)

                        if v10 then
                            for i8, i9 in v10 do
                                table.insert(v9, i9)
                            end

                            v7 = v9
                        end
                    end
                end

                if v7 then
                    for i10, i11 in v6 do
                        table.insert(v7, i11)
                    end

                    return v7
                end
            end
        end
    end

    return leg(v15, v13, true) or {}
end

local u175 = nil
local u176 = nil
local u177 = 0
local u178 = false
local u179 = {}
local u180 = {}
local u181 = {}
local u182 = {}
local u183 = 1
local u184 = (-1 / 0)
local u185 = (-1 / 0)
local u186 = nil
local u187 = nil

local function hideSlot(a1) -- Line: 421; upvalues: u182 (val), u53 (ref)
    if not u182[a1] then
        return
    end

    for i, j in u53[a1] do
        j.Parent = nil
    end

    u182[a1] = nil
end

local function hideAll() -- Line: 426; upvalues: u53 (ref), u182 (val)
    if u53 then
        local v1 = #u53

        for i = 1, v1 do
            if u182[i] then
                for j, k in u53[i] do
                    k.Parent = nil
                end

                u182[i] = nil
            end
        end
    end
end

local function accept(a1)
    -- Line: 429
    -- upvalues: u53 (ref), u182 (val), u179 (ref), u180 (ref), u181 (ref), u183 (ref)
    local Magnitude, v1

    if u53 then
        local v2 = #u53

        for i = 1, v2 do
            if u182[i] then
                for j, k in u53[i] do
                    k.Parent = nil
                end

                u182[i] = nil
            end
        end
    end

    u179 = {}
    u180 = {}
    u181 = {}
    local v3 = nil
    local v4 = nil

    for n, m in a1, v3, v4 do
        v1 = #u179
        Magnitude = if not (v1 > 0) then 0 else (m - u179[v1]).Magnitude

        if v1 == 0 or Magnitude > 0.05 then
            table.insert(u179, m)
            table.insert(u180, (u180[v1] or 0) + Magnitude)
        end
    end

    u183 = 1
end

local function nearestSegment(a1, a2, a3) -- Line: 442; upvalues: u179 (ref), u180 (ref)
    local Magnitude, v1, v2
    local v3 = a2
    local v4 = (1 / 0)
    local v5 = 0
    local v6 = a1

    for i = a2, a3 do
        v2 = u179[i + 1] - u179[i]
        v1 = math.clamp(((v6 - u179[i]):Dot(v2)) / v2:Dot(v2), 0, 1)
        Magnitude = (u179[i] + v2 * v1 - v6).Magnitude

        if Magnitude < v4 then
            v3 = i
            v4 = Magnitude
            v5 = u180[i] + v1 * (u180[i + 1] - u180[i])
        end
    end

    return v3, v4, v5
end

local function surfaceFrame(a1, a2, a3) -- Line: 457
    local v1 = a1 - a2.Normal * a1:Dot(a2.Normal)

    if v1.Magnitude < 0.05 then
        return nil
    end

    local Unit = v1.Unit

    return CFrame.fromMatrix(a2.Position + a2.Normal * ((if not a3 then 0.06 else 0.078) + 0.075), Unit:Cross(a2.Normal).Unit, a2.Normal, -Unit)
end

local function floorFrame(a1, a2, a3) -- Line: 463; upvalues: u179 (ref), u180 (ref), surfaceFrame (val)
    local v1
    local v2 = 1
    local v3 = #u179 - 1
    local v4, v5 = a1, a2

    while v2 < v3 do
        v1 = math.floor((v2 + v3) / 2)

        if not (u180[v1 + 1] < v4) then
            v3 = v1
        else
            v2 = v1 + 1
        end
    end

    local Unit = (u179[v2 + 1] - u179[v2]).Unit
    v1 = u179[v2] + Unit * (v4 - u180[v2])
    local v6 = if not v5 then 2.4 else 2.2
    local v7 = if not v5 then 4.5 else 3.5
    local v8 = workspace:Raycast(v1 + Vector3.new(0, 1, 0) * v6, Vector3.new(-0, -1, -0) * (v6 + v7), v9)

    if not (if not v8 then
        nil
    else
        if not (0.65 <= v8.Normal.Y) then
            nil
        else
            if v8.Material == Enum.Material.Water then nil else v8) then
        return nil
    end

    if v5 and 1.8 < (math.abs(v2.Position.Y - v1.Y)) then
        return nil
    end

    return surfaceFrame(Unit, v2, v5)
end

local u194 = nil

local function sizePool(a1) -- Line: 476; upvalues: u187 (ref), u194 (ref), u53 (ref)
    local v1, v2, v3, v4

    if (if not a1 then 1 else 1.3) == u187 then
        return
    end

    u187 = v1
    local v5 = v1 * 0.12
    local v6 = v1 * 1.15
    local v7 = v1 * 1.4
    local v8 = v1 * 0.75
    local v9 = v1 * 0.95
    u194 = {
        CFrame.fromMatrix(Vector3.new(v6 / 2, 0, v7 / 2), Vector3.new(-0, -1, -0), (Vector3.new(1, 0, 0))),
        CFrame.fromMatrix(Vector3.new(-v6 / 2, 0, v7 / 2), Vector3.new(0, 1, 0), (Vector3.new(-1, -0, -0))),
        (CFrame.new(0, 0, v7 + v9 / 2)),
    }
    local v10 = nil
    local v11 = nil

    for i, j in u53, v10, v11 do
        v2 = nil
        v3 = nil

        for k, n in j, v2, v3 do
            v4 = if k ~= 3 then Vector3.new(v5, v6, v7) else Vector3.new(v8, v5, v9)
            n.Size = v4
        end
    end
end

local function placeArrow(a1, a2, a3) -- Line: 492; upvalues: u53 (ref), u194 (ref), u52 (ref), u182 (val)
    for i, j in u53[a1] do
        j.CFrame = a3 * u194[i]
        j.Parent = u52
    end

    u182[a1] = a2
end

local u197 = nil
local u198 = {}
local u199 = Vector3.new(0, 0, 0)

local function drawSandsExit(a1, a2)
    -- Line: 503
    -- upvalues: buildArrows (val), sizePool (val), u197 (ref), u53 (ref), u182 (val), u198 (val), u199 (ref)
    -- upvalues: u194 (ref), u52 (ref)
    local Unit_2, v1, v2, v3, v4, v5
    buildArrows()
    sizePool(true)

    if not u197 then
        u197 = RaycastParams.new()
        u197.FilterType = Enum.RaycastFilterType.Include
        u197.FilterDescendantsInstances = {workspace.Terrain, workspace:FindFirstChild("LS_Roads")}
        u197.RespectCanCollide = true
    end

    local v6 = (a2 - a1) * Vector3.new(1, 0, 1)
    local Magnitude = v6.Magnitude

    if Magnitude < 0.1 then
        if u53 then
            local v7 = #u53

            for i23 = 1, v7 do
                if u182[i23] then
                    for i24, i25 in u53[i23] do
                        i25.Parent = nil
                    end

                    u182[i23] = nil
                end
            end
        end

        return
    end

    local Unit = v6.Unit
    v6 = math.max(0, (math.floor((Magnitude - 2) / 12)))
    local v8 = math.max(0, v6 - #u53 + 1)
    local v9 = nil
    local v10 = nil

    for i, j in u182, v9, v10 do
        if j < v8 then
            if u182[i] then
                for k, n in u53[i] do
                    n.Parent = nil
                end

                u182[i] = nil
            end
        elseif v6 < j and u182[i] then
            for m, i5 in u53[i] do
                i5.Parent = nil
            end

            u182[i] = nil
        end
    end

    for i6 = v8, v6 do
        v4 = i6 % #u53 + 1
        v5 = a2 - Unit * (i6 * 12)
        v1 = u198[v4]

        if u182[v4] ~= i6 then
            v2 = u197
            v3 = workspace:Raycast(v5 + Vector3.new(0, 128, 0), Vector3.new(-0, -320, -0), v2)
            v2 = if not v3 then
                nil
            else
                if not (0.65 <= v3.Normal.Y) then
                    nil
                else
                    if v3.Material == Enum.Material.Water then nil else v3

            if v2 then
                v3 = Unit - v1.Normal * Unit:Dot(v1.Normal)

                if not (v3.Magnitude < 0.05) then
                    Unit_2 = v3.Unit
                    v2 = CFrame.fromMatrix(v1.Position + v1.Normal * 0.153, Unit_2:Cross(v1.Normal).Unit, v1.Normal, -Unit_2)
                else
                    v2 = nil
                end
            end

            if v2 then
                for i9, i10 in u53[v4] do
                    i10.CFrame = v2 * u194[i9]
                    i10.Parent = u52
                end

                u182[v4] = i6
                u198[v4] = v5

                if i6 == 0 then
                    u199 = Unit
                end
            elseif u182[v4] then
                for i7, i8 in u53[v4] do
                    i8.Parent = nil
                end

                u182[v4] = nil
            end
        elseif not v1 then
            v2 = u197
            v3 = workspace:Raycast(v5 + Vector3.new(0, 128, 0), Vector3.new(-0, -320, -0), v2)
            v2 = if not v3 then
                nil
            else
                if not (0.65 <= v3.Normal.Y) then
                    nil
                else
                    if v3.Material == Enum.Material.Water then nil else v3

            if v2 then
                v3 = Unit - v1.Normal * Unit:Dot(v1.Normal)

                if not (v3.Magnitude < 0.05) then
                    Unit_2 = v3.Unit
                    v2 = CFrame.fromMatrix(v1.Position + v1.Normal * 0.153, Unit_2:Cross(v1.Normal).Unit, v1.Normal, -Unit_2)
                else
                    v2 = nil
                end
            end

            if v2 then
                for i13, i14 in u53[v4] do
                    i14.CFrame = v2 * u194[i13]
                    i14.Parent = u52
                end

                u182[v4] = i6
                u198[v4] = v5

                if i6 == 0 then
                    u199 = Unit
                end
            elseif u182[v4] then
                for i11, i12 in u53[v4] do
                    i12.Parent = nil
                end

                u182[v4] = nil
            end
        elseif not ((v5 - v1).Magnitude < 0.12) then
            v2 = u197
            v3 = workspace:Raycast(v5 + Vector3.new(0, 128, 0), Vector3.new(-0, -320, -0), v2)
            v2 = if not v3 then
                nil
            else
                if not (0.65 <= v3.Normal.Y) then
                    nil
                else
                    if v3.Material == Enum.Material.Water then nil else v3

            if v2 then
                v3 = Unit - v1.Normal * Unit:Dot(v1.Normal)

                if not (v3.Magnitude < 0.05) then
                    Unit_2 = v3.Unit
                    v2 = CFrame.fromMatrix(v1.Position + v1.Normal * 0.153, Unit_2:Cross(v1.Normal).Unit, v1.Normal, -Unit_2)
                else
                    v2 = nil
                end
            end

            if v2 then
                for i17, i18 in u53[v4] do
                    i18.CFrame = v2 * u194[i17]
                    i18.Parent = u52
                end

                u182[v4] = i6
                u198[v4] = v5

                if i6 == 0 then
                    u199 = Unit
                end
            elseif u182[v4] then
                for i15, i16 in u53[v4] do
                    i16.Parent = nil
                end

                u182[v4] = nil
            end
        elseif i6 == 0 then
            v2 = Unit:Dot(u199)

            if not (v2 > 0.9999) then
                v2 = u197
                v3 = workspace:Raycast(v5 + Vector3.new(0, 128, 0), Vector3.new(-0, -320, -0), v2)
                v2 = if not v3 then
                    nil
                else
                    if not (0.65 <= v3.Normal.Y) then
                        nil
                    else
                        if v3.Material == Enum.Material.Water then nil else v3

                if v2 then
                    v3 = Unit - v1.Normal * Unit:Dot(v1.Normal)

                    if not (v3.Magnitude < 0.05) then
                        Unit_2 = v3.Unit
                        v2 = CFrame.fromMatrix(v1.Position + v1.Normal * 0.153, Unit_2:Cross(v1.Normal).Unit, v1.Normal, -Unit_2)
                    else
                        v2 = nil
                    end
                end

                if v2 then
                    for i21, i22 in u53[v4] do
                        i22.CFrame = v2 * u194[i21]
                        i22.Parent = u52
                    end

                    u182[v4] = i6
                    u198[v4] = v5

                    if i6 == 0 then
                        u199 = Unit
                    end
                elseif u182[v4] then
                    for i19, i20 in u53[v4] do
                        i20.Parent = nil
                    end

                    u182[v4] = nil
                end
            end
        end
    end
end

local function draw(a1)
    -- Line: 541
    -- upvalues: buildArrows (val), u176 (ref), u180 (ref), u179 (ref), u53 (ref), sizePool (val), u182 (val)
    -- upvalues: u181 (ref), filter (val), floorFrame (val), u194 (ref), u52 (ref)
    local v1, v2, v3, v4, v5, v6, v7
    buildArrows()

    local v8 = u180[#u179]
    local v9 = math.floor(v8 / (if not (u176 == "drive") then 3.4 else 12))
    local v10 = v8 - v9 * v7
    v8 = math.max(0, (math.ceil((a1 - v10 - 1.5) / v7)))
    local v11 = math.min(v9, v8 + #u53 - 1)
    v9 = os.clock()

    sizePool(v1)

    local v12 = nil
    local v13 = #u53

    for i = 1, v13 do
        v2 = u182[i]

        if v2 then
            if v2 < v8 then
                if u182[i] then
                    for j, k in u53[i] do
                        k.Parent = nil
                    end

                    u182[i] = nil
                end
            elseif v11 < v2 and u182[i] then
                for n, m in u53[i] do
                    m.Parent = nil
                end

                u182[i] = nil
            end
        end
    end

    for i5 = v8, v11 do
        v2 = i5 % #u53 + 1

        if u182[v2] ~= i5 then
            v3 = u181[i5]

            if typeof(v3) ~= "number" then
                if not (if typeof(v3) ~= "CFrame" then nil else v3) then
                    v12 = v12 or filter()
                    v5 = u181
                    v6 = (floorFrame(v10 + i5 * v7, v1, v12)) or v9 + 0.45
                    v5[i5] = v6
                end

                if v4 then
                    for i6, i7 in u53[v2] do
                        i7.CFrame = v4 * u194[i6]
                        i7.Parent = u52
                    end

                    u182[v2] = i5
                end
            elseif not (v9 < v3) then
                if not (if typeof(v3) ~= "CFrame" then nil else v3) then
                    v12 = v12 or filter()
                    v5 = u181
                    v6 = (floorFrame(v10 + i5 * v7, v1, v12)) or v9 + 0.45
                    v5[i5] = v6
                end

                if v4 then
                    for i8, i9 in u53[v2] do
                        i9.CFrame = v4 * u194[i8]
                        i9.Parent = u52
                    end

                    u182[v2] = i5
                end
            end
        end
    end
end

local function update()
    -- Line: 575
    -- upvalues: LocalPlayer (val), u175 (ref), u53 (ref), u182 (val), u176 (ref), drawSandsExit (val), u179 (ref)
    -- upvalues: u183 (ref), nearestSegment (val), u185 (ref), draw (val), u178 (ref), u184 (ref), u177 (ref)
    -- upvalues: driving (val), walking (val), accept (val)
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if u175 and HumanoidRootPart then
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local SeatPart = Humanoid and Humanoid.SeatPart
        local Position = if u176 ~= "drive" then
            HumanoidRootPart.Position
        else
            if not SeatPart then HumanoidRootPart.Position else SeatPart.Position

        if u176 == "drive" and LocalPlayer:GetAttribute("RRTutorialStep") == "exit_sands" then
            drawSandsExit(Position, u175)
            return
        end

        local v1 = os.clock()
        local v2 = if u176 ~= "drive" then 9 else 26
        local v3 = (1 / 0)
        local v4 = #u179

        if v4 >= 2 then
            local v5, v6
            v4, v5, v6 = nearestSegment(Position, math.max(1, u183 - 8), (math.min(#u179 - 1, u183 + 16)))
            u183 = v4
            v3 = v5
            local v7 = v6

            if v2 < v3 then
                v4 = v1 - u185

                if v4 > 0.25 then
                    u185 = v1
                    v4, v5, v6 = nearestSegment(Position, 1, #u179 - 1)
                    u183 = v4
                    v3 = v5
                    v7 = v6
                end
            end

            v4 = if u176 ~= "drive" then 20 else 160

            if v3 < v4 then
                draw(v7)
            elseif u53 then
                v4 = #u53

                for i = 1, v4 do
                    if u182[i] then
                        for j, k in u53[i] do
                            k.Parent = nil
                        end

                        u182[i] = nil
                    end
                end
            end
        end

        if not (v3 <= v2) and not u178 then
            v4 = v1 - u184

            if not (v4 < (if u176 ~= "drive" then 0.65 else 1.1)) then
                u178 = true
                u184 = v1
                local u152 = u177
                local u153 = u175
                local u154 = u176

                task.spawn(function()
                    -- Line: 600
                    -- upvalues: u152 (val), u177 (upval), u154 (val), driving (upval), walking (upval), Position (val)
                    -- upvalues: u153 (val), accept (upval), u178 (upval)
                    local success, err = pcall(
                        if u154 ~= "drive" then walking else driving,
                        Position,
                        u153,
                        function() -- Line: 601; upvalues: u152 (upval), u177 (upval)
                            return u152 == u177
                        end
                    )

                    if u152 == u177 then
                        if success and #err >= 2 then
                            accept(err)
                        end

                        u178 = false
                    end
                end)

                return
            end
        end

        return
    end

    if u53 then
        local v8 = #u53

        for n = 1, v8 do
            if u182[n] then
                for m, i5 in u53[n] do
                    i5.Parent = nil
                end

                u182[n] = nil
            end
        end
    end
end

function u16.clear() -- Line: 610; upvalues: u177 (ref), u175 (ref), u176 (ref), u178 (ref), u186 (ref), accept (val)
    u177 = u177 + 1
    u175 = nil
    u176 = nil
    u178 = false

    if u186 then
        u186:Disconnect()

        u186 = nil
    end

    accept({})
end

function u16.setTarget(a1, a2)
    -- Line: 616
    -- upvalues: u16 (val), u175 (ref), u176 (ref), u184 (ref), u185 (ref), u186 (ref), RunService (val), update (val)
    if typeof(a1) ~= "Vector3" then
        u16.clear()
        return
    end

    if u175 and u176 == a2 and (u175 - a1).Magnitude < 1.5 then
        return
    end

    u16.clear()

    u175 = a1
    u176 = a2
    u184 = (-1 / 0)
    u185 = (-1 / 0)
    u186 = RunService.Heartbeat:Connect(update)
end

return u16