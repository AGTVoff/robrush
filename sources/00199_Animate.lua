-- Instance: StarterPlayer.StarterCharacterScripts.Animate
-- Class: LocalScript
-- Script path: game:GetService("StarterPlayer").StarterCharacterScripts.Animate
-- Decompile time: 129.12 ms

local __real_registers = {}
local u5634, u566, u5667, u5700, u5740, u5777, u5811, u5973, u5992, u6015, u6051, u6065, u6076, u6084, u6089, u7098,
    u7123, u7171, u7186, u7200, u7213, u7223, u7230, u7709, u7729, u7738, u7746, u7753, u7759, u7764, u7768, u7782,
    u7961, u7965, v3
local RunService = game:GetService("RunService")
__real_registers[52] = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Parent = script.Parent
local Humanoid = Parent:WaitForChild("Humanoid")
local HumanoidRootPart = Parent:WaitForChild("HumanoidRootPart")
local Animator = Humanoid:WaitForChild("Animator")
local AnimationIds = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("AnimationIds"))
local Rig = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Rig"))
__real_registers[53] = Rig.WORLD
local u7941 = {}
u7941.walk = 6 * __real_registers[53]
u7941.jog = 13 * __real_registers[53]
u7941.sprint = 21 * __real_registers[53]
u7941.crouch = 6 * __real_registers[53]
local u7944 = {"F", "FR", "R", "BR", "B", "BL", "L", "FL"}
local u7949 = {0, 0.19, 0.344, 0.5, 0.622, 0.733, 0.833, 0.911, 0.956, 0.978, 0.989, 1}
local u7954 = (#u7949 - 1) * 0.05
Humanoid.AutoRotate = false
local AnimationPriority = Enum.AnimationPriority

local function v55(a1, a2, a3) -- Line: 40
    if a1 and not a1.IsPlaying then
        a1:Play(a2 or 0.2, a3 or 1)
    end
end

local function v56(a1, a2) -- Line: 41
    if a1 and a1.IsPlaying then
        a1:Stop(a2 or 0.2)
    end
end

local function v57(a1, a2, a3) -- Line: 42; upvalues: AnimationIds (val), Animator (val)
    local v1 = AnimationIds[a1]

    if not v1 then
        warn("[RobRush] missing animation id: " .. a1)
        return nil
    end

    local Animation = Instance.new("Animation")
    Animation.AnimationId = "rbxassetid://" .. tostring(v1)
    v1 = Animator:LoadAnimation(Animation)
    v1.Priority = a2
    v1.Looped = a3

    return v1
end

do
    __real_registers[54] = AnimationPriority.Movement
    __real_registers[55] = AnimationIds.Man_City_Idle

    if __real_registers[55] then
        v3 = Instance.new("Animation")
        v3.AnimationId = "rbxassetid://" .. tostring(__real_registers[55])
        __real_registers[55] = Animator:LoadAnimation(v3)
        __real_registers[55].Priority = __real_registers[54]
        __real_registers[55].Looped = true
        u7961 = __real_registers[55]
    else
        warn("[RobRush] missing animation id: Man_City_Idle")

        u7961 = nil
    end

    __real_registers[55] = AnimationPriority.Movement
    v3 = AnimationIds.Man_City_Crouch_Idle

    if v3 then
        __real_registers[3] = Instance.new("Animation")
        __real_registers[3].AnimationId = "rbxassetid://" .. tostring(v3)
        v3 = Animator:LoadAnimation(__real_registers[3])
        v3.Priority = __real_registers[55]
        v3.Looped = true
        u7965 = v3
    else
        warn("[RobRush] missing animation id: Man_City_Crouch_Idle")

        u7965 = nil
    end
end

local u7690 = {walk = {}, jog = {}, crouch = {}}
__real_registers[3] = nil

do
    __real_registers[56] = nil

    for i, j in u7944, __real_registers[3], __real_registers[56] do
        __real_registers[5] = u7690.walk
        __real_registers[7] = "Man_City_Walk_" .. j
        __real_registers[8] = AnimationPriority.Movement
        __real_registers[9] = AnimationIds[__real_registers[7]]

        if __real_registers[9] then
            __real_registers[10] = Instance.new("Animation")
            __real_registers[10].AnimationId = "rbxassetid://" .. tostring(__real_registers[9])
            __real_registers[9] = Animator:LoadAnimation(__real_registers[10])
            __real_registers[9].Priority = __real_registers[8]
            __real_registers[9].Looped = true
            __real_registers[6] = __real_registers[9]
        else
            warn("[RobRush] missing animation id: " .. __real_registers[7])

            __real_registers[6] = nil
        end

        __real_registers[5][j] = __real_registers[6]
        __real_registers[5] = u7690.jog
        __real_registers[7] = "Man_City_Jog_" .. j
        __real_registers[8] = AnimationPriority.Movement
        __real_registers[9] = AnimationIds[__real_registers[7]]

        if __real_registers[9] then
            __real_registers[10] = Instance.new("Animation")
            __real_registers[10].AnimationId = "rbxassetid://" .. tostring(__real_registers[9])
            __real_registers[9] = Animator:LoadAnimation(__real_registers[10])
            __real_registers[9].Priority = __real_registers[8]
            __real_registers[9].Looped = true
            __real_registers[6] = __real_registers[9]
        else
            warn("[RobRush] missing animation id: " .. __real_registers[7])

            __real_registers[6] = nil
        end

        __real_registers[5][j] = __real_registers[6]
        __real_registers[5] = u7690.crouch
        __real_registers[7] = "Man_City_Crouch_Walk_" .. j
        __real_registers[8] = AnimationPriority.Movement
        __real_registers[9] = AnimationIds[__real_registers[7]]

        if __real_registers[9] then
            __real_registers[10] = Instance.new("Animation")
            __real_registers[10].AnimationId = "rbxassetid://" .. tostring(__real_registers[9])
            __real_registers[9] = Animator:LoadAnimation(__real_registers[10])
            __real_registers[9].Priority = __real_registers[8]
            __real_registers[9].Looped = true
            __real_registers[6] = __real_registers[9]
        else
            warn("[RobRush] missing animation id: " .. __real_registers[7])

            __real_registers[6] = nil
        end

        __real_registers[5][j] = __real_registers[6]
    end

    v3 = {}
    __real_registers[56] = AnimationPriority.Movement
    __real_registers[57] = AnimationIds.City_Sprint

    if __real_registers[57] then
        __real_registers[4] = Instance.new("Animation")
        __real_registers[4].AnimationId = "rbxassetid://" .. tostring(__real_registers[57])
        __real_registers[57] = Animator:LoadAnimation(__real_registers[4])
        __real_registers[57].Priority = __real_registers[56]
        __real_registers[57].Looped = true
        __real_registers[3] = __real_registers[57]
    else
        warn("[RobRush] missing animation id: City_Sprint")

        __real_registers[3] = nil
    end

    v3.F = __real_registers[3]
    u7690.sprint = v3

    if AnimationIds.Rifle_Sprint_F then
        v3 = u7690.sprint
        __real_registers[56] = AnimationPriority.Movement
        __real_registers[57] = AnimationIds.Rifle_Sprint_F

        if __real_registers[57] then
            __real_registers[4] = Instance.new("Animation")
            __real_registers[4].AnimationId = "rbxassetid://" .. tostring(__real_registers[57])
            __real_registers[57] = Animator:LoadAnimation(__real_registers[4])
            __real_registers[57].Priority = __real_registers[56]
            __real_registers[57].Looped = true
            __real_registers[3] = __real_registers[57]
        else
            warn("[RobRush] missing animation id: Rifle_Sprint_F")

            __real_registers[3] = nil
        end

        v3.R = __real_registers[3]
    end

    if AnimationIds.Pistol_Sprint_F then
        v3 = u7690.sprint
        __real_registers[56] = AnimationPriority.Movement
        __real_registers[57] = AnimationIds.Pistol_Sprint_F

        if __real_registers[57] then
            __real_registers[4] = Instance.new("Animation")
            __real_registers[4].AnimationId = "rbxassetid://" .. tostring(__real_registers[57])
            __real_registers[57] = Animator:LoadAnimation(__real_registers[4])
            __real_registers[57].Priority = __real_registers[56]
            __real_registers[57].Looped = true
            __real_registers[3] = __real_registers[57]
        else
            warn("[RobRush] missing animation id: Pistol_Sprint_F")

            __real_registers[3] = nil
        end

        v3.P = __real_registers[3]
    end

    if not AnimationIds.Man_Bag_Two_Hand_Idle then
        u7709 = nil
    else
        __real_registers[3] = AnimationPriority.Movement
        __real_registers[56] = AnimationIds.Man_Bag_Two_Hand_Idle

        if __real_registers[56] then
            __real_registers[57] = Instance.new("Animation")
            __real_registers[57].AnimationId = "rbxassetid://" .. tostring(__real_registers[56])
            __real_registers[56] = Animator:LoadAnimation(__real_registers[57])
            __real_registers[56].Priority = __real_registers[3]
            __real_registers[56].Looped = true
            u7709 = __real_registers[56]
        else
            warn("[RobRush] missing animation id: Man_Bag_Two_Hand_Idle")

            u7709 = nil
        end

        if not u7709 then
            u7709 = nil
        end
    end

    if not AnimationIds.Man_Bag_Two_Hand_Lifting_a_load then
        u566 = nil
    else
        __real_registers[56] = AnimationPriority.Action2
        __real_registers[57] = AnimationIds.Man_Bag_Two_Hand_Lifting_a_load

        if __real_registers[57] then
            __real_registers[4] = Instance.new("Animation")
            __real_registers[4].AnimationId = "rbxassetid://" .. tostring(__real_registers[57])
            __real_registers[57] = Animator:LoadAnimation(__real_registers[4])
            __real_registers[57].Priority = __real_registers[56]
            __real_registers[57].Looped = false
            u566 = __real_registers[57]
        else
            warn("[RobRush] missing animation id: Man_Bag_Two_Hand_Lifting_a_load")

            u566 = nil
        end

        if not u566 then
            u566 = nil
        end
    end

    if u7709 then
        local v62, v63
        __real_registers[56] = {}
        __real_registers[57] = {}
        __real_registers[4] = true
        __real_registers[6] = nil
        __real_registers[7] = nil

        for k, n in u7944, __real_registers[6], __real_registers[7] do
            if not AnimationIds["Man_Bag_Two_Hand_Jog_" .. n] then
                __real_registers[10] = nil
            else
                __real_registers[11] = "Man_Bag_Two_Hand_Jog_" .. n
                __real_registers[12] = AnimationPriority.Movement
                v62 = AnimationIds[__real_registers[11]]

                if v62 then
                    v63 = Instance.new("Animation")
                    v63.AnimationId = "rbxassetid://" .. tostring(v62)
                    v62 = Animator:LoadAnimation(v63)
                    v62.Priority = __real_registers[12]
                    v62.Looped = true
                    __real_registers[10] = v62
                else
                    warn("[RobRush] missing animation id: " .. __real_registers[11])

                    __real_registers[10] = nil
                end

                if not __real_registers[10] then
                    __real_registers[10] = nil
                end
            end

            __real_registers[56][n] = __real_registers[10]

            if not AnimationIds["Man_Bag_Two_Hand_Walk_" .. n] then
                __real_registers[10] = nil
            else
                __real_registers[11] = "Man_Bag_Two_Hand_Walk_" .. n
                __real_registers[12] = AnimationPriority.Movement
                v62 = AnimationIds[__real_registers[11]]

                if v62 then
                    v63 = Instance.new("Animation")
                    v63.AnimationId = "rbxassetid://" .. tostring(v62)
                    v62 = Animator:LoadAnimation(v63)
                    v62.Priority = __real_registers[12]
                    v62.Looped = true
                    __real_registers[10] = v62
                else
                    warn("[RobRush] missing animation id: " .. __real_registers[11])

                    __real_registers[10] = nil
                end

                if not __real_registers[10] then
                    __real_registers[10] = nil
                end
            end

            __real_registers[57][n] = __real_registers[10]

            if not __real_registers[56][n] or not __real_registers[57][n] then
                __real_registers[4] = false
            end
        end

        if __real_registers[4] then
            u7690.cargo = __real_registers[56]
            u7690.cargowalk = __real_registers[57]
        end
    end

    u7941.cargo = u7941.jog * 3.3 / 4.25
    u7941.cargowalk = math.min(u7941.walk, u7941.cargo)

    ;(Parent:GetAttributeChangedSignal("RRCargo")):Connect(function() -- Line: 84; upvalues: Parent (val), u566 (val)
        if Parent:GetAttribute("RRCargo") then
            if not u566 then
                return
            end

            u566:Play(0.1, 1, 1)

            return
        end

        if u566 and u566.IsPlaying then
            u566:Stop(0.15)
        end
    end)

    __real_registers[57] = Rig.CLIP_SPEED
    __real_registers[4] = {
        walk = {
            T = 1.3333,
            off = {
                F = 0.287,
                FR = 0.287,
                R = 0.294,
                FL = 0.294,
                BR = 0.688,
                B = 0.688,
                BL = 0.688,
                L = 0.669,
            },
            v = {
                F = __real_registers[57].Walk,
                FR = __real_registers[57].Walk,
                R = __real_registers[57].Walk,
                FL = __real_registers[57].Walk,
                BR = __real_registers[57].Walk,
                B = __real_registers[57].Walk,
                BL = __real_registers[57].Walk,
                L = __real_registers[57].Walk,
            },
        },
        jog = {
            T = 0.7833,
            off = {
                F = 0.032,
                FR = 0.032,
                R = 0.032,
                FL = 0.032,
                BR = 0.936,
                B = 0.936,
                BL = 0.936,
                L = 0.957,
            },
            v = {
                F = __real_registers[57].Jog,
                FR = __real_registers[57].Jog,
                R = __real_registers[57].Jog,
                FL = __real_registers[57].Jog,
                BR = __real_registers[57].JogB,
                B = __real_registers[57].JogB,
                BL = __real_registers[57].JogB,
                L = __real_registers[57].JogL,
            },
        },
    }
    __real_registers[5] = {T = 0.5833, off = {F = 0.043}}
    __real_registers[6] = {F = __real_registers[57].Sprint}
end

__real_registers[5].v = __real_registers[6]
__real_registers[4].sprint = __real_registers[5]
local u7719 = {F = 1}
__real_registers[4] = AnimationPriority.Action
__real_registers[5] = AnimationIds.Man_City_Turn_L

if __real_registers[5] then
    __real_registers[6] = Instance.new("Animation")
    __real_registers[6].AnimationId = "rbxassetid://" .. tostring(__real_registers[5])
    __real_registers[5] = Animator:LoadAnimation(__real_registers[6])
    __real_registers[5].Priority = __real_registers[4]
    __real_registers[5].Looped = false
    u7729 = __real_registers[5]
else
    warn("[RobRush] missing animation id: Man_City_Turn_L")

    u7729 = nil
end

__real_registers[5] = AnimationPriority.Action
__real_registers[6] = AnimationIds.Man_City_Turn_R

if __real_registers[6] then
    __real_registers[7] = Instance.new("Animation")
    __real_registers[7].AnimationId = "rbxassetid://" .. tostring(__real_registers[6])
    __real_registers[6] = Animator:LoadAnimation(__real_registers[7])
    __real_registers[6].Priority = __real_registers[5]
    __real_registers[6].Looped = false
    u7738 = __real_registers[6]
else
    warn("[RobRush] missing animation id: Man_City_Turn_R")

    u7738 = nil
end

__real_registers[6] = AnimationPriority.Action
__real_registers[7] = AnimationIds.Man_City_Idle_Jump_Start

if __real_registers[7] then
    __real_registers[8] = Instance.new("Animation")
    __real_registers[8].AnimationId = "rbxassetid://" .. tostring(__real_registers[7])
    __real_registers[7] = Animator:LoadAnimation(__real_registers[8])
    __real_registers[7].Priority = __real_registers[6]
    __real_registers[7].Looped = false
    u7746 = __real_registers[7]
else
    warn("[RobRush] missing animation id: Man_City_Idle_Jump_Start")

    u7746 = nil
end

__real_registers[7] = AnimationPriority.Action
__real_registers[8] = AnimationIds.Man_City_Jog_Jump_Start

if __real_registers[8] then
    __real_registers[9] = Instance.new("Animation")
    __real_registers[9].AnimationId = "rbxassetid://" .. tostring(__real_registers[8])
    __real_registers[8] = Animator:LoadAnimation(__real_registers[9])
    __real_registers[8].Priority = __real_registers[7]
    __real_registers[8].Looped = false
    u7753 = __real_registers[8]
else
    warn("[RobRush] missing animation id: Man_City_Jog_Jump_Start")

    u7753 = nil
end

__real_registers[8] = AnimationPriority.Action
__real_registers[9] = AnimationIds.Man_City_Jog_Fall

if __real_registers[9] then
    __real_registers[10] = Instance.new("Animation")
    __real_registers[10].AnimationId = "rbxassetid://" .. tostring(__real_registers[9])
    __real_registers[9] = Animator:LoadAnimation(__real_registers[10])
    __real_registers[9].Priority = __real_registers[8]
    __real_registers[9].Looped = true
    u7759 = __real_registers[9]
else
    warn("[RobRush] missing animation id: Man_City_Jog_Fall")

    u7759 = nil
end

__real_registers[9] = AnimationPriority.Action
__real_registers[10] = AnimationIds.Man_City_Idle_Landing_Low

if __real_registers[10] then
    __real_registers[11] = Instance.new("Animation")
    __real_registers[11].AnimationId = "rbxassetid://" .. tostring(__real_registers[10])
    __real_registers[10] = Animator:LoadAnimation(__real_registers[11])
    __real_registers[10].Priority = __real_registers[9]
    __real_registers[10].Looped = false
    u7764 = __real_registers[10]
else
    warn("[RobRush] missing animation id: Man_City_Idle_Landing_Low")

    u7764 = nil
end

__real_registers[10] = AnimationPriority.Action
__real_registers[11] = AnimationIds.Man_City_Jog_Sprint_Landing_Low

if __real_registers[11] then
    __real_registers[12] = Instance.new("Animation")
    __real_registers[12].AnimationId = "rbxassetid://" .. tostring(__real_registers[11])
    __real_registers[11] = Animator:LoadAnimation(__real_registers[12])
    __real_registers[11].Priority = __real_registers[10]
    __real_registers[11].Looped = false
    u7768 = __real_registers[11]
else
    warn("[RobRush] missing animation id: Man_City_Jog_Sprint_Landing_Low")

    u7768 = nil
end

__real_registers[10] = function(a1, a2, a3, a4)
    -- Line: 115
    -- upvalues: AnimationPriority (val), AnimationIds (val), Animator (val)
    local v1
    local v2 = {}
    local Action = AnimationPriority.Action
    local v3 = AnimationIds[a1]

    if v3 then
        local Animation = Instance.new("Animation")
        Animation.AnimationId = "rbxassetid://" .. tostring(v3)
        v3 = Animator:LoadAnimation(Animation)
        v3.Priority = Action
        v3.Looped = true
        v1 = v3
    else
        warn("[RobRush] missing animation id: " .. a1)

        v1 = nil
    end

    v2.idle = v1
    local Action_2 = AnimationPriority.Action
    v3 = AnimationIds[a2]

    if v3 then
        local Animation_2 = Instance.new("Animation")
        Animation_2.AnimationId = "rbxassetid://" .. tostring(v3)
        v3 = Animator:LoadAnimation(Animation_2)
        v3.Priority = Action_2
        v3.Looped = true
        v1 = v3
    else
        warn("[RobRush] missing animation id: " .. a2)

        v1 = nil
    end

    v2.drive = v1
    local v4 = a3 .. "_L"
    local Action2 = AnimationPriority.Action2
    local v5 = AnimationIds[v4]

    if v5 then
        local Animation_3 = Instance.new("Animation")
        Animation_3.AnimationId = "rbxassetid://" .. tostring(v5)
        v5 = Animator:LoadAnimation(Animation_3)
        v5.Priority = Action2
        v5.Looped = true
        v1 = v5
    else
        warn("[RobRush] missing animation id: " .. v4)

        v1 = nil
    end

    v2.L = v1
    v4 = a3 .. "_R"
    local Action2_2 = AnimationPriority.Action2
    v5 = AnimationIds[v4]

    if v5 then
        local Animation_4 = Instance.new("Animation")
        Animation_4.AnimationId = "rbxassetid://" .. tostring(v5)
        v5 = Animator:LoadAnimation(Animation_4)
        v5.Priority = Action2_2
        v5.Looped = true
        v1 = v5
    else
        warn("[RobRush] missing animation id: " .. v4)

        v1 = nil
    end

    v2.R = v1
    v4 = a3 .. "_B"
    local Action2_3 = AnimationPriority.Action2
    v5 = AnimationIds[v4]

    if v5 then
        local Animation_5 = Instance.new("Animation")
        Animation_5.AnimationId = "rbxassetid://" .. tostring(v5)
        v5 = Animator:LoadAnimation(Animation_5)
        v5.Priority = Action2_3
        v5.Looped = true
        v1 = v5
    else
        warn("[RobRush] missing animation id: " .. v4)

        v1 = nil
    end

    v2.B = v1
    v1 = {}
    v3 = a4 .. "_F_Driver"
    local Action3 = AnimationPriority.Action3
    local v6 = AnimationIds[v3]

    if v6 then
        local Animation_6 = Instance.new("Animation")
        Animation_6.AnimationId = "rbxassetid://" .. tostring(v6)
        v6 = Animator:LoadAnimation(Animation_6)
        v6.Priority = Action3
        v6.Looped = false
        v4 = v6
    else
        warn("[RobRush] missing animation id: " .. v3)

        v4 = nil
    end

    v1.F = v4
    v3 = a4 .. "_B_Driver"
    local Action3_2 = AnimationPriority.Action3
    v6 = AnimationIds[v3]

    if v6 then
        local Animation_7 = Instance.new("Animation")
        Animation_7.AnimationId = "rbxassetid://" .. tostring(v6)
        v6 = Animator:LoadAnimation(Animation_7)
        v6.Priority = Action3_2
        v6.Looped = false
        v4 = v6
    else
        warn("[RobRush] missing animation id: " .. v3)

        v4 = nil
    end

    v1.B = v4
    v3 = a4 .. "_L_Driver"
    local Action3_3 = AnimationPriority.Action3
    v6 = AnimationIds[v3]

    if v6 then
        local Animation_8 = Instance.new("Animation")
        Animation_8.AnimationId = "rbxassetid://" .. tostring(v6)
        v6 = Animator:LoadAnimation(Animation_8)
        v6.Priority = Action3_3
        v6.Looped = false
        v4 = v6
    else
        warn("[RobRush] missing animation id: " .. v3)

        v4 = nil
    end

    v1.L = v4
    v3 = a4 .. "_R_Driver"
    local Action3_4 = AnimationPriority.Action3
    v6 = AnimationIds[v3]

    if v6 then
        local Animation_9 = Instance.new("Animation")
        Animation_9.AnimationId = "rbxassetid://" .. tostring(v6)
        v6 = Animator:LoadAnimation(Animation_9)
        v6.Priority = Action3_4
        v6.Looped = false
        v4 = v6
    else
        warn("[RobRush] missing animation id: " .. v3)

        v4 = nil
    end

    v1.R = v4
    v2.crash = v1

    return v2
end

local u7773 = {}
u7773.car = __real_registers[10]("Man_Car_Idle_Driver", "Man_Car_Drive_Driver", "Man_Car_Drive", "Man_Car_Damage")
u7773.sport = __real_registers[10]("Man_Buletti_Idle_Driver", "Man_Buletti_Drive", "Man_Buletti_Drive", "Man_Buletti_Damage")
local car = u7773.car
local u7770 = {"F", "R", "B", "L"}
local u7779 = 2.2 * __real_registers[53]

do
    __real_registers[58] = AnimationPriority.Action
    __real_registers[59] = AnimationIds.Man_Knock_Idle

    if __real_registers[59] then
        __real_registers[60] = Instance.new("Animation")
        __real_registers[60].AnimationId = "rbxassetid://" .. tostring(__real_registers[59])
        __real_registers[59] = Animator:LoadAnimation(__real_registers[60])
        __real_registers[59].Priority = __real_registers[58]
        __real_registers[59].Looped = true
        u7782 = __real_registers[59]
    else
        warn("[RobRush] missing animation id: Man_Knock_Idle")

        u7782 = nil
    end
end

local u7045 = {}
local u7310 = {}

do
    __real_registers[61] = nil
    __real_registers[62] = nil

    for m, i5 in u7770, __real_registers[61], __real_registers[62] do
        __real_registers[16] = "Man_Knock_Move_" .. i5
        __real_registers[17] = AnimationPriority.Action
        __real_registers[18] = AnimationIds[__real_registers[16]]

        if __real_registers[18] then
            __real_registers[19] = Instance.new("Animation")
            __real_registers[19].AnimationId = "rbxassetid://" .. tostring(__real_registers[18])
            __real_registers[18] = Animator:LoadAnimation(__real_registers[19])
            __real_registers[18].Priority = __real_registers[17]
            __real_registers[18].Looped = true
            __real_registers[15] = __real_registers[18]
        else
            warn("[RobRush] missing animation id: " .. __real_registers[16])

            __real_registers[15] = nil
        end

        u7045[i5] = __real_registers[15]
        __real_registers[16] = "Man_Knock_In_" .. i5
        __real_registers[17] = AnimationPriority.Action2
        __real_registers[18] = AnimationIds[__real_registers[16]]

        if __real_registers[18] then
            __real_registers[19] = Instance.new("Animation")
            __real_registers[19].AnimationId = "rbxassetid://" .. tostring(__real_registers[18])
            __real_registers[18] = Animator:LoadAnimation(__real_registers[19])
            __real_registers[18].Priority = __real_registers[17]
            __real_registers[18].Looped = false
            __real_registers[15] = __real_registers[18]
        else
            warn("[RobRush] missing animation id: " .. __real_registers[16])

            __real_registers[15] = nil
        end

        u7310[i5] = __real_registers[15]
    end

    __real_registers[61] = AnimationPriority.Action2
    __real_registers[62] = AnimationIds.Man_Knock_Car_Fall

    if __real_registers[62] then
        __real_registers[13] = Instance.new("Animation")
        __real_registers[13].AnimationId = "rbxassetid://" .. tostring(__real_registers[62])
        __real_registers[62] = Animator:LoadAnimation(__real_registers[13])
        __real_registers[62].Priority = __real_registers[61]
        __real_registers[62].Looped = false
        u7098 = __real_registers[62]
    else
        warn("[RobRush] missing animation id: Man_Knock_Car_Fall")

        u7098 = nil
    end

    __real_registers[62] = AnimationPriority.Action3
    __real_registers[13] = AnimationIds.Man_Knock_Out

    if __real_registers[13] then
        __real_registers[14] = Instance.new("Animation")
        __real_registers[14].AnimationId = "rbxassetid://" .. tostring(__real_registers[13])
        __real_registers[13] = Animator:LoadAnimation(__real_registers[14])
        __real_registers[13].Priority = __real_registers[62]
        __real_registers[13].Looped = false
        u7123 = __real_registers[13]
    else
        warn("[RobRush] missing animation id: Man_Knock_Out")

        u7123 = nil
    end

    __real_registers[62] = function(a1, a2, a3) -- Line: 147; upvalues: AnimationIds (val), Animator (val)
        local v1

        if not AnimationIds[a1] then
            v1 = nil
        else
            local v2 = AnimationIds[a1]

            if v2 then
                local Animation = Instance.new("Animation")
                Animation.AnimationId = "rbxassetid://" .. tostring(v2)
                v2 = Animator:LoadAnimation(Animation)
                v2.Priority = a2
                v2.Looped = a3
                v1 = v2
            else
                warn("[RobRush] missing animation id: " .. a1)

                v1 = nil
            end

            if not v1 then
                v1 = nil
            end
        end

        return v1
    end
end

local u7139 = {}
__real_registers[14] = {hold = 0.45, rise = 2.7, cut = 4.3, outFrom = 0.25}
__real_registers[16] = AnimationPriority.Action2

if not AnimationIds.Man_Falling_Forward then
    __real_registers[15] = nil
else
    __real_registers[17] = AnimationIds.Man_Falling_Forward

    if __real_registers[17] then
        __real_registers[18] = Instance.new("Animation")
        __real_registers[18].AnimationId = "rbxassetid://" .. tostring(__real_registers[17])
        __real_registers[17] = Animator:LoadAnimation(__real_registers[18])
        __real_registers[17].Priority = __real_registers[16]
        __real_registers[17].Looped = false
        __real_registers[15] = __real_registers[17]
    else
        warn("[RobRush] missing animation id: Man_Falling_Forward")

        __real_registers[15] = nil
    end

    if not __real_registers[15] then
        __real_registers[15] = nil
    end
end

__real_registers[14].full = __real_registers[15]
__real_registers[16] = AnimationPriority.Action2
__real_registers[17] = AnimationIds.Man_Falling_ToKnock_F

if __real_registers[17] then
    __real_registers[18] = Instance.new("Animation")
    __real_registers[18].AnimationId = "rbxassetid://" .. tostring(__real_registers[17])
    __real_registers[17] = Animator:LoadAnimation(__real_registers[18])
    __real_registers[17].Priority = __real_registers[16]
    __real_registers[17].Looped = false
    __real_registers[15] = __real_registers[17]
else
    warn("[RobRush] missing animation id: Man_Falling_ToKnock_F")

    __real_registers[15] = nil
end

__real_registers[14].knock = __real_registers[15]
u7139.F = __real_registers[14]
__real_registers[14] = {hold = 0.15, rise = 3.15, cut = 3.6, outFrom = 0.2}
__real_registers[16] = AnimationPriority.Action2

if not AnimationIds.Man_Falling_B then
    __real_registers[15] = nil
else
    __real_registers[17] = AnimationIds.Man_Falling_B

    if __real_registers[17] then
        __real_registers[18] = Instance.new("Animation")
        __real_registers[18].AnimationId = "rbxassetid://" .. tostring(__real_registers[17])
        __real_registers[17] = Animator:LoadAnimation(__real_registers[18])
        __real_registers[17].Priority = __real_registers[16]
        __real_registers[17].Looped = false
        __real_registers[15] = __real_registers[17]
    else
        warn("[RobRush] missing animation id: Man_Falling_B")

        __real_registers[15] = nil
    end

    if not __real_registers[15] then
        __real_registers[15] = nil
    end
end

__real_registers[14].full = __real_registers[15]
__real_registers[16] = AnimationPriority.Action2
__real_registers[17] = AnimationIds.Man_Falling_ToKnock_B

if __real_registers[17] then
    __real_registers[18] = Instance.new("Animation")
    __real_registers[18].AnimationId = "rbxassetid://" .. tostring(__real_registers[17])
    __real_registers[17] = Animator:LoadAnimation(__real_registers[18])
    __real_registers[17].Priority = __real_registers[16]
    __real_registers[17].Looped = false
    __real_registers[15] = __real_registers[17]
else
    warn("[RobRush] missing animation id: Man_Falling_ToKnock_B")

    __real_registers[15] = nil
end

__real_registers[14].knock = __real_registers[15]
u7139.B = __real_registers[14]

local function stopFalls(a1) -- Line: 154; upvalues: u7139 (val)
    local full, knock
    local v1 = nil
    local v2 = nil
    local v3 = a1

    for i, j in u7139, v1, v2 do
        full = j.full

        if full and full.IsPlaying then
            full:Stop(v3 or 0.2)
        end

        knock = j.knock

        if knock and knock.IsPlaying then
            knock:Stop(v3 or 0.2)
        end
    end
end

__real_registers[16] = AnimationPriority.Action4
__real_registers[17] = AnimationIds.Man_Knock_Death

if __real_registers[17] then
    __real_registers[18] = Instance.new("Animation")
    __real_registers[18].AnimationId = "rbxassetid://" .. tostring(__real_registers[17])
    __real_registers[17] = Animator:LoadAnimation(__real_registers[18])
    __real_registers[17].Priority = __real_registers[16]
    __real_registers[17].Looped = false
    u7171 = __real_registers[17]
else
    warn("[RobRush] missing animation id: Man_Knock_Death")

    u7171 = nil
end

__real_registers[17] = AnimationPriority.Action3
__real_registers[18] = AnimationIds.Man_Reanimation_Start

if __real_registers[18] then
    __real_registers[19] = Instance.new("Animation")
    __real_registers[19].AnimationId = "rbxassetid://" .. tostring(__real_registers[18])
    __real_registers[18] = Animator:LoadAnimation(__real_registers[19])
    __real_registers[18].Priority = __real_registers[17]
    __real_registers[18].Looped = false
    u7186 = __real_registers[18]
else
    warn("[RobRush] missing animation id: Man_Reanimation_Start")

    u7186 = nil
end

__real_registers[18] = AnimationPriority.Action3
__real_registers[19] = AnimationIds.Man_Reanimation_Loop

if __real_registers[19] then
    __real_registers[20] = Instance.new("Animation")
    __real_registers[20].AnimationId = "rbxassetid://" .. tostring(__real_registers[19])
    __real_registers[19] = Animator:LoadAnimation(__real_registers[20])
    __real_registers[19].Priority = __real_registers[18]
    __real_registers[19].Looped = true
    u7200 = __real_registers[19]
else
    warn("[RobRush] missing animation id: Man_Reanimation_Loop")

    u7200 = nil
end

__real_registers[19] = AnimationPriority.Action3
__real_registers[20] = AnimationIds.Man_Reanimation_Finish

if __real_registers[20] then
    __real_registers[21] = Instance.new("Animation")
    __real_registers[21].AnimationId = "rbxassetid://" .. tostring(__real_registers[20])
    __real_registers[20] = Animator:LoadAnimation(__real_registers[21])
    __real_registers[20].Priority = __real_registers[19]
    __real_registers[20].Looped = false
    u7213 = __real_registers[20]
else
    warn("[RobRush] missing animation id: Man_Reanimation_Finish")

    u7213 = nil
end

__real_registers[20] = AnimationPriority.Action3

if not AnimationIds.Man_Item_Swap then
    u7223 = nil
else
    __real_registers[21] = AnimationIds.Man_Item_Swap

    if __real_registers[21] then
        __real_registers[22] = Instance.new("Animation")
        __real_registers[22].AnimationId = "rbxassetid://" .. tostring(__real_registers[21])
        __real_registers[21] = Animator:LoadAnimation(__real_registers[22])
        __real_registers[21].Priority = __real_registers[20]
        __real_registers[21].Looped = false
        u7223 = __real_registers[21]
    else
        warn("[RobRush] missing animation id: Man_Item_Swap")

        u7223 = nil
    end

    if not u7223 then
        u7223 = nil
    end
end

__real_registers[21] = AnimationPriority.Action4

if not AnimationIds.Man_Cross_Forward then
    u7230 = nil
else
    __real_registers[22] = AnimationIds.Man_Cross_Forward

    if __real_registers[22] then
        __real_registers[23] = Instance.new("Animation")
        __real_registers[23].AnimationId = "rbxassetid://" .. tostring(__real_registers[22])
        __real_registers[22] = Animator:LoadAnimation(__real_registers[23])
        __real_registers[22].Priority = __real_registers[21]
        __real_registers[22].Looped = false
        u7230 = __real_registers[22]
    else
        warn("[RobRush] missing animation id: Man_Cross_Forward")

        u7230 = nil
    end

    if not u7230 then
        u7230 = nil
    end
end

local u6187 = {}
__real_registers[22] = {}
__real_registers[22][1] = "Down"
__real_registers[22][2] = "Forward"
__real_registers[22][3] = "Up"
__real_registers[23] = nil
__real_registers[63] = nil

for i6, i7 in __real_registers[22], __real_registers[23], __real_registers[63] do
    __real_registers[25] = {}
    __real_registers[27] = "Hammer_Punch_" .. i7
    __real_registers[28] = AnimationPriority.Action4

    if not AnimationIds[__real_registers[27]] then
        __real_registers[26] = nil
    else
        __real_registers[29] = AnimationIds[__real_registers[27]]

        if __real_registers[29] then
            __real_registers[30] = Instance.new("Animation")
            __real_registers[30].AnimationId = "rbxassetid://" .. tostring(__real_registers[29])
            __real_registers[29] = Animator:LoadAnimation(__real_registers[30])
            __real_registers[29].Priority = __real_registers[28]
            __real_registers[29].Looped = false
            __real_registers[26] = __real_registers[29]
        else
            warn("[RobRush] missing animation id: " .. __real_registers[27])

            __real_registers[26] = nil
        end

        if not __real_registers[26] then
            __real_registers[26] = nil
        end
    end

    __real_registers[25].hit = __real_registers[26]
    __real_registers[27] = "Hammer_Punch_" .. i7 .. "_End"
    __real_registers[28] = AnimationPriority.Action4

    if not AnimationIds[__real_registers[27]] then
        __real_registers[26] = nil
    else
        __real_registers[29] = AnimationIds[__real_registers[27]]

        if __real_registers[29] then
            __real_registers[30] = Instance.new("Animation")
            __real_registers[30].AnimationId = "rbxassetid://" .. tostring(__real_registers[29])
            __real_registers[29] = Animator:LoadAnimation(__real_registers[30])
            __real_registers[29].Priority = __real_registers[28]
            __real_registers[29].Looped = false
            __real_registers[26] = __real_registers[29]
        else
            warn("[RobRush] missing animation id: " .. __real_registers[27])

            __real_registers[26] = nil
        end

        if not __real_registers[26] then
            __real_registers[26] = nil
        end
    end

    __real_registers[25].out = __real_registers[26]
    u6187[i7] = __real_registers[25]
end

local u5601 = false

if u6187.Down.hit ~= nil then
    u5601 = false

    if u6187.Forward.hit ~= nil then
        u5601 = false

        if u6187.Up.hit ~= nil then
            u5601 = false

            if u6187.Down.out ~= nil then
                u5601 = false

                if u6187.Forward.out ~= nil then
                    u5601 = u6187.Up.out ~= nil
                end
            end
        end
    end
end

__real_registers[63] = AnimationPriority.Action

do
    __real_registers[64] = AnimationIds.NoWep_Loot_In

    if __real_registers[64] then
        __real_registers[24] = Instance.new("Animation")
        __real_registers[24].AnimationId = "rbxassetid://" .. tostring(__real_registers[64])
        __real_registers[64] = Animator:LoadAnimation(__real_registers[24])
        __real_registers[64].Priority = __real_registers[63]
        __real_registers[64].Looped = false
        u5634 = __real_registers[64]
    else
        warn("[RobRush] missing animation id: NoWep_Loot_In")

        u5634 = nil
    end

    __real_registers[64] = AnimationPriority.Action
    __real_registers[24] = AnimationIds.NoWep_Loot_Loop

    if __real_registers[24] then
        __real_registers[25] = Instance.new("Animation")
        __real_registers[25].AnimationId = "rbxassetid://" .. tostring(__real_registers[24])
        __real_registers[24] = Animator:LoadAnimation(__real_registers[25])
        __real_registers[24].Priority = __real_registers[64]
        __real_registers[24].Looped = true
        u5667 = __real_registers[24]
    else
        warn("[RobRush] missing animation id: NoWep_Loot_Loop")

        u5667 = nil
    end
end

__real_registers[24] = AnimationPriority.Action
__real_registers[25] = AnimationIds.NoWep_Loot_Out

if __real_registers[25] then
    __real_registers[26] = Instance.new("Animation")
    __real_registers[26].AnimationId = "rbxassetid://" .. tostring(__real_registers[25])
    __real_registers[25] = Animator:LoadAnimation(__real_registers[26])
    __real_registers[25].Priority = __real_registers[24]
    __real_registers[25].Looped = false
    u5700 = __real_registers[25]
else
    warn("[RobRush] missing animation id: NoWep_Loot_Out")

    u5700 = nil
end

__real_registers[25] = AnimationPriority.Action

if not AnimationIds.Man_Breaking_PreCast then
    u5740 = nil
else
    __real_registers[26] = AnimationIds.Man_Breaking_PreCast

    if __real_registers[26] then
        __real_registers[27] = Instance.new("Animation")
        __real_registers[27].AnimationId = "rbxassetid://" .. tostring(__real_registers[26])
        __real_registers[26] = Animator:LoadAnimation(__real_registers[27])
        __real_registers[26].Priority = __real_registers[25]
        __real_registers[26].Looped = false
        u5740 = __real_registers[26]
    else
        warn("[RobRush] missing animation id: Man_Breaking_PreCast")

        u5740 = nil
    end

    if not u5740 then
        u5740 = nil
    end
end

__real_registers[26] = AnimationPriority.Action

if not AnimationIds.Man_Breaking_Cast then
    u5777 = nil
else
    __real_registers[27] = AnimationIds.Man_Breaking_Cast

    if __real_registers[27] then
        __real_registers[28] = Instance.new("Animation")
        __real_registers[28].AnimationId = "rbxassetid://" .. tostring(__real_registers[27])
        __real_registers[27] = Animator:LoadAnimation(__real_registers[28])
        __real_registers[27].Priority = __real_registers[26]
        __real_registers[27].Looped = true
        u5777 = __real_registers[27]
    else
        warn("[RobRush] missing animation id: Man_Breaking_Cast")

        u5777 = nil
    end

    if not u5777 then
        u5777 = nil
    end
end

__real_registers[27] = AnimationPriority.Action

if not AnimationIds.Man_Breaking_PostCast then
    u5811 = nil
else
    __real_registers[28] = AnimationIds.Man_Breaking_PostCast

    if __real_registers[28] then
        __real_registers[29] = Instance.new("Animation")
        __real_registers[29].AnimationId = "rbxassetid://" .. tostring(__real_registers[28])
        __real_registers[28] = Animator:LoadAnimation(__real_registers[29])
        __real_registers[28].Priority = __real_registers[27]
        __real_registers[28].Looped = false
        u5811 = __real_registers[28]
    else
        warn("[RobRush] missing animation id: Man_Breaking_PostCast")

        u5811 = nil
    end

    if not u5811 then
        u5811 = nil
    end
end

local u5844 = u5634
local u5877 = u5667

do
    local u5910 = u5700
    local Roles = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Roles"))
    __real_registers[65] = AnimationPriority.Action

    if not AnimationIds.Man_Hands_Up_Start then
        u5973 = nil
    else
        __real_registers[31] = AnimationIds.Man_Hands_Up_Start

        if __real_registers[31] then
            __real_registers[32] = Instance.new("Animation")
            __real_registers[32].AnimationId = "rbxassetid://" .. tostring(__real_registers[31])
            __real_registers[31] = Animator:LoadAnimation(__real_registers[32])
            __real_registers[31].Priority = __real_registers[65]
            __real_registers[31].Looped = false
            u5973 = __real_registers[31]
        else
            warn("[RobRush] missing animation id: Man_Hands_Up_Start")

            u5973 = nil
        end

        if not u5973 then
            u5973 = nil
        end
    end

    if not u5973 then
        __real_registers[65] = AnimationPriority.Action
        __real_registers[31] = AnimationIds.NPC_Hands_UP_Start

        if __real_registers[31] then
            __real_registers[32] = Instance.new("Animation")
            __real_registers[32].AnimationId = "rbxassetid://" .. tostring(__real_registers[31])
            __real_registers[31] = Animator:LoadAnimation(__real_registers[32])
            __real_registers[31].Priority = __real_registers[65]
            __real_registers[31].Looped = false
            u5973 = __real_registers[31]
        else
            warn("[RobRush] missing animation id: NPC_Hands_UP_Start")

            u5973 = nil
        end
    end

    __real_registers[31] = AnimationPriority.Action

    if not AnimationIds.Man_Hands_Up_Idle then
        u5992 = nil
    else
        __real_registers[32] = AnimationIds.Man_Hands_Up_Idle

        if __real_registers[32] then
            __real_registers[33] = Instance.new("Animation")
            __real_registers[33].AnimationId = "rbxassetid://" .. tostring(__real_registers[32])
            __real_registers[32] = Animator:LoadAnimation(__real_registers[33])
            __real_registers[32].Priority = __real_registers[31]
            __real_registers[32].Looped = true
            u5992 = __real_registers[32]
        else
            warn("[RobRush] missing animation id: Man_Hands_Up_Idle")

            u5992 = nil
        end

        if not u5992 then
            u5992 = nil
        end
    end

    if not u5992 then
        __real_registers[31] = AnimationPriority.Action
        __real_registers[32] = AnimationIds.NPC_Hands_UP_Idle

        if __real_registers[32] then
            __real_registers[33] = Instance.new("Animation")
            __real_registers[33].AnimationId = "rbxassetid://" .. tostring(__real_registers[32])
            __real_registers[32] = Animator:LoadAnimation(__real_registers[33])
            __real_registers[32].Priority = __real_registers[31]
            __real_registers[32].Looped = true
            u5992 = __real_registers[32]
        else
            warn("[RobRush] missing animation id: NPC_Hands_UP_Idle")

            u5992 = nil
        end
    end

    __real_registers[32] = AnimationPriority.Action

    if not AnimationIds.Man_Hands_Up_End then
        u6015 = nil
    else
        __real_registers[33] = AnimationIds.Man_Hands_Up_End

        if __real_registers[33] then
            __real_registers[34] = Instance.new("Animation")
            __real_registers[34].AnimationId = "rbxassetid://" .. tostring(__real_registers[33])
            __real_registers[33] = Animator:LoadAnimation(__real_registers[34])
            __real_registers[33].Priority = __real_registers[32]
            __real_registers[33].Looped = false
            u6015 = __real_registers[33]
        else
            warn("[RobRush] missing animation id: Man_Hands_Up_End")

            u6015 = nil
        end

        if not u6015 then
            u6015 = nil
        end
    end

    __real_registers[34] = AnimationPriority.Action

    if not AnimationIds.Man_Arrest_Idle then
        __real_registers[33] = nil
    else
        __real_registers[35] = AnimationIds.Man_Arrest_Idle

        if __real_registers[35] then
            __real_registers[36] = Instance.new("Animation")
            __real_registers[36].AnimationId = "rbxassetid://" .. tostring(__real_registers[35])
            __real_registers[35] = Animator:LoadAnimation(__real_registers[36])
            __real_registers[35].Priority = __real_registers[34]
            __real_registers[35].Looped = true
            __real_registers[33] = __real_registers[35]
        else
            warn("[RobRush] missing animation id: Man_Arrest_Idle")

            __real_registers[33] = nil
        end

        if not __real_registers[33] then
            __real_registers[33] = nil
        end
    end

    local u6034 = __real_registers[33] or u5992
    __real_registers[34] = AnimationPriority.Action2

    if not AnimationIds.Man_Knock_To_Arrest then
        u6051 = nil
    else
        __real_registers[35] = AnimationIds.Man_Knock_To_Arrest

        if __real_registers[35] then
            __real_registers[36] = Instance.new("Animation")
            __real_registers[36].AnimationId = "rbxassetid://" .. tostring(__real_registers[35])
            __real_registers[35] = Animator:LoadAnimation(__real_registers[36])
            __real_registers[35].Priority = __real_registers[34]
            __real_registers[35].Looped = false
            u6051 = __real_registers[35]
        else
            warn("[RobRush] missing animation id: Man_Knock_To_Arrest")

            u6051 = nil
        end

        if not u6051 then
            u6051 = nil
        end
    end

    __real_registers[35] = AnimationPriority.Action2

    if not AnimationIds.Man_Hand_Up_To_Arrest then
        u6065 = nil
    else
        __real_registers[36] = AnimationIds.Man_Hand_Up_To_Arrest

        if __real_registers[36] then
            __real_registers[37] = Instance.new("Animation")
            __real_registers[37].AnimationId = "rbxassetid://" .. tostring(__real_registers[36])
            __real_registers[36] = Animator:LoadAnimation(__real_registers[37])
            __real_registers[36].Priority = __real_registers[35]
            __real_registers[36].Looped = false
            u6065 = __real_registers[36]
        else
            warn("[RobRush] missing animation id: Man_Hand_Up_To_Arrest")

            u6065 = nil
        end

        if not u6065 then
            u6065 = nil
        end
    end

    __real_registers[36] = AnimationPriority.Action2

    if not AnimationIds.Man_Arrest_To_City_Idle then
        u6076 = nil
    else
        __real_registers[37] = AnimationIds.Man_Arrest_To_City_Idle

        if __real_registers[37] then
            __real_registers[38] = Instance.new("Animation")
            __real_registers[38].AnimationId = "rbxassetid://" .. tostring(__real_registers[37])
            __real_registers[37] = Animator:LoadAnimation(__real_registers[38])
            __real_registers[37].Priority = __real_registers[36]
            __real_registers[37].Looped = false
            u6076 = __real_registers[37]
        else
            warn("[RobRush] missing animation id: Man_Arrest_To_City_Idle")

            u6076 = nil
        end

        if not u6076 then
            u6076 = nil
        end
    end

    __real_registers[37] = AnimationPriority.Action3

    if not AnimationIds.Man_Policeman_Handcuffing then
        u6084 = nil
    else
        __real_registers[38] = AnimationIds.Man_Policeman_Handcuffing

        if __real_registers[38] then
            __real_registers[39] = Instance.new("Animation")
            __real_registers[39].AnimationId = "rbxassetid://" .. tostring(__real_registers[38])
            __real_registers[38] = Animator:LoadAnimation(__real_registers[39])
            __real_registers[38].Priority = __real_registers[37]
            __real_registers[38].Looped = false
            u6084 = __real_registers[38]
        else
            warn("[RobRush] missing animation id: Man_Policeman_Handcuffing")

            u6084 = nil
        end

        if not u6084 then
            u6084 = nil
        end
    end

    __real_registers[38] = AnimationPriority.Action3

    if not AnimationIds.Man_Removing_Handcuffs then
        u6089 = nil
    else
        __real_registers[39] = AnimationIds.Man_Removing_Handcuffs

        if __real_registers[39] then
            __real_registers[40] = Instance.new("Animation")
            __real_registers[40].AnimationId = "rbxassetid://" .. tostring(__real_registers[39])
            __real_registers[39] = Animator:LoadAnimation(__real_registers[40])
            __real_registers[39].Priority = __real_registers[38]
            __real_registers[39].Looped = false
            u6089 = __real_registers[39]
        else
            warn("[RobRush] missing animation id: Man_Removing_Handcuffs")

            u6089 = nil
        end

        if not u6089 then
            u6089 = nil
        end
    end

    u7941.handsup = 4 * __real_registers[53]
    __real_registers[38] = {}
    __real_registers[39] = true
    __real_registers[66] = nil
    __real_registers[67] = nil

    for i8, i9 in u7944, __real_registers[66], __real_registers[67] do
        __real_registers[42] = "Man_Hands_Up_Walk_" .. i9
        __real_registers[43] = AnimationPriority.Action

        if not AnimationIds[__real_registers[42]] then
            __real_registers[41] = nil
        else
            __real_registers[44] = AnimationIds[__real_registers[42]]

            if __real_registers[44] then
                __real_registers[45] = Instance.new("Animation")
                __real_registers[45].AnimationId = "rbxassetid://" .. tostring(__real_registers[44])
                __real_registers[44] = Animator:LoadAnimation(__real_registers[45])
                __real_registers[44].Priority = __real_registers[43]
                __real_registers[44].Looped = true
                __real_registers[41] = __real_registers[44]
            else
                warn("[RobRush] missing animation id: " .. __real_registers[42])

                __real_registers[41] = nil
            end

            if not __real_registers[41] then
                __real_registers[41] = nil
            end
        end

        __real_registers[38][i9] = __real_registers[41]
        __real_registers[39] = __real_registers[39] and __real_registers[38][i9] ~= nil
    end

    if __real_registers[39] then
        u7690.handsup = __real_registers[38]
    end

    local u3553 = {}
    __real_registers[40] = AnimationPriority.Action4

    if not AnimationIds.Man_Arrest_Falling_F then
        __real_registers[39] = nil
    else
        __real_registers[66] = AnimationIds.Man_Arrest_Falling_F

        if __real_registers[66] then
            __real_registers[67] = Instance.new("Animation")
            __real_registers[67].AnimationId = "rbxassetid://" .. tostring(__real_registers[66])
            __real_registers[66] = Animator:LoadAnimation(__real_registers[67])
            __real_registers[66].Priority = __real_registers[40]
            __real_registers[66].Looped = false
            __real_registers[39] = __real_registers[66]
        else
            warn("[RobRush] missing animation id: Man_Arrest_Falling_F")

            __real_registers[39] = nil
        end

        if not __real_registers[39] then
            __real_registers[39] = nil
        end
    end

    u3553.F = __real_registers[39]
    __real_registers[40] = AnimationPriority.Action4

    if not AnimationIds.Man_Arrest_Falling_B then
        __real_registers[39] = nil
    else
        __real_registers[66] = AnimationIds.Man_Arrest_Falling_B

        if __real_registers[66] then
            __real_registers[67] = Instance.new("Animation")
            __real_registers[67].AnimationId = "rbxassetid://" .. tostring(__real_registers[66])
            __real_registers[66] = Animator:LoadAnimation(__real_registers[67])
            __real_registers[66].Priority = __real_registers[40]
            __real_registers[66].Looped = false
            __real_registers[39] = __real_registers[66]
        else
            warn("[RobRush] missing animation id: Man_Arrest_Falling_B")

            __real_registers[39] = nil
        end

        if not __real_registers[39] then
            __real_registers[39] = nil
        end
    end

    u3553.B = __real_registers[39]

    local function stopArrestTracks(a1)
        -- Line: 198
        -- upvalues: u5973 (val), u5992 (val), u6015 (val), u6034 (val), u6051 (val), u6065 (val), u3553 (val)
        -- upvalues: u7690 (val)
        for i, j in {u5973, u5992, u6015, u6034, u6051, u6065, u3553.F, u3553.B} do
            if j and j.IsPlaying then
                j:Stop(a1 or 0.2)
            end
        end

        if u7690.handsup then
            for k, n in u7690.handsup do
                if n and n.IsPlaying then
                    n:Stop(a1 or 0.2)
                end
            end
        end
    end

    __real_registers[39] = function() -- Line: 203; upvalues: HumanoidRootPart (val)
        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
        return Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z).Magnitude
    end

    __real_registers[40] = function(a1) -- Line: 204
        return (math.atan2(-a1.X, -a1.Z))
    end

    __real_registers[66] = function(a1, a2) -- Line: 205
        return (a1 - a2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
    end

    local u3557 = false
    local u3561 = false
    local u3565 = false
    local u3570 = nil
    local u3576 = {walk = u7941.walk}
    u3576.jog = u7941.jog * 4 / 4.25
    u3576.sprint = u7941.sprint * 5.7 / 6

    if __real_registers[52].TouchEnabled then
        if game.PlaceId == 134478737307892
            or game.PlaceId == 0
                and RunService:IsStudio() and workspace:GetAttribute("LSTouchRehearsal") == true then
            u3570 = (require((script:WaitForChild("LS_TouchGait")))).new(
                Players.LocalPlayer,
                Parent,
                function() -- Line: 212; upvalues: u3565 (ref)
                    u3565 = not u3565
                end
            )
        end
    end

    local RR_Pad = require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad"))
    __real_registers[52].InputBegan:Connect(function(a1, a2)
        -- Line: 217
        -- upvalues: u3557 (ref), u3565 (ref), u3561 (ref)
        if a2 then
            return
        end

        local RobRushSettings = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings"))
        local KeyCode = RobRushSettings.wrap(a1, "Sprint", "Crouch").KeyCode

        if KeyCode == Enum.KeyCode.LeftShift then
            u3557 = if not RobRushSettings.get("HoldSprint") then not u3557 else true

            if not u3557 then
                return
            end

            u3565 = false

            return
        end

        if KeyCode == Enum.KeyCode.LeftAlt then
            u3561 = true
            return
        end

        if KeyCode ~= Enum.KeyCode.C and KeyCode ~= Enum.KeyCode.LeftControl then
            return
        end

        if RobRushSettings.get("HoldCrouch")
            and a1.UserInputType == Enum.UserInputType.Keyboard then
            u3565 = true
            return
        end

        u3565 = not u3565
    end)

    __real_registers[52].InputEnded:Connect(function(a1) -- Line: 229; upvalues: u3557 (ref), u3565 (ref), u3561 (ref)
        local RobRushSettings = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings"))
        local v1 = RobRushSettings.remap(a1, "Sprint", "Crouch")

        if v1 == Enum.KeyCode.LeftShift then
            if not RobRushSettings.get("HoldSprint") then
                return
            end

            u3557 = false

            return
        end

        if v1 ~= Enum.KeyCode.C and v1 ~= Enum.KeyCode.LeftControl then
            if v1 == Enum.KeyCode.LeftAlt then
                u3561 = false
            end

            return
        end

        if RobRushSettings.get("HoldCrouch") then
            u3565 = false
            return
        end

        if v1 == Enum.KeyCode.LeftAlt then
            u3561 = false
        end
    end)

    local u3584 = nil
    local u2783 = {}
    local u3588 = 0
    local u3592 = 0
    local u3596 = false
    local u3600 = 0
    local u3603 = {
        JUMP = 0.945,
        LAND_KEEP = 0.1,
        GROUND_ACCEL = 15,
        HOP_GAIN = 0.75,
        HOP_WINDOW = 0.15,
        AIR_GAIN = 1,
        AIR_ACCEL = 2,
        AIR_TIME_RR = 0.6875,
        AIR_TIME = 0.29,
        V0 = 5.5,
        GRAVITY = 16,
        lift = false,
        liftY = 0,
        MIN_COS = 0.7,
        CROUCH_WAIT = 0.4,
        DOWN_STEP = 0.255,
        STEP = 0.2,
        landBase = 0,
        landAt = -10,
        jumped = false,
        crouchAt = -10,
        wasCrouched = false,
    }
    u3603.M = __real_registers[53] / 0.28

    if not pcall(function() -- Line: 281; upvalues: HumanoidRootPart (val), u3603 (val)
        local Attachment = Instance.new("Attachment")
        Attachment.Name = "RRJumpLift"
        Attachment.Parent = HumanoidRootPart
        local VectorForce = Instance.new("VectorForce")
        VectorForce.Name = "RRJumpLift"
        VectorForce.Attachment0 = Attachment
        VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
        VectorForce.ApplyAtCenterOfMass = true
        VectorForce.Force = Vector3.new(0, 0, 0)
        VectorForce.Enabled = false
        VectorForce.Parent = HumanoidRootPart
        u3603.force = VectorForce
    end) then
        u3603.force = nil
    end

    local success, err = pcall(function() -- Line: 298; upvalues: ReplicatedStorage (val)
        return require((ReplicatedStorage:WaitForChild("RobRushWeapons", 10)):WaitForChild("Config", 10))
    end)
    u3603.SPRINT_GUN = {rifle = {R = 1}, pistol = {P = 1}}

    function u3603.gunClass(a1) -- Line: 300; upvalues: success (val), err (val)
        local v1 = success

        if v1 then
            v1 = false

            if type(err) == "table" then
                v1 = err[a1]
            end
        end

        if type(v1) == "table" and v1.kind == "gun" then
            if v1.class == "pistol" then
                return "pistol"
            end

            return "rifle"
        end

        return nil
    end

    u3603.SPRINT_COOLDOWN = 0.3
    u3603.gunJump = {}
    __real_registers[68] = {R = "Man_Rifle", P = "Man_Pistol"}
    __real_registers[69] = nil
    __real_registers[70] = nil

    for i10, i11 in __real_registers[68], __real_registers[69], __real_registers[70] do
        if AnimationIds[i11 .. "_Sprint_Jump_Start"]
            and AnimationIds[i11 .. "_Sprint_Fall"]
            and AnimationIds[i11 .. "_Sprint_Landing_Low"] then
            __real_registers[46] = u3603.gunJump
            __real_registers[47] = {}
            __real_registers[49] = i11 .. "_Sprint_Jump_Start"
            __real_registers[50] = AnimationPriority.Action
            __real_registers[51] = AnimationIds[__real_registers[49]]

            if __real_registers[51] then
                __real_registers[2] = Instance.new("Animation")
                __real_registers[2].AnimationId = "rbxassetid://" .. tostring(__real_registers[51])
                __real_registers[51] = Animator:LoadAnimation(__real_registers[2])
                __real_registers[51].Priority = __real_registers[50]
                __real_registers[51].Looped = false
                __real_registers[48] = __real_registers[51]
            else
                warn("[RobRush] missing animation id: " .. __real_registers[49])

                __real_registers[48] = nil
            end

            __real_registers[47].start = __real_registers[48]
            __real_registers[49] = i11 .. "_Sprint_Fall"
            __real_registers[50] = AnimationPriority.Action
            __real_registers[51] = AnimationIds[__real_registers[49]]

            if __real_registers[51] then
                __real_registers[2] = Instance.new("Animation")
                __real_registers[2].AnimationId = "rbxassetid://" .. tostring(__real_registers[51])
                __real_registers[51] = Animator:LoadAnimation(__real_registers[2])
                __real_registers[51].Priority = __real_registers[50]
                __real_registers[51].Looped = true
                __real_registers[48] = __real_registers[51]
            else
                warn("[RobRush] missing animation id: " .. __real_registers[49])

                __real_registers[48] = nil
            end

            __real_registers[47].fall = __real_registers[48]
            __real_registers[49] = i11 .. "_Sprint_Landing_Low"
            __real_registers[50] = AnimationPriority.Action
            __real_registers[51] = AnimationIds[__real_registers[49]]

            if __real_registers[51] then
                __real_registers[2] = Instance.new("Animation")
                __real_registers[2].AnimationId = "rbxassetid://" .. tostring(__real_registers[51])
                __real_registers[51] = Animator:LoadAnimation(__real_registers[2])
                __real_registers[51].Priority = __real_registers[50]
                __real_registers[51].Looped = false
                __real_registers[48] = __real_registers[51]
            else
                warn("[RobRush] missing animation id: " .. __real_registers[49])

                __real_registers[48] = nil
            end

            __real_registers[47].land = __real_registers[48]
            __real_registers[46][i10] = __real_registers[47]
        end
    end

    function u3603.gunJumpFor() -- Line: 317; upvalues: Parent (val), u3603 (val)
        local v1

        if Parent:GetAttribute("RRSprint") ~= true then
            return nil
        end

        local Attribute = Parent:GetAttribute("Weapon")
        local v2 = Attribute

        if v2 then
            v2 = false

            if Attribute ~= "Fists" then
                v2 = false

                if Parent:GetAttribute("RRCargo") == nil then
                    v2 = u3603.gunClass(Attribute)
                end
            end
        end

        if not v2 then
            v1 = nil
        else
            local gunJump = u3603.gunJump
            v1 = gunJump[if v2 ~= "pistol" then "R" else "P"] or nil
        end

        return v1
    end

    function u3603.gunJumpStop(a1) -- Line: 323; upvalues: u3603 (val)
        local gj = u3603.gj

        if gj then
            u3603.gj = nil
            local start = gj.start

            if start and start.IsPlaying then
                start:Stop(a1 or 0.2)
            end

            local fall = gj.fall

            if fall and fall.IsPlaying then
                fall:Stop(a1 or 0.2)
            end
        end
    end

    local u2299 = false
    local u2300 = nil
    local u2301 = false
    local u2302 = nil
    local u2303 = nil
    local u2304 = {}
    local u2305 = 0
    local u2306 = nil
    local u2307 = 0
    local u2308 = 0
    local u2309 = 0
    local u2310 = false
    local u2311 = Vector3.new(0, 0, 0)
    local u2312 = 9
    local u2313 = nil
    local u2314 = nil
    local u2315 = nil

    local function setWeights(a1, a2, a3) -- Line: 341; upvalues: u7690 (val)
        local v1
        local v2 = u7690[a1]
        local v3 = nil
        local v4 = nil
        local v5, v6 = a2, a3

        for i, j in v2, v3, v4 do
            v1 = (v5[i] or 0) * v6

            if v1 > 0.001 then
                if not j.IsPlaying then
                    j:Play(0.15, v1)
                end

                j:AdjustWeight(v1, 0.12)
            elseif j.IsPlaying then
                j:AdjustWeight(0.001, 0.12)
            end
        end
    end

    local function stopGait(a1) -- Line: 352; upvalues: u7690 (val)
        for i, j in u7690[a1] do
            if j and j.IsPlaying then
                j:Stop(0.25)
            end
        end
    end

    local function stopTurn(a1) -- Line: 353; upvalues: u2303 (ref)
        if u2303 then
            local track = u2303.track

            if track and track.IsPlaying then
                track:Stop(a1 or 0.2 or 0.2)
            end

            u2303 = nil
        end
    end

    local function stopLocomotion()
        -- Line: 354
        -- upvalues: u7690 (val), u3603 (val), u7961 (val), u7965 (val), u7709 (val), u2303 (ref), u3584 (ref)
        -- upvalues: u2783 (val), u3588 (ref)
        local v1 = nil
        local v2 = nil

        for i in u7690, v1, v2 do
            for j, k in u7690[i] do
                if k and k.IsPlaying then
                    k:Stop(0.25)
                end
            end
        end

        u3603.gunJumpStop(0.15)

        if u7961 and u7961.IsPlaying then
            u7961:Stop(0.2)
        end

        if u7965 and u7965.IsPlaying then
            u7965:Stop(0.2)
        end

        if u7709 and u7709.IsPlaying then
            u7709:Stop(0.2)
        end

        if u2303 then
            local track = u2303.track

            if track and track.IsPlaying then
                track:Stop(0.15)
            end

            u2303 = nil
        end

        u3584 = nil
        table.clear(u2783)

        u3588 = 0
    end

    local function standStill()
        -- Line: 363
        -- upvalues: u7690 (val), u2303 (ref), u3584 (ref), u2783 (val), u3588 (ref), u7965 (val), u7709 (val)
        -- upvalues: Parent (val), u7961 (val)
        local v1 = nil
        local v2 = nil

        for i in u7690, v1, v2 do
            for j, k in u7690[i] do
                if k and k.IsPlaying then
                    k:Stop(0.25)
                end
            end
        end

        if u2303 then
            local track = u2303.track

            if track and track.IsPlaying then
                track:Stop(0.15)
            end

            u2303 = nil
        end

        u3584 = nil
        table.clear(u2783)

        u3588 = 0

        if u7965 and u7965.IsPlaying then
            u7965:Stop(0.2)
        end

        local v3 = u7709 and not (Parent:GetAttribute("RRCargo") == nil) and u7709 or u7961

        if v3 == u7961 then
            if u7709 and u7709.IsPlaying then
                u7709:Stop(0.2)
            end
        elseif u7961 and u7961.IsPlaying then
            u7961:Stop(0.2)
        end

        if v3 then
            if not v3.IsPlaying then
                v3:Play(0.2, 1)
            end

            v3:AdjustWeight(1, 0.15)
        end
    end

    local function directionWeights(a1) -- Line: 375; upvalues: u7944 (val)
        local v1 = a1 % 360 / 45
        local v2 = math.floor(v1) % 8
        local v3 = v1 - math.floor(v1)
        v1 = {}
        local v4 = u7944[v2 + 1]
        v1[v4] = 1 - v3
        v1[u7944[(v2 + 1) % 8 + 1]] = v3

        return v1
    end

    local function turnCurve(a1) -- Line: 385; upvalues: u7954 (val), u7949 (val)
        if u7954 <= a1 then
            return 1
        end

        local v1 = a1 / 0.05
        local v2 = math.floor(v1)
        local v3 = u7949[v2 + 1]

        return v3 + (u7949[v2 + 2] - v3) * (v1 - v2)
    end

    Humanoid.StateChanged:Connect(function(a1, a2)
        -- Line: 394
        -- upvalues: u2299 (ref), Parent (val), u3596 (ref), u3600 (ref), u3603 (val), HumanoidRootPart (val)
        -- upvalues: Humanoid (val), u3565 (ref), u2303 (ref), u7753 (val), u7746 (val), u7759 (val), u7768 (val)
        -- upvalues: u7764 (val)
        if not u2299 and not Parent:GetAttribute("RRSwim") then
            local AssemblyLinearVelocity_4, AssemblyLinearVelocity_5, gj, u318, v1, v2, v3

            if a2 == Enum.HumanoidStateType.Jumping then
                local AssemblyLinearVelocity, AssemblyLinearVelocity_2, WalkSpeed, start
                v2 = os.clock()
                u3596 = true
                u3600 = v2
                v1 = u3603
                v2 = u3603
                local Y = HumanoidRootPart.Position.Y
                v1.jumped = true
                v2.airY = Y

                if u3603.force then
                    v1 = Parent:GetAttribute("RRGround") or 3
                    local params = u3603.params
                        and workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -(v1 + 3), 0), u3603.params)
                    v3 = params
                        and math.clamp(HumanoidRootPart.Position.Y - (params.Position.Y + v1), 0, 2)
                        or 0.4
                    v2 = workspace.Gravity - u3603.GRAVITY * u3603.M

                    if v2 > 0 then
                        u3603.force.Force = Vector3.new(0, HumanoidRootPart.AssemblyMass * v2, 0)
                        u3603.force.Enabled = true
                        local v4 = u3603
                        local v5 = u3603
                        local v6 = HumanoidRootPart.Position.Y - v3
                        v4.lift = true
                        v5.liftY = v6
                    end
                end

                v1 = u3603

                if not (0.1 < Humanoid.MoveDirection.Magnitude) then
                    AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
                    WalkSpeed = math.min((Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z)).Magnitude, Humanoid.WalkSpeed)
                else
                    WalkSpeed = Humanoid.WalkSpeed

                    if not WalkSpeed then
                        AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
                        WalkSpeed = math.min((Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z)).Magnitude, Humanoid.WalkSpeed)
                    end
                end

                v1.airBase = WalkSpeed

                if u3600 - u3603.landAt < u3603.HOP_WINDOW then
                    u3603.airBase = math.min(u3603.airBase, u3603.landBase + u3603.HOP_GAIN * u3603.M)
                end

                u3603.landCap = nil
                u3565 = false

                if u2303 then
                    local track = u2303.track

                    if track and track.IsPlaying then
                        track:Stop(0.1)
                    end

                    u2303 = nil
                end

                u3603.gunJumpStop(0.1)

                u3603.gj = u3603.gunJumpFor()

                if not u3603.gj then
                    AssemblyLinearVelocity_2 = HumanoidRootPart.AssemblyLinearVelocity
                    start = 4
                        < Vector2.new(AssemblyLinearVelocity_2.X, AssemblyLinearVelocity_2.Z).Magnitude
                        and u7753
                        or u7746
                else
                    start = u3603.gj.start

                    if not start then
                        AssemblyLinearVelocity_2 = HumanoidRootPart.AssemblyLinearVelocity
                        start = 4
                            < Vector2.new(AssemblyLinearVelocity_2.X, AssemblyLinearVelocity_2.Z).Magnitude
                            and u7753
                            or u7746
                    end
                end

                if start and not start.IsPlaying then
                    start:Play(0.1, 1)
                end

                task.delay(
                    0.35,
                    function() -- Line: 420; upvalues: u3596 (upval), u3603 (upval), u7759 (upval)
                        if u3596 then
                            local fall = u3603.gj and u3603.gj.fall or u7759

                            if fall and not fall.IsPlaying then
                                fall:Play(0.25, 1)
                            end
                        end
                    end
                )

                return
            end

            if a2 == Enum.HumanoidStateType.Freefall then
                local AssemblyLinearVelocity_3, WalkSpeed_3

                if u3596 then
                    return
                end

                v2 = os.clock()
                u3596 = true
                u3600 = v2
                v1 = u3603
                v2 = u3603
                local Y_3 = HumanoidRootPart.Position.Y
                v1.jumped = false
                v2.airY = Y_3
                v1 = u3603

                if not (0.1 < Humanoid.MoveDirection.Magnitude) then
                    AssemblyLinearVelocity_3 = HumanoidRootPart.AssemblyLinearVelocity
                    WalkSpeed_3 = math.min((Vector2.new(AssemblyLinearVelocity_3.X, AssemblyLinearVelocity_3.Z)).Magnitude, Humanoid.WalkSpeed)
                else
                    WalkSpeed_3 = Humanoid.WalkSpeed

                    if not WalkSpeed_3 then
                        AssemblyLinearVelocity_3 = HumanoidRootPart.AssemblyLinearVelocity
                        WalkSpeed_3 = math.min((Vector2.new(AssemblyLinearVelocity_3.X, AssemblyLinearVelocity_3.Z)).Magnitude, Humanoid.WalkSpeed)
                    end
                end

                v1.airBase = WalkSpeed_3
                u3603.gunJumpStop(0.1)

                u3603.gj = u3603.gunJumpFor()
                task.delay(
                    0.2,
                    function() -- Line: 428; upvalues: u3596 (upval), u3603 (upval), u7759 (upval)
                        if u3596 then
                            local fall = u3603.gj and u3603.gj.fall or u7759

                            if fall and not fall.IsPlaying then
                                fall:Play(0.3, 1)
                            end
                        end
                    end
                )

                return
            end

            if a2 == Enum.HumanoidStateType.Landed then
                if u3596 then
                    u3596 = false

                    if u3603.jumped then
                        u3603.landAt = os.clock()
                        v1 = u3603
                        AssemblyLinearVelocity_4 = HumanoidRootPart.AssemblyLinearVelocity
                        v1.landBase = (math.min((Vector2.new(AssemblyLinearVelocity_4.X, AssemblyLinearVelocity_4.Z)).Magnitude, Humanoid.WalkSpeed))
                            * u3603.LAND_KEEP
                        u3603.landCap = u3603.landBase
                    else
                        v1 = os.clock() - u3600

                        if v1 > 0.25 then
                            u3603.landAt = os.clock()
                            v1 = u3603
                            AssemblyLinearVelocity_4 = HumanoidRootPart.AssemblyLinearVelocity
                            v1.landBase = (math.min((Vector2.new(AssemblyLinearVelocity_4.X, AssemblyLinearVelocity_4.Z)).Magnitude, Humanoid.WalkSpeed))
                                * u3603.LAND_KEEP
                            u3603.landCap = u3603.landBase
                        elseif u3603.airY then
                            v1 = u3603.airY - HumanoidRootPart.Position.Y

                            if u3603.DOWN_STEP * u3603.M < v1 then
                                u3603.landAt = os.clock()
                                v1 = u3603
                                AssemblyLinearVelocity_4 = HumanoidRootPart.AssemblyLinearVelocity
                                v1.landBase = (math.min((Vector2.new(AssemblyLinearVelocity_4.X, AssemblyLinearVelocity_4.Z)).Magnitude, Humanoid.WalkSpeed))
                                    * u3603.LAND_KEEP
                                u3603.landCap = u3603.landBase
                            end
                        end
                    end

                    v2 = u3603
                    v3 = u3603
                    u3603.jumped = false
                    v2.airBase = nil
                    v3.airY = nil
                    v1 = u7759

                    if v1 and v1.IsPlaying then
                        v1:Stop(0.12)
                    end

                    if u7746 and u7746.IsPlaying then
                        u7746:Stop(0.1)
                    end

                    if u7753 and u7753.IsPlaying then
                        u7753:Stop(0.1)
                    end

                    gj = u3603.gj and u3603.gj.land
                    u3603.gunJumpStop(0.12)

                    v2 = os.clock() - u3600

                    if v2 > 0.25 then
                        AssemblyLinearVelocity_5 = HumanoidRootPart.AssemblyLinearVelocity

                        if not (4
                            < Vector2.new(AssemblyLinearVelocity_5.X, AssemblyLinearVelocity_5.Z).Magnitude) then
                            u318 = u7764
                        else
                            u318 = gj

                            if not u318 then
                                u318 = u7768

                                if not u318 then
                                    u318 = u7764
                                end
                            end
                        end

                        if u318 and not u318.IsPlaying then
                            u318:Play(0.05, 1)
                        end

                        task.delay(
                            if not v2 then 0.45 else 0.3,
                            function() -- Line: 448; upvalues: u318 (val)
                                if u318 and u318.IsPlaying then
                                    u318:Stop(0.25)
                                end
                            end
                        )
                    end
                end
            elseif a2 == Enum.HumanoidStateType.Running and u3596 then
                u3596 = false

                if u3603.jumped then
                    u3603.landAt = os.clock()
                    v1 = u3603
                    AssemblyLinearVelocity_4 = HumanoidRootPart.AssemblyLinearVelocity
                    v1.landBase = (math.min((Vector2.new(AssemblyLinearVelocity_4.X, AssemblyLinearVelocity_4.Z)).Magnitude, Humanoid.WalkSpeed))
                        * u3603.LAND_KEEP
                    u3603.landCap = u3603.landBase
                else
                    v1 = os.clock() - u3600

                    if v1 > 0.25 then
                        u3603.landAt = os.clock()
                        v1 = u3603
                        AssemblyLinearVelocity_4 = HumanoidRootPart.AssemblyLinearVelocity
                        v1.landBase = (math.min((Vector2.new(AssemblyLinearVelocity_4.X, AssemblyLinearVelocity_4.Z)).Magnitude, Humanoid.WalkSpeed))
                            * u3603.LAND_KEEP
                        u3603.landCap = u3603.landBase
                    elseif u3603.airY then
                        v1 = u3603.airY - HumanoidRootPart.Position.Y

                        if u3603.DOWN_STEP * u3603.M < v1 then
                            u3603.landAt = os.clock()
                            v1 = u3603
                            AssemblyLinearVelocity_4 = HumanoidRootPart.AssemblyLinearVelocity
                            v1.landBase = (math.min((Vector2.new(AssemblyLinearVelocity_4.X, AssemblyLinearVelocity_4.Z)).Magnitude, Humanoid.WalkSpeed))
                                * u3603.LAND_KEEP
                            u3603.landCap = u3603.landBase
                        end
                    end
                end

                v2 = u3603
                v3 = u3603
                u3603.jumped = false
                v2.airBase = nil
                v3.airY = nil
                v1 = u7759

                if v1 and v1.IsPlaying then
                    v1:Stop(0.12)
                end

                if u7746 and u7746.IsPlaying then
                    u7746:Stop(0.1)
                end

                if u7753 and u7753.IsPlaying then
                    u7753:Stop(0.1)
                end

                gj = u3603.gj and u3603.gj.land
                u3603.gunJumpStop(0.12)

                v2 = os.clock() - u3600

                if v2 > 0.25 then
                    AssemblyLinearVelocity_5 = HumanoidRootPart.AssemblyLinearVelocity

                    if not (4
                        < Vector2.new(AssemblyLinearVelocity_5.X, AssemblyLinearVelocity_5.Z).Magnitude) then
                        u318 = u7764
                    else
                        u318 = gj

                        if not u318 then
                            u318 = u7768

                            if not u318 then
                                u318 = u7764
                            end
                        end
                    end

                    if u318 and not u318.IsPlaying then
                        u318:Play(0.05, 1)
                    end

                    task.delay(
                        if not v2 then 0.45 else 0.3,
                        function() -- Line: 448; upvalues: u318 (val)
                            if u318 and u318.IsPlaying then
                                u318:Stop(0.25)
                            end
                        end
                    )
                end
            end
        end
    end)

    local function stopCarTracks(a1) -- Line: 455; upvalues: u7773 (val)
        local v1 = nil
        local v2 = nil

        for i, j in u7773, v1, v2 do
            for k, n in {
                j.idle,
                j.drive,
                j.L,
                j.R,
                j.B,
                j.crash.F,
                j.crash.B,
                j.crash.L,
                j.crash.R,
            } do
                if n and n.IsPlaying then
                    n:Stop(v3 or 0.2)
                end
            end
        end
    end

    Humanoid.Seated:Connect(function(a1, a2)
        -- Line: 460
        -- upvalues: u2299 (ref), stopCarTracks (val), u7961 (val), u2300 (ref), car (ref), u7773 (val)
        -- upvalues: stopLocomotion (val), u7759 (val), u3596 (ref), u2304 (val), u2305 (ref), u2315 (ref)
        u2299 = a1
        stopCarTracks(if not a1 then 0 else 0.2)

        if not a1 and u7961 then
            if not u7961.IsPlaying then
                u7961:Play(0, 1)
            else
                u7961:AdjustWeight(1, 0)
            end
        end

        if not a1 then
            u2300 = nil

            if u2315 and os.clock() - u2315.at < 1.5 then
                local u69 = u2315
                u2315 = nil

                task.defer(function() -- Line: 479; upvalues: u69 (val)
                    if u69.start then
                        u69.start(u69.vel, u69.lethal)
                    end
                end)
            end

            return
        end

        u2300 = a2
        car = u7773[a2 and a2:GetAttribute("SeatType") or "car"] or u7773.car

        stopLocomotion()

        if u7759 and u7759.IsPlaying then
            u7759:Stop(0.1)
        end

        u3596 = false
        table.clear(u2304)

        u2305 = 0.5
        local idle = car.idle

        if idle and not idle.IsPlaying then
            idle:Play(0.25, 1)
        end
    end)

    local function endLoot(a1)
        -- Line: 485
        -- upvalues: u2301 (ref), u2302 (ref), u5844 (ref), u5877 (ref), u5910 (ref), u5811 (val)
        if not u2301 then
            return
        end

        u2301 = false
        u2302 = nil
        local IsPlaying = u5844 and u5844.IsPlaying or u5877 and u5877.IsPlaying
        local v1 = u5844

        if v1 and v1.IsPlaying then
            v1:Stop(0.1)
        end

        v1 = u5877

        if v1 and v1.IsPlaying then
            v1:Stop(0.15)
        end

        if not a1 and IsPlaying then
            local u29 = u5910

            if u29 and not u29.IsPlaying then
                u29:Play(0.1, 1)
            end

            task.delay(
                if u29 ~= u5811 then 0.6 else 0.85,
                function() -- Line: 493; upvalues: u2301 (upval), u29 (val)
                    if not u2301 and u29 and u29.IsPlaying then
                        u29:Stop(0.3)
                    end
                end
            )
        end
    end

    __real_registers[71] = game:GetService("ProximityPromptService")
    local u2366 = nil

    __real_registers[71].PromptButtonHoldBegan:Connect(function(a1)
        -- Line: 499
        -- upvalues: u2366 (ref), u2301 (ref), u2302 (ref), u2303 (ref), HumanoidRootPart (val), Parent (val)
        -- upvalues: RunService (val), u5910 (ref), u5740 (val), u5777 (val), u5844 (ref), u5877 (ref), u5811 (val)
        -- upvalues: u5634 (val), u5667 (val), u5700 (val)
        local Attribute = a1:GetAttribute("RRLoot")

        if not Attribute and not a1:GetAttribute("RRStill") then
            return
        end

        if a1.HoldDuration <= 0 then
            return
        end

        u2366 = a1
        u2301 = true
        local Parent_3 = a1.Parent
        u2302 = if not Parent_3 then
            nil
        else
            Parent_3:IsA("Attachment") and Parent_3.WorldPosition
                or Parent_3:IsA("BasePart") and Parent_3.Position or nil

        if u2303 then
            local track = u2303.track

            if track and track.IsPlaying then
                track:Stop(0.1)
            end

            u2303 = nil
        end

        HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, HumanoidRootPart.AssemblyLinearVelocity.Y, 0)

        if not Attribute then
            return
        end

        if u2302 then
            local Parent_2, v1
            local v2 = u2302

            if Parent_3:IsA("BasePart") then
                Parent_2 = Parent_3

                if not Parent_2 then
                    if not Parent_3.Parent or not Parent_3.Parent:IsA("BasePart") then
                        Parent_2 = nil
                    else
                        Parent_2 = Parent_3.Parent

                        if not Parent_2 then
                            Parent_2 = nil
                        end
                    end
                end
            elseif not Parent_3.Parent or not Parent_3.Parent:IsA("BasePart") then
                Parent_2 = nil
            else
                Parent_2 = Parent_3.Parent

                if not Parent_2 then
                    Parent_2 = nil
                end
            end

            local v3 = false

            if Parent_2 then
                local success, err = pcall(function()
                    -- Line: 522
                    -- upvalues: Parent_2 (val), HumanoidRootPart (upval), u2302 (upval)
                    return Parent_2:GetClosestPointOnSurface((Vector3.new(HumanoidRootPart.Position.X, u2302.Y, HumanoidRootPart.Position.Z)))
                end)

                if success and err then
                    v2 = err
                end

                local v4 = Parent_2.CFrame:PointToObjectSpace(HumanoidRootPart.Position)
                v1 = false

                if (math.abs(v4.X)) < Parent_2.Size.X / 2 then
                    v1 = false

                    if (math.abs(v4.Z)) < Parent_2.Size.Z / 2 then
                        v1 = (math.abs(v4.Y)) < Parent_2.Size.Y / 2 + 3
                    end
                end

                v3 = v1
            end

            local v5 = (HumanoidRootPart.Position - v2) * Vector3.new(1, 0, 1)
            local Magnitude = v5.Magnitude
            local Attribute_2 = a1:GetAttribute("RRBreak")
            v1 = if not Attribute_2 then 1.6 else 1.9

            if not v3 and Magnitude > 0.05 then
                local u187, u190, u191, u192, v6, v7

                if not Attribute_2 then
                    if not Attribute_2 and Magnitude < v1 - 0.1 then
                        u187 = v5.Unit * (v1 - Magnitude)

                        if 5 < u187.Magnitude then
                            u187 = u187.Unit * 5
                        end

                        v7 = RaycastParams.new()
                        v7.FilterType = Enum.RaycastFilterType.Exclude
                        v7.FilterDescendantsInstances = {Parent}
                        v7.RespectCanCollide = true
                        v6 = workspace:Raycast(HumanoidRootPart.Position, u187 + u187.Unit * 0.8, v7)

                        if v6 then
                            u187 = u187.Unit * math.max(0, v6.Distance - 0.8)
                        end

                        u190 = os.clock()
                        u191 = 0
                        u192 = nil
                        u192 = (RunService.Heartbeat:Connect(function()
                            -- Line: 546
                            -- upvalues: u2301 (upval), u2366 (upval), a1 (val), u192 (ref), u190 (val)
                            -- upvalues: HumanoidRootPart (upval), u187 (ref), u191 (ref)
                            if u2301 and u2366 == a1 then
                                local v1 = math.min(1, ((os.clock()) - u190) / 0.2)
                                local v2 = HumanoidRootPart
                                v2.CFrame = v2.CFrame + u187 * (v1 - u191)
                                u191 = v1

                                if v1 >= 1 then
                                    u192:Disconnect()
                                end

                                return
                            end

                            u192:Disconnect()
                        end))
                    end
                elseif 0.25 < (math.abs(Magnitude - v1))
                    or not Attribute_2 and Magnitude < v1 - 0.1 then
                    u187 = v5.Unit * (v1 - Magnitude)

                    if 5 < u187.Magnitude then
                        u187 = u187.Unit * 5
                    end

                    v7 = RaycastParams.new()
                    v7.FilterType = Enum.RaycastFilterType.Exclude
                    v7.FilterDescendantsInstances = {Parent}
                    v7.RespectCanCollide = true
                    v6 = workspace:Raycast(HumanoidRootPart.Position, u187 + u187.Unit * 0.8, v7)

                    if v6 then
                        u187 = u187.Unit * math.max(0, v6.Distance - 0.8)
                    end

                    u190 = os.clock()
                    u191 = 0
                    u192 = nil
                    u192 = (RunService.Heartbeat:Connect(function()
                        -- Line: 546
                        -- upvalues: u2301 (upval), u2366 (upval), a1 (val), u192 (ref), u190 (val)
                        -- upvalues: HumanoidRootPart (upval), u187 (ref), u191 (ref)
                        if u2301 and u2366 == a1 then
                            local v1 = math.min(1, ((os.clock()) - u190) / 0.2)
                            local v2 = HumanoidRootPart
                            v2.CFrame = v2.CFrame + u187 * (v1 - u191)
                            u191 = v1

                            if v1 >= 1 then
                                u192:Disconnect()
                            end

                            return
                        end

                        u192:Disconnect()
                    end))
                end
            end
        end

        local v8 = u5910

        if v8 and v8.IsPlaying then
            v8:Stop(0.1)
        end

        if not a1:GetAttribute("RRBreak") or not u5740 or not u5777 then
            u5844 = u5634
            u5877 = u5667
            u5910 = u5700
        else
            u5844 = u5740
            u5877 = u5777
            u5910 = u5811
        end

        v8 = u5844
        local u227 = u5877

        if v8 and not v8.IsPlaying then
            v8:Play(0.15, 1)
        end

        task.delay(
            math.max(0.1, (v8 and 0 < v8.Length and v8.Length or 0.7) - 0.1),
            function() -- Line: 563; upvalues: u2301 (upval), u2366 (upval), a1 (val), u227 (val)
                if u2301 and u2366 == a1 and u227 and not u227.IsPlaying then
                    u227:Play(0.15, 1)
                end
            end
        )
    end)

    local function v78(a1) -- Line: 567; upvalues: u2366 (ref), endLoot (val)
        if u2366 == a1 then
            u2366 = nil
            endLoot()
        end
    end

    __real_registers[71].PromptButtonHoldEnded:Connect(v78)
    __real_registers[71].PromptTriggered:Connect(v78)
    __real_registers[71].PromptHidden:Connect(v78)

    __real_registers[71] = function(a1, a2) -- Line: 576
        return a1 and 0 < a1.Length and a1.Length or a2
    end

    local function stopKnockTracks(a1)
        -- Line: 577
        -- upvalues: u7045 (val), u7310 (val), u7782 (val), u7098 (val), u2307 (ref)
        for i, j in u7045 do
            if j and j.IsPlaying then
                j:Stop(a1 or 0.2)
            end
        end

        for k, n in u7310 do
            if n and n.IsPlaying then
                n:Stop(a1 or 0.2)
            end
        end

        if u7782 and u7782.IsPlaying then
            u7782:Stop(a1 or 0.2)
        end

        if u7098 and u7098.IsPlaying then
            u7098:Stop(a1 or 0.2)
        end

        u2307 = 0
    end

    function v78()
        -- Line: 583
        -- upvalues: Parent (val), u2306 (ref), stopLocomotion (val), u2301 (ref), u2302 (ref), u5844 (ref), u5877 (ref)
        -- upvalues: stopArrestTracks (val), u7759 (val), u7746 (val), u7753 (val), u3565 (ref), u3596 (ref)
        -- upvalues: Humanoid (val), u7782 (val), u2310 (ref), u7310 (val), u2309 (ref), u6015 (val), u5973 (val)
        -- upvalues: u5992 (val), stopFalls (val), stopKnockTracks (val), u6051 (val), u7123 (val), u6065 (val)
        -- upvalues: u6034 (val), u7171 (val), u7690 (val), Players (val), u6076 (val)
        local v1, v2, v3, v4, v5
        local Attribute = Parent:GetAttribute("RRState")
        local v6 = u2306
        u2306 = Attribute

        if Attribute == "Knocked" then
            stopLocomotion()

            if u2301 then
                local IsPlaying
                u2301 = false
                u2302 = nil

                if not u5844 then
                    if u5877 then
                        IsPlaying = u5877.IsPlaying
                    end
                elseif not u5844.IsPlaying and u5877 then
                    IsPlaying = u5877.IsPlaying
                end

                v2 = u5844

                if v2 and v2.IsPlaying then
                    v2:Stop(0.1)
                end

                v2 = u5877

                if v2 and v2.IsPlaying then
                    v2:Stop(0.15)
                end
            end

            stopArrestTracks(0.2)

            if u7759 and u7759.IsPlaying then
                u7759:Stop(0.1)
            end

            if u7746 and u7746.IsPlaying then
                u7746:Stop(0.1)
            end

            if u7753 and u7753.IsPlaying then
                u7753:Stop(0.1)
            end

            u3565 = false
            u3596 = false

            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)

            if u7782 and not u7782.IsPlaying then
                u7782:Play(0.35, 1)
            end

            local Attribute_2 = Parent:GetAttribute("KnockDir")

            if Attribute_2 ~= "Car" and not u2310 then
                local F = u7310[Attribute_2]

                if not F then
                    F = u7310.F
                end

                if F then
                    F:Play(0.08)

                    u2309 = os.clock() + 1.1
                    task.delay(
                        math.max(0.2, (F and 0 < F.Length and F.Length or 1.33) - 0.25),
                        function() -- Line: 599; upvalues: F (val)
                            if F and F.IsPlaying then
                                F:Stop(0.3)
                            end
                        end
                    )

                    return
                end
            end

            return
        end

        if Attribute == "Tumble" then
            stopArrestTracks(0.15)
            return
        end

        if Attribute == "Surrender" then
            stopLocomotion()

            if u2301 then
                local IsPlaying_2
                u2301 = false
                u2302 = nil

                if not u5844 then
                    if u5877 then
                        IsPlaying_2 = u5877.IsPlaying
                    end
                elseif not u5844.IsPlaying and u5877 then
                    IsPlaying_2 = u5877.IsPlaying
                end

                v2 = u5844

                if v2 and v2.IsPlaying then
                    v2:Stop(0.1)
                end

                v2 = u5877

                if v2 and v2.IsPlaying then
                    v2:Stop(0.15)
                end
            end

            if u7759 and u7759.IsPlaying then
                u7759:Stop(0.1)
            end

            if u7746 and u7746.IsPlaying then
                u7746:Stop(0.1)
            end

            if u7753 and u7753.IsPlaying then
                u7753:Stop(0.1)
            end

            u3565 = false
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)

            if u6015 and u6015.IsPlaying then
                u6015:Stop(0.1)
            end

            if u5973 then
                u5973:Play(0.15)
            end

            v2 = u5973
            local Length_2 = v2 and 0 < v2.Length and v2.Length or 0.8

            task.delay(
                math.max(0.1, Length_2 - 0.15),
                function() -- Line: 614; upvalues: u2306 (upval), u5992 (upval)
                    if u2306 == "Surrender" then
                        local v1 = u5992

                        if v1 and not v1.IsPlaying then
                            v1:Play(0.2, 1)
                        end
                    end
                end
            )

            task.delay(
                math.max(0.1, Length_2 + 0.1),
                function() -- Line: 615; upvalues: u2306 (upval), u5973 (upval)
                    if u2306 == "Surrender" then
                        local v1 = u5973

                        if v1 and v1.IsPlaying then
                            v1:Stop(0.2)
                        end
                    end
                end
            )

            return
        end

        if Attribute == "Arrested" then
            stopLocomotion()

            if u2301 then
                local IsPlaying_3
                u2301 = false
                u2302 = nil

                if not u5844 then
                    if u5877 then
                        IsPlaying_3 = u5877.IsPlaying
                    end
                elseif not u5844.IsPlaying and u5877 then
                    IsPlaying_3 = u5877.IsPlaying
                end

                v2 = u5844

                if v2 and v2.IsPlaying then
                    v2:Stop(0.1)
                end

                v2 = u5877

                if v2 and v2.IsPlaying then
                    v2:Stop(0.15)
                end
            end

            stopFalls(0.3)
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)

            local Attribute_3 = Parent:GetAttribute("ArrestFrom")
            v2 = 0
            local u251 = nil

            if Attribute_3 == "Knocked" then
                stopKnockTracks(0.3)

                v4 = u6051 or u7123
                u251 = v4

                if u251 then
                    v4 = if u251 ~= u7123 then 1 else 1.3
                    u251:Play(0.25, 1, v4)

                    v5 = u251
                    v2 = (v5 and 0 < v5.Length and v5.Length or 1.3) / v4
                end
            elseif u6065 then
                u251 = u6065

                if not u251.IsPlaying then
                    u251:Play(0.2)
                end

                local v7 = u251
                v2 = math.max(0.3, ((v7 and 0 < v7.Length and v7.Length or 5) - u251.TimePosition) / (math.max(0.05, u251.Speed)))
            end

            v4 = u5973

            if v4 and v4.IsPlaying then
                v4:Stop(0.2)
            end

            if u6034 ~= u5992 then
                v4 = u5992

                if v4 and v4.IsPlaying then
                    v4:Stop(0.3)
                end
            end

            task.delay(
                math.max(0, v2 - 0.3),
                function() -- Line: 638; upvalues: u2306 (upval), u6034 (upval), u251 (ref)
                    if u2306 ~= "Arrested" then
                        return
                    end

                    local v1 = u6034

                    if v1 and not v1.IsPlaying then
                        v1:Play(0.3, 1)
                    end

                    if u251 then
                        v1 = u251

                        if v1 and v1.IsPlaying then
                            v1:Stop(0.35)
                        end
                    end
                end
            )

            return
        end

        if Attribute == "GettingUp" then
            stopKnockTracks(0.3)
            stopFalls(0.3)
            u7123:Play(0.25, 1, 1.25)

            v3 = os.clock()
            v5 = u7123
            u2309 = v3 + (v5 and 0 < v5.Length and v5.Length or 3.33) / 1.25 - 0.2

            return
        end

        if Attribute == "Dead" then
            stopKnockTracks(0.2)
            stopFalls(0.2)
            stopArrestTracks(0.2)
            u7171:Play(0.2)

            local delay_5 = task.delay
            v5 = u7171

            delay_5(
                math.max(0.2, (v5 and 0 < v5.Length and v5.Length or 1.5) - 0.08),
                function() -- Line: 650; upvalues: u7171 (upval)
                    if u7171.IsPlaying then
                        u7171:AdjustSpeed(0)
                    end
                end
            )

            return
        end

        stopKnockTracks(0.3)

        if not u2310 then
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        end

        if v6 == "Surrender" then
            v1 = u5992

            if v1 and v1.IsPlaying then
                v1:Stop(0.25)
            end

            v1 = u5973

            if v1 and v1.IsPlaying then
                v1:Stop(0.2)
            end

            if u7690.handsup then
                for i, j in u7690.handsup do
                    if j and j.IsPlaying then
                        j:Stop(0.2)
                    end
                end
            end

            if u6015 then
                u6015:Play(0.15)

                v3 = os.clock()
                u2309 = v3 + (u6015 and 0 < u6015.Length and u6015.Length or 0.67) - 0.1
            end
        elseif v6 == "Arrested" then
            stopArrestTracks(0.3)

            if u7123 then
                v1 = u7123

                if v1 and v1.IsPlaying then
                    v1:Stop(0.3)
                end
            end

            if Players.LocalPlayer:GetAttribute("RRDetainedUntil") then
                v1 = u6076

                if v1 and v1.IsPlaying then
                    v1:Stop(0.3)
                end
            elseif u6076 then
                if not u6076.IsPlaying then
                    u6076:Play(0.2)
                end

                v4 = u6076
                v1 = ((v4 and 0 < v4.Length and v4.Length or 5) - u6076.TimePosition)
                    / math.max(0.05, u6076.Speed)
                u2309 = (os.clock()) + math.max(0, v1 - 0.3)

                task.delay(
                    math.max(0.1, v1 - 0.3),
                    function() -- Line: 670; upvalues: u6076 (upval)
                        local v1 = u6076

                        if v1 and v1.IsPlaying then
                            v1:Stop(0.3)
                        end
                    end
                )
            end
        end

        if v6 == "GettingUp" then
            task.delay(
                0.1,
                function() -- Line: 673; upvalues: u2306 (upval), u7123 (upval)
                    if u2306 == nil then
                        local v1 = u7123

                        if v1 and v1.IsPlaying then
                            v1:Stop(0.35)
                        end
                    end
                end
            )
        end
    end

    ;(Parent:GetAttributeChangedSignal("RRState")):Connect(v78)

    if Parent:GetAttribute("RRState") then
        task.defer(v78)
    end

    local function syncTo(a1, a2, a3) -- Line: 683
        local Length = a1 and 0 < a1.Length and a1.Length or a3
        local v1 = Length / math.max(0.5, a3)

        if a1.IsPlaying then
            a1:AdjustSpeed(v1)
        else
            a1:Play(0.2, 1, v1)
        end

        a1.TimePosition = math.clamp((workspace:GetServerTimeNow() - a2) * v1, 0, (math.max(0, Length - 0.05)))
    end

    ;(Parent:GetAttributeChangedSignal("ArrestingSince")):Connect(function()
        -- Line: 689
        -- upvalues: Parent (val), u2306 (ref), u6065 (val), u5973 (val), u5992 (val), u7690 (val), syncTo (val)
        -- upvalues: Roles (val)
        local Attribute = Parent:GetAttribute("ArrestingSince")

        if u2306 == "Surrender" and u6065 then
            if not Attribute then
                task.delay(
                    0.15,
                    function() -- Line: 698; upvalues: u2306 (upval), Parent (upval), u6065 (upval), u5992 (upval)
                        if u2306 == "Surrender" and not Parent:GetAttribute("ArrestingSince") then
                            local v1 = u6065

                            if v1 and v1.IsPlaying then
                                v1:Stop(0.3)
                            end

                            v1 = u5992

                            if v1 and not v1.IsPlaying then
                                v1:Play(0.3, 1)
                            end
                        end
                    end
                )
                return
            end

            if u5973 and u5973.IsPlaying then
                u5973:Stop(0.2)
            end

            local v1 = u5992

            if v1 and v1.IsPlaying then
                v1:Stop(0.3)
            end

            if u7690.handsup then
                for i, j in u7690.handsup do
                    if j and j.IsPlaying then
                        j:Stop(0.2)
                    end
                end
            end

            syncTo(u6065, Attribute, Roles.ARREST_HOLD)
        end
    end)

    ;(Parent:GetAttributeChangedSignal("ReleasingSince")):Connect(function()
        -- Line: 703
        -- upvalues: Parent (val), u2306 (ref), u6076 (val), syncTo (val), Roles (val), u6034 (val)
        local Attribute = Parent:GetAttribute("ReleasingSince")

        if u2306 == "Arrested" and u6076 then
            if not Attribute then
                task.delay(
                    0.15,
                    function() -- Line: 710; upvalues: u2306 (upval), Parent (upval), u6076 (upval), u6034 (upval)
                        if u2306 == "Arrested" and not Parent:GetAttribute("ReleasingSince") then
                            local v1 = u6076

                            if v1 and v1.IsPlaying then
                                v1:Stop(0.3)
                            end

                            v1 = u6034

                            if v1 and not v1.IsPlaying then
                                v1:Play(0.3, 1)
                            end
                        end
                    end
                )
                return
            end

            syncTo(u6076, Attribute, Roles.RELEASE_HOLD)

            local v1 = u6034

            if v1 and v1.IsPlaying then
                v1:Stop(0.3)
            end
        end
    end)

    local u2456 = RaycastParams.new()
    u2456.FilterType = Enum.RaycastFilterType.Exclude
    u2456.FilterDescendantsInstances = {Parent}
    u2456.RespectCanCollide = true
    local u2461 = nil

    local function tellServer(...) -- Line: 722; upvalues: u2461 (ref), ReplicatedStorage (val)
        u2461 = u2461 or (ReplicatedStorage:WaitForChild("RobRushCharacter")):FindFirstChild("CharacterEvent")

        if u2461 then
            u2461:FireServer(...)
        end
    end

    local function startLaunch(a1, a2)
        -- Line: 732
        -- upvalues: u2299 (ref), u2310 (ref), stopLocomotion (val), u2301 (ref), u2302 (ref), u5844 (ref), u5877 (ref)
        -- upvalues: u7759 (val), u7746 (val), u7753 (val), u3596 (ref), Humanoid (val), HumanoidRootPart (val)
        -- upvalues: u7139 (val), u2306 (ref), u2311 (ref), u2312 (ref), u2309 (ref), Parent (val), tellServer (val)
        -- upvalues: u7123 (val)
        if not u2299 and not u2310 then
            local full
            u2310 = true

            stopLocomotion()

            if u2301 then
                local IsPlaying
                u2301 = false
                u2302 = nil

                if not u5844 then
                    if u5877 then
                        IsPlaying = u5877.IsPlaying
                    end
                elseif not u5844.IsPlaying and u5877 then
                    IsPlaying = u5877.IsPlaying
                end

                local v1 = u5844

                if v1 and v1.IsPlaying then
                    v1:Stop(0.1)
                end

                v1 = u5877

                if v1 and v1.IsPlaying then
                    v1:Stop(0.15)
                end
            end

            if u7759 and u7759.IsPlaying then
                u7759:Stop(0.05)
            end

            if u7746 and u7746.IsPlaying then
                u7746:Stop(0.05)
            end

            if u7753 and u7753.IsPlaying then
                u7753:Stop(0.05)
            end

            u3596 = false
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)

            local v2 = Vector3.new(a1.X, 0, a1.Z)
            local Unit = 0.1 < v2.Magnitude and v2.Unit
                or HumanoidRootPart.CFrame.LookVector
            local v3 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
            local u89 = u7139[if not (0.1 < v3.Magnitude) then "F" else if not ((v3.Unit:Dot(Unit)) < -0.2) then "F" else "B"]
            local u104 = true

            if a2 ~= true then
                u104 = u2306 == "Knocked"
            end

            if u104 then
                full = u89.knock
            else
                full = u89.full

                if not full then
                    full = u89.knock
                end
            end

            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            u2311 = 0.1 < v2.Magnitude and Unit * math.min(v2.Magnitude * 0.5, 40)
                or Vector3.new(0, 0, 0)
            u2312 = 3.2
            u2309 = os.clock() + 15

            if full then
                full:Play(0.25)
            end

            task.spawn(function()
                -- Line: 752
                -- upvalues: full (val), u89 (val), Parent (upval), Humanoid (upval), u2310 (upval), u2309 (upval)
                -- upvalues: tellServer (upval), HumanoidRootPart (upval), u104 (val), u7123 (upval)
                local Attribute, Attribute_2, v1, v2, wait
                local v3 = os.clock()

                if full and full == u89.full then
                    local v4 = os.clock()

                    while full.Length <= 0 do
                        if not (os.clock() - v4 < 0.5) then
                            break
                        end

                        task.wait()
                    end

                    if 0 < full.Length then
                        full:AdjustSpeed((math.clamp(full.Length / 2, 0.5, 4)))
                    end
                end

                local function st() -- Line: 762; upvalues: Parent (upval)
                    return Parent:GetAttribute("RRState")
                end

                local function alive() -- Line: 763; upvalues: Parent (upval), Humanoid (upval)
                    local v1 = false

                    if Parent.Parent ~= nil then
                        v1 = false

                        if 0 < Humanoid.Health then
                            v1 = Parent:GetAttribute("RRState") ~= "Dead"
                        end
                    end

                    return v1
                end

                local function waitClip(a1) -- Line: 764; upvalues: Parent (upval), Humanoid (upval), full (upval)
                    local v1

                    while true do
                        v1 = false

                        if Parent.Parent ~= nil then
                            v1 = false

                            if 0 < Humanoid.Health then
                                v1 = Parent:GetAttribute("RRState") ~= "Dead"
                            end
                        end

                        if not v1 then
                            return false
                        end

                        if full and full.IsPlaying and not (a1 <= full.TimePosition) then
                            task.wait()
                            continue
                        end

                        return true
                    end
                end

                local function backUp()
                    -- Line: 771
                    -- upvalues: u2310 (upval), u2309 (upval), Parent (upval), Humanoid (upval), tellServer (upval)
                    u2310 = false
                    u2309 = 0
                    local Attribute = Parent:GetAttribute("RRState")

                    if Attribute == nil or Attribute == "Tumble" then
                        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                    end

                    tellServer("up")
                end

                task.wait(0.9)

                local Cars = workspace:FindFirstChild("Cars")

                if Cars and Parent.Parent then
                    local v5
                    local Position = HumanoidRootPart.Position
                    local v6 = OverlapParams.new()
                    v6.FilterType = Enum.RaycastFilterType.Include
                    v6.FilterDescendantsInstances = {Cars}

                    for i, j in {0, 2.5, -2.5, 5, -5, 7.5, -7.5, 10, -10} do
                        v5 = Position + HumanoidRootPart.CFrame.RightVector * j

                        if #workspace:GetPartBoundsInBox(CFrame.new(v5), Vector3.new(2.4000000953674316, 5, 2.4000000953674316), v6)
                            == 0 then
                            if j == 0 then
                                break
                            end

                            HumanoidRootPart.CFrame = HumanoidRootPart.CFrame.Rotation + v5
                            break
                        end
                    end
                end

                local Length = full and 0 < full.Length and full.Length or 4.7

                if full ~= u89.knock then
                    if full == u89.full then
                        if not waitClip(u89.rise) then
                            u2310 = false
                            return
                        end

                        if Parent:GetAttribute("RRState") == "Knocked" then
                            v2 = full

                            if v2 and v2.IsPlaying then
                                v2:Stop(0.4)
                            end

                            u2310 = false

                            return
                        end

                        if not waitClip(Length - math.max(1, full.Speed) * 0.25) then
                            u2310 = false
                            return
                        end

                        v2 = full

                        if v2 and v2.IsPlaying then
                            v2:Stop(0.25)
                        end

                        v2 = 2 - (os.clock() - v3)

                        if v2 > 0 then
                            task.wait(v2)
                        end

                        u2310 = false
                        u2309 = 0
                        Attribute = Parent:GetAttribute("RRState")

                        if Attribute == nil or Attribute == "Tumble" then
                            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                        end

                        tellServer("up")

                        return
                    end

                    v2 = full

                    if v2 and v2.IsPlaying then
                        v2:Stop(0.3)
                    end

                    u7123:Play(0.3, 1, 1.3)

                    u7123.TimePosition = u89.outFrom
                    wait = task.wait
                    v1 = u7123

                    wait((math.max(0.2, ((v1 and 0 < v1.Length and v1.Length or 3.33) - u89.outFrom) / 1.3 - 0.2)))

                    v2 = u7123

                    if v2 and v2.IsPlaying then
                        v2:Stop(0.3)
                    end

                    v2 = false

                    if Parent.Parent ~= nil then
                        v2 = false

                        if 0 < Humanoid.Health then
                            v2 = Parent:GetAttribute("RRState") ~= "Dead"
                        end
                    end

                    if v2 and Parent:GetAttribute("RRState") ~= "Knocked" then
                        u2310 = false
                        u2309 = 0
                        Attribute_2 = Parent:GetAttribute("RRState")

                        if Attribute_2 == nil or Attribute_2 == "Tumble" then
                            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                        end

                        tellServer("up")

                        return
                    end

                    u2310 = false

                    return
                end

                if not u104
                    and Parent:GetAttribute("RRState") ~= "Knocked"
                    and waitClip(u89.cut)
                    and Parent:GetAttribute("RRState") ~= "Knocked" then
                    if full == u89.full then
                        if not waitClip(u89.rise) then
                            u2310 = false
                            return
                        end

                        if Parent:GetAttribute("RRState") == "Knocked" then
                            v2 = full

                            if v2 and v2.IsPlaying then
                                v2:Stop(0.4)
                            end

                            u2310 = false

                            return
                        end

                        if not waitClip(Length - math.max(1, full.Speed) * 0.25) then
                            u2310 = false
                            return
                        end

                        v2 = full

                        if v2 and v2.IsPlaying then
                            v2:Stop(0.25)
                        end

                        v2 = 2 - (os.clock() - v3)

                        if v2 > 0 then
                            task.wait(v2)
                        end

                        u2310 = false
                        u2309 = 0
                        Attribute = Parent:GetAttribute("RRState")

                        if Attribute == nil or Attribute == "Tumble" then
                            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                        end

                        tellServer("up")

                        return
                    end

                    v2 = full

                    if v2 and v2.IsPlaying then
                        v2:Stop(0.3)
                    end

                    u7123:Play(0.3, 1, 1.3)

                    u7123.TimePosition = u89.outFrom
                    wait = task.wait
                    v1 = u7123

                    wait((math.max(0.2, ((v1 and 0 < v1.Length and v1.Length or 3.33) - u89.outFrom) / 1.3 - 0.2)))

                    v2 = u7123

                    if v2 and v2.IsPlaying then
                        v2:Stop(0.3)
                    end

                    v2 = false

                    if Parent.Parent ~= nil then
                        v2 = false

                        if 0 < Humanoid.Health then
                            v2 = Parent:GetAttribute("RRState") ~= "Dead"
                        end
                    end

                    if v2 and Parent:GetAttribute("RRState") ~= "Knocked" then
                        u2310 = false
                        u2309 = 0
                        Attribute_2 = Parent:GetAttribute("RRState")

                        if Attribute_2 == nil or Attribute_2 == "Tumble" then
                            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                        end

                        tellServer("up")

                        return
                    end

                    u2310 = false

                    return
                end

                v2 = false

                if Parent.Parent ~= nil then
                    v2 = false

                    if 0 < Humanoid.Health then
                        v2 = Parent:GetAttribute("RRState") ~= "Dead"
                    end
                end

                if v2 then
                    waitClip(Length - 0.3)

                    v2 = full

                    if v2 and v2.IsPlaying then
                        v2:Stop(0.3)
                    end
                end

                u2310 = false
            end)
        end
    end

    local function knockedByCar(a1)
        -- Line: 824
        -- upvalues: u2299 (ref), u2310 (ref), u2306 (ref), u2311 (ref), u7098 (val)
        if not u2299 and not u2310 and u2306 == "Knocked" then
            u2310 = true
            local v1 = Vector3.new(a1.X, 0, a1.Z)
            u2311 = 0.1 < v1.Magnitude
                and v1.Unit * math.min(v1.Magnitude * 0.35, 16)
                or Vector3.new(0, 0, 0)

            if u7098 then
                u7098:Play(0.1)
            end

            local delay = task.delay
            local v2 = u7098

            delay(
                math.max(0.3, (v2 and 0 < v2.Length and v2.Length or 3) - 0.3),
                function() -- Line: 830; upvalues: u7098 (upval), u2310 (upval)
                    local v1 = u7098

                    if v1 and v1.IsPlaying then
                        v1:Stop(0.3)
                    end

                    u2310 = false
                end
            )
        end
    end

    local u2487 = nil

    local function onReviving(a1, a2, a3, a4)
        -- Line: 839
        -- upvalues: u2313 (ref), u2314 (ref), stopLocomotion (val), u2301 (ref), u2302 (ref), u5844 (ref), u5877 (ref)
        -- upvalues: u6084 (val), u6089 (val), u2487 (ref), Roles (val), u7186 (val), u7200 (val), u7213 (val)
        -- upvalues: u2309 (ref)
        local v1

        if not a2 then
            if u2313 then
                u2313 = nil
                u2314 = nil

                if u7186 and u7186.IsPlaying then
                    u7186:Stop(0.15)
                end

                local v2 = u7200

                if v2 and v2.IsPlaying then
                    v2:Stop(0.2)
                end

                if u2487 then
                    v2 = u2487

                    if v2 and v2.IsPlaying then
                        v2:Stop(0.25)
                    end

                    u2487 = nil

                    return
                end

                if a3 then
                    u7213:Play(0.1)

                    u2309 = os.clock() + 0.6
                    task.delay(
                        0.75,
                        function() -- Line: 864; upvalues: u7213 (upval)
                            local v1 = u7213

                            if v1 and v1.IsPlaying then
                                v1:Stop(0.25)
                            end
                        end
                    )
                end
            end

            return
        end

        if u2313 then
            return
        end

        u2313 = a1
        local HumanoidRootPart = false

        if typeof(a1) == "Instance" then
            HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")
        end

        u2314 = HumanoidRootPart and HumanoidRootPart.Position or nil
        stopLocomotion()

        if u2301 then
            local IsPlaying
            u2301 = false
            u2302 = nil

            if not u5844 then
                if u5877 then
                    IsPlaying = u5877.IsPlaying
                end
            elseif not u5844.IsPlaying and u5877 then
                IsPlaying = u5877.IsPlaying
            end

            v1 = u5844

            if v1 and v1.IsPlaying then
                v1:Stop(0.1)
            end

            v1 = u5877

            if v1 and v1.IsPlaying then
                v1:Stop(0.15)
            end
        end

        v1 = not (a4 ~= "cuff") and u6084 or not (a4 ~= "release") and u6089 or nil

        if not v1 then
            u7186:Play(0.15)

            task.delay(
                math.max(0.1, (u7186 and 0 < u7186.Length and u7186.Length or 0.77) - 0.1),
                function() -- Line: 854; upvalues: u2313 (upval), a1 (val), u7200 (upval)
                    if u2313 == a1 then
                        u7200:Play(0.15)
                    end
                end
            )

            return
        end

        u2487 = v1
        local ARREST_HOLD = not (a4 ~= "cuff") and Roles.ARREST_HOLD or Roles.RELEASE_HOLD

        v1:Play(0.15, 1, (v1 and 0 < v1.Length and v1.Length or ARREST_HOLD) / ARREST_HOLD)
    end

    local function arrestFallen(a1)
        -- Line: 870
        -- upvalues: u2306 (ref), HumanoidRootPart (val), u3553 (val), u2311 (ref)
        if u2306 ~= "Arrested" then
            return
        end

        local v1 = Vector3.new(a1.X, 0, a1.Z)
        local u21 = u3553[if not (0.1 < v1.Magnitude) then "F" else if not ((HumanoidRootPart.CFrame.LookVector:Dot(v1.Unit)) < 0) then "F" else "B"]

        if not u21 then
            return
        end

        if u3553.F and u3553.F.IsPlaying then
            return
        end

        if u3553.B and u3553.B.IsPlaying then
            return
        end

        u21:Play(0.1)

        u2311 = 0.1 < v1.Magnitude and v1.Unit * math.min(v1.Magnitude * 0.3, 14)
            or Vector3.new(0, 0, 0)
        task.delay(
            math.max(0.2, (u21 and 0 < u21.Length and u21.Length or 4.5) - 0.3),
            function() -- Line: 878; upvalues: u21 (val)
                if u21 and u21.IsPlaying then
                    u21:Stop(0.3)
                end
            end
        )
    end

    local u2506 = 0
    local u2508 = RaycastParams.new()
    u2508.FilterType = Enum.RaycastFilterType.Exclude
    u2508.FilterDescendantsInstances = {Parent}
    u2508.RespectCanCollide = true

    local function v79() -- Line: 894; upvalues: ReplicatedStorage (val)
        local success, err = pcall(function() -- Line: 896; upvalues: ReplicatedStorage (upval)
            return require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Rig"))
        end)
        return (success and err and err.HEIGHT or 5.2) / 1.733
    end

    local function v80() -- Line: 900; upvalues: HumanoidRootPart (val), Humanoid (val)
        return HumanoidRootPart.Position.Y
            - (Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2)
    end

    local function smashPoint(a1, a2) -- Line: 902; upvalues: Parent (val)
        if typeof(a1) == "Instance" and a1:IsA("BasePart") then
            local Magnitude, err_2, success_2, v1
            local v2 = nil
            local v3 = nil
            local v4 = OverlapParams.new()
            v4.FilterType = Enum.RaycastFilterType.Exclude
            v4.FilterDescendantsInstances = {Parent}

            for i, j in workspace:GetPartBoundsInBox(a1.CFrame, a1.Size + Vector3.new(1.2000000476837158, 1.2000000476837158, 1.2000000476837158), v4) do
                if j:HasTag("RRGlass") and j.Transparency < 0.99 then
                    success_2, err_2 = pcall(function() -- Line: 910; upvalues: j (val), a2 (val)
                        return j:GetClosestPointOnSurface(a2)
                    end)
                    v1 = success_2 and err_2 or j.Position
                    Magnitude = (v1 - a2).Magnitude

                    if not v3 or Magnitude < v3 then
                        v2 = v1
                        v3 = Magnitude
                    end
                end
            end

            if not v2 then
                local success, err = pcall(function() -- Line: 917; upvalues: a1 (val), a2 (val)
                    return a1:GetClosestPointOnSurface(a2)
                end)
                v2 = success and err or a1.Position
            end

            return v2
        end

        return nil
    end

    local function doSmash(a1)
        -- Line: 922
        -- upvalues: u2506 (ref), HumanoidRootPart (val), ReplicatedStorage (val), smashPoint (val), Humanoid (val)
        -- upvalues: u2508 (val), RunService (val), u2301 (ref), u2302 (ref), u5601 (val), u2309 (ref), u6187 (val)
        -- upvalues: u7223 (val), u7230 (val)
        local v1
        u2506 = os.clock()
        local Anchored = HumanoidRootPart.Anchored
        HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        local success, err = pcall(function() -- Line: 896; upvalues: ReplicatedStorage (upval)
            return require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Rig"))
        end)
        local v2 = (success and err and err.HEIGHT or 5.2) / 1.733
        local v3 = smashPoint(a1, (Vector3.new(HumanoidRootPart.Position.X, HumanoidRootPart.Position.Y - (Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2) + 1.39 * v2, HumanoidRootPart.Position.Z)))
        local u80 = {Forward = 1}
        local v4 = 0.63

        if v3 then
            local v5 = (v3.Y
                - (HumanoidRootPart.Position.Y
                    - (Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2)))
                / v2

            if v5 <= 1.05 then
                u80 = {Down = 1}
                v4 = 0.59
            elseif v5 >= 1.88 then
                u80 = {Up = 1}
                v4 = 0.25
            elseif not (v5 < 1.39) then
                v1 = (v5 - 1.39) / 0.49
                u80 = {Forward = 1 - v1, Up = v1}
                v4 = 0.63 + -0.38 * v1
            else
                v1 = (v5 - 1.05) / 0.33999999999999986
                u80 = {Down = 1 - v1, Forward = v1}
                v4 = 0.59 + 0.040000000000000036 * v1
            end
        end

        local u133 = Vector3.new(0, 0, 0)

        if v3 then
            v1 = (v3 - HumanoidRootPart.Position) * Vector3.new(1, 0, 1)

            if 0.05 < v1.Magnitude then
                HumanoidRootPart.CFrame = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart.Position + v1)
                u133 = v1.Unit * (v1.Magnitude - (v4 * v2 + 0.3))

                if 4 < u133.Magnitude then
                    u133 = u133.Unit * 4
                end

                if 0.05 < u133.Magnitude then
                    local v6 = workspace:Raycast(HumanoidRootPart.Position, u133 + u133.Unit * 0.8, u2508)

                    if v6 then
                        u133 = u133.Unit * math.max(0, v6.Distance - 0.8)
                    end
                end
            end
        end

        HumanoidRootPart.Anchored = true

        if 0.05 < u133.Magnitude then
            local u141 = os.clock()
            local u142 = 0
            local u143 = nil
            u143 = (RunService.Heartbeat:Connect(function()
                -- Line: 962
                -- upvalues: u141 (val), HumanoidRootPart (upval), u133 (ref), u142 (ref), u143 (ref)
                local v1 = math.min(1, ((os.clock()) - u141) / 0.15)
                local v2 = HumanoidRootPart
                v2.CFrame = v2.CFrame + u133 * (v1 - u142)
                u142 = v1

                if v1 >= 1 then
                    u143:Disconnect()
                end
            end))
        end

        u2301 = true
        u2302 = v3
            or not (typeof(a1) ~= "Instance") and a1:IsA("BasePart") and a1.Position or nil

        if u5601 then
            u2309 = os.clock() + 0.9
            task.delay(
                0.8,
                function() -- Line: 973; upvalues: HumanoidRootPart (upval), Anchored (val)
                    if HumanoidRootPart.Parent and not Anchored then
                        HumanoidRootPart.Anchored = false
                    end
                end
            )

            task.delay(
                0.9,
                function() -- Line: 974; upvalues: u2301 (upval), u2302 (upval)
                    u2301 = false
                    u2302 = nil
                end
            )

            for i, j in u80 do
                u6187[i].hit:Play(0.03, math.max(j, 0.01), 1.3)
            end

            task.delay(
                0.3976923076923077,
                function() -- Line: 976; upvalues: u80 (ref), u6187 (upval)
                    for i, j in u80 do
                        u6187[i].hit:Stop(0.05)
                        u6187[i].out:Play(0.05, math.max(j, 0.01), 1)
                    end

                    task.delay(
                        0.42,
                        function() -- Line: 981; upvalues: u80 (upval), u6187 (upval)
                            for i in u80 do
                                u6187[i].out:Stop(0.15)
                            end
                        end
                    )
                end
            )

            return
        end

        u2309 = os.clock() + 0.85
        task.delay(
            0.72,
            function() -- Line: 987; upvalues: HumanoidRootPart (upval), Anchored (val)
                if HumanoidRootPart.Parent and not Anchored then
                    HumanoidRootPart.Anchored = false
                end
            end
        )

        task.delay(
            0.85,
            function() -- Line: 988; upvalues: u2301 (upval), u2302 (upval)
                u2301 = false
                u2302 = nil
            end
        )

        if u7223 then
            u7223:Play(0.05, 1, 3)
        end

        task.delay(
            0.18,
            function() -- Line: 990; upvalues: u7223 (upval), u7230 (upval)
                if u7223 then
                    u7223:Stop(0.08)
                end

                if u7230 then
                    u7230:Play(0.05, 1, 1.5)
                end
            end
        )

        task.delay(
            0.6,
            function() -- Line: 994; upvalues: u7230 (upval), u7223 (upval)
                if u7230 then
                    u7230:Stop(0.12)
                end

                if u7223 then
                    u7223:Play(0.1, 1, 2.4)
                end

                task.delay(
                    0.22,
                    function() -- Line: 997; upvalues: u7223 (upval)
                        if u7223 then
                            u7223:Stop(0.15)
                        end
                    end
                )
            end
        )
    end

    ;(game:GetService("ProximityPromptService")).PromptTriggered:Connect(function(a1, a2)
        -- Line: 1001
        -- upvalues: Players (val), u2299 (ref), u2506 (ref), doSmash (val)
        local LocalPlayer = Players.LocalPlayer

        if a2 == LocalPlayer and a1:GetAttribute("RRSmash") then
            if LocalPlayer:GetAttribute("RRRole") == "Criminal"
                and not u2299
                and not (os.clock() - u2506 < 0.6) then
                local Parent = a1.Parent

                if Parent and Parent:IsA("Attachment") then
                    Parent = Parent.Parent
                end

                doSmash(Parent)
            end
        end
    end)

    task.spawn(function()
        -- Line: 1009
        -- upvalues: ReplicatedStorage (val), u2299 (ref), u2310 (ref), u2311 (ref), u2315 (ref), startLaunch (val)
        -- upvalues: knockedByCar (val), onReviving (val), arrestFallen (val), Parent (val), u2506 (ref), doSmash (val)
        local CharacterEvent = (ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("CharacterEvent", 20)

        if not CharacterEvent then
            return
        end

        CharacterEvent.OnClientEvent:Connect(function(a1, a2, a3, a4)
            -- Line: 1012
            -- upvalues: u2299 (upval), u2310 (upval), u2311 (upval), u2315 (upval), startLaunch (upval)
            -- upvalues: knockedByCar (upval), onReviving (upval), arrestFallen (upval), Parent (upval), u2506 (upval)
            -- upvalues: doSmash (upval)
            if a1 == "push" then
                if typeof(a2) == "Vector3" and not u2299 and not u2310 then
                    u2311 = Vector3.new(a2.X, 0, a2.Z)
                    return
                end

                return
            end

            if a1 == "launch" then
                if typeof(a2) ~= "Vector3" then
                    return
                end

                if u2299 then
                    u2315 = {vel = a2, lethal = a3, at = os.clock(), start = startLaunch}
                    return
                end

                startLaunch(a2, a3)

                return
            end

            if a1 == "knockcar" then
                if typeof(a2) ~= "Vector3" then
                    return
                end

                knockedByCar(a2)

                return
            end

            if a1 == "reviving" then
                onReviving(a2, a3, a4)
                return
            end

            if a1 == "cuffing" then
                onReviving(a2, a3, a4, "cuff")
                return
            end

            if a1 == "releasing" then
                onReviving(a2, a3, a4, "release")
                return
            end

            if a1 == "arrestfall" then
                if typeof(a2) ~= "Vector3" then
                    return
                end

                arrestFallen(a2)

                return
            end

            if a1 == "smash" and a2 == Parent and not u2299 and 0.6 < os.clock() - u2506 then
                doSmash(a3)
            end
        end)
    end)

    local function v81(a1) -- Line: 1040; upvalues: u2311 (ref), u2312 (ref), HumanoidRootPart (val), u2456 (val)
        if u2311.Magnitude < 0.5 then
            u2311 = Vector3.new(0, 0, 0)
            u2312 = 9

            return
        end

        local v1 = u2311 * a1

        if not workspace:Raycast(HumanoidRootPart.Position, v1.Unit * (v1.Magnitude + 1.2), u2456) then
            HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + v1
        end

        u2311 = u2311 * math.max(0, 1 - u2312 * a1)
    end

    local function v82(a1) -- Line: 1048; upvalues: u7770 (val)
        local v1 = a1 % 360 / 90
        local v2 = math.floor(v1) % 4
        local v3 = v1 - math.floor(v1)
        v1 = {}
        local v4 = u7770[v2 + 1]
        v1[v4] = 1 - v3
        v1[u7770[(v2 + 1) % 4 + 1]] = v3

        return v1
    end

    local function updateKnocked(a1)
        -- Line: 1060
        -- upvalues: u2309 (ref), u2310 (ref), Humanoid (val), u7779 (val), HumanoidRootPart (val), u2308 (ref)
        -- upvalues: u2307 (ref), u7770 (val), u7045 (val), u7782 (val)
        local v1
        local v2 = true

        if not (os.clock() < u2309) then
            v2 = u2310
        end

        Humanoid.WalkSpeed = if not v2 then u7779 else 0

        if u2310 then
            return
        end

        local MoveDirection = Humanoid.MoveDirection
        local v3 = false

        if 0.1 < MoveDirection.Magnitude then
            v3 = not v2
        end

        local LookVector = HumanoidRootPart.CFrame.LookVector
        v2 = math.atan2(-LookVector.X, -LookVector.Z)

        if v3 then
            local LookVector_2 = workspace.CurrentCamera.CFrame.LookVector
            v1 = v2
                + ((math.atan2(-LookVector_2.X, -LookVector_2.Z) - v2
                    + 3.141592653589793)
                    % 6.283185307179586
                    - 3.141592653589793)
                    * math.min(1, 1.6 * a1)
            HumanoidRootPart.CFrame = (CFrame.new(HumanoidRootPart.Position))
                * CFrame.Angles(0, v1, 0)
            u2308 = -math.deg(((math.atan2(-MoveDirection.X, -MoveDirection.Z)) - v1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
        end

        local v4 = u2307
        u2307 = v4 + ((if not v3 then 0 else 1) - u2307) * math.min(1, 8 * a1)
        v2 = u2308 % 360 / 90
        local v5 = math.floor(v2) % 4
        v1 = v2 - math.floor(v2)
        v3 = {}
        local v6 = u7770[v5 + 1]
        v3[v6] = 1 - v1
        v3[u7770[(v5 + 1) % 4 + 1]] = v1
        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
        v1 = math.clamp(Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z).Magnitude / u7779, 0.6, 1.3)
        local v7 = nil
        local v8 = nil

        for i, j in u7045, v7, v8 do
            v4 = (v3[i] or 0) * u2307

            if v4 > 0.01 then
                if not j.IsPlaying then
                    j:Play(0.2, v4)
                end

                j:AdjustWeight(v4, 0.12)
                j:AdjustSpeed(v1)
            elseif j.IsPlaying then
                j:AdjustWeight(0.001, 0.12)
            end
        end

        if u7782 and not u7782.IsPlaying then
            u7782:Play(0.3, 1)
        end

        u7782:AdjustWeight(math.max(0.001, 1 - u2307), 0.12)
    end

    local function updateCar(a1) -- Line: 1092; upvalues: u2300 (ref), car (ref), u2305 (ref), u2304 (val)
        if u2300 and u2300:IsA("VehicleSeat") then
            local drive_2, idle_2
            local ThrottleFloat = u2300.ThrottleFloat
            local SteerFloat = u2300.SteerFloat
            local AssemblyLinearVelocity = u2300.AssemblyLinearVelocity
            local v1 = u2300.CFrame.LookVector:Dot(AssemblyLinearVelocity)

            if 2 < AssemblyLinearVelocity.Magnitude then
                drive_2 = car.drive

                if drive_2 and not drive_2.IsPlaying then
                    drive_2:Play(0.3, 1)
                end

                idle_2 = car.idle

                if idle_2 and idle_2.IsPlaying then
                    idle_2:Stop(0.3)
                end
            elseif not (0.1 < (math.abs(ThrottleFloat))) then
                local idle = car.idle

                if idle and not idle.IsPlaying then
                    idle:Play(0.4, 1)
                end

                local drive = car.drive

                if drive and drive.IsPlaying then
                    drive:Stop(0.4)
                end
            else
                drive_2 = car.drive

                if drive_2 and not drive_2.IsPlaying then
                    drive_2:Play(0.3, 1)
                end

                idle_2 = car.idle

                if idle_2 and idle_2.IsPlaying then
                    idle_2:Stop(0.3)
                end
            end

            if not (SteerFloat < -0.1) then
                local L_3 = car.L

                if L_3 and L_3.IsPlaying then
                    L_3:Stop(0.15)
                end
            else
                local L = car.L

                if L and not L.IsPlaying then
                    L:Play(0.15, 1)
                end

                car.L:AdjustWeight(-SteerFloat, 0.1)
            end

            if not (SteerFloat > 0.1) then
                local R_2 = car.R

                if R_2 and R_2.IsPlaying then
                    R_2:Stop(0.15)
                end
            else
                local R = car.R

                if R and not R.IsPlaying then
                    R:Play(0.15, 1)
                end

                car.R:AdjustWeight(SteerFloat, 0.1)
            end

            if not (ThrottleFloat < -0.1) or not (v1 < 2) then
                local B_2 = car.B

                if B_2 and B_2.IsPlaying then
                    B_2:Stop(0.25)
                end
            else
                local B = car.B

                if B and not B.IsPlaying then
                    B:Play(0.25, 1)
                end
            end

            u2305 = u2305 - a1
            v1 = os.clock()
            local v2 = {v1, AssemblyLinearVelocity}

            table.insert(u2304, v2)

            while true do
                if not (#u2304 > 2) or not (0.05 <= v1 - u2304[2][1]) then
                    break
                end

                table.remove(u2304, 1)
            end

            local v3 = u2304[1]

            if u2305 <= 0 and 0.05 <= v1 - v3[1] then
                local v4 = u2300.CFrame:VectorToObjectSpace(AssemblyLinearVelocity - v3[2])
                local v5 = Vector3.new(v4.X, 0, v4.Z).Magnitude / (v1 - v3[1])

                if v5 > 450 then
                    v2 = math.abs(v4.Z)
                    v5 = if not (math.abs(v4.X) <= v2) then
                        if not (0 < v4.X) then "R" else "L"
                    else
                        if not (0 < v4.Z) then "B" else "F"
                    v2 = car.crash[v5]

                    if v2 then
                        v2:Play(0.05)

                        u2305 = 1.2
                    end
                end
            end
        end
    end

    local function updateHandsUp(a1)
        -- Line: 1123
        -- upvalues: u7690 (val), Parent (val), u5973 (val), u2309 (ref), Humanoid (val), u7941 (val)
        -- upvalues: HumanoidRootPart (val), u3592 (ref), u3588 (ref), setWeights (val), u7944 (val), u5992 (val)
        local v1
        local handsup = u7690.handsup
        local v2 = Parent:GetAttribute("ArrestingSince") ~= nil
        local IsPlaying = false

        if u5973 ~= nil then
            IsPlaying = u5973.IsPlaying

            if IsPlaying then
                local TimePosition = u5973.TimePosition
                IsPlaying = TimePosition
                    < (u5973 and 0 < u5973.Length and u5973.Length or 1.5) - 0.3
            end
        end

        local v3 = false

        if handsup ~= nil then
            v3 = not v2

            if v3 then
                v3 = not IsPlaying

                if v3 then
                    v1 = os.clock()
                    v3 = u2309 <= v1
                end
            end
        end

        Humanoid.WalkSpeed = v3 and u7941.handsup or 0

        if not handsup then
            return
        end

        local MoveDirection = Humanoid.MoveDirection
        v1 = v3 and 0.1 < MoveDirection.Magnitude
        local LookVector = HumanoidRootPart.CFrame.LookVector
        v3 = math.atan2(-LookVector.X, -LookVector.Z)

        if v1 then
            local LookVector_2 = workspace.CurrentCamera.CFrame.LookVector
            v3 = v3
                + ((math.atan2(-LookVector_2.X, -LookVector_2.Z) - v3
                    + 3.141592653589793)
                    % 6.283185307179586
                    - 3.141592653589793)
                    * math.min(1, 5 * a1)
            HumanoidRootPart.CFrame = (CFrame.new(HumanoidRootPart.Position))
                * CFrame.Angles(0, v3, 0)
            u3592 = -math.deg(((math.atan2(-MoveDirection.X, -MoveDirection.Z)) - v3 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
        end

        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
        local Magnitude = Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z).Magnitude
        local v4 = v1 and math.clamp(Magnitude / (u7941.handsup * 0.6), 0, 1) or 0
        u3588 = u3588 + (v4 - u3588) * math.min(1, 10 * a1)

        if v2 then
            u3588 = 0
        end

        v2 = u3592 % 360 / 45
        v4 = math.floor(v2) % 8
        local v5 = v2 - math.floor(v2)
        local v6 = {}
        local v7 = u7944[v4 + 1]
        v6[v7] = 1 - v5
        v6[u7944[(v4 + 1) % 8 + 1]] = v5

        setWeights("handsup", v6, u3588)

        local v8 = math.clamp(Magnitude / u7941.handsup, 0.6, 1.35)
        v6 = nil
        local v9 = nil

        for i, j in handsup, v6, v9 do
            if j.IsPlaying then
                j:AdjustSpeed(v1 and v8 or 1)
            end
        end

        if u5992 and u5992.IsPlaying then
            u5992:AdjustWeight(math.max(0.001, 1 - u3588), 0.12)
        end
    end

    local u2565 = nil
    local u2566 = 0
    local u2567 = false

    RunService.RenderStepped:Connect(function(a1)
        -- Line: 1151
        -- upvalues: u3603 (val), Humanoid (val), HumanoidRootPart (val), u3600 (ref), u2299 (ref), Parent (val)
        -- upvalues: updateCar (val), u2567 (ref), stopLocomotion (val), u7759 (val), u3596 (ref), u2311 (ref)
        -- upvalues: u2312 (ref), u2456 (val), u2306 (ref), updateKnocked (val), updateHandsUp (val), standStill (val)
        -- upvalues: u2310 (ref), u2309 (ref), u2313 (ref), u2314 (ref), u3565 (ref), u7690 (val), RR_Pad (val)
        -- upvalues: u3561 (ref), u3557 (ref), u3570 (ref), u3576 (val), u7941 (val), u2301 (ref), u2302 (ref)
        -- upvalues: u2303 (ref), u2565 (ref), u2566 (ref), u7954 (val), u7949 (val), u7729 (val), u7738 (val)
        -- upvalues: u3592 (ref), u3588 (ref), u3584 (ref), u2783 (val), u7944 (val), Rig (val), u7719 (val)
        -- upvalues: setWeights (val), u7709 (val), u7965 (val), u7961 (val)
        local AssemblyLinearVelocity, AssemblyLinearVelocity_2, AssemblyLinearVelocity_3, Attribute, Attribute_2,
            CurrentCamera, HumanoidStateType, LookVector, LookVector_2, LookVector_3, Magnitude, MoveDirection,
            Position_3, Position_4, RRWeaponVisuals, State, Unit, Y_3, _workspace_2, _workspace_4, _workspace_5,
            amount, from, landCap, lookAt, params, sprint, sprintOK, sprintW, track, track_2, track_3, track_4, v1,
            v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24,
            v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35
        local dispatch = 0

        while true do
            if dispatch < 152 then
                if dispatch < 76 then
                    if dispatch < 38 then
                        if dispatch < 19 then
                            if dispatch < 9 then
                                if dispatch < 4 then
                                    if dispatch < 2 then
                                        dispatch = if dispatch < 1 then
                                            if not u3603.hip then 4 else 1
                                        else
                                            if Humanoid.HipHeight ~= 0 then 3 else 2
                                    elseif dispatch < 3 then
                                        Humanoid.HipHeight = u3603.hip
                                        dispatch = 3
                                    else
                                        u3603.hip = nil
                                        dispatch = 4
                                    end
                                elseif dispatch < 6 then
                                    dispatch = if dispatch < 5 then
                                        if not u3603.force then 26 else 5
                                    else
                                        if not (0.01
                                            < (math.abs(Humanoid.JumpPower - u3603.V0 * u3603.M))) then
                                            7
                                        else
                                            6
                                elseif dispatch < 7 then
                                    Humanoid.JumpPower = u3603.V0 * u3603.M
                                    dispatch = 7
                                elseif dispatch < 8 then
                                    dispatch = if not u3603.lift then 26 else 8
                                else
                                    State = Humanoid:GetState()
                                    AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
                                    HumanoidStateType = Enum.HumanoidStateType
                                    dispatch = if Humanoid.FloorMaterial == Enum.Material.Air then
                                        11
                                    else
                                        9
                                end
                            else
                                dispatch = if not (dispatch < 14) then
                                    if dispatch < 16 then
                                        if dispatch < 15 then
                                            if u2299 then 22 else 15
                                        else
                                            if Parent:GetAttribute("RRState") ~= nil then 22 else 16
                                    else
                                        if dispatch < 17 then
                                            if Parent:GetAttribute("RRSwim") then 22 else 17
                                        else
                                            if dispatch < 18 then
                                                if State == HumanoidStateType.Jumping then 23 else 18
                                            else
                                                if State == HumanoidStateType.Freefall then 23 else 19
                                else
                                    if dispatch < 11 then
                                        if dispatch < 10 then
                                            if not ((math.abs(AssemblyLinearVelocity.Y)) <= 1) then
                                                11
                                            else
                                                10
                                        else
                                            if 0.1 < os.clock() - u3600 then 22 else 11
                                    else
                                        if dispatch < 12 then
                                            if not (0.2 < os.clock() - u3600) then 13 else 12
                                        else
                                            if dispatch < 13 then
                                                if HumanoidRootPart.Position.Y
                                                    < u3603.liftY + 0.05 then
                                                    22
                                                else
                                                    13
                                            else
                                                if 1.5 < os.clock() - u3600 then 22 else 14
                            end
                        elseif dispatch < 28 then
                            if dispatch < 23 then
                                if dispatch < 21 then
                                    dispatch = if dispatch < 20 then
                                        if State == HumanoidStateType.Landed then 23 else 20
                                    else
                                        if State == HumanoidStateType.Running then 23 else 21
                                elseif dispatch < 22 then
                                    dispatch = if State == HumanoidStateType.RunningNoPhysics then
                                        23
                                    else
                                        22
                                else
                                    u3603.force.Enabled = false
                                    u3603.lift = false
                                    dispatch = 26
                                end
                            elseif dispatch < 25 then
                                if dispatch < 24 then
                                    dispatch = if not (0 < AssemblyLinearVelocity.Y) then 26 else 24
                                else
                                    v31 = math.sqrt(2 * u3603.GRAVITY * u3603.M * (math.max(0, u3603.liftY + u3603.JUMP * u3603.M - HumanoidRootPart.Position.Y)))
                                    Y_3 = AssemblyLinearVelocity.Y
                                    dispatch = if not (v31 + 0.1 < Y_3) then 26 else 25
                                end
                            elseif dispatch < 26 then
                                HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, v31, AssemblyLinearVelocity.Z)
                                dispatch = 26
                            else
                                if not (dispatch < 27) then
                                    return
                                end

                                dispatch = if not (Humanoid.Health <= 0) then 28 else 27
                            end
                        elseif dispatch < 33 then
                            if dispatch < 30 then
                                if not (dispatch < 29) then
                                    updateCar(a1)
                                    return
                                end

                                dispatch = if not u2299 then 30 else 29
                            else
                                dispatch = if dispatch < 31 then
                                    if Parent:GetAttribute("RRSwim") then 32 else 31
                                else
                                    if dispatch < 32 then
                                        if not Parent:GetAttribute("RREmote") then 38 else 32
                                    else
                                        if u2567 then 37 else 33
                            end
                        elseif dispatch < 35 then
                            if dispatch < 34 then
                                u2567 = true
                                stopLocomotion()

                                dispatch = if not u7759 then 36 else 34
                            else
                                dispatch = if not u7759.IsPlaying then 36 else 35
                            end
                        elseif dispatch < 36 then
                            u7759:Stop(0.15)

                            dispatch = 36
                        else
                            if not (dispatch < 37) then
                                return
                            end

                            u3596 = false
                            dispatch = 37
                        end
                    elseif dispatch < 57 then
                        if dispatch < 47 then
                            if dispatch < 42 then
                                if dispatch < 40 then
                                    if dispatch < 39 then
                                        u2567 = false
                                        dispatch = if not (u2311.Magnitude < 0.5) then 40 else 39
                                    else
                                        u2311 = Vector3.new(0, 0, 0)
                                        u2312 = 9
                                        dispatch = 43
                                    end
                                elseif dispatch < 41 then
                                    v1 = u2311 * a1
                                    dispatch = if workspace:Raycast(HumanoidRootPart.Position, v1.Unit * (v1.Magnitude + 1.2), u2456) then
                                        42
                                    else
                                        41
                                else
                                    HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + v1
                                    dispatch = 42
                                end
                            elseif dispatch < 44 then
                                if dispatch < 43 then
                                    u2311 = u2311 * math.max(0, 1 - u2312 * a1)
                                    dispatch = 43
                                else
                                    dispatch = if u2306 ~= "Knocked" then 45 else 44
                                end
                            elseif dispatch < 45 then
                                updateKnocked(a1)
                                return
                            else
                                if not (dispatch < 46) then
                                    Humanoid.WalkSpeed = 0
                                    return
                                end

                                dispatch = if u2306 ~= "Dead" then 47 else 46
                            end
                        elseif dispatch < 52 then
                            if dispatch < 49 then
                                if not (dispatch < 48) then
                                    Humanoid.WalkSpeed = 0
                                    return
                                end

                                dispatch = if not Parent:GetAttribute("RRBribedHold") then 49 else 48
                            elseif dispatch < 50 then
                                dispatch = if u2306 ~= "Arrested" then 51 else 50
                            elseif dispatch < 51 then
                                Humanoid.WalkSpeed = 0
                                return
                            else
                                dispatch = if u2306 ~= "Surrender" then 53 else 52
                            end
                        elseif dispatch < 54 then
                            if dispatch < 53 then
                                updateHandsUp(a1)
                                return
                            else
                                dispatch = if not Parent:GetAttribute("RRMasking") then 55 else 54
                            end
                        elseif dispatch < 55 then
                            Humanoid.WalkSpeed = 0
                            standStill()

                            return
                        else
                            dispatch = if dispatch < 56 then
                                if u2310 then 57 else 56
                            else
                                if u2306 ~= "GettingUp" then 58 else 57
                        end
                    elseif dispatch < 66 then
                        if dispatch < 61 then
                            if dispatch < 59 then
                                if dispatch < 58 then
                                    Humanoid.WalkSpeed = 0
                                    return
                                else
                                    dispatch = if not (os.clock() < u2309) then 60 else 59
                                end
                            elseif dispatch < 60 then
                                Humanoid.WalkSpeed = 0
                                standStill()

                                return
                            else
                                dispatch = if not u2313 then 65 else 61
                            end
                        elseif dispatch < 63 then
                            if dispatch < 62 then
                                Humanoid.WalkSpeed = 0
                                standStill()

                                dispatch = if not u2314 then 64 else 62
                            else
                                v1 = u2314 - HumanoidRootPart.Position
                                dispatch = if not (0.5
                                    < Vector2.new(v1.X, v1.Z).Magnitude) then
                                    64
                                else
                                    63
                            end
                        elseif dispatch < 64 then
                            LookVector = HumanoidRootPart.CFrame.LookVector
                            v12 = math.atan2(-LookVector.X, -LookVector.Z)
                            v34 = Vector3.new(v1.X, 0, v1.Z)
                            v23 = v12
                                + ((math.atan2(-v34.X, -v34.Z) - v12
                                    + 3.141592653589793)
                                    % 6.283185307179586
                                    - 3.141592653589793)
                                    * math.min(1, 10 * a1)
                            HumanoidRootPart.CFrame = (CFrame.new(HumanoidRootPart.Position))
                                * CFrame.Angles(0, v23, 0)
                            dispatch = 64
                        elseif dispatch < 65 then
                            return
                        else
                            CurrentCamera = workspace.CurrentCamera
                            MoveDirection = Humanoid.MoveDirection
                            dispatch = if 0.1 < MoveDirection.Magnitude then 67 else 66
                        end
                    elseif dispatch < 71 then
                        if dispatch < 68 then
                            v23 = not (dispatch < 67)
                            dispatch = 68
                        elseif dispatch < 69 then
                            LookVector_2 = CurrentCamera.CFrame.LookVector
                            v31 = math.atan2(-LookVector_2.X, -LookVector_2.Z)
                            dispatch = if Parent:GetAttribute("FaceCamera") == true then 70 else 69
                        else
                            v32 = not (dispatch < 70)
                            dispatch = 71
                        end
                    elseif dispatch < 73 then
                        if dispatch < 72 then
                            LookVector_3 = HumanoidRootPart.CFrame.LookVector
                            v33 = math.atan2(-LookVector_3.X, -LookVector_3.Z)
                            dispatch = if not workspace:GetAttribute("DbgCam") then 73 else 72
                        else
                            v31 = v33
                            dispatch = 73
                        end
                    elseif dispatch < 74 then
                        dispatch = if Parent:GetAttribute("RRCrouch") == true then 75 else 74
                    else
                        v34 = not (dispatch < 75)
                        dispatch = 76
                    end
                elseif dispatch < 114 then
                    if dispatch < 95 then
                        if dispatch < 85 then
                            if dispatch < 80 then
                                if dispatch < 78 then
                                    if dispatch < 77 then
                                        dispatch = if v34 == u3565 then 78 else 77
                                    else
                                        Parent:SetAttribute("RRCrouch", u3565 or nil)

                                        dispatch = 78
                                    end
                                elseif dispatch < 79 then
                                    v34 = false
                                    dispatch = if u7690.cargo == nil then 82 else 79
                                else
                                    dispatch = if Parent:GetAttribute("RRCargo") ~= nil then 81 else 80
                                end
                            elseif dispatch < 82 then
                                v34 = not (dispatch < 81)
                                dispatch = 82
                            elseif dispatch < 83 then
                                dispatch = if not v34 then 84 else 83
                            elseif dispatch < 84 then
                                u3565 = false
                                dispatch = 84
                            else
                                Attribute = Parent:GetAttribute("Weapon")
                                v2 = false
                                dispatch = if Attribute == nil then 88 else 85
                            end
                        elseif dispatch < 90 then
                            if dispatch < 87 then
                                if dispatch < 86 then
                                    dispatch = if Attribute ~= "Fists" then 87 else 86
                                else
                                    v2 = false
                                    dispatch = 88
                                end
                            elseif dispatch < 88 then
                                v2 = true
                                dispatch = 88
                            elseif dispatch < 89 then
                                v3 = v2
                                dispatch = if not v3 then 92 else 89
                            else
                                dispatch = if Parent:GetAttribute("RRAiming") == true then 91 else 90
                            end
                        elseif dispatch < 92 then
                            v3 = not (dispatch < 91)
                            dispatch = 92
                        elseif dispatch < 93 then
                            v4 = RR_Pad.sprinting()
                            dispatch = if not RR_Pad.uncrouch then 94 else 93
                        elseif dispatch < 94 then
                            RR_Pad.uncrouch = nil
                            u3565 = false
                            dispatch = 94
                        else
                            v5 = u3561
                            v6 = u3557 or v4
                            dispatch = if v3 then 96 else 95
                        end
                    elseif dispatch < 104 then
                        if dispatch < 99 then
                            if dispatch < 97 then
                                if dispatch < 96 then
                                    dispatch = if Parent:GetAttribute("RRShotInput") ~= true then 97 else 96
                                else
                                    u3603.sprintCd = os.clock() + u3603.SPRINT_COOLDOWN
                                    dispatch = 97
                                end
                            elseif dispatch < 98 then
                                v7 = u3603
                                v8 = false
                                v9 = os.clock()
                                dispatch = if not ((u3603.sprintCd or 0) <= v9) then 102 else 98
                            else
                                v8 = false
                                dispatch = if Parent:GetAttribute("RRReloading") == true then 102 else 99
                            end
                        elseif dispatch < 101 then
                            if dispatch < 100 then
                                v8 = not v32
                                dispatch = if v8 then 102 else 100
                            else
                                v8 = v2
                                dispatch = if not v8 then 102 else 101
                            end
                        elseif dispatch < 102 then
                            v8 = not v3
                            dispatch = 102
                        elseif dispatch < 103 then
                            v7.sprintOK = v8
                            v7 = nil
                            v8 = nil
                            v4 = Parent:GetAttribute("RRStepAside")
                            dispatch = if not u3570 then 114 else 103
                        else
                            v9 = u3570
                            dispatch = if not v2 then 105 else 104
                        end
                    elseif dispatch < 109 then
                        if dispatch < 106 then
                            if dispatch < 105 then
                                v11 = u3576
                                dispatch = if v11 then 106 else 105
                            else
                                v11 = u7941
                                dispatch = 106
                            end
                        elseif dispatch < 107 then
                            sprintOK = u3603.sprintOK
                            dispatch = if not sprintOK then 112 else 107
                        elseif dispatch < 108 then
                            v14 = u3565
                            dispatch = if v14 then 111 else 108
                        else
                            v14 = v34
                            dispatch = if v14 then 111 else 109
                        end
                    elseif dispatch < 111 then
                        if dispatch < 110 then
                            v14 = v3
                            dispatch = if v14 then 111 else 110
                        else
                            v14 = v4
                            dispatch = 111
                        end
                    elseif dispatch < 112 then
                        sprintOK = not v14
                        dispatch = 112
                    elseif dispatch < 113 then
                        v9, v10, v11, v13 = v9:sample(v11, sprintOK)
                        dispatch = if not v9 then 114 else 113
                    else
                        v7 = v9
                        v8 = v13
                        v5 = v10
                        v6 = v11
                        dispatch = 114
                    end
                elseif dispatch < 133 then
                    if dispatch < 123 then
                        if dispatch < 118 then
                            if dispatch < 116 then
                                dispatch = if dispatch < 115 then
                                    if not v34 then 119 else 115
                                else
                                    if not v5 then 117 else 116
                            else
                                v9 = if dispatch < 117 then "cargowalk" else "cargo"
                                dispatch = 118
                            end
                        elseif dispatch < 120 then
                            if dispatch < 119 then
                                v35 = v9
                                dispatch = 132
                            else
                                dispatch = if not u3565 then 121 else 120
                            end
                        elseif dispatch < 121 then
                            v35 = "crouch"
                            dispatch = 132
                        elseif dispatch < 122 then
                            dispatch = if not v3 then 123 else 122
                        else
                            v35 = "walk"
                            dispatch = 132
                        end
                    elseif dispatch < 128 then
                        if not (dispatch < 125) then
                            dispatch = if dispatch < 126 then
                                if not v6 then 129 else 126
                            else
                                if dispatch < 127 then
                                    if not v23 then 129 else 127
                                else
                                    if not u3603.sprintOK then 129 else 128
                        elseif dispatch < 124 then
                            dispatch = if not v4 then 125 else 124
                        else
                            v35 = "walk"
                            dispatch = 132
                        end
                    elseif dispatch < 130 then
                        if dispatch < 129 then
                            v35 = "sprint"
                            dispatch = 132
                        else
                            dispatch = if not v5 then 131 else 130
                        end
                    elseif dispatch < 131 then
                        v35 = "walk"
                        dispatch = 132
                    elseif dispatch < 132 then
                        v35 = "jog"
                        dispatch = 132
                    else
                        landCap = u7941[v35]
                        dispatch = if not v2 then 145 else 133
                    end
                elseif dispatch < 142 then
                    if dispatch < 137 then
                        if dispatch < 135 then
                            dispatch = if dispatch < 134 then
                                if v34 then 145 else 134
                            else
                                if not v3 then 139 else 135
                        elseif dispatch < 136 then
                            dispatch = if not u3565 then 137 else 136
                        else
                            v9 = u7941.crouch * 1.3 / 2.2525
                            dispatch = if v9 then 138 else 137
                        end
                    elseif dispatch < 139 then
                        if dispatch < 138 then
                            v9 = u7941.jog * 2.1 / 4.25
                            dispatch = 138
                        else
                            landCap = v9
                            dispatch = 145
                        end
                    elseif dispatch < 140 then
                        dispatch = if v35 ~= "jog" then 141 else 140
                    elseif dispatch < 141 then
                        landCap = u7941.jog * 4 / 4.25
                        dispatch = 145
                    else
                        dispatch = if v35 ~= "sprint" then 143 else 142
                    end
                elseif dispatch < 147 then
                    if dispatch < 144 then
                        if dispatch < 143 then
                            landCap = u7941.sprint * 5.7 / 6
                            dispatch = 145
                        else
                            dispatch = if v35 ~= "crouch" then 145 else 144
                        end
                    elseif dispatch < 145 then
                        landCap = u7941.crouch * 2.1 / 2.2525
                        dispatch = 145
                    else
                        dispatch = if dispatch < 146 then
                            if not v7 then 153 else 146
                        else
                            if u3565 then 150 else 147
                    end
                elseif dispatch < 149 then
                    dispatch = if dispatch < 148 then if v34 then 150 else 148 else if v3 then 150 else 149
                elseif dispatch < 150 then
                    dispatch = if not v4 then 151 else 150
                elseif dispatch < 151 then
                    v9 = landCap * v8
                    dispatch = if v9 then 152 else 151
                else
                    v9 = v7
                    dispatch = 152
                end
            elseif dispatch < 244 then
                if dispatch < 206 then
                    if dispatch < 171 then
                        if dispatch < 161 then
                            if dispatch < 156 then
                                if dispatch < 154 then
                                    if dispatch < 153 then
                                        landCap = v9
                                        dispatch = 153
                                    else
                                        v8 = os.clock()
                                        dispatch = if u3565 == u3603.wasCrouched then 155 else 154
                                    end
                                elseif dispatch < 155 then
                                    u3603.wasCrouched = u3565
                                    u3603.crouchAt = v8
                                    dispatch = 155
                                else
                                    params = u3603.params
                                    dispatch = if params then 157 else 156
                                end
                            elseif dispatch < 158 then
                                if dispatch < 157 then
                                    params = RaycastParams.new()
                                    params.FilterType = Enum.RaycastFilterType.Exclude
                                    params.FilterDescendantsInstances = {Parent}
                                    params.RespectCanCollide = true
                                    u3603.params = params
                                    dispatch = 157
                                else
                                    params.CollisionGroup = HumanoidRootPart.CollisionGroup
                                    dispatch = if not Humanoid.Jump then 172 else 158
                                end
                            elseif dispatch < 159 then
                                dispatch = if u3596 then 172 else 159
                            elseif dispatch < 160 then
                                v5 = false
                                dispatch = if not u3565 then 161 else 160
                            else
                                u3565 = false
                                v5 = true
                                dispatch = 170
                            end
                        elseif dispatch < 166 then
                            if dispatch < 163 then
                                if dispatch < 162 then
                                    dispatch = if not (v8 - u3603.crouchAt < u3603.CROUCH_WAIT) then
                                        163
                                    else
                                        162
                                else
                                    v5 = true
                                    dispatch = 170
                                end
                            elseif dispatch < 164 then
                                dispatch = if (Humanoid:GetState())
                                    == Enum.HumanoidStateType.Climbing then
                                    170
                                else
                                    164
                            elseif dispatch < 165 then
                                v4 = Parent:GetAttribute("RRGround") or 3
                                v3 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
                                _workspace_2 = workspace
                                lookAt = CFrame.lookAt
                                Position_3 = HumanoidRootPart.Position
                                Position_4 = HumanoidRootPart.Position
                                dispatch = if not (0.1 < v3.Magnitude) then 166 else 165
                            else
                                v16 = v3
                                dispatch = if v16 then 167 else 166
                            end
                        elseif dispatch < 168 then
                            if dispatch < 167 then
                                v16 = Vector3.new(0, 0, 1)
                                dispatch = 167
                            else
                                v11 = lookAt(Position_3, Position_4 + v16)
                                v14 = Vector3.new(0, -(v4 + 0.25), 0)
                                v9 = _workspace_2:Blockcast(v11, Vector3.new(1.399999976158142, 0.20000000298023224, 0.800000011920929), v14, params)
                                v10 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -(v4 + 1.5), 0), params)
                                dispatch = if not v9 then 169 else 168
                            end
                        elseif dispatch < 169 then
                            dispatch = if not ((v10 or v9).Normal.Y < u3603.MIN_COS) then
                                170
                            else
                                169
                        elseif dispatch < 170 then
                            v5 = true
                            dispatch = 170
                        else
                            dispatch = if not v5 then 172 else 171
                        end
                    elseif dispatch < 180 then
                        if dispatch < 175 then
                            if not (dispatch < 173) then
                                dispatch = if dispatch < 174 then
                                    if not u3603.airBase then 178 else 174
                                else
                                    if not u3603.force then 176 else 175
                            elseif dispatch < 172 then
                                Humanoid.Jump = false
                                dispatch = 172
                            else
                                dispatch = if not u3596 then 209 else 173
                            end
                        elseif dispatch < 177 then
                            v9 = if dispatch < 176 then 1 else u3603.AIR_TIME_RR / u3603.AIR_TIME
                            dispatch = 177
                        elseif dispatch < 178 then
                            landCap = math.min(landCap, u3603.airBase + (math.min(u3603.AIR_GAIN, u3603.AIR_ACCEL * v9 * v9 * (v8 - u3600))) * u3603.M)
                            dispatch = 178
                        else
                            dispatch = if dispatch < 179 then
                                if not u3603.jumped then 214 else 179
                            else
                                if not u3603.airY then 214 else 180
                        end
                    elseif dispatch < 185 then
                        if dispatch < 182 then
                            if dispatch < 181 then
                                v9 = Parent:GetAttribute("RRGround") or 3
                                v10 = u3603.airY - v9
                                v11 = v10 + (u3603.JUMP + u3603.STEP) * u3603.M + 0.1
                                v13 = v10 + u3603.JUMP * u3603.M + v9
                                    - HumanoidRootPart.Size.Y / 2
                                    + 0.2
                                v10 = Vector3.new(MoveDirection.X, 0, MoveDirection.Z)
                                dispatch = if 0.1 < v10.Magnitude then 182 else 181
                            else
                                v14 = false
                                dispatch = 183
                            end
                        elseif dispatch < 183 then
                            v14 = true
                            dispatch = 183
                        elseif dispatch < 184 then
                            dispatch = if not v14 then 185 else 184
                        else
                            v15 = v10
                            dispatch = if v15 then 186 else 185
                        end
                    elseif dispatch < 187 then
                        if dispatch < 186 then
                            v15 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
                            dispatch = 186
                        else
                            dispatch = if not (0.1 < v15.Magnitude) then 214 else 187
                        end
                    elseif dispatch < 204 then
                        Unit = v15.Unit
                        AssemblyLinearVelocity_2 = HumanoidRootPart.AssemblyLinearVelocity
                        v16 = false
                        local dispatchExit = nil

                        for i = 0, 3 do
                            local dispatch2 = 188

                            while true do
                                if dispatch2 < 195 then
                                    if dispatch2 < 191 then
                                        if dispatch2 < 189 then
                                            v20 = (CFrame.Angles(0, i * 3.141592653589793 / 2, 0)):VectorToWorldSpace(Unit)
                                            dispatch2 = if i ~= 0 then 190 else 189
                                        elseif dispatch2 < 190 then
                                            v21 = math.max(0, (AssemblyLinearVelocity_2:Dot(v20))) * a1
                                            dispatch2 = if v21 then 191 else 190
                                        else
                                            v21 = 0
                                            dispatch2 = 191
                                        end
                                    elseif dispatch2 < 193 then
                                        if dispatch2 < 192 then
                                            v22 = Vector3.new(HumanoidRootPart.Position.X, v11, HumanoidRootPart.Position.Z)
                                            _workspace_4 = workspace
                                            v26 = CFrame.lookAt(v22, v22 + v20)
                                            dispatch2 = if i ~= 0 then 193 else 192
                                        else
                                            v30 = 4
                                            dispatch2 = 194
                                        end
                                    elseif dispatch2 < 194 then
                                        v30 = 2
                                        dispatch2 = 194
                                    else
                                        v28 = v20 * (v30 + v21)
                                        v24 = _workspace_4:Blockcast(v26, Vector3.new(1.600000023841858, 0.20000000298023224, 0.20000000298023224), v28, params)

                                        if not v24 then
                                            break
                                        else
                                            dispatch2 = 195
                                        end
                                    end
                                elseif dispatch2 < 199 then
                                    if dispatch2 < 197 then
                                        if not (dispatch2 < 196) then
                                            v22 = Vector3.new(HumanoidRootPart.Position.X, v13, HumanoidRootPart.Position.Z)
                                            _workspace_5 = workspace
                                            v27 = CFrame.lookAt(v22, v22 + v20)
                                            v29 = v20 * (v24.Distance + 0.4)

                                            if _workspace_5:Blockcast(v27, Vector3.new(1.600000023841858, 0.20000000298023224, 0.20000000298023224), v29, params) then
                                                break
                                            else
                                                dispatch2 = 197
                                            end
                                        elseif not (v24.Normal.Y < u3603.MIN_COS) then
                                            break
                                        else
                                            dispatch2 = 196
                                        end
                                    elseif dispatch2 < 198 then
                                        v16 = true

                                        if i ~= 0 then
                                            break
                                        else
                                            dispatch2 = 198
                                        end
                                    elseif not v14 then
                                        break
                                    else
                                        dispatch2 = 199
                                    end
                                elseif not (dispatch2 < 201) then
                                    if not (dispatch2 < 202) then
                                        landCap = 0
                                        break
                                    end

                                    HumanoidRootPart.AssemblyLinearVelocity = AssemblyLinearVelocity_2
                                        - v20 * v25
                                    dispatch2 = 202
                                elseif not (dispatch2 < 200) then
                                    v25 = AssemblyLinearVelocity_2:Dot(v20)
                                    dispatch2 = if not (v25 > 0) then 202 else 201
                                elseif not (v24.Distance < 0.6 + v21) then
                                    break
                                else
                                    dispatch2 = 200
                                end
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        if not dispatchExit then end

                        dispatch = 204
                    else
                        dispatch = if dispatch < 205 then
                            if not v16 then 214 else 205
                        else
                            if not (0 < Humanoid.HipHeight) then 214 else 206
                    end
                elseif dispatch < 225 then
                    if dispatch < 215 then
                        if dispatch < 210 then
                            if dispatch < 208 then
                                dispatch = if dispatch < 207 then
                                    if 0 < AssemblyLinearVelocity_2.Y then 208 else 207
                                else
                                    if workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -(v9 + 1.5 - AssemblyLinearVelocity_2.Y * a1 * 2), 0), params) then
                                        214
                                    else
                                        208
                            elseif dispatch < 209 then
                                u3603.hip = Humanoid.HipHeight
                                Humanoid.HipHeight = 0
                                dispatch = 214
                            else
                                dispatch = if not u3603.landCap then 214 else 210
                            end
                        elseif dispatch < 212 then
                            if dispatch < 211 then
                                u3603.landCap = u3603.landCap
                                    + u3603.GROUND_ACCEL * u3603.M * a1
                                dispatch = if landCap <= u3603.landCap then 212 else 211
                            else
                                dispatch = if not (1 < v8 - u3603.landAt) then 213 else 212
                            end
                        elseif dispatch < 213 then
                            u3603.landCap = nil
                            dispatch = 214
                        elseif dispatch < 214 then
                            landCap = u3603.landCap
                            dispatch = 214
                        else
                            v9 = Humanoid
                            dispatch = if not u2301 then 216 else 215
                        end
                    elseif dispatch < 220 then
                        if dispatch < 217 then
                            v10 = if dispatch < 216 then 0 else landCap
                            dispatch = 217
                        elseif dispatch < 218 then
                            v9.WalkSpeed = v10
                            v6 = false
                            dispatch = if v35 ~= "sprint" then 220 else 218
                        elseif dispatch < 219 then
                            v6 = v23
                            dispatch = if not v6 then 220 else 219
                        else
                            v6 = not u2301
                            dispatch = 220
                        end
                    elseif dispatch < 222 then
                        if dispatch < 221 then
                            dispatch = if Parent:GetAttribute("RRSprint") == true then 222 else 221
                        else
                            v9 = false
                            dispatch = 223
                        end
                    elseif dispatch < 223 then
                        v9 = true
                        dispatch = 223
                    elseif dispatch < 224 then
                        dispatch = if v9 == v6 then 225 else 224
                    else
                        Parent:SetAttribute("RRSprint", v6 or nil)

                        dispatch = 225
                    end
                elseif dispatch < 234 then
                    if dispatch < 229 then
                        if dispatch < 227 then
                            if dispatch < 226 then
                                v6 = nil
                                Attribute_2 = Parent:GetAttribute("RRStepAside")
                                dispatch = if not u2301 then 229 else 226
                            else
                                dispatch = if not u2302 then 229 else 227
                            end
                        elseif dispatch < 228 then
                            v10 = u2302 - HumanoidRootPart.Position
                            dispatch = if not (0.5
                                < Vector2.new(v10.X, v10.Z).Magnitude) then
                                280
                            else
                                228
                        else
                            v13 = Vector3.new(v10.X, 0, v10.Z)
                            v6 = v33
                                + ((math.atan2(-v13.X, -v13.Z) - v33
                                    + 3.141592653589793)
                                    % 6.283185307179586
                                    - 3.141592653589793)
                                    * math.min(1, 10 * a1)
                            dispatch = 280
                        end
                    elseif dispatch < 231 then
                        dispatch = if dispatch < 230 then
                            if typeof(Attribute_2) ~= "Vector3" then 237 else 230
                        else
                            if not u2303 then 235 else 231
                    elseif dispatch < 232 then
                        track = u2303.track
                        dispatch = if not track then 234 else 232
                    elseif dispatch < 233 then
                        dispatch = if not track.IsPlaying then 234 else 233
                    else
                        track:Stop(0.15)

                        dispatch = 234
                    end
                elseif dispatch < 239 then
                    if dispatch < 236 then
                        if dispatch < 235 then
                            u2303 = nil
                            dispatch = 235
                        else
                            v10 = Attribute_2 - HumanoidRootPart.Position
                            dispatch = if not (0.5
                                < Vector2.new(v10.X, v10.Z).Magnitude) then
                                280
                            else
                                236
                        end
                    elseif dispatch < 237 then
                        v15 = Vector3.new(v10.X, 0, v10.Z)
                        v6 = v33
                            + ((math.atan2(-v15.X, -v15.Z) - v33 + 3.141592653589793)
                                % 6.283185307179586
                                - 3.141592653589793)
                                * math.min(1, 10 * a1)
                        dispatch = 280
                    else
                        dispatch = if dispatch < 238 then
                            if not v32 then 247 else 238
                        else
                            if not u2303 then 243 else 239
                    end
                elseif dispatch < 241 then
                    if dispatch < 240 then
                        track_2 = u2303.track
                        dispatch = if not track_2 then 242 else 240
                    else
                        dispatch = if not track_2.IsPlaying then 242 else 241
                    end
                elseif dispatch < 242 then
                    track_2:Stop(0.15)

                    dispatch = 242
                elseif dispatch < 243 then
                    u2303 = nil
                    dispatch = 243
                else
                    v10 = os.clock()
                    dispatch = if not u2565 then 245 else 244
                end
            elseif dispatch < 282 then
                if dispatch < 263 then
                    if dispatch < 253 then
                        if dispatch < 248 then
                            if dispatch < 246 then
                                if dispatch < 245 then
                                    dispatch = if not (0.1 < v10 - u2566) then 246 else 245
                                else
                                    u2565 = (v33 - v31 + 3.141592653589793) % 6.283185307179586
                                        - 3.141592653589793
                                    dispatch = 246
                                end
                            elseif dispatch < 247 then
                                u2566 = v10
                                u2565 = u2565 * (1 - math.min(1, 16 * a1))
                                v6 = v31 + u2565
                                dispatch = 280
                            else
                                dispatch = if not v23 then 257 else 248
                            end
                        elseif dispatch < 250 then
                            if dispatch < 249 then
                                dispatch = if not u2303 then 253 else 249
                            else
                                track_3 = u2303.track
                                dispatch = if not track_3 then 252 else 250
                            end
                        elseif dispatch < 251 then
                            dispatch = if not track_3.IsPlaying then 252 else 251
                        elseif dispatch < 252 then
                            track_3:Stop(0.15)

                            dispatch = 252
                        else
                            u2303 = nil
                            dispatch = 253
                        end
                    elseif dispatch < 258 then
                        if dispatch < 255 then
                            if dispatch < 254 then
                                dispatch = if v35 ~= "sprint" then 255 else 254
                            else
                                v10 = math.atan2(-MoveDirection.X, -MoveDirection.Z)
                                dispatch = if v10 then 256 else 255
                            end
                        elseif dispatch < 256 then
                            v10 = v31
                            dispatch = 256
                        elseif dispatch < 257 then
                            v6 = v33
                                + ((v10 - v33 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
                                    * math.min(1, 10 * a1)
                            dispatch = 280
                        else
                            dispatch = if not u2303 then 269 else 258
                        end
                    elseif dispatch < 260 then
                        if dispatch < 259 then
                            v10 = os.clock() - u2303.t0
                            v11 = (v31 - u2303.from + 3.141592653589793) % 6.283185307179586
                                - 3.141592653589793
                            dispatch = if not (0 < v11 * u2303.amount) then 260 else 259
                        else
                            u2303.amount = (math.sign(v11))
                                * math.min(math.abs(v11), 1.7453292519943295)
                            dispatch = 260
                        end
                    elseif dispatch < 261 then
                        from = u2303.from
                        amount = u2303.amount
                        dispatch = if not (u7954 <= v10) then 262 else 261
                    else
                        if dispatch < 262 then
                            v16 = 1
                        else
                            v11 = v10 / 0.05
                            v17 = math.floor(v11)
                            v18 = u7949[v17 + 1]
                            v16 = v18 + (u7949[v17 + 2] - v18) * (v11 - v17)
                        end

                        dispatch = 263
                    end
                elseif dispatch < 272 then
                    if dispatch < 267 then
                        if dispatch < 265 then
                            if dispatch < 264 then
                                v6 = from + amount * v16
                                dispatch = if not (u7954 + 0.3 <= v10) then 280 else 264
                            else
                                dispatch = if not u2303 then 280 else 265
                            end
                        elseif dispatch < 266 then
                            track_4 = u2303.track
                            dispatch = if not track_4 then 268 else 266
                        else
                            dispatch = if not track_4.IsPlaying then 268 else 267
                        end
                    elseif dispatch < 269 then
                        if dispatch < 268 then
                            track_4:Stop(0.35)

                            dispatch = 268
                        else
                            u2303 = nil
                            dispatch = 280
                        end
                    elseif dispatch < 270 then
                        dispatch = if u3596 then 280 else 270
                    elseif dispatch < 271 then
                        dispatch = if u2301 then 280 else 271
                    else
                        v10 = (v31 - v33 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
                        dispatch = if not (1.3089969389957472 < (math.abs(v10))) then 280 else 272
                    end
                elseif dispatch < 277 then
                    if dispatch < 274 then
                        if dispatch < 273 then
                            dispatch = if not u3565 then 274 else 273
                        else
                            v6 = v33 + v10 * math.min(1, 6 * a1)
                            dispatch = 280
                        end
                    elseif dispatch < 275 then
                        dispatch = if not (v10 > 0) then 276 else 275
                    elseif dispatch < 276 then
                        v11 = u7729
                        dispatch = if v11 then 277 else 276
                    else
                        v11 = u7738
                        dispatch = 277
                    end
                elseif dispatch < 279 then
                    if dispatch < 278 then
                        dispatch = if not v11 then 279 else 278
                    else
                        v11:Play(0.1)

                        dispatch = 279
                    end
                elseif dispatch < 280 then
                    u2303 = {
                        track = v11,
                        from = v33,
                        amount = (math.sign(v10)) * math.min(math.abs(v10), 1.7453292519943295),
                        t0 = os.clock(),
                    }
                    dispatch = 280
                elseif dispatch < 281 then
                    dispatch = if not v6 then 291 else 281
                else
                    RRWeaponVisuals = CurrentCamera:FindFirstChild("RRWeaponVisuals")
                    v10 = RRWeaponVisuals
                    dispatch = if not v10 then 283 else 282
                end
            elseif dispatch < 340 then
                if dispatch < 294 then
                    if dispatch < 286 then
                        if not (dispatch < 284) then
                            dispatch = if dispatch < 285 then
                                if not _G.RRAimMode then 286 else 285
                            else
                                if _G.RRAimMode.viewing() then 290 else 286
                        elseif dispatch < 283 then
                            v10 = RRWeaponVisuals:FindFirstChild(Parent.Name)
                            dispatch = 283
                        else
                            v9 = v10
                            dispatch = if not v9 then 290 else 284
                        end
                    elseif dispatch < 291 then
                        if dispatch < 290 then
                            v32 = (CFrame.new(HumanoidRootPart.Position))
                                * CFrame.Angles(0, v6, 0)
                                * HumanoidRootPart.CFrame:Inverse()
                            local dispatchExit2 = nil

                            for j, k in v9:GetChildren() do
                                local dispatch3 = 287

                                while true do
                                    if not (dispatch3 < 288) then
                                        k.CFrame = v32 * k.CFrame
                                        break
                                    end

                                    if not k:IsA("BasePart") then
                                        break
                                    else
                                        dispatch3 = 288
                                    end
                                end

                                if dispatchExit2 then
                                    break
                                end
                            end

                            if not dispatchExit2 then end

                            dispatch = 290
                        else
                            HumanoidRootPart.CFrame = (CFrame.new(HumanoidRootPart.Position))
                                * CFrame.Angles(0, v6, 0)
                            v33 = v6
                            dispatch = 291
                        end
                    elseif dispatch < 292 then
                        AssemblyLinearVelocity_3 = HumanoidRootPart.AssemblyLinearVelocity
                        Magnitude = Vector2.new(AssemblyLinearVelocity_3.X, AssemblyLinearVelocity_3.Z).Magnitude
                        dispatch = if not v23 then 293 else 292
                    elseif dispatch < 293 then
                        u3592 = -math.deg(((math.atan2(-MoveDirection.X, -MoveDirection.Z)) - v33 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)
                        dispatch = 293
                    else
                        dispatch = if not v23 then 296 else 294
                    end
                elseif dispatch < 310 then
                    if dispatch < 296 then
                        if dispatch < 295 then
                            dispatch = if u2301 then 296 else 295
                        else
                            v33 = math.clamp(Magnitude / math.max(u7941[v35] * 0.6, 1), 0, 1)
                            dispatch = if v33 then 297 else 296
                        end
                    elseif dispatch < 297 then
                        v33 = 0
                        dispatch = 297
                    elseif dispatch < 309 then
                        u3588 = u3588 + (v33 - u3588) * math.min(1, 10 * a1)
                        u3584 = v35
                        v10 = u7690
                        v11 = nil
                        v13 = nil
                        local dispatchExit3 = nil

                        for n in v10, v11, v13 do
                            local dispatch4 = 298

                            while true do
                                if dispatch4 < 301 then
                                    if dispatch4 < 299 then
                                        dispatch4 = if n ~= u3584 then 300 else 299
                                    else
                                        v35 = if dispatch4 < 300 then 1 else 0
                                        dispatch4 = 301
                                    end
                                elseif dispatch4 < 302 then
                                    v18 = u2783[n] or 0
                                    v20 = v35 - (u2783[n] or 0)
                                    v24 = 8 * a1
                                    u2783[n] = v18 + v20 * math.min(1, v24)

                                    if not (u2783[n] < 0.01) then
                                        break
                                    else
                                        dispatch4 = 302
                                    end
                                else
                                    if not (dispatch4 < 303) then
                                        u2783[n] = 0
                                        v16 = u7690[n]
                                        v17 = nil
                                        v18 = nil
                                        local dispatchExit4 = nil

                                        for m, i5 in v16, v17, v18 do
                                            local dispatch5 = 304

                                            while true do
                                                if not (dispatch5 < 305) then
                                                    if not (dispatch5 < 306) then
                                                        i5:Stop(0.25)
                                                        break
                                                    end

                                                    if not i5.IsPlaying then
                                                        break
                                                    else
                                                        dispatch5 = 306
                                                    end
                                                elseif not i5 then
                                                    break
                                                else
                                                    dispatch5 = 305
                                                end
                                            end

                                            if dispatchExit4 then
                                                break
                                            end
                                        end

                                        if not dispatchExit4 then end

                                        break
                                    end

                                    if n == u3584 then
                                        break
                                    else
                                        dispatch4 = 303
                                    end
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 309
                    else
                        v1 = u3592 % 360 / 45
                        v12 = math.floor(v1) % 8
                        v11 = v1 - math.floor(v1)
                        v33 = {}
                        v13 = u7944[v12 + 1]
                        v33[v13] = 1 - v11
                        v33[u7944[(v12 + 1) % 8 + 1]] = v11
                        v10 = Rig.bound[Parent]
                        dispatch = if not v10 then 311 else 310
                    end
                elseif dispatch < 312 then
                    dispatch = if dispatch < 311 then if v10.legRatio then 312 else 311 else 312
                elseif dispatch < 338 then
                    v13 = u7690
                    v14 = nil
                    v15 = nil
                    local dispatchExit5 = nil

                    for i6 in v13, v14, v15 do
                        local dispatch6 = 313

                        while true do
                            if dispatch6 < 322 then
                                if dispatch6 < 317 then
                                    if dispatch6 < 315 then
                                        if dispatch6 < 314 then
                                            v11 = u2783[i6] or 0

                                            if not (v11 > 0) then
                                                break
                                            else
                                                dispatch6 = 314
                                            end
                                        else
                                            dispatch6 = if i6 ~= "sprint" then 327 else 315
                                        end
                                    elseif dispatch6 < 316 then
                                        v18 = u3603
                                        dispatch6 = if not v2 then 318 else 316
                                    else
                                        dispatch6 = if v34 then 318 else 317
                                    end
                                elseif dispatch6 < 319 then
                                    if dispatch6 < 318 then
                                        v19 = u3603.gunClass(Attribute)
                                        dispatch6 = if v19 then 319 else 318
                                    else
                                        v19 = nil
                                        dispatch6 = 319
                                    end
                                elseif dispatch6 < 320 then
                                    v18.cls = v19
                                    v18 = u3603
                                    dispatch6 = if not u3603.cls then 325 else 320
                                elseif dispatch6 < 321 then
                                    sprint = u7690.sprint
                                    dispatch6 = if u3603.cls ~= "pistol" then 322 else 321
                                else
                                    v22 = "P"
                                    dispatch6 = 323
                                end
                            elseif dispatch6 < 326 then
                                if dispatch6 < 324 then
                                    if dispatch6 < 323 then
                                        v22 = "R"
                                        dispatch6 = 323
                                    else
                                        dispatch6 = if not sprint[v22] then 325 else 324
                                    end
                                elseif dispatch6 < 325 then
                                    v19 = u3603.SPRINT_GUN[u3603.cls]
                                    dispatch6 = if v19 then 326 else 325
                                else
                                    v19 = u7719
                                    dispatch6 = 326
                                end
                            elseif dispatch6 < 328 then
                                if dispatch6 < 327 then
                                    v18.sprintW = v19
                                    dispatch6 = 327
                                else
                                    v18 = setWeights
                                    v19 = i6
                                    dispatch6 = if i6 ~= "sprint" then 329 else 328
                                end
                            elseif dispatch6 < 329 then
                                sprintW = u3603.sprintW
                                dispatch6 = if sprintW then 330 else 329
                            else
                                if not (dispatch6 < 330) then
                                    v18(v19, sprintW, v11 * u3588)

                                    v10 = math.clamp(Magnitude / u7941[i6], 0.6, 1.35)
                                    v18 = u7690[i6]
                                    v19 = nil
                                    v20 = nil
                                    local dispatchExit6 = nil

                                    for i7, i8 in v18, v19, v20 do
                                        local dispatch7 = 331

                                        while true do
                                            if dispatch7 < 333 then
                                                if not (dispatch7 < 332) then
                                                    dispatch7 = if not v23 then 334 else 333
                                                elseif not i8.IsPlaying then
                                                    break
                                                else
                                                    dispatch7 = 332
                                                end
                                            elseif dispatch7 < 334 then
                                                v26 = v10
                                                dispatch7 = if v26 then 335 else 334
                                            else
                                                if not (dispatch7 < 335) then
                                                    i8:AdjustSpeed(v26)
                                                    break
                                                end

                                                v26 = 1
                                                dispatch7 = 335
                                            end
                                        end

                                        if dispatchExit6 then
                                            break
                                        end
                                    end

                                    if not dispatchExit6 then end

                                    break
                                end

                                sprintW = v33
                                dispatch6 = 330
                            end
                        end

                        if dispatchExit5 then
                            break
                        end
                    end

                    dispatch = 338
                elseif dispatch < 339 then
                    v6 = math.max(0.001, 1 - u3588)
                    dispatch = if not v34 then 340 else 339
                else
                    v2 = u7709
                    dispatch = if v2 then 343 else 340
                end
            elseif dispatch < 349 then
                if dispatch < 344 then
                    if dispatch < 342 then
                        if dispatch < 341 then
                            dispatch = if not u3565 then 342 else 341
                        else
                            v2 = u7965
                            dispatch = if v2 then 343 else 342
                        end
                    elseif dispatch < 343 then
                        v2 = u7961
                        dispatch = 343
                    else
                        dispatch = if not v2 then 346 else 344
                    end
                elseif dispatch < 346 then
                    if dispatch < 345 then
                        dispatch = if v2.IsPlaying then 346 else 345
                    else
                        v2:Play(0.3, v6 or 1)

                        dispatch = 346
                    end
                elseif dispatch < 347 then
                    v2:AdjustWeight(v6, 0.15)

                    dispatch = if v2 == u7961 then 350 else 347
                else
                    dispatch = if dispatch < 348 then
                        if not u7961 then 350 else 348
                    else
                        if not u7961.IsPlaying then 350 else 349
                end
            elseif dispatch < 354 then
                if dispatch < 351 then
                    if dispatch < 350 then
                        u7961:Stop(0.3)

                        dispatch = 350
                    else
                        dispatch = if v2 == u7965 then 354 else 351
                    end
                elseif dispatch < 352 then
                    dispatch = if not u7965 then 354 else 352
                elseif dispatch < 353 then
                    dispatch = if not u7965.IsPlaying then 354 else 353
                else
                    u7965:Stop(0.3)

                    dispatch = 354
                end
            elseif dispatch < 356 then
                dispatch = if dispatch < 355 then
                    if v2 == u7709 then 358 else 355
                else
                    if not u7709 then 358 else 356
            elseif dispatch < 357 then
                dispatch = if not u7709.IsPlaying then 358 else 357
            else
                if not (dispatch < 358) then
                    return
                end

                u7709:Stop(0.3)

                dispatch = 358
            end
        end
    end)

    local u2603 = {}
    local u2604 = false

    local function v83(a1) -- Line: 1457; upvalues: u2603 (val), u2604 (ref)
        if a1:IsA("BasePart") and a1.Transparency < 1 and not table.find(u2603, a1) then
            table.insert(u2603, a1)

            if u2604 then
                a1.LocalTransparencyModifier = 1
            end
        end
    end

    for i12, i13 in Parent:GetDescendants() do
        v83(i13)
    end

    Parent.DescendantAdded:Connect(v83)

    Parent.DescendantRemoving:Connect(function(a1) -- Line: 1465; upvalues: u2603 (val)
        local v1 = table.find(u2603, a1)

        if v1 then
            table.remove(u2603, v1)
        end
    end)

    RunService:BindToRenderStep(
        "RobRushCameraFade",
        Enum.RenderPriority.Camera.Value + 2,
        function() -- Line: 1469; upvalues: Parent (val), u2604 (ref), u2603 (val)
            local Head = Parent:FindFirstChild("Head")

            if not Head then
                return
            end

            local v1 = (workspace.CurrentCamera.CFrame.Position - Head.Position).Magnitude
                < 1.5

            if v1 ~= u2604 then
                u2604 = v1
                local v2 = nil
                local v3 = nil

                for i, j in u2603, v2, v3 do
                    j.LocalTransparencyModifier = if not v1 then 0 else 1
                end
            end
        end
    )

    Humanoid.Died:Connect(function()
        -- Line: 1480
        -- upvalues: RunService (val), Parent (val), u2306 (ref), Animator (val)
        RunService:UnbindFromRenderStep("RobRushCameraFade")

        for i, j in Parent:GetDescendants() do
            if j:IsA("AnimationConstraint") then
                if not j.Enabled then
                    j.Enabled = true
                end

                ;(j:GetPropertyChangedSignal("Enabled")):Connect(function()
                    -- Line: 1487
                    -- upvalues: j (val), Parent (upval)
                    if not j.Enabled and Parent.Parent then
                        j.Enabled = true
                    end
                end)
            end
        end

        if u2306 == "Dead" then
            return
        end

        for k, n in Animator:GetPlayingAnimationTracks() do
            n:Stop(0.3)
        end
    end)
end

Parent.AncestryChanged:Connect(function(a1, a2) -- Line: 1497; upvalues: RunService (val)
    if not a2 then
        RunService:UnbindFromRenderStep("RobRushCameraFade")
    end
end)