-- Instance: Players.NebulaHub_041.PlayerScripts.CarClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CarClient
-- Decompile time: 43.12 ms

local v1
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer
local TouchEnabled = game:GetService("UserInputService").TouchEnabled

if TouchEnabled then
    if game.PlaceId == 134478737307892 then
        TouchEnabled = ReplicatedStorage:WaitForChild("RR_CityTouchContext")
    else
        TouchEnabled = false

        if game.PlaceId == 0 then
            TouchEnabled = game:GetService("RunService"):IsStudio()

            if TouchEnabled then
                TouchEnabled = false

                if workspace:GetAttribute("LSTouchRehearsal") == true then
                    TouchEnabled = ReplicatedStorage:WaitForChild("RR_CityTouchContext")
                end
            end
        end
    end
end

local u63 = TouchEnabled

if u63 then
    u63 = require(TouchEnabled)
end

local v2 = ReplicatedStorage:WaitForChild("RobRushCars")
local CarData = require(v2:WaitForChild("CarData"))
local CarPhysics = require(v2:WaitForChild("CarPhysics"))
local Rig = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCharacter")):WaitForChild("Rig"))
local CarSpots = require(v2:WaitForChild("CarSpots"))
local AnimationIds = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("AnimationIds"))
local Sfx = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Sfx"))
local u128 = v2:WaitForChild("CarAction")
local CarExtra = v2:WaitForChild("CarExtra")
local u138 = workspace:WaitForChild("Cars")
local KMH = CarPhysics.KMH
local u140 = {
    car = {idle = "Man_Car_Idle_Driver", close = "Man_Car_Driver_Close_a_Door"},
    sport = {idle = "Man_Buletti_Idle_Driver", close = "Man_Buletti_Driver_Close_a_Door"},
}
local u143 = false
local u144 = nil
local u145 = nil
local u149 = setmetatable(
    {},
    {__mode = "k"}
)

local function track(a1, a2, a3) -- Line: 39; upvalues: AnimationIds (val), u149 (val)
    local Animator = a1 and a1:FindFirstChildOfClass("Animator")

    if Animator and AnimationIds[a2] then
        local v1 = u149[Animator] or {}
        u149[Animator] = v1
        local v2 = u149[Animator][a2]

        if not v2 then
            local Animation = Instance.new("Animation")
            Animation.AnimationId = "rbxassetid://" .. AnimationIds[a2]
            v2 = Animator:LoadAnimation(Animation)
            v2.Priority = a3
            u149[Animator][a2] = v2
        end

        return v2
    end

    return nil
end

local function clipsFor(a1) -- Line: 53; upvalues: u140 (val)
    local DriverSeat = a1:FindFirstChild("DriverSeat")
    return u140[if not DriverSeat then "car" else if DriverSeat:GetAttribute("SeatType") ~= "sport" then "car" else "sport"]
end

local function setLocalGroup(a1, a2) -- Line: 57
    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and j.CollisionGroup ~= "RRBody" then
            j.CollisionGroup = a2
        end
    end
end

local function seatCF(a1, a2) -- Line: 60
    return (a1:GetPivot()) * CFrame.new(a2)
end

local u154 = nil
local u156 = RaycastParams.new()
u156.FilterType = Enum.RaycastFilterType.Exclude
u156.RespectCanCollide = true

local function doorSpot(a1, a2, a3, a4, a5, a6, a7) -- Line: 75; upvalues: CarSpots (val)
    local v1 = a6 or a2.DriverHRP
    return (CarSpots.beside(a1, a2, v1, a7 or v1.Z, a3, a4.HipHeight + a5.Size.Y / 2))
end

local function airSpot(a1, a2, a3, a4, a5) -- Line: 82; upvalues: u156 (val), CarSpots (val)
    local Z_3, v1, v2
    local Pivot = a1:GetPivot()
    local DriverHRP = a2.DriverHRP
    u156.FilterDescendantsInstances = {a1, a3}
    local v3 = DriverHRP.X < 0 and a2.BodyMin.X - 1.3 or a2.BodyMax.X + 1.3
    local v4 = v2 and a2.BodyMax.X + 1.3 or a2.BodyMin.X - 1.3

    for i, j in {v3, v4} do
        Z_3 = DriverHRP.Z
        v2 = Pivot:PointToWorldSpace((Vector3.new(j, 3, Z_3)))

        if workspace:Raycast(v2 + Vector3.new(0, 2, 0), Vector3.new(0, -11, 0), u156) then
            return nil
        end
    end

    local v5 = CarSpots.params({a1, a3})
    local v6 = Pivot:PointToWorldSpace((Vector3.new(DriverHRP.X, DriverHRP.Y + 1.2, DriverHRP.Z)))
    local v7 = Pivot.LookVector * Vector3.new(1, 0, 1)
    v7 = 0.1 < v7.Magnitude and v7.Unit or Vector3.new(0, 0, -1)
    local v8 = CarSpots.doorOf(a2, DriverHRP)
    local Z_2 = DriverHRP.Z

    while v8 do
        if not (Z_2 < a2.BodyMax.Z + 2)
            or not ((CarSpots.doorGap(a2, v8, (Vector3.new(v3, 0, Z_2)))) < CarSpots.BODY_R) then
            break
        end

        Z_2 = Z_2 + 0.2
    end

    for k, n in {{v3, Z_2}, {v4, DriverHRP.Z}} do
        v8 = Pivot:PointToWorldSpace((Vector3.new(n[1], DriverHRP.Y + 0.5, n[2])))
        v1 = CFrame.lookAt(v8, v8 + v7)

        if CarSpots.clear(v1, Vector3.new(2, 4.5, 2), v5, v6) then
            return v1
        end
    end

    return nil
end

local function crosses(a1, a2, a3, a4, a5, a6) -- Line: 114
    local v1, v2, v3
    local v4 = 0
    local v5 = 1
    local v6 = a2.X - a1.X
    local v7 = a2.Z - a1.Z
    local v8 = {
        {-v6, a1.X - a3},
        {v6, a4 - a1.X},
        {-v7, a1.Z - a5},
        {v7, a6 - a1.Z},
    }
    local v9 = nil
    local v10 = nil

    for i, j in v8, v9, v10 do
        v1 = j[1]
        v2 = j[2]
        v3 = math.abs(v1)

        if not (v3 < 1e-06) then
            v3 = v2 / v1

            if not (v1 < 0) then
                v5 = math.min(v5, v3)
            else
                v4 = math.max(v4, v3)
            end
        elseif v2 <= 0 then
            return false
        end
    end

    return 0.05 < (v5 - v4) * math.sqrt(v6 * v6 + v7 * v7)
end

local function legLen(a1, a2) -- Line: 129
    return (math.max(((a2 - a1) * Vector3.new(1, 0, 1)).Magnitude, if not (1 < a1.Y - a2.Y) then 0 else 3.2))
end

local function routeTo(a1, a2, a3, a4, a5) -- Line: 132; upvalues: crosses (val), u156 (val)
    local v1, v2, v3, v4
    local Pivot = a1:GetPivot()
    local u133 = Pivot:PointToObjectSpace(a4)
    local u299 = Pivot:PointToObjectSpace(a5)
    local u165 = a2.BodyMin.X - 1.3
    local u170 = a2.BodyMax.X + 1.3
    local u175 = a2.BodyMin.Z - 1.3
    local u180 = a2.BodyMax.Z + 1.3

    local function inside(a1) -- Line: 136; upvalues: u165 (val), u170 (val), u175 (val), u180 (val)
        local v1 = false
        local X = a1.X

        if u165 + 0.1 < X then
            v1 = false

            if a1.X < u170 - 0.1 then
                v1 = false
                local Z = a1.Z

                if u175 + 0.1 < Z then
                    v1 = a1.Z < u180 - 0.1
                end
            end
        end

        return v1
    end

    local v5 = {u133}
    local v6 = false
    local X = u299.X

    if u165 + 0.1 < X then
        v6 = false

        if u299.X < u170 - 0.1 then
            v6 = false
            local Z = u299.Z

            if u175 + 0.1 < Z then
                v6 = u299.Z < u180 - 0.1
            end
        end
    end

    if v6 then
        return {u133, u299}
    end

    local v7 = u133
    v6 = false
    local X_2 = v7.X

    if u165 + 0.1 < X_2 then
        v6 = false

        if v7.X < u170 - 0.1 then
            v6 = false
            local Z_2 = v7.Z

            if u175 + 0.1 < Z_2 then
                v6 = v7.Z < u180 - 0.1
            end
        end
    end

    if not v6 then
        v1, v3 = a1, a3
    else
        local v8
        v6 = nil
        v7 = nil
        local v9 = {
            Vector3.new(u165, u299.Y, u133.Z),
            Vector3.new(u170, u299.Y, u133.Z),
            Vector3.new(u133.X, u299.Y, u175),
            (Vector3.new(u133.X, u299.Y, u180)),
        }
        local v10 = nil
        v2 = nil
        v1, v3 = a1, a3

        for i, j in v9, v10, v2 do
            v8 = ((j - u133) * Vector3.new(1, 0, 1)).Magnitude
                + ((u299 - j) * Vector3.new(1, 0, 1)).Magnitude * 0.25

            if not v7 or v8 < v7 then
                v6 = j
                v7 = v8
            end
        end

        v9 = u133.Y - u299.Y

        if v9 > 1 then
            v7 = (u133 - v6) * Vector3.new(1, 0, 1)

            if 1.3 < v7.Magnitude then
                v9 = v6 + v7.Unit * 0.8
                table.insert(v5, (Vector3.new(v9.X, u133.Y, v9.Z)))
            end
        end

        table.insert(v5, v6)
    end

    local u166 = u165 + 0.05
    local u171 = u170 - 0.05
    local u176 = u175 + 0.05
    local u181 = u180 - 0.05

    if not crosses(u133, u299, u166, u171, u176, u181) then
        table.insert(v5, u299)
        return v5
    end

    local Y = u299.Y
    v2 = {
        Vector3.new(u165, Y, u175),
        Vector3.new(u170, Y, u175),
        Vector3.new(u170, Y, u180),
        (Vector3.new(u165, Y, u180)),
    }
    u156.FilterDescendantsInstances = {v1, v3}
    local u236 = nil
    local u237 = nil

    local function try(a1)
        -- Line: 165
        -- upvalues: u133 (ref), u299 (val), crosses (upval), u166 (val), u171 (val), u176 (val), u181 (val)
        -- upvalues: Pivot (val), Y (val), u156 (upval), u237 (ref), u236 (ref)
        local v1, v2, v3
        local v4 = 0
        local v5 = u133
        local v6 = false
        local v7 = #a1 + 1

        for i = 1, v7 do
            v1 = a1[i] or u299

            if crosses(v5, v1, u166, u171, u176, u181) then
                return
            end

            v4 = v4 + ((v1 - v5) * Vector3.new(1, 0, 1)).Magnitude
            v2 = Pivot:PointToWorldSpace((Vector3.new(v5.X, Y, v5.Z)))
            v3 = Pivot:PointToWorldSpace(v1)

            if workspace:Raycast(v2, v3 - v2, u156) then
                v6 = true
            end

            v5 = v1
        end

        if v6 then
            v4 = v4 + 1000
        end

        if not u237 or v4 < u237 then
            u236 = a1
            u237 = v4
        end
    end

    for k = 1, 4 do
        v4 = k % 4 + 1
        try({v2[k]})
        try({v2[k], v2[v4]})
        try({v2[v4], v2[k]})
    end

    for n, m in u236 or {} do
        table.insert(v5, m)
    end

    table.insert(v5, u299)

    return v5
