-- Instance: Players.NebulaHub_041.PlayerScripts.CarExtrasClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CarExtrasClient
-- Decompile time: 9.72 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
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

local u65 = TouchEnabled

if u65 then
    u65 = require(TouchEnabled)
end

local CarExtra = ReplicatedStorage:WaitForChild("RobRushCars"):WaitForChild("CarExtra")
local u87 = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Sfx"))
local Sink = Enum.ContextActionResult.Sink
local Pass = Enum.ContextActionResult.Pass

local function seatOf() -- Line: 23; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    return Humanoid and Humanoid.SeatPart, Humanoid
end

local RR_Pad = require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad"))

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 30; upvalues: LocalPlayer (val), CarExtra (val)
    if a2 then
        return
    end

    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local SeatPart = Humanoid and Humanoid.SeatPart

    if not SeatPart then
        return
    end

    local v1 = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).wrap(a1, "Horn")

    if v1.KeyCode == Enum.KeyCode.H and SeatPart.Name == "DriverSeat" then
        CarExtra:FireServer("horn")
        return
    end

    if v1.KeyCode == Enum.KeyCode.F and SeatPart.Name:find("^PassengerSeat") then
        if not SeatPart.Parent or not SeatPart.Parent:GetAttribute("CarKey") then
            CarExtra:FireServer("leave")
        end
    end
end)

CarExtra.OnClientEvent:Connect(function(a1, a2) -- Line: 43; upvalues: LocalPlayer (val), RunService (val)
    if a1 == "stand" and typeof(a2) == "CFrame" then
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid and not (Humanoid.Health <= 0) then
            local v1 = os.clock()

            while Humanoid.SeatPart do
                if not (os.clock() - v1 < 0.6) then
                    break
                end

                RunService.Heartbeat:Wait()
            end

            if not Humanoid.SeatPart and not (Humanoid.Health <= 0) and Character.Parent then
                Character:PivotTo(a2)

                for i, j in Character:GetDescendants() do
                    if j:IsA("BasePart") and j.CollisionGroup == "RRSeated" then
                        j.CollisionGroup = "RRCharacters"
                    end
                end
            end
        end
    end
end)

local u121 = nil
local u122 = 0
local u123 = nil

local function seatPrompts(a1, a2) -- Line: 61
    local v1
    local v2, v3 = a2, a1

    for i, j in a1:GetDescendants() do
        if j:IsA("ProximityPrompt") and j.Name == "RRSeatPrompt" then
            if not v2 then
                v1 = v3:FindFirstChild((j.Parent.Name:gsub("Prompt", "Seat")))
                j.Enabled = not (v1 and v1.Occupant)
            else
                j.Enabled = false
            end
        end
    end
end

RunService.Heartbeat:Connect(function(a1)
    -- Line: 73
    -- upvalues: u122 (ref), LocalPlayer (val), u65 (val), u123 (ref), CarExtra (val), u121 (ref), seatPrompts (val)
    u122 = u122 + a1

    if u122 < 0.3 then
        return
    end

    u122 = 0
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local SeatPart = Humanoid and Humanoid.SeatPart
    local Parent = SeatPart and SeatPart.Parent or nil

    if u65 then
        local v1 = Parent
            and not Parent:GetAttribute("CarKey")
                and SeatPart.Name:find("^PassengerSeat") and SeatPart
            or nil

        if v1 ~= u123 then
            if u123 then
                u65.clearSeat(u123)
            end

            u123 = v1

            if v1 then
                u65.seat(
                    v1,
                    {
                        {
                            "Exit",
                            function() -- Line: 84; upvalues: CarExtra (upval)
                                CarExtra:FireServer("leave")
                            end,
                        },
                    }
                )
            end
        end
    end

    if u121 and u121 ~= Parent and u121.Parent then
        seatPrompts(u121, false)
    end

    u121 = Parent

    if Parent then
        for i, j in Parent:GetDescendants() do
            if j:IsA("ProximityPrompt") and j.Name == "RRSeatPrompt" then
                j.Enabled = false
            end
        end
    end
end)

