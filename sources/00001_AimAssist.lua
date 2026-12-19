-- Instance: ReplicatedStorage.RobRushWeapons.AimAssist
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushWeapons.AimAssist
-- Decompile time: 14.88 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local u359 = {}
local UserInputService = game:GetService("UserInputService")
local u361 = {{25, 1}, {35, 1.1}, {50, 1.2}, {100, 1.65}}
local u362 = Vector2.new(6.696428571428571, 4.910714285714286)
local u363 = Vector2.new(3.571428571428571, 4.017857142857142)
local u364 = {
    pistol = {stick = 0.2, nodes = {{3, 25, 1}, {5, 12, 5}, {25, 5, 2}, {40, 1, 1}, {50, 0, 0}}},
    lbr44 = {stick = 0.25, nodes = {{3, 35, 1}, {5, 18, 9}, {25, 5, 2}, {35, 2, 1}, {40, 0, 0}}},
    smg = {stick = 0.05, nodes = {{3, 30, 0.5}, {5, 12, 5}, {25, 4, 2}, {50, 3, 1}, {60, 0, 0}}},
    rifle = {stick = 0.1, nodes = {{3, 20, 1}, {5, 10, 5}, {25, 7, 4}, {50, 5, 2}, {100, 1, 0.5}}},
    shotgun = {stick = 0.3, nodes = {{3, 30, 1}, {5, 25, 4}, {10, 15, 2}, {25, 5, 1}, {30, 0, 0}}},
    default = {stick = 0.1, nodes = {{0, 18, 12}, {15, 18, 12}, {50, 12, 8}, {200, 0, 0}}},
}
local u365 = {}
local v1 = {
    smg = {"jp7m1", "jp7m2", "jp7m3", "cb45m1", "cb45m2", "cb45m3", "pdw90m1"},
    pistol = {"dp9m1", "dp9m2"},
    rifle = {
        "kl545m1",
        "kl545m2",
        "kl545m3",
        "rc556m1",
        "rc556m2",
        "rc556m3",
        "starhm1",
        "starhm2",
        "starhm3",
        "srreaperm1",
        "srreaperm2",
        "srreaperm3",
    },
    shotgun = {"harris500m1", "harris500m2", "harris500m3"},
    lbr44 = {"lbr44m1", "lbr44m2"},
    default = {
        "pdw90m2",
        "pdw90m3",
        "apscalarm1",
        "apscalarm2",
        "apscalarm3",
        "ordr12m1",
        "ordr12m2",
        "ordr12m3",
        "tag12km1",
        "tag12km2",
        "tag12km3",
        "drm14m1",
        "drm14m2",
        "drm14m3",
        "mc10m1",
        "mc10m2",
        "mc10m3",
        "vulture50m1",
        "vulture50m2",
        "lmgm2",
    },
}
local v2 = nil
local v3 = nil

for i, j in v1, v2, v3 do
    for k, n in j do
        u365[n] = u364[i]
    end
end

