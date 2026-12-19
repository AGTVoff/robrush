-- Instance: Players.NebulaHub_041.PlayerScripts.FallClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.FallClient
-- Decompile time: 1.67 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u20 = ReplicatedStorage:WaitForChild("RobRushCharacter")
local u26 = u20:WaitForChild("FallEvent", 60)

if not u26 then
    return
end

local function speedFor(a1) -- Line: 14
    return (math.sqrt(2 * workspace.Gravity * a1))
end

local HumanoidStateType = Enum.HumanoidStateType
local u29 = {falling = false}

local function reset(a1) -- Line: 18; upvalues: u29 (ref)
    u29.falling = false
    u29.topY = a1
end

LocalPlayer.CharacterAdded:Connect(function() -- Line: 20; upvalues: u29 (ref)
    u29 = {falling = false}
end)

RunService.Heartbeat:Connect(function()
    -- Line: 22
    -- upvalues: LocalPlayer (val), HumanoidStateType (val), u29 (ref), u20 (val), u26 (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if Humanoid and HumanoidRootPart then
        local Y = HumanoidRootPart.Position.Y
        local State = Humanoid:GetState()
        local Attribute = Character:GetAttribute("RRState")

        if not (Humanoid.Health <= 0)
            and not Humanoid.SeatPart
            and not HumanoidRootPart.Anchored
            and Attribute ~= "Dead"
            and Attribute ~= "Hidden"
            and Attribute ~= "Arrested"
            and State ~= HumanoidStateType.Swimming
            and State ~= HumanoidStateType.Seated
            and State ~= HumanoidStateType.Climbing then
            local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
            local Y_2 = AssemblyLinearVelocity.Y

            if not u29.falling then
                if not (Y_2 < -25) then
                    if Y_2 > 1 and u29.topY then
                        u29.topY = math.max(u29.topY, Y)
                        return
                    end

                    u29.topY = Y

                    return
                end

                u29.falling = true
                u29.minVy = Y_2
                u29.v0 = -Y_2
                u29.t0 = os.clock()
                u29.topY = math.max(u29.topY or Y, Y)
                u29.travel = AssemblyLinearVelocity

                return
            end

            if Y_2 < u29.minVy then
                u29.minVy = Y_2
            end

            if Y_2 < -8 then
                u29.travel = AssemblyLinearVelocity
                return
            end

            u29.falling = false
            local v1 = math.max(0, (u29.topY or Y) - Y)
            local v2 = math.min(-u29.minVy, (math.sqrt(u29.v0 * u29.v0 + 2 * workspace.Gravity * v1)) + 12)
            u29.topY = Y
            local Attribute_2 = u20:GetAttribute("FallSafeDrop")

            if v2 <= math.sqrt(2 * workspace.Gravity * (Attribute_2 or 22)) then
                return
            end

            if os.clock() - u29.t0 < 0.12 and v1 < 8 then
                return
            end

            if (Humanoid:GetState()) ~= HumanoidStateType.Swimming
                and Humanoid.FloorMaterial ~= Enum.Material.Water then
                u26:FireServer(v2, u29.travel)
                return
            end

            return
        end

        u29.falling = false
        u29.topY = Y
    end
end)