local function engineSpeed(a1) -- Line: 120
    local v1 = a1:GetAttribute("RREngineFrom") or 0
    local v2 = (workspace:GetServerTimeNow()) - (a1:GetAttribute("RREngineAt") or 0)

    if a1:GetAttribute("RREngineOn") then
        return (math.min(1, v1 + v2 / 7))
    end

    return (math.max(0, v1 - v2 / 7))
end

local u132 = {}
u132[1] = (Vector3.new(3.4000000953674316, 1, -7.5))
u132[2] = (Vector3.new(-3.4000000953674316, 1, -7.5))
u132[3] = (Vector3.new(3.4000000953674316, 1, 8.5))
u132[4] = (Vector3.new(-3.4000000953674316, 1, 8.5))
local u138 = RaycastParams.new()
u138.FilterType = Enum.RaycastFilterType.Exclude
u138.RespectCanCollide = true
u138.IgnoreWater = true
local u142 = 0

local function skidsDown(a1) -- Line: 133; upvalues: u142 (ref), Players (val), u138 (val), u132 (val)
    local v1
    local v2 = os.clock()
    local v3 = v2 - u142

    if v3 > 0.5 then
        u142 = v2
        v3 = {a1}

        for i, j in Players:GetPlayers() do
            if j.Character then
                table.insert(v3, j.Character)
            end
        end

        local RRNpcs = workspace:FindFirstChild("RRNpcs")

        if RRNpcs then
            table.insert(v3, RRNpcs)
        end

        u138.FilterDescendantsInstances = v3
    end

    local Pivot = a1:GetPivot()
    v3 = 0

    for k, n in u132 do
        v1 = workspace:Raycast(Pivot:PointToWorldSpace(n), Pivot.UpVector * -2.6, u138)

        if v1 and 0.5 <= v1.Normal.Y and 0.5 <= (v1.Normal:Dot(Pivot.UpVector)) then
            v3 = v3 + 1
        end
    end

    return v3
end

local u147 = nil
local u148 = {}

local function stopFlying() -- Line: 153; upvalues: u147 (ref), ContextActionService (val), u65 (val), u148 (val)
    if not u147 then
        return
    end

    ContextActionService:UnbindAction("RRHeliKeys")

    if u65 then
        u65.clearSeat(u147.seat)
    end

    local chassis = u147.chassis

    if chassis.Parent then
        chassis.Lift.MaxForce = 0
        chassis.Tilt.Enabled = false
    end

    u147 = nil
    table.clear(u148)
end

local function startFlying(a1)
    -- Line: 165
    -- upvalues: u147 (ref), u142 (ref), u65 (val), u148 (val), CarExtra (val), ContextActionService (val), Sink (val)
    local Parent = a1.Parent
    local Chassis = Parent:FindFirstChild("Chassis")

    if Chassis and Chassis:FindFirstChild("Lift") then
        local v1
        _, v1 = Chassis.CFrame:ToOrientation()
        u147 = {
            vel = Vector3.new(0, 0, 0),
            blocked = 0,
            model = Parent,
            seat = a1,
            chassis = Chassis,
            yaw = v1,
        }
        u142 = 0

        if u65 then
            local function held(a1, a2) -- Line: 173; upvalues: u148 (upval)
                return {
                    a1,
                    function() -- Line: 174; upvalues: u148 (upval), a2 (val)
                        u148[a2] = true
                    end,
                    function() -- Line: 174; upvalues: u148 (upval), a2 (val)
                        u148[a2] = nil
                    end,
                }
            end

            u65.seat(
                a1,
                {
                    held("Rise", Enum.KeyCode.Space),
                    held("Descend", Enum.KeyCode.LeftShift),
                    held("Slide left", Enum.KeyCode.Q),
                    held("Slide right", Enum.KeyCode.E),
                    {
                        "Exit",
                        function() -- Line: 179; upvalues: CarExtra (upval)
                            CarExtra:FireServer("leave")
                        end,
                    },
                }
            )
        end

        local Space = Enum.KeyCode.Space
        local LeftShift = Enum.KeyCode.LeftShift
        local Q = Enum.KeyCode.Q
        local E = Enum.KeyCode.E
        local F = Enum.KeyCode.F
        local ButtonA = Enum.KeyCode.ButtonA
        local ButtonY = Enum.KeyCode.ButtonY

        ContextActionService:BindActionAtPriority(
            "RRHeliKeys",
            function(a1, a2, a3) -- Line: 182; upvalues: CarExtra (upval), Sink (upval), u148 (upval)
                if a3.KeyCode ~= Enum.KeyCode.F
                    and a3.KeyCode ~= Enum.KeyCode.ButtonY then
                    local v1 = u148
                    local KeyCode = a3.KeyCode
                    local v2 = true

                    if a2 ~= Enum.UserInputState.Begin then
                        v2 = nil
                    end

                    v1[KeyCode] = v2

                    return Sink
                end

                if a2 == Enum.UserInputState.Begin then
                    CarExtra:FireServer("leave")
                end

                return Sink
            end,
            false,
            3000,
            Space,
            LeftShift,
            Q,
            E,
            F,
            ButtonA,
            ButtonY
        )
    end
