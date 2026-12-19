-- Instance: Players.NebulaHub_041.PlayerScripts.RigClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RigClient
-- Decompile time: 6.34 ms

local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Rig = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Rig"))
local Config = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Config"))
local GunFeel = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("GunFeel"))
local u45 = {}
local u46 = {}
local u50 = setmetatable(
    {},
    {__mode = "k"}
)

local function cabin(a1) -- Line: 20; upvalues: u50 (val)
    local v1, v2, v3
    local v4 = u50[a1]

    if v4 ~= nil then
        return v4 or nil
    end

    local Chassis = a1:FindFirstChild("Chassis")

    if not Chassis then
        u50[a1] = false
        return nil
    end

    local v5 = Chassis.CFrame:Inverse()
    local v6 = (-1 / 0)
    local v7 = nil

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and j.Transparency < 1 and not j.Name:find("^Wheel") then
            if j.Name == "SteeringWheel" then
                v7 = j
            end

            v1 = v5 * j.CFrame
            v2 = j.Size / 2
            v3 = v1.Y + (math.abs(v1.RightVector.Y)) * v2.X
                + (math.abs(v1.UpVector.Y)) * v2.Y
                + (math.abs(v1.LookVector.Y)) * v2.Z

            if v6 < v3 and 12 < j.Size.X * j.Size.Z then
                v6 = v3
            end
        end
    end

    v4 = v6 > -100000 and {chassis = Chassis, roof = v6, wheel = v7} or false
    u50[a1] = v4

    return v4 or nil
end

local function headTop(a1) -- Line: 41
    local Handle, v1, v2
    local Head = a1:FindFirstChild("Head")

    if not Head then
        return nil
    end

    local v3 = Head.Size.Y / 2

    for i, j in a1:GetChildren() do
        Handle = j:IsA("Accessory") and j:FindFirstChild("Handle")

        if Handle and Handle:IsA("BasePart") and Handle.Transparency < 1 then
            v2 = Head.CFrame:ToObjectSpace(Handle.CFrame)
            v1 = Handle.Size / 2

            if Vector3.new(v2.X, 0, v2.Z).Magnitude < 1.2 then
                v3 = math.max(v3, v2.Y + (math.abs(v2.RightVector.Y)) * v1.X + (math.abs(v2.UpVector.Y)) * v1.Y + (math.abs(v2.LookVector.Y)) * v1.Z)
            end
        end
    end

    return (math.min(v3, Head.Size.Y / 2 + 0.9))
end

local function fitSeat(a1) -- Line: 56; upvalues: headTop (val), cabin (val)
    if a1.headTop == nil then
        a1.headTop = headTop(a1.hrp.Parent) or false
    end

    local hum = a1.hum and a1.hum.SeatPart
    local Parent = hum and hum.Parent
    local v1 = Parent and Parent:IsA("Model") and cabin(Parent)

    if v1 and v1.chassis.Parent then
        local CFrame = a1.hrp.CFrame
        local CFrame_2 = v1.chassis.CFrame
        local v2 = CFrame_2:PointToObjectSpace(hum.Position)
        a1.roofY = CFrame:PointToObjectSpace((CFrame_2:PointToWorldSpace((Vector3.new(v2.X, v1.roof, v2.Z))))).Y
            - 0.3
        a1.seatY = CFrame:PointToObjectSpace((hum.CFrame:PointToWorldSpace((Vector3.new(0, hum.Size.Y / 2, 0))))).Y

        if v1.wheel and v1.wheel.Parent and hum.Name == "DriverSeat" then
            v2 = CFrame:PointToObjectSpace(v1.wheel.Position)
            local v3 = CFrame:VectorToObjectSpace(CFrame_2.RightVector)
            local v4 = math.max(v1.wheel.Size.X, v1.wheel.Size.Y) * 0.42
            local v5 = v2 - v3 * v4
            local v6 = v2 + v3 * v4
            a1.wheelL = v5
            a1.wheelR = v6

            return
        end

        a1.wheelL = nil
        a1.wheelR = nil

        return
    end

    a1.roofY = nil
    a1.seatY = nil
    a1.wheelL = nil
    a1.wheelR = nil
end

for i, j in CollectionService:GetTagged(Rig.TAG) do
    if not u45[j] then
        u46[j] = true
    end
end

;(CollectionService:GetInstanceAddedSignal(Rig.TAG)):Connect(function(a1) -- Line: 76; upvalues: u45 (val), u46 (val)
    if not u45[a1] then
        u46[a1] = true
    end
end)

;(CollectionService:GetInstanceRemovedSignal(Rig.TAG)):Connect(function(a1) -- Line: 77; upvalues: u45 (val), u46 (val)
    u45[a1] = nil
    u46[a1] = nil
end)