end

local function stepClear(a1, a2, a3, a4, a5, a6, a7) -- Line: 203; upvalues: CarSpots (val), RunService (val)
    local u19 = CarSpots.stepAside(a1, a2, a3, a4, a6.Position, a5.HipHeight + a6.Size.Y / 2)

    if not u19 then
        return
    end

    a4:SetAttribute("RRStepAside", ((a1:GetPivot()) * (CFrame.new(a7))).Position)

    local u32 = false
    local v1 = RunService.PreSimulation:Connect(function()
        -- Line: 208
        -- upvalues: u19 (val), a6 (val), u32 (ref), a5 (val)
        local v1 = (u19 - a6.Position) * Vector3.new(1, 0, 1)

        if not (v1.Magnitude < 0.25) then
            a5:Move(v1.Unit)
            return
        end

        u32 = true
        a5:Move((Vector3.new(0, 0, 0)))
    end)
    local v2 = os.clock()

    while not u32 do
        if not (os.clock() - v2 < 1.5) or not (0 < a5.Health) or a5.SeatPart then
            break
        end

        RunService.Heartbeat:Wait()
    end

    v1:Disconnect()
    a5:Move((Vector3.new(0, 0, 0)))
    a4:SetAttribute("RRStepAside", nil)

    a6.AssemblyLinearVelocity = Vector3.new(0, a6.AssemblyLinearVelocity.Y, 0)
end