for m, i5 in u364 do
    i5.max = i5.nodes[#i5.nodes][1]
end

v1 = {
    pistol = {0.2, 0.3, 50},
    lbr44 = {0.2, 0.3, 40},
    smg = {0.2, 0.5, 60},
    rifle = {0.2, 0.5, 100},
    shotgun = {0.2, 0.3, 30},
    default = {0.3, 0.2, 200},
}

for i6, i7 in u364 do
    i7.auto = v1[i6]
end

local function profileFor(a1, a2) -- Line: 76; upvalues: u365 (val), u364 (val)
    local v1 = u365[string.lower((string.gsub(a1, "_", "")))]

    if v1 then
        return v1
    end

    return u364[a2 and a2.class or ""] or u364.default
end

local function lerpNodes(a1, a2) -- Line: 81
    local v1, v2, v3

    if a2 <= a1[1][1] then
        return a1[1][2], a1[1][3]
    end

    local v4 = #a1

    for i = 2, v4 do
        v1 = a1[i - 1]
        v2 = a1[i]

        if a2 <= v2[1] then
            v3 = (a2 - v1[1]) / (v2[1] - v1[1])
            return v1[2] + (v2[2] - v1[2]) * v3, (v1[3] or 0) + ((v2[3] or 0) - (v1[3] or 0)) * v3
        end
    end

    v4 = a1[#a1]

    return v4[2], v4[3] or 0
end

local LocalPlayer = Players.LocalPlayer
local u287 = nil

pcall(function() -- Line: 96; upvalues: u287 (ref), ReplicatedStorage (val)
    u287 = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Roles"))
end)

local function roleOf(a1) -- Line: 97; upvalues: u287 (ref)
    if u287 and u287.of then
        local success, err = pcall(u287.of, a1)

        if success then
            return err
        end
    end

    return a1:GetAttribute("RRRole")
end

local function strength() -- Line: 104; upvalues: LocalPlayer (val), UserInputService (val)
    if LocalPlayer:GetAttribute("RRAimAssistOff") == true
        or workspace:GetAttribute("RRNeutralZone") == true then
        return 0
    end

    local Attribute = workspace:GetAttribute("RRAimAssist")

    if typeof(Attribute) == "number" then
        return (math.clamp(Attribute, 0, 1))
    end

    local success, err = pcall(function() -- Line: 109; upvalues: UserInputService (upval)
        return UserInputService.PreferredInput == Enum.PreferredInput.Touch
    end)

    if success and err then
        return 1
    end

    return 1
end

local function yawPitch(a1) -- Line: 112
    return (math.atan2(-a1.X, -a1.Z)), (math.asin((math.clamp(a1.Y, -1, 1))))
end

local function wrap(a1) -- Line: 113
    return (a1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
end

local u298 = RaycastParams.new()
u298.FilterType = Enum.RaycastFilterType.Exclude

local function aimPoint(a1) -- Line: 117
    return a1.Position + Vector3.new(0, 0.6000000238418579, 0)
end

local function clear(a1, a2, a3, a4) -- Line: 118; upvalues: u298 (val)
    u298.FilterDescendantsInstances = {a2, workspace.CurrentCamera}
    local v1 = a4.Position + Vector3.new(0, 0.6000000238418579, 0)
    local v2 = workspace:Raycast(a1, v1 - a1, u298)
    local v3 = true

    if v2 ~= nil then
        v3 = v2.Instance:IsDescendantOf(a3)
    end

    return v3
end

local function alive(a1) -- Line: 124
    local Humanoid = a1 and a1:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = a1 and a1:FindFirstChild("HumanoidRootPart")

    if Humanoid
        and HumanoidRootPart
        and a1.Parent
        and 0 < Humanoid.Health
        and a1:GetAttribute("RRState") ~= "Dead" then
        return HumanoidRootPart
    end

    return nil
end

local function enemy(a1, a2) -- Line: 133; upvalues: LocalPlayer (val), u287 (ref)
    local Attribute_2

    if a1 == LocalPlayer then
        return false
    end

    local Attribute = LocalPlayer:GetAttribute("RRParty")

    if Attribute ~= nil and Attribute == a1:GetAttribute("RRParty") then
        return false
    end

    if a2 ~= "Police" then
        return true
    end

    if not u287 or not u287.of then
        Attribute_2 = a1:GetAttribute("RRRole")
    else
        local success, err = pcall(u287.of, a1)
        Attribute_2 = if not success then a1:GetAttribute("RRRole") else err
    end

    return Attribute_2 == "Criminal"
end

local u304 = nil
local u305 = 0
local u306 = 0
u359.target = nil

function u359.reset() -- Line: 142; upvalues: u304 (ref), u359 (val)
    u304 = nil
    u359.target = nil
end

function u359.step(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 147
    -- upvalues: strength (val), u306 (ref), u359 (val), u365 (val), u364 (val), LocalPlayer (val), u287 (ref)
    -- upvalues: lerpNodes (val), u361 (val), u362 (val), clear (val), Players (val), CollectionService (val)
    -- upvalues: u304 (ref), u305 (ref)
    local v1 = strength()
    local HumanoidRootPart = a3:FindFirstChild("HumanoidRootPart")
    local v2 = os.clock()

    if not (v1 <= 0) and HumanoidRootPart and not (v2 < u306) then
        local Attribute, Attribute_2, default, err_2, success_2, v3, v4, v5, v6
        local v7 = u365[string.lower((string.gsub(a4, "_", "")))]

        if not v7 then
            default = u364[a5 and a5.class or ""]

            if not default then
                default = u364.default
            end
        else
            default = v7
        end

        local CFrame = a2.CFrame
        local Position = CFrame.Position
        local v8 = LocalPlayer

        if not u287 or not u287.of then
            v3 = v8:GetAttribute("RRRole")
        else
            local success, err = pcall(u287.of, v8)
            v3 = if not success then v8:GetAttribute("RRRole") else err
        end

        local u539 = nil
        local u544 = nil
        local u549 = (1 / 0)

        local function consider(a1)
            -- Line: 162
            -- upvalues: HumanoidRootPart (val), default (val), u549 (ref), CFrame (val), lerpNodes (upval)
            -- upvalues: u361 (upval), u362 (upval), clear (upval), Position (val), a3 (val), u539 (ref), u544 (ref)
            local v1
            local Humanoid = a1 and a1:FindFirstChildOfClass("Humanoid")
            local HumanoidRootPart_2 = a1 and a1:FindFirstChild("HumanoidRootPart")

            if not (if not Humanoid then
                nil
            else
                if not HumanoidRootPart_2 then
                    nil
                else
                    if not a1.Parent then
                        nil
                    else
                        if not (0 < Humanoid.Health) then
                            nil
                        else
                            if a1:GetAttribute("RRState") == "Dead" then nil else HumanoidRootPart_2) then
                return
            end

            local v2 = (v1.Position - HumanoidRootPart.Position).Magnitude * 0.28

            if v2 >= 1.25 and v2 <= default.max and v2 < u549 then
                local v3 = CFrame:PointToObjectSpace(v1.Position)
                local v4 = lerpNodes(u361, v2)

                if v3.Z < 0
                    and (math.abs(v3.X)) <= u362.X * v4
                    and (math.abs(v3.Y)) <= u362.Y * v4
                    and clear(Position, a3, a1, v1) then
                    u539 = a1
                    u544 = v1
                    u549 = v2
                end
            end
        end

        for i, j in Players:GetPlayers() do
            if j ~= LocalPlayer then
                Attribute = LocalPlayer:GetAttribute("RRParty")

                if Attribute == nil then
                    if v3 ~= "Police" then
                        v6 = true
                    else
                        if not u287 or not u287.of then
                            Attribute_2 = j:GetAttribute("RRRole")
                        else
                            success_2, err_2 = pcall(u287.of, j)
                            Attribute_2 = if not success_2 then j:GetAttribute("RRRole") else err_2
                        end

                        v6 = Attribute_2 == "Criminal"
                    end
                elseif Attribute == j:GetAttribute("RRParty") then
                    v6 = false
                elseif v3 ~= "Police" then
                    v6 = true
                else
                    if not u287 or not u287.of then
                        Attribute_2 = j:GetAttribute("RRRole")
                    else
                        success_2, err_2 = pcall(u287.of, j)
                        Attribute_2 = if not success_2 then j:GetAttribute("RRRole") else err_2
                    end

                    v6 = Attribute_2 == "Criminal"
                end
            else
                v6 = false
            end

            if v6 then
                consider(j.Character)
            end
        end

        for k, n in CollectionService:GetTagged("RRAimAssistTarget") do
            if n ~= a3 then
                consider(n)
            end
        end

        if u539 then
            v4 = v2 + default.stick
            u304 = u539
            u305 = v4
        elseif u304 then
            if not (v2 <= u305) then
                v4 = nil
            else
                v5 = u304
                local v9 = v5 and v5:FindFirstChildOfClass("Humanoid")
                v3 = v5 and v5:FindFirstChild("HumanoidRootPart")
                v4 = (if not v9 then
                    nil
                else
                    if not v3 then
                        nil
                    else
                        if not v5.Parent then
                            nil
                        else
                            if not (0 < v9.Health) then
                                nil
                            else
                                if v5:GetAttribute("RRState") == "Dead" then nil else v3)
                    or nil
            end

            u544 = v4

            if not u544 then
                u304 = nil
            else
                u549 = (u544.Position - HumanoidRootPart.Position).Magnitude * 0.28
            end
        end

        u359.target = u304

        if u304 and u544 then
            local LookVector = CFrame.LookVector
            v4 = math.atan2(-LookVector.X, -LookVector.Z)
            v5 = math.asin((math.clamp(LookVector.Y, -1, 1)))
            local Unit = (u544.Position + Vector3.new(0, 0.6000000238418579, 0) - Position).Unit
            local v10 = math.atan2(-Unit.X, -Unit.Z)
            v6 = math.asin((math.clamp(Unit.Y, -1, 1)))
            local v11 = math.deg((v10 - v4 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
            v6 = math.deg(v6 - v5)
            local v12 = math.sqrt(v11 * v11 + v6 * v6)

            if v12 > 1 then
                v11 = v11 / v12
                v6 = v6 / v12
            end

            v10 = math.sqrt(a6 * a6 + a7 * a7)

            if v10 > 0.001 and v12 > 0.0001 then
                v5 = math.sqrt(v11 * v11 + v6 * v6)
                v4 = (a6 * v11 + a7 * v6) / (v10 * v5)
                v5 = a8 and 0.42261826174069944 <= -a7 / v10

                if v4 < -0.1736481776669303 and not v5 then
                    u306 = v2 + 0.25
                    u359.reset()

                    return 0, 0
                end
            end

            local v13, v14 = lerpNodes(default.nodes, u549)

            return (math.rad(v11 * (math.min(1, v13 * v1 * a1)))),
                (math.rad(v6 * (math.min(1, v14 * v1 * a1))))
        end

        return 0, 0
    end

    u359.reset()

    return 0, 0
end

local u314 = {timer = 0, firing = false, tap = 0}
u359.autoTarget = nil

function u359.autoReset() -- Line: 229; upvalues: u314 (val), u359 (val)
    u314.timer = 0
    u314.firing = false
    u314.tap = 0
    u359.autoTarget = nil
end

local function clearTo(a1, a2, a3, a4) -- Line: 233; upvalues: u298 (val)
    u298.FilterDescendantsInstances = {a2, workspace.CurrentCamera}
    local v1 = workspace:Raycast(a1, a4 - a1, u298)
    local v2 = true

    if v1 ~= nil then
        v2 = v1.Instance:IsDescendantOf(a3)
    end

    return v2
end

local function autoTarget(a1, a2, a3)
    -- Line: 238
    -- upvalues: LocalPlayer (val), u287 (ref), lerpNodes (val), u361 (val), u363 (val), clear (val), clearTo (val)
    -- upvalues: Players (val), CollectionService (val)
    local Attribute, Attribute_2, err_2, success_2, v1, v2
    local HumanoidRootPart = a2:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return nil
    end

    local CFrame = a1.CFrame
    local Position = CFrame.Position
    local v3 = LocalPlayer

    if not u287 or not u287.of then
        v2 = v3:GetAttribute("RRRole")
    else
        local success, err = pcall(u287.of, v3)
        v2 = if not success then v3:GetAttribute("RRRole") else err
    end

    local u137 = nil
    local u28 = (1 / 0)

    local function consider(a1)
        -- Line: 245
        -- upvalues: HumanoidRootPart (val), a3 (val), u28 (ref), CFrame (val), lerpNodes (upval), u361 (upval)
        -- upvalues: u363 (upval), clear (upval), Position (val), a2 (val), clearTo (upval), u137 (ref)
        local v1
        local Humanoid = a1 and a1:FindFirstChildOfClass("Humanoid")
        local HumanoidRootPart_2 = a1 and a1:FindFirstChild("HumanoidRootPart")

        if not (if not Humanoid then
            nil
        else
            if not HumanoidRootPart_2 then
                nil
            else
                if not a1.Parent then
                    nil
                else
                    if not (0 < Humanoid.Health) then
                        nil
                    else
                        if a1:GetAttribute("RRState") == "Dead" then nil else HumanoidRootPart_2) then
            return
        end

        local v2 = (v1.Position - HumanoidRootPart.Position).Magnitude * 0.28

        if v2 >= 1.25 and v2 <= a3[3] and v2 < u28 then
            local v3 = CFrame:PointToObjectSpace(v1.Position)
            local v4 = lerpNodes(u361, v2)

            if v3.Z < 0
                and (math.abs(v3.X)) <= u363.X * v4
                and (math.abs(v3.Y)) <= u363.Y * v4 then
                local Head = a1:FindFirstChild("Head")

                if clear(Position, a2, a1, v1)
                    or Head ~= nil and clearTo(Position, a2, a1, Head.Position) then
                    u137 = a1
                    u28 = v2
                end
            end
        end
    end

    for i, j in Players:GetPlayers() do
        if j ~= LocalPlayer then
            Attribute = LocalPlayer:GetAttribute("RRParty")

            if Attribute == nil then
                if v2 ~= "Police" then
                    v1 = true
                else
                    if not u287 or not u287.of then
                        Attribute_2 = j:GetAttribute("RRRole")
                    else
                        success_2, err_2 = pcall(u287.of, j)
                        Attribute_2 = if not success_2 then j:GetAttribute("RRRole") else err_2
                    end

                    v1 = Attribute_2 == "Criminal"
                end
            elseif Attribute == j:GetAttribute("RRParty") then
                v1 = false
            elseif v2 ~= "Police" then
                v1 = true
            else
                if not u287 or not u287.of then
                    Attribute_2 = j:GetAttribute("RRRole")
                else
                    success_2, err_2 = pcall(u287.of, j)
                    Attribute_2 = if not success_2 then j:GetAttribute("RRRole") else err_2
                end

                v1 = Attribute_2 == "Criminal"
            end
        else
            v1 = false
        end

        if v1 then
            consider(j.Character)
        end
    end

    for k, n in CollectionService:GetTagged("RRAimAssistTarget") do
        if n ~= a2 then
            consider(n)
        end
    end

    return u137
end

function u359.autoFire(a1, a2, a3, a4, a5)
    -- Line: 269
    -- upvalues: u365 (val), u364 (val), LocalPlayer (val), u359 (val), autoTarget (val), u314 (val)
    local v1 = u365[string.lower((string.gsub(a4, "_", "")))]
    local auto = (if not v1 then u364[a5 and a5.class or ""] or u364.default else v1).auto

    if auto
        and LocalPlayer:GetAttribute("RRAutoFireOff") ~= true
        and workspace:GetAttribute("RRAutoFire") ~= false
        and workspace:GetAttribute("RRNeutralZone") ~= true then
        local cd
        local v2 = autoTarget(a2, a3, auto)
        u359.autoTarget = v2
        local v3 = v2 ~= nil

        if u314.firing and 0 < u314.timer and not v3 then
            u314.timer = 0
            u314.firing = false
        end

        if not u314.firing and 0 < u314.timer and v3 then
            u314.timer = 0
            u314.firing = true
        end

        if 0 < u314.timer then
            u314.timer = u314.timer - a1
        elseif u314.firing ~= v3 then
            local v4 = v3 and auto[1] or auto[2]
            u314.timer = v4
            u314.firing = v3
        end

        if u314.firing and u314.timer <= 0 then
            if a5.mode == "auto" then
                return true, false
            end

            u314.tap = u314.tap - a1

            if 0 < u314.tap then
                return false, false
            end

            cd = a5.rr and a5.rr.cd or 60 / math.max(1, a5.rpm or 300)
            u314.tap = cd

            return false, true
        end

        if not u314.firing and 0 < u314.timer then
            if a5.mode == "auto" then
                return true, false
            end

            u314.tap = u314.tap - a1

            if 0 < u314.tap then
                return false, false
            end

            cd = a5.rr and a5.rr.cd or 60 / math.max(1, a5.rpm or 300)
            u314.tap = cd

            return false, true
        end

        u314.tap = 0

        return false, false
    end

    u359.autoReset()

    return false, false
end

return u359