end

local function fly(a1)
    -- Line: 191
    -- upvalues: u147 (ref), ContextActionService (val), u65 (val), u148 (val), engineSpeed (val), RR_Pad (val)
    -- upvalues: skidsDown (val)
    local v1, v2
    local v3 = u147
    local chassis = v3.chassis
    local seat = v3.seat
    local model = v3.model

    if not chassis.Parent then
        if not u147 then
            return
        end

        ContextActionService:UnbindAction("RRHeliKeys")

        if u65 then
            u65.clearSeat(u147.seat)
        end

        local chassis_2 = u147.chassis

        if chassis_2.Parent then
            chassis_2.Lift.MaxForce = 0
            chassis_2.Tilt.Enabled = false
        end

        u147 = nil
        table.clear(u148)

        return
    end

    local v4 = engineSpeed(model)
    local v5 = v4 >= 0.78
    local v6 = 0
    local v7 = 0
    local ThrottleFloat = 0
    local SteerFloat = 0

    if v5 then
        v6 = (if not u148[Enum.KeyCode.Space] then 0 else 1)
            - (if not u148[Enum.KeyCode.LeftShift] then 0 else 1)
        v7 = (if not u148[Enum.KeyCode.E] then 0 else 1)
            - (if not u148[Enum.KeyCode.Q] then 0 else 1)
        ThrottleFloat = seat.ThrottleFloat
        SteerFloat = seat.SteerFloat

        if RR_Pad.active() then
            v1 = RR_Pad.axes()
            v6 = math.clamp(v6 + v1.r2 - v1.l2, -1, 1)
            v7 = math.clamp(v7 + (if not v1.r1 then 0 else 1) - (if not v1.l1 then 0 else 1), -1, 1)
            ThrottleFloat = v1.y
            SteerFloat = v1.x
        end
    end

    local AssemblyLinearVelocity = chassis.AssemblyLinearVelocity
    v1 = 2 <= (skidsDown(model))

    if not (v3.vel.Y < -2) or not (-1 < AssemblyLinearVelocity.Y) then
        v3.blocked = 0
    else
        v3.blocked = v3.blocked + a1
    end

    if 0.4 < v3.blocked then
        v1 = true
    end

    if v1 and v6 <= 0 then
        chassis.Lift.MaxForce = 0
        chassis.Tilt.Enabled = false
        v3.vel = Vector3.new(0, 0, 0)
        v3.blocked = 0
        _, v2 = chassis.CFrame:ToOrientation()
        v3.yaw = v2

        return
    end

    local Y = v3.vel.Y

    if 25 < (math.abs(AssemblyLinearVelocity.Y - Y)) then
        Y = AssemblyLinearVelocity.Y
    end

    local v8 = 0

    if v6 > 0 then
        v2 = math.clamp(Y / 124.99999999999999, 0, 1)
        v8 = v6 * 0.55 * (1 - v2 * v2)
    elseif v6 < 0 then
        v2 = math.clamp(-Y / 53.57142857142857, 0, 1)
        v8 = v6 * 0.6 * (1 - v2 * v2)
    end

    local Y_3 = model:GetPivot().Position.Y
    local v9 = if not (Y_3 <= 624.9999999999999) then
        if not (Y_3 >= 749.9999999999999) then (749.9999999999999 - Y_3) / 125 else 0
    else
        1
    v6 = 0.99 ^ (a1 / 0.05)
    v1 = (Y + ((0.95 * v4 + v8) * v9 - 1) * 35.71428571428571 * a1) * v6
    v3.yaw = v3.yaw - SteerFloat * 1.5 * a1
    v8 = CFrame.Angles(0, v3.yaw, 0)
    v4 = Vector3.new(v3.vel.X, 0, v3.vel.Z)
    v9 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z)

    if 40 < (v9 - v4).Magnitude then
        v4 = v9
    end

    if not v5 then
        v4 = v4 * v6
    else
        local v10 = -ThrottleFloat
        local v11 = v10 * (if not (ThrottleFloat > 0) then 50 else 124.99999999999999)
        v4 = v4:Lerp(v8:VectorToWorldSpace((Vector3.new(v7 * 55, 0, v11))), 1 - (math.exp(-1.3 * a1)))
    end

    local v12 = Vector3.new(v4.X, v1, v4.Z)

    if 124.99999999999999 < v12.Magnitude then
        v12 = v12.Unit * 124.99999999999999
    end

    v3.vel = v12
    chassis.Lift.VectorVelocity = v3.vel
    chassis.Lift.MaxForce = chassis.AssemblyMass * workspace.Gravity * 5
    v1 = v8:VectorToObjectSpace(v3.vel)
    v12 = math.clamp(-v1.Z / 124.99999999999999, -0.5, 1) * -0.24434609527920614
    v7 = math.clamp(v1.X / 55, -1, 1) * -0.20943951023931956
        - SteerFloat * 0.15707963267948966 * math.clamp(-v1.Z / 124.99999999999999, 0, 1)
    chassis.Tilt.CFrame = v8 * CFrame.Angles(v12, 0, v7)
    chassis.Tilt.Enabled = true