local function enterCar(a1, a2)
    -- Line: 220
    -- upvalues: LocalPlayer (val), CarData (val), u143 (ref), CarSpots (val), u140 (val), track (val), u154 (ref)
    -- upvalues: setLocalGroup (val), u144 (ref), CarExtra (val), u128 (val), RunService (val), Rig (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character

    if Humanoid then
        Humanoid = Character:FindFirstChildOfClass("Humanoid")
    end

    local HumanoidRootPart = Character

    if HumanoidRootPart then
        HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    end

    local Attribute = false

    if typeof(a1) == "Instance" then
        Attribute = a1:GetAttribute("CarKey")
    end

    local v1 = Attribute and CarData[Attribute]

    if not u143
        and Humanoid
        and HumanoidRootPart
        and v1
        and not (Humanoid.Health <= 0)
        and not Humanoid.SeatPart then
        local u50

        if typeof(a2) ~= "Instance" or a2.Name == "DriverSeat" then
            u50 = nil
        else
            u50 = a2

            if not u50 then
                u50 = nil
            end
        end

        local u67 = CarSpots.seat(v1, u50 and CarSpots.indexOf(u50) or 1)

        if not u67 then
            return
        end

        u143 = true
        v1 = a1:FindFirstChild("DriverSeat")
        local u102 = track(Humanoid, u140[if not v1 then "car" else if v1:GetAttribute("SeatType") ~= "sport" then "car" else "sport"].idle, Enum.AnimationPriority.Action2)
        local success = pcall(function()
            -- Line: 234
            -- upvalues: Humanoid (val), a1 (val), u50 (val), u67 (val), u154 (upval), HumanoidRootPart (val)
            -- upvalues: setLocalGroup (upval), Character (val), u144 (upval), u102 (val), CarExtra (upval)
            -- upvalues: u128 (upval), RunService (upval)
            if Humanoid.Health <= 0 or not a1.Parent or Humanoid.SeatPart then
                error("gone")
            end

            local DriverSeat = u50

            if not DriverSeat then
                DriverSeat = a1:FindFirstChild("DriverSeat", true)
            end

            local function sitAt()
                -- Line: 241
                -- upvalues: a1 (upval), u67 (upval), DriverSeat (val), u154 (upval), HumanoidRootPart (upval)
                local v1 = u67
                local v2 = (a1:GetPivot()) * CFrame.new(v1)

                if DriverSeat and DriverSeat:IsA("BasePart") then
                    local v3 = u154 or HumanoidRootPart.Size.Y / 2 + 0.38
                    return (CFrame.new(v2.X, (DriverSeat.CFrame * (Vector3.new(0, DriverSeat.Size.Y / 2 + v3, 0))).Y, v2.Z))
                        * v2.Rotation
                end

                return v2
            end

            setLocalGroup(Character, "RRSeated")

            Humanoid.PlatformStand = true

            function u144() -- Line: 250; upvalues: Humanoid (upval), sitAt (val)
                if Humanoid.SeatPart then
                    return nil
                end

                return (sitAt())
            end

            HumanoidRootPart.CFrame = sitAt()

            if u102 then
                u102:Play(0)
            end

            Humanoid.PlatformStand = false

            if not u50 then
                u128:FireServer("sit", a1)
            else
                CarExtra:FireServer("sit", u50)
            end

            local v1 = os.clock()

            while not Humanoid.SeatPart do
                if not (os.clock() - v1 < 1.5) then
                    break
                end

                RunService.Heartbeat:Wait()
            end

            u144 = nil

            if not Humanoid.SeatPart then
                error("not seated")
            end

            local SeatPart = Humanoid.SeatPart
            task.delay(
                0.25,
                function()
                    -- Line: 270
                    -- upvalues: Humanoid (upval), SeatPart (val), u154 (upval), HumanoidRootPart (upval)
                    if Humanoid.SeatPart == SeatPart and SeatPart.Parent then
                        u154 = SeatPart.CFrame:PointToObjectSpace(HumanoidRootPart.Position).Y
                            - SeatPart.Size.Y / 2
                    end
                end
            )

            if u102 then
                u102:Stop(0.3)
            end

            if u50 then end
        end)
        u144 = nil
        local v2 = Rig.bound[Character]

        if v2 then
            v2.feet = nil
            v2.hands = nil
            v2.sitting = nil
        end

        if not success then
            Humanoid.PlatformStand = false

            if not Humanoid.SeatPart then
                setLocalGroup(Character, "RRCharacters")
            end

            if u102 then
                u102:Stop(0.25)
            end
        end

        u143 = false
    end
end

local function exitCar()
    -- Line: 307
    -- upvalues: u143 (ref), u145 (ref), LocalPlayer (val), airSpot (val), u144 (ref), u128 (val), RunService (val)
    -- upvalues: setLocalGroup (val), KMH (val), CarSpots (val)
    if not u143 and u145 then
        local model = u145.model
        local data = u145.data
        local Character = LocalPlayer.Character
        local Humanoid = Character

        if Humanoid then
            Humanoid = Character:FindFirstChildOfClass("Humanoid")
        end

        local HumanoidRootPart = Character

        if HumanoidRootPart then
            HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
        end

        if Humanoid and HumanoidRootPart then
            local Chassis = model:FindFirstChild("Chassis")
            local Magnitude = Chassis
                and (Chassis.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude
                or 0
            local v1 = Chassis and airSpot(model, data, Character, Humanoid, HumanoidRootPart)

            if not v1 then
                if 30 * KMH < Magnitude then
                    u128:FireServer("exit", model, true)
                    return
                end

                u143 = true
                pcall(function()
                    -- Line: 348
                    -- upvalues: u128 (upval), model (val), data (val), Humanoid (val), RunService (upval)
                    -- upvalues: Character (val), HumanoidRootPart (val), CarSpots (upval), u144 (upval)
                    u128:FireServer("door", model, true)

                    local v1 = os.clock()
                    local v2 = "Door_" .. (if not (data.DriverHRP.X < 0) then "FR" else "FL")

                    while true do
                        if not ((model:GetAttribute(v2) or 0) < 0.5)
                            or not (os.clock() - v1 < 0.8)
                            or not Humanoid.SeatPart then
                            break
                        end

                        RunService.Heartbeat:Wait()
                    end

                    v1 = (os.clock())

                    while true do
                        if not (os.clock() - v1 < 0.5) or not Humanoid.SeatPart then
                            break
                        end

                        RunService.Heartbeat:Wait()
                    end

                    if not Humanoid.SeatPart then
                        return
                    end

                    local Pivot = model:GetPivot()
                    local v3 = data
                    local v4 = Humanoid
                    local v5 = v3.DriverHRP
                    local beside = CarSpots.beside
                    local Z = v5.Z
                    local v6 = v4.HipHeight + HumanoidRootPart.Size.Y / 2
                    local u94 = Pivot:ToObjectSpace((beside(model, v3, v5, Z, Character, v6)))
                    local u121 = nil

                    function u144()
                        -- Line: 360
                        -- upvalues: Humanoid (upval), u121 (ref), model (upval), Pivot (val), u94 (val)
                        if Humanoid.SeatPart then
                            return nil
                        end

                        u121 = u121 or os.clock()

                        return (model.Parent and model:GetPivot() or Pivot) * u94
                    end

                    u128:FireServer("exit", model)

                    local v7 = os.clock()

                    while true do
                        if not u121 then
                            if not (os.clock() - v7 < 2.2) then
                                break
                            end
                        elseif not (os.clock() - u121 < 0.12) or not (os.clock() - v7 < 2.2) then
                            break
                        end

                        RunService.Heartbeat:Wait()
                    end

                    u144 = nil

                    if not u121 then
                        error("still seated")
                    end

                    local CFrame_2 = HumanoidRootPart.CFrame
                    local v8 = CFrame_2.LookVector * Vector3.new(1, 0, 1)

                    if 0.1 < v8.Magnitude then
                        HumanoidRootPart.CFrame = CFrame.lookAt(CFrame_2.Position, CFrame_2.Position + v8)
                    end
                end)

                u144 = nil
                Humanoid.PlatformStand = false

                if not Humanoid.SeatPart then
                    setLocalGroup(Character, "RRCharacters")
                end

                u128:FireServer("clear", model)

                u143 = false

                return
            end

            u143 = true
            local Pivot = model:GetPivot()
            local u65 = Pivot:ToObjectSpace(v1)
            local u66 = false

            function u144() -- Line: 323; upvalues: Humanoid (val), u66 (ref), model (val), Pivot (val), u65 (val)
                if Humanoid.SeatPart then
                    return nil
                end

                u66 = true

                return (model.Parent and model:GetPivot() or Pivot) * u65
            end

            u128:FireServer("exit", model, "air")

            local v2 = os.clock()

            while not u66 do
                if not (os.clock() - v2 < 1.5) then
                    break
                end

                RunService.Heartbeat:Wait()
            end

            u144 = nil

            if not Humanoid.SeatPart then
                HumanoidRootPart.AssemblyLinearVelocity = Chassis.AssemblyLinearVelocity
                HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

                setLocalGroup(Character, "RRCharacters")
            end

            u128:FireServer("clear", model)

            u143 = false
        end
    end
end

RunService.PreSimulation:Connect(function() -- Line: 382; upvalues: u144 (ref), LocalPlayer (val)
    if not u144 then
        return
    end

    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v1 = HumanoidRootPart and u144()

    if v1 then
        HumanoidRootPart.CFrame = v1
        HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
    end
end)

local function leavePassenger(a1)
    -- Line: 396
    -- upvalues: u143 (ref), CarData (val), LocalPlayer (val), CarSpots (val), CarExtra (val), u144 (ref)
    -- upvalues: RunService (val), setLocalGroup (val)
    if u143 then
        return
    end

    local Parent = a1.Parent
    local u10 = Parent

    if u10 then
        u10 = CarData[Parent:GetAttribute("CarKey") or ""]
    end

    local Character = LocalPlayer.Character
    local Humanoid = Character

    if Humanoid then
        Humanoid = Character:FindFirstChildOfClass("Humanoid")
    end

    local HumanoidRootPart = Character

    if HumanoidRootPart then
        HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    end

    local v1 = CarSpots.indexOf(a1)
    local u44 = nil
    local u46 = nil

    if u10 and v1 then
        local v2, v3, v4 = CarSpots.seat(u10, v1)
        u44 = v2
        u46 = v4
    end

    if u44 and Humanoid and HumanoidRootPart then
        u143 = true
        pcall(function()
            -- Line: 408
            -- upvalues: Parent (val), u144 (upval), Humanoid (val), u10 (val), Character (val), HumanoidRootPart (val)
            -- upvalues: u44 (ref), u46 (ref), CarSpots (upval), CarExtra (upval), RunService (upval)
            local Pivot = Parent:GetPivot()
            local u29 = nil

            function u144()
                -- Line: 411
                -- upvalues: Humanoid (upval), u29 (ref), Pivot (ref), Parent (upval), u10 (upval), Character (upval)
                -- upvalues: HumanoidRootPart (upval), u44 (upval), u46 (upval), CarSpots (upval)
                if Humanoid.SeatPart then
                    return nil
                end

                if not u29 then
                    u29 = os.clock()
                    Pivot = Parent.Parent and Parent:GetPivot() or Pivot
                end

                local Pivot_3 = Parent.Parent and Parent:GetPivot() or Pivot
                local v1 = Pivot
                local v2 = u10
                local v3 = Character
                local v4 = Humanoid
                local v5 = HumanoidRootPart
                local v6 = u46
                local v7 = u44 or v2.DriverHRP
                local beside = CarSpots.beside
                local Z = v6 or v7.Z
                local v8 = v4.HipHeight + v5.Size.Y / 2

                return Pivot_3 * v1:ToObjectSpace((beside(Parent, v2, v7, Z, v3, v8)))
            end

            CarExtra:FireServer("leave")

            local v1 = os.clock()

            while true do
                if not u29 then
                    if not (os.clock() - v1 < 3) then
                        break
                    end
                elseif not (os.clock() - u29 < 0.12) or not (os.clock() - v1 < 3) then
                    break
                end

                RunService.Heartbeat:Wait()
            end

            u144 = nil

            if not u29 then
                error("still seated")
            end

            local CFrame_2 = HumanoidRootPart.CFrame
            local v2 = CFrame_2.LookVector * Vector3.new(1, 0, 1)

            if 0.1 < v2.Magnitude then
                HumanoidRootPart.CFrame = CFrame.lookAt(CFrame_2.Position, CFrame_2.Position + v2)
            end
        end)

        u144 = nil
        Humanoid.PlatformStand = false

        if not Humanoid.SeatPart then
            setLocalGroup(Character, "RRCharacters")
        end

        u143 = false

        return
    end

    CarExtra:FireServer("leave")
end

local u179 = nil

;(game:GetService("UserInputService")).InputBegan:Connect(function(a1, a2)
    -- Line: 436
    -- upvalues: u179 (ref), leavePassenger (val)
    if not a2
        and require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad")).wrap(a1).KeyCode
            == Enum.KeyCode.F then
        if u179 then
            task.spawn(leavePassenger, u179.seat)
        end
    end
end)

RunService.Heartbeat:Connect(function()
    -- Line: 440
    -- upvalues: LocalPlayer (val), u179 (ref), CarData (val), leavePassenger (val)
    local u25
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local SeatPart = Humanoid and Humanoid.SeatPart
    local Parent = SeatPart and SeatPart.Parent

    if not Parent or not SeatPart.Name:find("^PassengerSeat") or not Parent:GetAttribute("CarKey") then
        u25 = nil
    else
        u25 = SeatPart

        if not u25 then
            u25 = nil
        end
    end

    if (u179 and u179.seat) == u25 then
        return
    end

    if u179 then
        if u179.prompt then
            u179.prompt:Destroy()
        end

        u179 = nil
    end

    if u25 then
        local v1 = Parent:FindFirstChild("Chassis")
            and Parent.Chassis:FindFirstChild((u25.Name:gsub("Seat", "Prompt")))
        local v2 = nil

        if v1 then
            v2 = Instance.new("ProximityPrompt")
            v2.Name = "RRGetOut"
            v2.ActionText = "Get Out"
            local v3 = CarData[Parent:GetAttribute("CarKey")] or {}
            v2.ObjectText = v3.Name or ""
            v2.KeyboardKeyCode = Enum.KeyCode.E
            v2.GamepadKeyCode = Enum.KeyCode.ButtonY
            v2.HoldDuration = 0
            v2.MaxActivationDistance = 40
            v2.RequiresLineOfSight = false

            v2.Triggered:Connect(function() -- Line: 464; upvalues: leavePassenger (upval), u25 (val)
                task.spawn(leavePassenger, u25)
            end)

            v2.Parent = v1
        end

        u179 = {seat = u25, prompt = v2}
    end
end)

local u195 = nil
u128.OnClientEvent:Connect(function(a1, a2, a3, a4) -- Line: 473; upvalues: enterCar (val), u195 (ref)
    if a1 == "enter" and typeof(a2) == "Instance" then
        task.spawn(enterCar, a2, a3)
        return
    end

    if a1 == "ram" and typeof(a2) == "Instance" and type(a3) == "number" then
        u195 = {
            model = a2,
            side = if not (a3 < 0) then 1 else -1,
            untilT = (os.clock()) + math.clamp(tonumber(a4) or 0.5, 0, 1),
        }
    end
end)

local u201 = false
local u202 = false
local Sink = Enum.ContextActionResult.Sink

local function stopDriving()
    -- Line: 486
    -- upvalues: u145 (ref), ContextActionService (val), u202 (ref), u63 (val), u201 (ref)
    if not u145 then
        return
    end

    ContextActionService:UnbindAction("RRCarHandbrake")
    ContextActionService:UnbindAction("RRCarExit")
    ContextActionService:UnbindAction("RRCarFlip")
    ContextActionService:UnbindAction("RRCarNoJump")
    ContextActionService:UnbindAction("RRCarBoost")

    u202 = false

    if u63 then
        u63.clearSeat(u145.seat)
    end

    if u145.getOut then
        u145.getOut:Destroy()
    end

    u145 = nil
    u201 = false
end

local function startDriving(a1)
    -- Line: 496
    -- upvalues: CarData (val), CarPhysics (val), u145 (ref), u201 (ref), ContextActionService (val), Sink (val)
    -- upvalues: u202 (ref), exitCar (val), u128 (val), u63 (val)
    local Parent = a1.Parent
    local Attribute = Parent and Parent:GetAttribute("CarKey")
    local v1 = Attribute and CarData[Attribute]

    if not v1 then
        return
    end

    u145 = {model = Parent, seat = a1, sim = CarPhysics.new(Parent, v1), data = v1}
    u201 = false
    local Space = Enum.KeyCode.Space
    local ButtonX = Enum.KeyCode.ButtonX

    ContextActionService:BindActionAtPriority(
        "RRCarHandbrake",
        function(a1, a2) -- Line: 504; upvalues: u201 (upval), Sink (upval)
            u201 = a2 == Enum.UserInputState.Begin
            return Sink
        end,
        false,
        3000,
        Space,
        ButtonX
    )

    u202 = false
    local LeftShift = Enum.KeyCode.LeftShift
    local ButtonL1 = Enum.KeyCode.ButtonL1

    ContextActionService:BindActionAtPriority(
        "RRCarBoost",
        function(a1, a2) -- Line: 509; upvalues: u202 (upval)
            u202 = a2 == Enum.UserInputState.Begin
            return Enum.ContextActionResult.Pass
        end,
        false,
        3000,
        LeftShift,
        ButtonL1
    )

    local F = Enum.KeyCode.F
    local ButtonY = Enum.KeyCode.ButtonY

    ContextActionService:BindActionAtPriority(
        "RRCarExit",
        function(a1, a2) -- Line: 513; upvalues: exitCar (upval), Sink (upval)
            if a2 == Enum.UserInputState.Begin then
                task.spawn(exitCar)
            end

            return Sink
        end,
        false,
        3000,
        F,
        ButtonY
    )

    local R = Enum.KeyCode.R
    local DPadDown = Enum.KeyCode.DPadDown

    ContextActionService:BindActionAtPriority(
        "RRCarFlip",
        function(a1, a2) -- Line: 517; upvalues: u128 (upval), Parent (val), Sink (upval)
            if a2 == Enum.UserInputState.Begin then
                u128:FireServer("flip", Parent)
            end

            return Sink
        end,
        false,
        3000,
        R,
        DPadDown
    )

    if u63 then
        u63.seat(
            a1,
            {
                {
                    "Brake",
                    function() -- Line: 523; upvalues: u201 (upval)
                        u201 = true
                    end,
                    function() -- Line: 523; upvalues: u201 (upval)
                        u201 = false
                    end,
                },
            }
        )
    end

    local ButtonA = Enum.KeyCode.ButtonA
    ContextActionService:BindActionAtPriority(
        "RRCarNoJump",
        function() -- Line: 526; upvalues: Sink (upval)
            return Sink
        end,
        false,
        3000,
        ButtonA
    )

    local v2 = Parent:FindFirstChild("Chassis") and Parent.Chassis:FindFirstChild("PromptAttachment")

    if v2 then
        local ProximityPrompt = Instance.new("ProximityPrompt")
        ProximityPrompt.Name = "RRGetOut"
        ProximityPrompt.ActionText = "Get Out"
        ProximityPrompt.ObjectText = v1.Name
        ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
        ProximityPrompt.GamepadKeyCode = Enum.KeyCode.ButtonY
        ProximityPrompt.HoldDuration = 0
        ProximityPrompt.MaxActivationDistance = 40
        ProximityPrompt.RequiresLineOfSight = false

        ProximityPrompt.Triggered:Connect(function() -- Line: 540; upvalues: exitCar (upval)
            task.spawn(exitCar)
        end)

        ProximityPrompt.Parent = v2
        u145.getOut = ProximityPrompt
    end
end

local u213 = setmetatable(
    {},
    {__mode = "k"}
)

local function hullOf(a1) -- Line: 550; upvalues: u213 (val)
    local u3 = u213[a1]

    if not u3 then
        u3 = {}
        u213[a1] = u3

        local function rebuild() -- Line: 555; upvalues: u3 (ref), a1 (val)
            table.clear(u3)

            for i, j in a1:GetChildren() do
                if j:IsA("BasePart") and j.CanCollide then
                    table.insert(u3, j)
                end
            end
        end

        rebuild()
        a1.ChildAdded:Connect(rebuild)
        a1.ChildRemoved:Connect(rebuild)
    end

    return u3
end

local u216 = RaycastParams.new()
u216.FilterType = Enum.RaycastFilterType.Include
local u219 = OverlapParams.new()
u219.FilterType = Enum.RaycastFilterType.Include

local function relation(a1, a2, a3) -- Line: 576; upvalues: hullOf (val), u219 (val), u216 (val)
    local v1 = hullOf(a1)

    if #v1 == 0 then
        return "beside"
    end

    u219.FilterDescendantsInstances = v1

    if #workspace:GetPartBoundsInBox(CFrame.new(a2.X, a3 + 0.7 + 2.0999999046325684, a2.Z), Vector3.new(1.2000000476837158, 4.199999809265137, 1.2000000476837158), u219)
        > 0 then
        return "inside"
    end

    u216.FilterDescendantsInstances = v1
    v1 = workspace:Blockcast(CFrame.new(a2.X, a3 + 0.85, a2.Z), Vector3.new(1.600000023841858, 0.20000000298023224, 1.600000023841858), Vector3.new(0, -12, 0), u216)

    if v1 then
        return "above", v1.Position.Y
    end

    return "beside"
end

local function feetOf(a1, a2) -- Line: 586
    return a2.Position.Y - (a1.HipHeight + a2.Size.Y / 2)
end

local u226 = setmetatable(
    {},
    {__mode = "k"}
)
local u230 = setmetatable(
    {},
    {__mode = "k"}
)

local function checkHits(a1)
    -- Line: 596
    -- upvalues: u145 (ref), u230 (val), LocalPlayer (val), CollectionService (val), u226 (val), relation (val)
    -- upvalues: u128 (val)
    local AssemblyLinearVelocity_2, Humanoid, HumanoidRootPart, Position_3, v1, v2, v3, v4, v5
    local model = u145.model
    local data = u145.data
    local Chassis = model:FindFirstChild("Chassis")

    if not Chassis then
        return
    end

    local AssemblyLinearVelocity = Chassis.AssemblyLinearVelocity
    local v6 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z)
    local Magnitude = v6.Magnitude
    local v7 = os.clock()

    for i, j in u230 do
        if j <= v7 then
            u230[i] = nil

            if Magnitude > 4 then
                Chassis.AssemblyLinearVelocity = AssemblyLinearVelocity
                    * (1 - math.clamp(140 / (data.MassKg or 1500), 0.03, 0.12))
            end
        end
    end

    if Magnitude < 3 then
        return
    end

    local Pivot = model:GetPivot()
    local v8 = math.clamp(LocalPlayer:GetNetworkPing() * 0.9, 0.03, 0.22)
    local v9 = Pivot + v6 * v8
    local BodyMin = data.BodyMin
    local BodyMax = data.BodyMax
    local u53 = 1.2 + Magnitude * a1 * 2

    local function inside(a1) -- Line: 616; upvalues: BodyMin (val), u53 (val), BodyMax (val)
        local v1 = false
        local X = a1.X

        if BodyMin.X - u53 < X then
            v1 = false

            if a1.X < BodyMax.X + u53 then
                v1 = false
                local Z = a1.Z

                if BodyMin.Z - u53 < Z then
                    v1 = false

                    if a1.Z < BodyMax.Z + u53 then
                        v1 = false
                        local Y = a1.Y

                        if BodyMin.Y - 3.5 < Y then
                            v1 = a1.Y < BodyMax.Y + 2.5
                        end
                    end
                end
            end
        end

        return v1
    end

    local v10 = (BodyMax - BodyMin).Magnitude * 0.5 + 4 + Magnitude * v8

    for k, n in CollectionService:GetTagged("RRCharacter") do
        if n ~= LocalPlayer.Character and (u226[n] or 0) < v7 then
            HumanoidRootPart = n:FindFirstChild("HumanoidRootPart")
            Humanoid = n:FindFirstChildOfClass("Humanoid")

            if HumanoidRootPart
                and Humanoid
                and 0 < Humanoid.Health
                and not Humanoid.SeatPart
                and n:GetAttribute("RRState") ~= "Hidden"
                and (HumanoidRootPart.Position - Pivot.Position).Magnitude < v10 then
                v1 = inside(Pivot:PointToObjectSpace(HumanoidRootPart.Position))

                if v1 or inside(v9:PointToObjectSpace(HumanoidRootPart.Position)) then
                    Position_3 = v1 and HumanoidRootPart.Position
                        or HumanoidRootPart.Position - v6 * v8

                    if relation(model, Position_3, Position_3.Y - (Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2))
                        ~= "above" then
                        AssemblyLinearVelocity_2 = HumanoidRootPart.AssemblyLinearVelocity
                        v3 = v6
                            - Vector3.new(AssemblyLinearVelocity_2.X, 0, AssemblyLinearVelocity_2.Z)
                        v2 = Vector3.new(HumanoidRootPart.Position.X - Chassis.Position.X, 0, HumanoidRootPart.Position.Z - Chassis.Position.Z)
                        v4 = 0.1 < v2.Magnitude
                            and math.max(v6:Dot(v2.Unit), (v3:Dot(v2.Unit)))
                            or Magnitude

                        if v4 > 2 then
                            u226[n] = v7 + 1
                            u128:FireServer("hit", model, n, AssemblyLinearVelocity)

                            v5 = v1 and v7 or v7 + v8
                            u230[n] = v5
                        end
                    end
                end
            end
        end
    end
end

local u235 = nil
local u239 = setmetatable(
    {},
    {__mode = "k"}
)

local function wantCarTop(a1, a2, a3)
    -- Line: 660
    -- upvalues: u138 (val), CarData (val), u239 (val), relation (val), u235 (ref)
    local AssemblyLinearVelocity_2, Attribute, Chassis, CollisionGroup, Magnitude, Magnitude_2, Y, v1, v2, v3, v4, v5,
        v6, v7
    local v8 = a2.Position.Y - (a1.HipHeight + a2.Size.Y / 2)
    local AssemblyLinearVelocity = a2.AssemblyLinearVelocity
    local v9 = false
    local v10 = false
    local v11 = false
    local v12 = nil
    local v13 = false
    local v14 = os.clock()

    for i, j in u138:GetChildren() do
        Chassis = j:FindFirstChild("Chassis")
        CollisionGroup = Chassis and Chassis.CollisionGroup

        if CollisionGroup == "RRCarsDriven" then
            Attribute = j:GetAttribute("CarKey")
        else
            Attribute = false

            if CollisionGroup == "RRCarsParked" then
                Attribute = j:GetAttribute("CarKey")
            end
        end

        v1 = Attribute and CarData[Attribute]

        if v1 then
            v2 = u239[j]

            if not v2 then
                v2 = v14
                u239[j] = v14
            end

            v3 = (j:GetPivot()):PointToObjectSpace(v15.Position)
            AssemblyLinearVelocity_2 = Chassis.AssemblyLinearVelocity
            Magnitude = Vector2.new(AssemblyLinearVelocity_2.X, AssemblyLinearVelocity_2.Z).Magnitude
            Magnitude_2 = Vector2.new(AssemblyLinearVelocity_2.X - AssemblyLinearVelocity.X, AssemblyLinearVelocity_2.Z - AssemblyLinearVelocity.Z).Magnitude
            v4 = 3 + Magnitude_2 * 0.2
            v5 = math.max(v1.BodyMin.X - v3.X, 0, v3.X - v1.BodyMax.X)
            v6 = math.max(v1.BodyMin.Z - v3.Z, 0, v3.Z - v1.BodyMax.Z)

            if v5 < v4 and v6 < v4 then
                Y = v3.Y

                if v1.BodyMin.Y - 4 < Y and v3.Y < v1.BodyMax.Y + 14 then
                    v9 = true
                    v7 = relation(j, v15.Position, v8)

                    if v7 ~= "above" then
                        if Magnitude > 12 then
                            v10 = true
                        elseif v7 == "inside" then
                            v11 = true

                            if v14 - v2 < 2 then
                                v13 = true
                            end
                        end
                    elseif u235 == j or Magnitude_2 < 8 or Magnitude < 12 then
                        v12 = j
                    elseif Magnitude > 12 then
                        v10 = true
                    elseif v7 == "inside" then
                        v11 = true

                        if v14 - v2 < 2 then
                            v13 = true
                        end
                    end
                end
            end
        end
    end

    u235 = v12

    if not v9 then
        return nil
    end

    if v12 then
        return true
    end

    if not v10 and not v13 then
        return a3 or not v11
    end

    return false
end

RunService.PreSimulation:Connect(function()
    -- Line: 700
    -- upvalues: LocalPlayer (val), u143 (ref), u144 (ref), u235 (ref), wantCarTop (val), setLocalGroup (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart
        and Humanoid
        and not u143
        and not u144
        and not Humanoid.SeatPart
        and not (Humanoid.Health <= 0) then
        local CollisionGroup = HumanoidRootPart.CollisionGroup

        if CollisionGroup ~= "RRCharacters" and CollisionGroup ~= "RRCarTop" then
            return
        end

        if Character:GetAttribute("RRState") == "Hidden" then
            return
        end

        local v1 = wantCarTop(Humanoid, HumanoidRootPart, CollisionGroup == "RRCarTop")

        if v1 == nil then
            if CollisionGroup == "RRCarTop" then
                setLocalGroup(Character, "RRCharacters")
            end

            return
        end

        local v2 = if not v1 then "RRCharacters" else "RRCarTop"

        if CollisionGroup ~= v2 then
            setLocalGroup(Character, v2)
        end

        return
    end

    u235 = nil
end)

local u246 = 0

if u63 then
    (game:GetService("UserInputService")).TouchMoved:Connect(function(a1, a2)
        -- Line: 724
        -- upvalues: u145 (ref), u63 (val), u246 (ref)
        if u145 and u63.active() and not a2 then
            u246 = os.clock()
        end
    end)
end

RunService:BindToRenderStep(
    "RRCarCamera",
    Enum.RenderPriority.Camera.Value + 1,
    function(a1) -- Line: 728; upvalues: u145 (ref), LocalPlayer (val), u246 (ref)
        if not u145 then
            return
        end

        local CurrentCamera = workspace.CurrentCamera
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if CurrentCamera and Humanoid then
            if CurrentCamera.CameraSubject and CurrentCamera.CameraSubject:IsA("VehicleSeat") then
                CurrentCamera.CameraSubject = Humanoid
            end

            if CurrentCamera.CameraType ~= Enum.CameraType.Custom then
                return
            end

            local UserInputService = game:GetService("UserInputService")

            if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
                and UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
                if os.clock() - u246 < 1.5 then
                    return
                end

                local Chassis = u145.model:FindFirstChild("Chassis")

                if not Chassis then
                    return
                end

                local AssemblyLinearVelocity = Chassis.AssemblyLinearVelocity
                local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude

                if Magnitude < 12 then
                    return
                end

                local LookVector = Chassis.CFrame.LookVector
                local v1 = 0 <= (AssemblyLinearVelocity:Dot(LookVector)) and LookVector or -LookVector
                local LookVector_2 = CurrentCamera.CFrame.LookVector
                local v2 = math.atan2(LookVector_2.X * v1.Z - LookVector_2.Z * v1.X, LookVector_2.X * v1.X + LookVector_2.Z * v1.Z)

                if (math.abs(v2)) < 0.02 then
                    return
                end

                local v3 = (math.clamp(v2, -1.2, 1.2))
                    * (math.min(1, a1 * (0.7 + Magnitude / 150)))
                local Position = CurrentCamera.Focus.Position
                CurrentCamera.CFrame = (CFrame.new(Position)) * CFrame.Angles(0, -v3, 0)
                    * CFrame.new(-Position)
                    * CurrentCamera.CFrame

                return
            end

            u246 = os.clock()
        end
    end
)

local u269 = {}
local u270 = {}

local function loanWatch(a1) -- Line: 760; upvalues: LocalPlayer (val), u269 (val), u270 (val)
    if not a1:IsA("Model") then
        return
    end

    ;(a1:GetAttributeChangedSignal("RRBorrow")):Connect(function()
        -- Line: 762
        -- upvalues: a1 (val), LocalPlayer (upval), u269 (upval), u270 (upval)
        if (a1:GetAttribute("RRBorrow")) ~= LocalPlayer.UserId then
            u269[a1] = nil
            return
        end

        if u269[a1] ~= nil then
            return
        end

        u269[a1] = u270[a1] or false
    end)

    if (a1:GetAttribute("RRBorrow")) ~= LocalPlayer.UserId then
        u269[a1] = nil
        return
    end

    if u269[a1] ~= nil then
        return
    end

    u269[a1] = u270[a1] or false
end

u138.ChildAdded:Connect(loanWatch)

u138.ChildRemoved:Connect(function(a1) -- Line: 773; upvalues: u269 (val), u270 (val)
    u269[a1] = nil
    u270[a1] = nil
end)

for i, j in u138:GetChildren() do
    loanWatch(j)
end

local function stepLoans(a1)
    -- Line: 775
    -- upvalues: u269 (val), LocalPlayer (val), u145 (ref), CarData (val), CarPhysics (val), u270 (val)
    local Chassis, err, success, v1
    local v2 = nil
    local v3 = nil

    for i, j in u269, v2, v3 do
        Chassis = i:FindFirstChild("Chassis")

        if not i.Parent or (i:GetAttribute("RRBorrow")) ~= LocalPlayer.UserId then
            u269[i] = nil
        elseif Chassis and not Chassis.Anchored then
            if not u145 or u145.model ~= i then
                if not j then
                    v1 = CarData[i:GetAttribute("CarKey") or ""]

                    if v1
                        and i:FindFirstChild("DriverSeat")
                        and Chassis:FindFirstChild("Force")
                        and Chassis:FindFirstChild("Torque") then
                        success, err = pcall(CarPhysics.new, i, v1)

                        if success then
                            j = err
                            u269[i] = err
                            u270[i] = err
                        end
                    end
                end

                if j then
                    j:step(
                        a1,
                        {parked = true}
                    )
                end
            end
        end
    end
end

RunService.PreSimulation:Connect(function(a1)
    -- Line: 797
    -- upvalues: stepLoans (val), u145 (ref), u195 (ref), u201 (ref), u202 (ref), checkHits (val)
    stepLoans(a1)

    if u145 then
        local seat = u145.seat

        if seat.Parent and u145.model.Parent then
            local Attribute = seat:GetAttribute("DbgSteer") or seat.SteerFloat

            if u195 then
                if u195.model ~= u145.model or not (os.clock() < u195.untilT) then
                    u195 = nil
                else
                    Attribute = u195.side
                end
            end

            local sim = u145.sim
            local v1 = {}
            local Attribute_2 = seat:GetAttribute("DbgThrottle") or seat.ThrottleFloat
            v1.throttle = Attribute_2
            v1.steer = Attribute
            local Attribute_3 = seat:GetAttribute("DbgHandbrake") or u201
            v1.handbrake = Attribute_3
            local Attribute_4 = seat:GetAttribute("DbgBoost") or u202
            v1.boost = Attribute_4

            sim:step(a1, v1)
            checkHits(a1)
        end
    end
end)

local u312 = {}
local u314 = RaycastParams.new()
u314.FilterType = Enum.RaycastFilterType.Exclude
u314.RespectCanCollide = true
u314.IgnoreWater = true

pcall(function() -- Line: 820; upvalues: u314 (val)
    u314.CollisionGroup = "RRWheelRay"
end)

local function getVisual(a1) -- Line: 823; upvalues: u312 (val), CarData (val), CarPhysics (val)
    local v1, v2, v3, v4
    local Chassis = a1:FindFirstChild("Chassis")

    if not Chassis then
        return nil
    end

    local v5 = u312[a1]

    if v5 == false then
        return nil
    end

    if v5 and v5.chassis == Chassis then
        return v5
    end

    local Attribute = a1:GetAttribute("CarKey")
    local v6 = Attribute and CarData[Attribute]

    if not v6 then
        u312[a1] = false
        return nil
    end

    if v5 == nil then
        a1.Destroying:Connect(function() -- Line: 833; upvalues: u312 (upval), a1 (val)
            u312[a1] = nil
        end)
    end

    v2, v3, _, v4 = CarPhysics.geometry(a1, v6, a1:GetAttribute("CarMass"))
    local v7 = {}

    for i in v6.Wheels do
        v1 = {
            wheel = Chassis:FindFirstChild("J_Wheel_" .. i),
            brake = Chassis:FindFirstChild("J_Brake_" .. i),
        }
        v7[i] = v1
    end

    local v8 = {}
    local Doors = v6.Doors or {}
    local v9 = nil
    local v10 = nil

    for j in Doors, v9, v10 do
        v1 = {
            a = 0,
            target = 0,
            from = 0,
            t0 = 0,
            sign = if j:sub(2, 2) ~= "L" then 1 else -1,
        }
        v8[j] = v1
    end

    v5 = {
        steer = 0,
        model = a1,
        data = v6,
        chassis = Chassis,
        seat = a1:FindFirstChild("DriverSeat"),
        wheels = v2,
        wheelbase = v3,
        p = v4,
        joints = v7,
        steering = Chassis:FindFirstChild("J_SteeringWheel"),
        doors = v8,
    }
    u312[a1] = v5

    return v5
end

local function applyWheel(a1, a2, a3, a4, a5) -- Line: 847
    local v1 = a1.joints[a2.name]

    if not v1 then
        return
    end

    local v2 = CFrame.new(0, a2.sUp - a3, 0)

    if a2.front then
        v2 = v2 * CFrame.Angles(0, -a4, 0)
    end

    if v1.wheel then
        v1.wheel.Transform = v2 * CFrame.Angles(a5, 0, 0)
    end

    if v1.brake then
        v1.brake.Transform = v2
    end
end

local u323 = {Buletti = 0.7853981633974483}

local function updateDoors(a1, a2) -- Line: 859; upvalues: u323 (val), Sfx (val)
    local Part1, a, at, identity, joint, v1, v2, v3, v4, v5
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a1.doors, v6, v7 do
        joint = j.joint

        if not joint or joint.Parent ~= v8.chassis then
            joint = v8.chassis:FindFirstChild("J_Door_" .. i)
            j.joint = joint
        end

        if joint then
            v4 = if not (0.5 < (v8.model:GetAttribute("Door_" .. i) or 0)) then
                0
            else
                0.7853981633974483

            if j.target ~= v4 then
                a = j.a
                v1 = os.clock()
                j.target = v4
                j.from = a
                j.t0 = v1
            end

            v5 = math.clamp((os.clock() - j.t0) / 0.5, 0, 1)
            v1 = j.from + (v4 - j.from) * (v5 * v5 * (3 - v5 * 2))

            if v1 ~= j.a then
                j.a = v1
                v2 = u323[v8.model:GetAttribute("CarKey") or ""]
                v3 = CFrame.Angles(0, j.sign * v1, 0)
                identity = v2 and CFrame.Angles(-v2 * v1 / 0.7853981633974483, 0, 0)
                    or CFrame.identity
                joint.Transform = v3 * identity
            end

            if v1 > 0.15 then
                j.open = true
            end

            if v4 == 0 and v5 >= 1 and j.open then
                j.open = false
                at = Sfx.at
                Part1 = joint.Part1 or v8.chassis

                at("door_close_" .. (v8.model:GetAttribute("CarKey") or ""), Part1)
            end
        end
    end
end

local u326 = {
    Buletti = 1.2,
    Tensa = 0.67,
    Spark = 0.65,
    RoyalE = 0.75,
    RoyalJ = 0.75,
    Outrider = 0.51,
    Titan = 0.62,
    Van = 0.8,
    Wild = 0.51,
    Guard = 0.54,
}
local u330 = setmetatable(
    {},
    {__mode = "k"}
)
local u331 = {
    Spark = {
        {112358366220347, 7.76},
        {92063775605482, 12.25},
        {131778304150611, 21.02},
        {111436519862529, 38.84},
        {110174479661300, 65.7},
    },
    Tensa = {
        {109011045750580, 7.25},
        {71351025288147, 11.75},
        {103710898014185, 20.58},
        {129319792973409, 38.75},
        {82555497743150, 65.7},
    },
    Buletti = {
        {86873634865435, 14.77},
        {75601488498009, 22.37},
        {140008563569183, 33.94},
        {129756683792850, 57.02},
        {111283489623691, 87.8},
    },
    RoyalE = {
        {82694271191641, 4.44},
        {72765289127492, 7.25},
        {80372082755891, 13.23},
        {97009900529977, 26.39},
        {76052320270186, 49.2},
    },
    RoyalJ = {
        {106280119334927, 9.2},
        {89945065965985, 13.1},
        {74702647298744, 23.89},
        {87788688367713, 34.11},
        {82240297260384, 53.16},
    },
    Outrider = {
        {112950737067835, 6.08},
        {75403650457037, 9.53},
        {98132170837891, 15.8},
        {81180455143445, 24.87},
        {114281442009001, 39.71},
    },
    Titan = {
        {93402974089045, 6.5},
        {75490396004401, 10.69},
        {111386459980772, 17.47},
        {81046061508201, 28.68},
        {89909884277912, 48.9},
    },
    Van = {
        {115816014916758, 14.77},
        {124740412935832, 18.55},
        {73540851227770, 23.52},
        {95751538601880, 30.92},
        {139137691041218, 38.72},
    },
    Wild = {
        {130642575215823, 7.09},
        {103956727274180, 11.36},
        {71094797957935, 18.84},
        {94997113398863, 29.36},
        {97787816160149, 46.45},
    },
    Guard = {
        {128165261431981, 11.17},
        {79540299789450, 13.96},
        {72242967691820, 22.06},
        {132354716319145, 30.37},
        {87596789792115, 44.47},
    },
}
local u492 = {}

local function dropEngine(a1) -- Line: 913
    if a1.layers then
        for i, j in a1.layers do
            j.s:Destroy()
        end

        a1.layers = nil
    end

    if a1.group then
        a1.group:Destroy()

        a1.group = nil
    end

    if a1.loop then
        a1.loop:Destroy()

        a1.loop = nil
    end

    if a1.loop2 then
        a1.loop2:Destroy()

        a1.loop2 = nil
    end

    a1.revs = nil
    a1.engineOn = nil
    a1.live = nil
end

local function startEngine(a1, a2, a3) -- Line: 923; upvalues: u331 (val), u492 (val), dropEngine (val), Sfx (val)
    local v1, v2
    a1.engineOn = os.clock()
    local v3 = u331[a2]
    local v4 = 1

    if not v3 and u492[a2] then
        v3 = u331[u492[a2][1]]
        v4 = u492[a2][2]
    end

    if v3 then
        local layers, v5
        local SoundGroup = Instance.new("SoundGroup")
        SoundGroup.Name = "RREngine"
        local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")
        EqualizerSoundEffect.LowGain = 0
        EqualizerSoundEffect.MidGain = 0
        EqualizerSoundEffect.HighGain = 0
        EqualizerSoundEffect.Parent = SoundGroup
        SoundGroup.Parent = game:GetService("SoundService")

        a3.Destroying:Once(function() -- Line: 935; upvalues: a1 (val), SoundGroup (val), dropEngine (upval)
            if a1.group == SoundGroup then
                dropEngine(a1)
            end
        end)

        a1.group = SoundGroup
        a1.eq = EqualizerSoundEffect
        a1.bend = v4
        a1.layers = {}

        for i, j in v3 do
            v2 = Sfx.loopAsset("rbxassetid://" .. j[1], a3, "engine")
            v2.Volume = 0
            v2.SoundGroup = SoundGroup
            layers = a1.layers
            v5 = {s = v2, f = j[2]}
            layers[i] = v5
        end
    end

    v1, v2 = Sfx.loop("engine_idle_" .. a2, a3)
    a1.loop = v1
    a1.vol = v2
    a1.loop2 = Sfx.loop("engine_idle_" .. a2, a3)

    if a1.loop and a1.loop2 then
        local PlaybackRegion = a1.loop.PlaybackRegion
        a1.loop2.TimePosition = (PlaybackRegion.Min + PlaybackRegion.Max) / 2
    end

    if a1.loop then
        a1.loop.Volume = 0
    end

    if a1.loop2 then
        a1.loop2.Volume = 0
    end
end

local function driveEngine(a1, a2, a3, a4) -- Line: 956
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = a1.revs and a1.revs + (a2 - a1.revs) * math.min(1, 7 * a4)
        or a2
    a1.revs = v8
    v8 = math.clamp((os.clock() - a1.engineOn) / 0.3, 0, 1)
    local layers = a1.layers

    if layers then
        v5 = 0

        for i, j in layers do
            if j.s.IsLoaded then
                v5 = v5 + 1
            end
        end

        if v5 == #layers then
            if not a1.live then
                a1.live = {}

                for k, n in layers do
                    if not n.s.IsLoaded then
                        n.s.Volume = 0
                    else
                        table.insert(a1.live, n)
                    end
                end
            elseif #a1.live ~= v5 then
                a1.live = {}

                for m, i5 in layers do
                    if not i5.s.IsLoaded then
                        i5.s.Volume = 0
                    else
                        table.insert(a1.live, i5)
                    end
                end
            end

            layers = a1.live
        elseif not (v5 >= 2) or not (4 < os.clock() - a1.engineOn) then
            layers = nil
        else
            if not a1.live then
                a1.live = {}

                for i6, i7 in layers do
                    if not i7.s.IsLoaded then
                        i7.s.Volume = 0
                    else
                        table.insert(a1.live, i7)
                    end
                end
            elseif #a1.live ~= v5 then
                a1.live = {}

                for i8, i9 in layers do
                    if not i9.s.IsLoaded then
                        i9.s.Volume = 0
                    else
                        table.insert(a1.live, i9)
                    end
                end
            end

            layers = a1.live
        end
    end

    if not layers then
        if a1.loop then
            v5 = 0.9 + 0.7 * a1.revs
            v6 = (a1.vol or 0.6) * (0.6 + 0.4 * a3) * v8
            a1.loop.PlaybackSpeed = v5

            if a1.loop2 then
                a1.loop2.PlaybackSpeed = v5
                local PlaybackRegion = a1.loop.PlaybackRegion
                v7 = math.max(0.1, PlaybackRegion.Max - PlaybackRegion.Min)
                v1 = math.clamp((a1.loop.TimePosition - PlaybackRegion.Min) / v7, 0, 1)
                local v9 = math.clamp((a1.loop2.TimePosition - PlaybackRegion.Min) / v7, 0, 1)
                local v10 = math.sin(3.141592653589793 * v1)
                v2 = math.sin(3.141592653589793 * v9)

                if v10 * v10 + v2 * v2 < 0.45 then
                    a1.loop2.TimePosition = PlaybackRegion.Min + (v1 + 0.5) % 1 * v7
                    v2 = math.sqrt((math.max(0, 1 - v10 * v10)))
                end

                a1.loop.Volume = v6 * v10
                a1.loop2.Volume = v6 * v2

                return
            end

            a1.loop.Volume = v6
        end

        return
    end

    if a1.loop then
        a1.loop:Destroy()

        a1.loop = nil
    end

    if a1.loop2 then
        a1.loop2:Destroy()

        a1.loop2 = nil
    end

    v5 = layers[1].f + (layers[#layers].f - layers[1].f) * a1.revs
    v6 = 0.6 * (0.42 + 0.45 * a3 + 0.25 * a1.revs) * v8
    v7 = nil
    v1 = nil

    for i10, i11 in layers, v7, v1 do
        v2 = layers[i10 - 1]
        v3 = layers[i10 + 1]
        v4 = if not (v5 <= i11.f) then
            v3
                and math.clamp((math.log(v3.f / v5)) / math.log(v3.f / i11.f), 0, 1)
                or 1
        else
            v2
                and math.clamp((math.log(v5 / v2.f)) / math.log(i11.f / v2.f), 0, 1)
                or 1
        i11.s.PlaybackSpeed = (math.clamp(v5 / i11.f, 0.4, 2.5)) * a1.bend
        i11.s.Volume = v6 * math.sin(v4 * 3.141592653589793 / 2)
    end

    a1.eq.MidGain = -4 * (1 - a3)
    a1.eq.HighGain = -12 * (1 - a3)
end

local function carAudio(a1, a2, a3)
    -- Line: 1015
    -- upvalues: u330 (val), dropEngine (val), Sfx (val), u326 (val), startEngine (val), u145 (ref), driveEngine (val)
    -- upvalues: u138 (val)
    local v1, v2
    local model = a1.model
    local chassis = a1.chassis
    local v3 = model:GetAttribute("CarKey") or ""
    local Position = chassis.Position
    local AssemblyLinearVelocity = chassis.AssemblyLinearVelocity
    local v4 = u330[model]

    if not v4 then
        u330[model] = {running = false, impactAt = 0, lastVel = AssemblyLinearVelocity, lastPos = Position}
    end

    local Magnitude = (Position - a3).Magnitude
    local v5 = false

    if a1.seat ~= nil then
        v5 = a1.seat.Occupant ~= nil
    end

    local v6 = os.clock()

    if v5 ~= v4.running then
        v4.running = v5

        if not v5 then
            dropEngine(v4)

            if Magnitude < 170 and v4.cranked and 1 < v6 - (v4.startedAt or 0) then
                Sfx.at("engine_stop_" .. v3, chassis)
            end
        else
            v4.startedAt = v6 + 0
            v4.cranked = false
        end
    end

    if v4.running and not v4.cranked and (v4.startedAt or 0) <= v6 then
        v4.cranked = true

        if Magnitude < 170 then
            Sfx.at("engine_start_" .. v3, chassis)
        end
    end

    if not v4.running then
        if v4.engineOn then
            dropEngine(v4)
        end
    elseif Magnitude < 175 then
        local v7

        if not v4.engineOn then
            v7 = v6 - (v4.startedAt or 0)

            if (u326[v3] or 0.6) < v7 then
                startEngine(v4, v3, chassis)
            end
        end

        if v4.engineOn then
            if not u145 or u145.model ~= model then
                local p = a1.p
                v2 = math.abs((AssemblyLinearVelocity:Dot(chassis.CFrame.LookVector)))
                local gears = p.gears
                local v8 = 1

                while v8 < gears do
                    if not (p.vTop * (v8 / gears) ^ 0.75 * 0.96 < v2) then
                        break
                    end

                    v8 = v8 + 1
                end

                v7 = math.clamp(v2 / (p.vTop * (v8 / gears) ^ 0.75), 0, 1)
                v1 = math.abs(a1.seat.ThrottleFloat)
            else
                v7 = math.clamp((u145.sim.rpm - 850) / 6150, 0, 1)
                v1 = math.abs(u145.seat:GetAttribute("DbgThrottle") or u145.seat.ThrottleFloat)
            end

            driveEngine(v4, v7, v1, a2)
        end
    elseif v4.engineOn then
        dropEngine(v4)
    end

    if Magnitude < 200 and (Position - v4.lastPos).Magnitude < 40 and v4.impactAt < v6 then
        v3 = AssemblyLinearVelocity - v4.lastVel
        local Magnitude_2 = Vector3.new(v3.X, 0, v3.Z).Magnitude

        if Magnitude_2 > 14 then
            local Chassis
            v4.impactAt = v6 + 0.35
            v1 = (a1.data.BodyMax - a1.data.BodyMin).Magnitude * 0.75
            v2 = false

            for i, j in u138:GetChildren() do
                Chassis = false

                if j ~= model then
                    Chassis = j:FindFirstChild("Chassis")
                end

                if Chassis and (Chassis.Position - Position).Magnitude < v1 then
                    v2 = true
                    break
                end
            end

            v1 = Magnitude_2 > 32
            Sfx.at(if not v2 then if not v1 then "car_impact_easy" else "car_impact_hard" else if not v1 then "car_bump" else "car_crash", chassis, (math.clamp(Magnitude_2 / 40, 0.5, 1.2)))
        elseif 22 < v3.Y and -6 < AssemblyLinearVelocity.Y then
            v4.impactAt = v6 + 0.35
            Sfx.at("car_suspension", chassis, (math.clamp(v3.Y / 40, 0.5, 1)))
        end
    end

    v4.lastVel = AssemblyLinearVelocity
    v4.lastPos = Position
end

local function kp(a1, a2) -- Line: 1086
    return NumberSequenceKeypoint.new(a1, a2)
end

local function skidFx(a1) -- Line: 1087; upvalues: kp (val), u145 (ref)
    local slipping, v1, v2, v3, v4, v5, v6, v7, v8
    local model = a1.model
    local chassis = a1.chassis
    local fx = a1.fx

    if not fx then
        local Attachment, Attachment_2, Trail
        fx = {}
        a1.fx = fx
        local v9 = nil
        local v10 = nil

        for i, j in a1.wheels, v9, v10 do
            Attachment = Instance.new("Attachment")
            Attachment.Name = "RRSkid"
            Attachment_2 = Instance.new("Attachment")
            Attachment_2.Name = "RRSkid"
            Attachment.Parent = workspace.Terrain
            Attachment_2.Parent = workspace.Terrain
            Trail = Instance.new("Trail")
            Trail.Attachment0 = Attachment
            Trail.Attachment1 = Attachment_2
            Trail.Color = ColorSequence.new(Color3.fromRGB(20, 20, 22))
            Trail.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.3),
                NumberSequenceKeypoint.new(0.75, 0.5),
                (kp(1, 1)),
            })
            Trail.Lifetime = 7
            Trail.MinLength = 0.25
            Trail.FaceCamera = false
            Trail.LightInfluence = 1
            Trail.Enabled = false
            Trail.Parent = workspace.Terrain
            v2 = nil

            if not j.front then
                v2 = Instance.new("ParticleEmitter")
                v2.Texture = "rbxassetid://139551106972020"
                v2.Rate = 30
                v2.Lifetime = NumberRange.new(0.9, 1.7)
                v2.Speed = NumberRange.new(1, 3.5)
                v2.SpreadAngle = Vector2.new(35, 35)
                v2.Acceleration = Vector3.new(0, 2.5, 0)
                v2.Drag = 1.6
                v2.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4), (kp(1, 6.5))})
                v2.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.5),
                    NumberSequenceKeypoint.new(0.6, 0.75),
                    (kp(1, 1)),
                })
                v2.Color = ColorSequence.new(Color3.fromRGB(210, 210, 212))
                v2.LightInfluence = 0.7
                v2.Rotation = NumberRange.new(0, 360)
                v2.RotSpeed = NumberRange.new(-45, 45)
                v2.EmissionDirection = Enum.NormalId.Top
                v2.Enabled = false
                v2.Parent = Attachment
            end

            v3 = {
                a0 = Attachment,
                a1 = Attachment_2,
                trail = Trail,
                smoke = v2,
                half = (a1.data.Wheels[i].Width or 1) * 0.45,
            }
            fx[i] = v3
        end

        model.Destroying:Connect(function() -- Line: 1129; upvalues: fx (ref)
            for i, j in fx do
                j.a0:Destroy()
                j.a1:Destroy()
                j.trail:Destroy()
            end
        end)
    end

    local CFrame_2 = chassis.CFrame
    local UpVector = CFrame_2.UpVector
    local RightVector = CFrame_2.RightVector
    local AssemblyLinearVelocity = chassis.AssemblyLinearVelocity
    local AssemblyAngularVelocity = chassis.AssemblyAngularVelocity
    local AssemblyCenterOfMass = chassis.AssemblyCenterOfMass
    local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude
    local sim = u145

    if sim then
        sim = false

        if u145.model == model then
            sim = u145.sim
        end
    end

    if not sim then
        v1 = 0
    else
        local Attribute = u145.seat:GetAttribute("DbgThrottle") or u145.seat.ThrottleFloat
        v1 = math.abs(Attribute) or 0
    end

    v2 = nil
    v3 = nil

    for k, n in fx, v2, v3 do
        v4 = sim and sim.wheels[k] or a1.wheels[k]
        v5 = (CFrame_2:PointToWorldSpace(v4.mount)) - UpVector * (v4.x + v4.radius)
        v6 = v4.x < v4.travel - 0.03
        v7 = (AssemblyLinearVelocity + AssemblyAngularVelocity:Cross(v5 - AssemblyCenterOfMass)):Dot(RightVector)
        slipping = sim

        if slipping then
            slipping = v4.slipping

            if slipping then
                slipping = v4.driven

                if slipping then
                    slipping = false

                    if v1 > 0.5 then
                        slipping = Magnitude < 4
                    end
                end
            end
        end

        v4 = v6

        if v4 then
            if not (17 < (math.abs(v7))) then
                v4 = slipping
            else
                v4 = true

                if not (Magnitude > 20) then
                    v4 = slipping
                end
            end
        end

        v8 = RightVector * n.half
        n.a0.WorldPosition = v5 - v8 + UpVector * 0.06
        n.a1.WorldPosition = v5 + v8 + UpVector * 0.06

        if n.trail.Enabled ~= v4 then
            n.trail.Enabled = v4
        end

        if n.smoke then
            v8 = v6

            if v8 then
                v8 = true

                if not (14 < (math.abs(v7))) then
                    v8 = slipping
                end
            end

            if n.smoke.Enabled ~= v8 then
                n.smoke.Enabled = v8
            end
        end
    end