local u89 = 0
RunService.PreSimulation:Connect(function(a1)
    -- Line: 83
    -- upvalues: u89 (ref), u46 (val), Rig (val), u45 (val), Config (val), fitSeat (val), GunFeel (val)
    local Handle, seated, seated_2, v1, v2, v3, v4
    u89 = u89 + a1

    if u89 > 0.25 then
        local v5
        u89 = 0

        for i in u46 do
            if i.Parent then
                v5 = Rig.bind(i)

                if v5 then
                    u45[i] = v5
                    u46[i] = nil
                end
            else
                u46[i] = nil
            end
        end
    end

    local CurrentCamera = workspace.CurrentCamera
    local Position = CurrentCamera and CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0)
    local v6 = nil
    local v7 = nil

    for j, k in u45, v6, v7 do
        if not k:alive() then
            u45[j] = nil

            if j.Parent then
                u46[j] = true
            end
        elseif (k.hrp.Position - Position).Magnitude < 420 then
            v1 = Config[j:GetAttribute("Weapon") or ""]
            v3 = if type(v1) ~= "table" then
                nil
            else
                if v1.kind ~= "gun" then nil else if v1.class ~= "pistol" then "rifle" else "pistol"
            k.hold = v3
            v1 = j:GetAttribute("RRState")
            v3 = false

            if k.hum ~= nil then
                v3 = k.hum.SeatPart ~= nil
            end

            k.seated = v3
            k.lookUp = j:GetAttribute("RRLookUp")
            seated = true

            if v1 == nil then
                seated = k.seated
            end

            k.down = seated

            if k.seated then
                fitSeat(k)
            elseif k.roofY then
                k.roofY = nil
                k.seatY = nil
                k.wheelL = nil
                k.wheelR = nil
            end

            v3 = GunFeel.additive(j)
            v4 = nil

            if v3 then
                v4 = {}

                for n, m in v3 do
                    v4[n] = n.Transform
                    n.Transform = n.Transform * m
                end
            end

            k:update()

            if v4 then
                for i5, i6 in v4 do
                    i5.Transform = i6
                end
            end

            seated_2 = k.seated and k.roofY ~= nil

            if seated_2 then
                k.legsHidden = seated_2 or nil
                v3 = if not seated_2 then 0 else 1

                for i7, i8 in {"LeftLowerLeg", "RightLowerLeg", "LeftFoot", "RightFoot"} do
                    v2 = j:FindFirstChild(i8)

                    if v2 then
                        v2.LocalTransparencyModifier = v3
                    end
                end

                for i9, i10 in j:GetChildren() do
                    if i10:IsA("Accessory") then
                        if i10.AccessoryType == Enum.AccessoryType.LeftShoe
                            or i10.AccessoryType == Enum.AccessoryType.RightShoe then
                            Handle = i10:FindFirstChild("Handle")

                            if Handle and Handle:IsA("BasePart") then
                                Handle.LocalTransparencyModifier = v3
                            end
                        end
                    end
                end
            elseif k.legsHidden then
                k.legsHidden = seated_2 or nil
                v3 = if not seated_2 then 0 else 1

                for i11, i12 in {"LeftLowerLeg", "RightLowerLeg", "LeftFoot", "RightFoot"} do
                    v2 = j:FindFirstChild(i12)

                    if v2 then
                        v2.LocalTransparencyModifier = v3
                    end
                end

                for i13, i14 in j:GetChildren() do
                    if i14:IsA("Accessory") then
                        if i14.AccessoryType == Enum.AccessoryType.LeftShoe
                            or i14.AccessoryType == Enum.AccessoryType.RightShoe then
                            Handle = i14:FindFirstChild("Handle")

                            if Handle and Handle:IsA("BasePart") then
                                Handle.LocalTransparencyModifier = v3
                            end
                        end
                    end
                end
            end

            v4 = v1 == "Hidden"

            if v4 ~= (k.hidden == true) then
                k.hidden = v4

                for i15, i16 in j:GetDescendants() do
                    if i16:IsA("BasePart") or i16:IsA("Decal") then
                        i16.LocalTransparencyModifier = if not v4 then 0 else 1
                    end
                end
            end
        end
    end
end)

;(workspace:GetAttributeChangedSignal("RRRigTune")):Connect(function()
    -- Line: 148
    -- upvalues: Rig (val), u45 (val), u46 (val)
    local v1, v2, v3
    local Attribute = workspace:GetAttribute("RRRigTune")

    if type(Attribute) ~= "string" then
        return
    end

    for i, j, k, n in Attribute:gmatch("(%w+)=([%-%d%.]+),([%-%d%.]+),([%-%d%.]+)") do
        v1 = tonumber(j)
        v2 = tonumber(k)
        v3 = tonumber(n)
        Rig.TUNE[i] = (Vector3.new(v1, v2, v3))
    end

    for m, i5 in Attribute:gmatch("([%u_]+)=([%-%d%.]+)") do
        if type(Rig[m]) == "number" then
            Rig[m] = (tonumber(i5))
        end
    end

    for i6 in u45 do
        u46[i6] = true
    end

    table.clear(u45)
end)