end

local u155 = nil

local function altitudeBar() -- Line: 270; upvalues: u155 (ref), ReplicatedStorage (val)
    if u155 ~= nil then
        return u155
    end

    u155 = false
    local RobRushWeapons = ReplicatedStorage:FindFirstChild("RobRushWeapons")
    local Hud = RobRushWeapons

    if Hud then
        Hud = RobRushWeapons:FindFirstChild("Hud")
    end

    local success, err = pcall(function() -- Line: 275; upvalues: Hud (val)
        return Hud and require(Hud)
    end)

    if success and type(err) == "table" and err.root and err.img then
        local v1 = Instance.new("Frame")
        v1.Name = "HelicopterHeight"
        v1.BackgroundTransparency = 1
        v1.AnchorPoint = Vector2.new(1, 1)
        v1.Position = UDim2.new(0.5, -229, 0.5, 122)
        v1.Size = UDim2.fromOffset(8, 122)
        v1.Visible = false

        err.img(
            "BgSmall_Base_Pc",
            {
                Name = "Bg",
                ImageTransparency = 0.5,
                SliceScale = 0.3,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, -0.8, 0.5, -16),
                Size = UDim2.new(1, -1.5, 1, -32),
                ImageColor3 = Color3.new(0.09, 0.082, 0.078),
            },
            v1
        )

        local v2 = Instance.new("Frame")
        v2.Name = "Bar"
        v2.BackgroundTransparency = 1
        v2.ClipsDescendants = true
        v2.AnchorPoint = Vector2.new(0.5, 0.5)
        v2.Position = UDim2.new(0.5, -0.8, 0.5, -16)
        v2.Size = UDim2.new(0, 7, 1, -32)
        v2.Parent = v1
        local Frame = Instance.new("Frame")
        Frame.Name = "Fill"
        Frame.BorderSizePixel = 0
        Frame.BackgroundColor3 = Color3.new(0.929, 0.914, 0.894)
        Frame.AnchorPoint = Vector2.new(0, 1)
        Frame.Position = UDim2.fromScale(0, 1)
        Frame.Size = UDim2.fromScale(1, 0)
        Frame.Parent = v2
        v1.Parent = err.root
        u155 = {box = v1, fill = Frame}

        return u155
    end

    return false