end

local function stopSkids(a1) -- Line: 1158
    if not a1.fx then
        return
    end

    local v1 = nil
    local v2 = nil

    for i, j in a1.fx, v1, v2 do
        if j.trail.Enabled then
            j.trail.Enabled = false
        end

        if j.smoke and j.smoke.Enabled then
            j.smoke.Enabled = false
        end
    end
end

RunService.PreRender:Connect(function(a1)
    -- Line: 1166
    -- upvalues: u138 (val), getVisual (val), u145 (ref), applyWheel (val), u314 (val), updateDoors (val)
    -- upvalues: carAudio (val), skidFx (val), stopSkids (val)
    local CFrame_2, UpVector, sim, travel_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, x, x_2
    local v11 = math.min(a1, 0.05)
    local Position = workspace.CurrentCamera.CFrame.Position

    for i, j in u138:GetChildren() do
        v9 = getVisual(j)

        if v9 and v9.chassis.Parent then
            v10 = (v9.chassis.Position - Position).Magnitude < 380

            if not u145 then
                if v10 then
                    CFrame_2 = v9.chassis.CFrame
                    UpVector = CFrame_2.UpVector
                    v2 = v9.chassis.AssemblyLinearVelocity:Dot(CFrame_2.LookVector)
                    v9.steer = v9.steer
                        + ((v9.seat and v9.seat.Occupant and v9.seat.SteerFloat
                            or 0)
                            - v9.steer)
                            * math.min(1, 8 * v11)
                    v1 = math.abs(v2)
                    v3 = math.min(v9.p.lock, (math.atan(v9.wheelbase * v9.p.grip * 1.35 / (math.max(v1 * v1, 1)))))
                    u314.FilterDescendantsInstances = {j}
                    v4 = nil
                    v5 = nil

                    for k, n in v9.wheels, v4, v5 do
                        v1 = workspace:Raycast(CFrame_2:PointToWorldSpace(n.mount), -UpVector * (n.travel + n.radius), u314)
                        travel_2 = v1
                            and math.clamp(v1.Distance - n.radius, 0, n.travel)
                            or n.travel
                        x = n.x
                        v6 = travel_2 - n.x
                        v8 = 25 * v11
                        n.x = x + v6 * math.min(1, v8)
                        n.spin = (n.spin - v2 / n.radius * v11) % 6.283185307179586
                        x_2 = n.x
                        v7 = v9.steer * v3

                        applyWheel(v9, n, x_2, v7, n.spin)
                    end

                    if v9.steering then
                        v9.steering.Transform = CFrame.Angles(0, 0, -v9.steer * 2.4)
                    end
                end
            elseif u145.model == j then
                sim = u145.sim

                for i6, i7 in sim.wheels do
                    applyWheel(v9, i7, i7.x, sim.delta, i7.spin)
                end

                if v9.steering then
                    v9.steering.Transform = CFrame.Angles(0, 0, -sim.steer * 2.4)
                end
            elseif v10 then
                CFrame_2 = v9.chassis.CFrame
                UpVector = CFrame_2.UpVector
                v2 = v9.chassis.AssemblyLinearVelocity:Dot(CFrame_2.LookVector)
                v9.steer = v9.steer
                    + ((v9.seat and v9.seat.Occupant and v9.seat.SteerFloat or 0)
                        - v9.steer)
                        * math.min(1, 8 * v11)
                v1 = math.abs(v2)
                v3 = math.min(v9.p.lock, (math.atan(v9.wheelbase * v9.p.grip * 1.35 / (math.max(v1 * v1, 1)))))
                u314.FilterDescendantsInstances = {j}
                v4 = nil
                v5 = nil

                for m, i5 in v9.wheels, v4, v5 do
                    v1 = workspace:Raycast(CFrame_2:PointToWorldSpace(i5.mount), -UpVector * (i5.travel + i5.radius), u314)
                    travel_2 = v1
                        and math.clamp(v1.Distance - i5.radius, 0, i5.travel)
                        or i5.travel
                    x = i5.x
                    v6 = travel_2 - i5.x
                    v8 = 25 * v11
                    i5.x = x + v6 * math.min(1, v8)
                    i5.spin = (i5.spin - v2 / i5.radius * v11) % 6.283185307179586
                    x_2 = i5.x
                    v7 = v9.steer * v3

                    applyWheel(v9, i5, x_2, v7, i5.spin)
                end

                if v9.steering then
                    v9.steering.Transform = CFrame.Angles(0, 0, -v9.steer * 2.4)
                end
            end

            if v10 or u145 and u145.model == j then
                updateDoors(v9, v11)
            end

            carAudio(v9, v11, Position)

            if v10 then
                skidFx(v9)
            elseif not u145 or u145.model ~= j then
                stopSkids(v9)
            else
                skidFx(v9)
            end
        end
    end
end)

local u509 = setmetatable(
    {},
    {__mode = "k"}
)
RunService.Heartbeat:Connect(function()
    -- Line: 1209
    -- upvalues: LocalPlayer (val), u138 (val), CarData (val), u509 (val), u145 (ref)
    local Pivot, Position, PromptAttachment, v1, v2, v3, v4
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return
    end

    for i, j in u138:GetChildren() do
        v1 = j:FindFirstChild("Chassis")
        PromptAttachment = v1 and v1:FindFirstChild("PromptAttachment")
        v4 = PromptAttachment and CarData[j:GetAttribute("CarKey")]

        if v4 and (v1.Position - HumanoidRootPart.Position).Magnitude < 40 then
            Position = u509[PromptAttachment]

            if not Position then
                u509[PromptAttachment] = PromptAttachment.Position
            end

            v2 = false

            for k, n in v1:GetChildren() do
                if n:IsA("Attachment")
                    and n.Name:find("^PassengerPrompt")
                    and (n.WorldPosition - HumanoidRootPart.Position).Magnitude < 3.6 then
                    v2 = true
                    break
                end
            end

            if v2 then
                if PromptAttachment.Position ~= Position then
                    PromptAttachment.Position = Position
                end
            elseif not u145 or u145.model ~= j then
                Pivot = j:GetPivot()
                v3 = v1.CFrame:PointToObjectSpace((Pivot:PointToWorldSpace((Vector3.new(0, 3, (math.clamp((Pivot:PointToObjectSpace(HumanoidRootPart.Position)).Z, v4.BodyMin.Z + 3.5, v4.BodyMax.Z - 3.5)))))))

                if 0.05 < (PromptAttachment.Position - v3).Magnitude then
                    PromptAttachment.Position = v3
                end
            elseif PromptAttachment.Position ~= Position then
                PromptAttachment.Position = Position
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    -- Line: 1244
    -- upvalues: LocalPlayer (val), u145 (ref), stopDriving (val), startDriving (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local SeatPart = Humanoid and Humanoid.SeatPart
    local v1 = SeatPart
        and SeatPart:IsA("VehicleSeat") and not (SeatPart.Name ~= "DriverSeat") and SeatPart
        or nil

    if (u145 and u145.seat) ~= v1 then
        stopDriving()

        if v1 then
            startDriving(v1)
        end
    end
end)