end

local u157 = {}

local function view(a1) -- Line: 297; upvalues: u157 (val)
    local v1 = u157[a1]

    if v1 then
        return v1
    end

    local Chassis = a1:FindFirstChild("Chassis")

    if not Chassis then
        return nil
    end

    local u17 = {
        speed = 0,
        angle = 0,
        chassis = Chassis,
        main = Chassis:FindFirstChild("MainSpin"),
        tail = Chassis:FindFirstChild("TailSpin"),
    }

    if u17.main then
        u17.main0 = u17.main.C0
    end

    if u17.tail then
        u17.tail0 = u17.tail.C0
    end

    u157[a1] = u17
    a1.Destroying:Connect(function() -- Line: 306; upvalues: u17 (ref), u157 (upval), a1 (val)
        if u17.loop then
            u17.loop:Destroy()
        end

        u157[a1] = nil
    end)

    return u17
end

RunService.RenderStepped:Connect(function(a1)
    -- Line: 312
    -- upvalues: LocalPlayer (val), u147 (ref), ContextActionService (val), u65 (val), u148 (val), startFlying (val)
    -- upvalues: fly (val), altitudeBar (val), u155 (ref), CollectionService (val), view (val), engineSpeed (val)
    -- upvalues: u87 (val)
    local TremoloSoundEffect, v1, v2
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local SeatPart = Humanoid and Humanoid.SeatPart
    local v3 = SeatPart and not (SeatPart.Name ~= "PilotSeat") and SeatPart or nil

    if (u147 and u147.seat) ~= v3 then
        if u147 then
            ContextActionService:UnbindAction("RRHeliKeys")

            if u65 then
                u65.clearSeat(u147.seat)
            end

            local chassis = u147.chassis

            if chassis.Parent then
                chassis.Lift.MaxForce = 0
                chassis.Tilt.Enabled = false
            end

            u147 = nil
            table.clear(u148)
        end

        if v3 then
            startFlying(v3)
        end
    end

    if u147 then
        fly(a1)
    end

    if u147 then
        v3 = altitudeBar()

        if v3 then
            v3.box.Visible = true
            v3.fill.Size = UDim2.fromScale(1, (math.clamp(u147.model:GetPivot().Position.Y / 749.9999999999999, 0, 1)))
        end
    elseif u155 then
        u155.box.Visible = false
    end

    local CurrentCamera = workspace.CurrentCamera

    for i, j in CollectionService:GetTagged("RRHeli") do
        v2 = view(j)

        if v2 then
            v2.speed = engineSpeed(j)

            if 0.01 < v2.speed then
                v2.angle = (v2.angle + v2.speed * 38 * a1) % 6.283185307179586

                if v2.main then
                    v2.main.C0 = v2.main0 * CFrame.Angles(0, v2.angle, 0)
                end

                if v2.tail then
                    v2.tail.C0 = v2.tail0 * CFrame.Angles(v2.angle * 2.3, 0, 0)
                end

                if not v2.loop
                    and (CurrentCamera.CFrame.Position - v2.chassis.Position).Magnitude < 500 then
                    v1 = u87.loop("engine_idle_RoyalE", v2.chassis, 1)

                    if not v1 then
                        v2.loop = false
                    else
                        v1.RollOffMaxDistance = 520
                        v1.RollOffMinDistance = 30
                        TremoloSoundEffect = Instance.new("TremoloSoundEffect")
                        TremoloSoundEffect.Frequency = 11
                        TremoloSoundEffect.Depth = 0.85
                        TremoloSoundEffect.Duty = 0.45
                        TremoloSoundEffect.Parent = v1
                        v2.loop = v1
                    end
                end

                if v2.loop then
                    v2.loop.PlaybackSpeed = 0.7 + 1.1 * v2.speed
                    v2.loop.Volume = 1.6 * v2.speed
                end
            elseif v2.loop then
                v2.loop:Destroy()

                v2.loop = nil
            end
        end
    end
end)