-- Instance: Players.NebulaHub_041.PlayerScripts.GearClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.GearClient
-- Decompile time: 11.49 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TouchEnabled = UserInputService.TouchEnabled

if TouchEnabled then
    if game.PlaceId == 134478737307892 then
        TouchEnabled = ReplicatedStorage:WaitForChild("LS_TouchInput")
    else
        TouchEnabled = false

        if game.PlaceId == 0 then
            TouchEnabled = game:GetService("RunService"):IsStudio()

            if TouchEnabled then
                TouchEnabled = false

                if workspace:GetAttribute("LSTouchRehearsal") == true then
                    TouchEnabled = ReplicatedStorage:WaitForChild("LS_TouchInput")
                end
            end
        end
    end
end

local u49 = TouchEnabled

if u49 then
    u49 = require(TouchEnabled)
end

local LocalPlayer = Players.LocalPlayer
local v1 = ReplicatedStorage:WaitForChild("RobRushCharacter")
local RobRushWeapons = ReplicatedStorage:WaitForChild("RobRushWeapons")
local Loot = require(v1:WaitForChild("Loot"))
local Roles = require(v1:WaitForChild("Roles"))
local AnimationIds = require(v1:WaitForChild("AnimationIds"))
local RobRushUI = require(ReplicatedStorage:WaitForChild("RobRushUI"))
local u95 = require(RobRushWeapons:WaitForChild("Hud"))
local Inventory = v1:WaitForChild("Inventory")
v1 = RobRushWeapons:WaitForChild("UseItem")
local Holster = RobRushWeapons:WaitForChild("Holster")
local AnimationPriority = Enum.AnimationPriority
local u110 = {
    [Enum.KeyCode.Three] = 1,
    [Enum.KeyCode.Four] = 2,
    [Enum.KeyCode.Five] = 3,
    [Enum.KeyCode.Six] = 4,
}

local function pockets() -- Line: 33; upvalues: Loot (val), LocalPlayer (val)
    local v1, v2
    v1, _, v2 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))

    return v1, v2
end

local function refreshPockets() -- Line: 37; upvalues: Loot (val), LocalPlayer (val), u95 (val)
    local v1, v2
    v1, _, v2 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))
    local v3 = v1
    v1 = Loot.pockets(LocalPlayer)
    local POCKETS = Loot.POCKETS

    for i = 1, POCKETS do
        u95.setSlotItem(tostring(i + 2), v3[i], v2[i], v1 < i)
    end
end

;(LocalPlayer:GetAttributeChangedSignal("RRPockets")):Connect(refreshPockets)
;(LocalPlayer:GetAttributeChangedSignal("RREq_belt")):Connect(refreshPockets)
refreshPockets()

local Frame = Instance.new("Frame")
Frame.Name = "Armor"
Frame.AnchorPoint = Vector2.new(0.5, 1)
Frame.Position = UDim2.new(0.5, 0, 1, -46)
Frame.Size = UDim2.fromOffset(340, 7)
Frame.BackgroundColor3 = Color3.fromRGB(23, 21, 20)
Frame.BackgroundTransparency = 0.4
Frame.BorderSizePixel = 0
Frame.ZIndex = 3
Frame.Visible = false
Frame.Parent = u95.root
local Frame_2 = Instance.new("Frame")
local Blue = RobRushUI.palette.Blue or Color3.fromRGB(86, 170, 255)
Frame_2.BackgroundColor3 = Blue
Frame_2.BorderSizePixel = 0
Frame_2.Position = UDim2.fromOffset(1, 1)
Frame_2.ZIndex = 4
Frame_2.Parent = Frame

local function refreshArmor() -- Line: 66; upvalues: LocalPlayer (val), Frame (val), Frame_2 (val)
    local Attribute = LocalPlayer:GetAttribute("RRArmorMax")
    Frame.Visible = Attribute ~= nil

    if Attribute then
        local v1 = math.clamp((LocalPlayer:GetAttribute("RRArmor") or 0) / Attribute, 0, 1)
        Frame_2.Size = UDim2.new(v1, v1 * -2, 1, -2)
    end
end

;(LocalPlayer:GetAttributeChangedSignal("RRArmor")):Connect(refreshArmor)
;(LocalPlayer:GetAttributeChangedSignal("RRArmorMax")):Connect(refreshArmor)

local Attribute = LocalPlayer:GetAttribute("RRArmorMax")
Frame.Visible = Attribute ~= nil

if Attribute then
    local v2 = math.clamp((LocalPlayer:GetAttribute("RRArmor") or 0) / Attribute, 0, 1)
    Frame_2.Size = UDim2.new(v2, v2 * -2, 1, -2)
end

local u231 = nil
local u232 = nil
local u233 = nil
local u234 = {}
local u235 = nil

local function track(a1, a2)
    -- Line: 82
    -- upvalues: u234 (ref), AnimationIds (val), u233 (ref), AnimationPriority (val)
    if u234[a1] ~= nil then
        return u234[a1] or nil
    end

    local v1 = AnimationIds[a1]

    if v1 and u233 then
        local Animation = Instance.new("Animation")
        Animation.AnimationId = "rbxassetid://" .. tostring(v1)
        v1 = u233:LoadAnimation(Animation)
        v1.Priority = AnimationPriority.Action4
        v1.Looped = a2 or false
        u234[a1] = v1

        return v1
    end

    u234[a1] = false

    return nil
end

local function setBusy(a1) -- Line: 91; upvalues: u235 (ref), u49 (val), LocalPlayer (val)
    local v1
    u235 = a1

    if u49 then
        if not a1 then
            v1 = nil
        else
            v1 = true

            if a1.kind ~= "grenade" then
                v1 = nil
            end
        end

        LocalPlayer:SetAttribute("LSTouchThrowableReady", v1)
    end

    v1 = true

    if a1 == nil then
        v1 = nil
    end

    LocalPlayer:SetAttribute("RRGearBusy", v1)
end

local u249 = {}

local function hideArc() -- Line: 97; upvalues: u249 (val)
    for i, j in u249 do
        j.Parent = nil
    end
end

local function stopBusy(a1)
    -- Line: 98
    -- upvalues: u235 (ref), u49 (val), LocalPlayer (val), u234 (ref), u95 (val), u249 (val), Inventory (val)
    local v1

    if not u235 then
        return
    end

    local v2 = u235
    u235 = nil

    if u49 then
        LocalPlayer:SetAttribute("LSTouchThrowableReady", nil)
    end

    LocalPlayer:SetAttribute("RRGearBusy", nil)

    local v3 = {"Man_Trowing_Forward_Precast", "Man_Trowing_Forward_Aiming", v2.it.anim}
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = j and u234[j]

        if v1 and v1.IsPlaying then
            v1:Stop(0.15)
        end
    end

    if v2.key then
        u95.setUse(v2.key, nil)
    end

    for k, n in u249 do
        n.Parent = nil
    end

    if v6 and v2.kind == "use" then
        Inventory:FireServer("cancel")
    end
end

local function free() -- Line: 110; upvalues: u231 (ref), u232 (ref), LocalPlayer (val)
    local v1 = u231

    if v1 then
        v1 = u232

        if v1 then
            v1 = false

            if 0 < u232.Health then
                v1 = not u232.SeatPart

                if v1 then
                    v1 = false

                    if u231:GetAttribute("RRState") == nil then
                        v1 = not LocalPlayer:GetAttribute("RRMenuOpen")
                    end
                end
            end
        end
    end

    return v1
end

local function begin(a1, a2)
    -- Line: 114
    -- upvalues: u231 (ref), u232 (ref), LocalPlayer (val), u235 (ref), Loot (val), u49 (val), Inventory (val)
    -- upvalues: Roles (val), Holster (val), track (val)
    local v1 = u231

    if v1 then
        v1 = u232

        if v1 then
            v1 = false

            if 0 < u232.Health then
                v1 = not u232.SeatPart

                if v1 then
                    v1 = false

                    if u231:GetAttribute("RRState") == nil then
                        v1 = not LocalPlayer:GetAttribute("RRMenuOpen")
                    end
                end
            end
        end
    end

    if v1 and not u235 then
        local v2, v3, v4, v5, v6

        if a1 ~= "pocket" then
            v1 = Loot.decode(LocalPlayer:GetAttribute("RRInv"))[a2]
            v2 = v1 and Loot.ITEMS[v1]

            if not v2 then
                return
            end

            v3 = a1 == "pocket" and tostring(a2 + 2) or nil

            if v2.kind ~= "medicine" and v2.kind ~= "plate" then
                if v2.kind == "grenade" then
                    if not Roles.canUseWeapons(LocalPlayer) then
                        Roles.tip(Roles.TEXT.tip.Civilian)
                        return
                    end

                    Holster:Fire()

                    v4 = {
                        kind = "grenade",
                        where = a1,
                        index = a2,
                        id = v1,
                        it = v2,
                        key = v3,
                        t0 = os.clock(),
                    }
                    u235 = v4

                    if u49 then
                        if not v4 then
                            v6 = nil
                        else
                            v6 = true

                            if v4.kind ~= "grenade" then
                                v6 = nil
                            end
                        end

                        LocalPlayer:SetAttribute("LSTouchThrowableReady", v6)
                    end

                    v6 = true

                    if v4 == nil then
                        v6 = nil
                    end

                    LocalPlayer:SetAttribute("RRGearBusy", v6)

                    v4 = track("Man_Trowing_Forward_Precast")
                    v5 = track("Man_Trowing_Forward_Aiming", true)

                    if v4 then
                        v4:Play(0.1)
                    end

                    if v5 then
                        v5:Play(0.25)
                    end
                end

                return
            end

            v4 = {kind = "wait"}
            v4.where = a1
            v4.index = a2
            v4.id = v1
            v4.it = v2
            v4.key = v3
            v4.t0 = os.clock()
            u235 = v4

            if u49 then
                if not v4 then
                    v6 = nil
                else
                    v6 = true

                    if v4.kind ~= "grenade" then
                        v6 = nil
                    end
                end

                LocalPlayer:SetAttribute("LSTouchThrowableReady", v6)
            end

            v6 = true

            if v4 == nil then
                v6 = nil
            end

            LocalPlayer:SetAttribute("RRGearBusy", v6)
            Inventory:FireServer("use", a1, a2)

            return
        end

        if Loot.pockets(LocalPlayer) < a2 then
            return
        end

        v1 = (Loot.decode(LocalPlayer:GetAttribute("RRPockets")))[a2]
        v2 = v1 and Loot.ITEMS[v1]

        if not v2 then
            return
        end

        v3 = a1 == "pocket" and tostring(a2 + 2) or nil

        if v2.kind ~= "medicine" and v2.kind ~= "plate" then
            if v2.kind == "grenade" then
                if not Roles.canUseWeapons(LocalPlayer) then
                    Roles.tip(Roles.TEXT.tip.Civilian)
                    return
                end

                Holster:Fire()

                v4 = {
                    kind = "grenade",
                    where = a1,
                    index = a2,
                    id = v1,
                    it = v2,
                    key = v3,
                    t0 = os.clock(),
                }
                u235 = v4

                if u49 then
                    if not v4 then
                        v6 = nil
                    else
                        v6 = true

                        if v4.kind ~= "grenade" then
                            v6 = nil
                        end
                    end

                    LocalPlayer:SetAttribute("LSTouchThrowableReady", v6)
                end

                v6 = true

                if v4 == nil then
                    v6 = nil
                end

                LocalPlayer:SetAttribute("RRGearBusy", v6)

                v4 = track("Man_Trowing_Forward_Precast")
                v5 = track("Man_Trowing_Forward_Aiming", true)

                if v4 then
                    v4:Play(0.1)
                end

                if v5 then
                    v5:Play(0.25)
                end
            end

            return
        end

        v4 = {kind = "wait"}
        v4.where = a1
        v4.index = a2
        v4.id = v1
        v4.it = v2
        v4.key = v3
        v4.t0 = os.clock()
        u235 = v4

        if u49 then
            if not v4 then
                v6 = nil
            else
                v6 = true

                if v4.kind ~= "grenade" then
                    v6 = nil
                end
            end

            LocalPlayer:SetAttribute("LSTouchThrowableReady", v6)
        end

        v6 = true

        if v4 == nil then
            v6 = nil
        end

        LocalPlayer:SetAttribute("RRGearBusy", v6)
        Inventory:FireServer("use", a1, a2)
    end
end

v1.Event:Connect(begin)

local function throwOrigin() -- Line: 140; upvalues: u231 (ref)
    local R_arm_3_jnt = u231 and u231:FindFirstChild("R_arm_3_jnt", true)
    local Head = u231 and u231:FindFirstChild("Head")

    if R_arm_3_jnt and R_arm_3_jnt:IsA("Bone") then
        return R_arm_3_jnt.TransformedWorldCFrame.Position
    end

    return Head and Head.Position + Vector3.new(0, 0.30000001192092896, 0) or nil
end

local function throwVelocity() -- Line: 146
    return workspace.CurrentCamera.CFrame.LookVector * 62 + Vector3.new(0, 9, 0)
end

local function throw()
    -- Line: 150
    -- upvalues: u235 (ref), u49 (val), LocalPlayer (val), u249 (val), u234 (ref), track (val), u231 (ref), u232 (ref)
    -- upvalues: Inventory (val)
    local u0 = u235

    if u0
        and u0.kind == "grenade"
        and not u0.thrown
        and not (os.clock() - u0.t0 < 0.3) then
        u0.thrown = true

        if u49 then
            LocalPlayer:SetAttribute("LSTouchThrowableReady", nil)
        end

        for i, j in u249 do
            j.Parent = nil
        end

        local Man_Trowing_Forward_Aiming = u234.Man_Trowing_Forward_Aiming

        if Man_Trowing_Forward_Aiming then
            Man_Trowing_Forward_Aiming:Stop(0.05)
        end

        local v1 = track("Man_Trowing_Forward_Postcast_1")
        local Man_Trowing_Forward_Postcast_2 = track("Man_Trowing_Forward_Postcast_2")

        if v1 then
            v1:Play(0.05, 1, 1.1111111111111112)
        end

        u231:SetAttribute("FaceCamera", true)

        task.delay(
            0.22,
            function()
                -- Line: 161
                -- upvalues: u235 (upval), u0 (val), u231 (upval), u232 (upval), LocalPlayer (upval), Inventory (upval)
                -- upvalues: Man_Trowing_Forward_Postcast_2 (val), u49 (upval)
                if u235 ~= u0 then
                    return
                end

                local R_arm_3_jnt = u231 and u231:FindFirstChild("R_arm_3_jnt", true)
                local Head = u231 and u231:FindFirstChild("Head")
                local Position = if not R_arm_3_jnt then
                    Head and Head.Position + Vector3.new(0, 0.30000001192092896, 0) or nil
                else
                    if not R_arm_3_jnt:IsA("Bone") then
                        Head and Head.Position + Vector3.new(0, 0.30000001192092896, 0) or nil
                    else
                        R_arm_3_jnt.TransformedWorldCFrame.Position

                if Position then
                    local v1 = u231

                    if v1 then
                        v1 = u232

                        if v1 then
                            v1 = false

                            if 0 < u232.Health then
                                v1 = not u232.SeatPart

                                if v1 then
                                    v1 = false

                                    if u231:GetAttribute("RRState") == nil then
                                        v1 = not LocalPlayer:GetAttribute("RRMenuOpen")
                                    end
                                end
                            end
                        end
                    end

                    if v1 then
                        Inventory:FireServer("throw", u0.where, u0.index, Position, workspace.CurrentCamera.CFrame.LookVector * 62 + Vector3.new(0, 9, 0))
                    end
                end

                if Man_Trowing_Forward_Postcast_2 then
                    Man_Trowing_Forward_Postcast_2:Play(0.05)
                end

                task.delay(
                    0.6,
                    function()
                        -- Line: 166
                        -- upvalues: u235 (upval), u0 (upval), u49 (upval), LocalPlayer (upval), u231 (upval)
                        if u235 == u0 then
                            u235 = nil

                            if u49 then
                                LocalPlayer:SetAttribute("LSTouchThrowableReady", nil)
                            end

                            LocalPlayer:SetAttribute("RRGearBusy", nil)

                            if u231 then
                                u231:SetAttribute("FaceCamera", nil)
                            end
                        end
                    end
                )
            end
        )
    end
end

if u49 then
    u49.Pocket.Event:Connect(function(a1)
        -- Line: 176
        -- upvalues: u49 (val), u231 (ref), u232 (ref), LocalPlayer (val), u235 (ref), stopBusy (val), begin (val)
        if u49.active() then
            local v1 = u231

            if v1 then
                v1 = u232

                if v1 then
                    v1 = false

                    if 0 < u232.Health then
                        v1 = not u232.SeatPart

                        if v1 then
                            v1 = false

                            if u231:GetAttribute("RRState") == nil then
                                v1 = not LocalPlayer:GetAttribute("RRMenuOpen")
                            end
                        end
                    end
                end
            end

            if v1 then
                if u235
                    and u235.where == "pocket"
                    and u235.index == a1
                    and not u235.thrown then
                    stopBusy(true)
                    return
                end

                if not u235 then
                    begin("pocket", a1)
                end
            end
        end
    end)

    u49.Trigger.Event:Connect(function(a1)
        -- Line: 184
        -- upvalues: u49 (val), u231 (ref), u232 (ref), LocalPlayer (val), throw (val)
        if a1 and u49.active() then
            local v1 = u231

            if v1 then
                v1 = u232

                if v1 then
                    v1 = false

                    if 0 < u232.Health then
                        v1 = not u232.SeatPart

                        if v1 then
                            v1 = false

                            if u231:GetAttribute("RRState") == nil then
                                v1 = not LocalPlayer:GetAttribute("RRMenuOpen")
                            end
                        end
                    end
                end
            end

            if v1 then
                throw()
            end
        end
    end)

    u49.Slot.Event:Connect(function() -- Line: 187; upvalues: u49 (val), u235 (ref), stopBusy (val)
        if u49.active() and u235 and not u235.thrown then
            stopBusy(true)
        end
    end)
end

;(require(((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad")))).Hotbar.Event:Connect(function(a1, a2)
    -- Line: 195
    -- upvalues: u235 (ref), stopBusy (val), LocalPlayer (val), u95 (val)
    if a2 and u235 and not u235.thrown then
        stopBusy(true)
    end

    local Attribute = LocalPlayer:GetAttribute("RRWeaponSlot")
    u95.setSelected(Attribute ~= nil and tostring(Attribute + 1) or a1 and tostring(a1 + 2) or nil)
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 200
    -- upvalues: u110 (val), u235 (ref), stopBusy (val), begin (val), throw (val)
    if a2 then
        return
    end

    local v1 = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).wrap(a1, "QuickSlot1", "QuickSlot2", "QuickSlot3", "QuickSlot4", "Weapon1", "Weapon2")
    local v2 = u110[v1.KeyCode]

    if v2 then
        if u235 and u235.where == "pocket" and u235.index == v2 and not u235.thrown then
            stopBusy(true)
            return
        end

        if u235 then
            return
        end

        begin("pocket", v2)

        return
    end

    if v1.UserInputType == Enum.UserInputType.MouseButton1 then
        throw()
        return
    end

    if v1.KeyCode == Enum.KeyCode.One then
        if u235 and not u235.thrown then
            stopBusy(true)
        end
    elseif v1.KeyCode == Enum.KeyCode.Two and u235 and not u235.thrown then
        stopBusy(true)
    end
end)

local u337 = nil
Inventory.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 217
    -- upvalues: u235 (ref), Holster (val), track (val), u337 (ref)
    if a1 ~= "using" then
        if a1 == "flash" and typeof(a2) == "Vector3" then
            local CurrentCamera = workspace.CurrentCamera
            local v1 = a2 - CurrentCamera.CFrame.Position
            local v2 = 0.1 < v1.Magnitude
                and math.clamp(CurrentCamera.CFrame.LookVector:Dot(v1.Unit), -1, 1)
                or 1
            local v3 = 1 - math.clamp(v1.Magnitude / (a4 or 60), 0, 1)
            v1 = (math.clamp(math.max(0, v2) * 0.75 + 0.25, 0, 1)) * (v3 * 0.5 + 0.5)
            u337 = {t0 = os.clock(), time = (a3 or 4) * v1, strength = v1}
        end

        return
    end

    local u4 = u235

    if u4 and u4.kind == "wait" and u4.id == a2 then
        u4.kind = "use"
        u4.t0 = os.clock()

        Holster:Fire()

        local u17 = track(u4.it.anim)

        if not u17 then
            return
        end

        u17:Play(0.15)

        task.defer(function() -- Line: 227; upvalues: u17 (val), u4 (val)
            if 0 < u17.Length then
                u17:AdjustSpeed(u17.Length / u4.it.useTime)
            end
        end)
    end
end)

local v3 = Instance.new("ScreenGui")
v3.Name = "RRFlash"
v3.IgnoreGuiInset = true
v3.ResetOnSpawn = false
v3.DisplayOrder = 50
v3.Parent = LocalPlayer:WaitForChild("PlayerGui")
local u361 = Instance.new("Frame")
u361.Size = UDim2.fromScale(1, 1)
u361.BackgroundColor3 = Color3.new(1, 1, 1)
u361.BorderSizePixel = 0
u361.BackgroundTransparency = 1
u361.Parent = v3
local u375 = RaycastParams.new()
u375.FilterType = Enum.RaycastFilterType.Exclude

RunService.RenderStepped:Connect(function()
    -- Line: 254
    -- upvalues: u337 (ref), u361 (val), u235 (ref), u231 (ref), u232 (ref), LocalPlayer (val), stopBusy (val)
    -- upvalues: u49 (val), u95 (val), Inventory (val), u234 (ref), track (val), u375 (val), u249 (val), RobRushUI (val)
    local v1, v2, v3
    local v4 = os.clock()

    if u337 then
        v1 = (v4 - u337.t0) / math.max(0.2, u337.time)

        if not (v1 >= 1) then
            u361.BackgroundTransparency = 1 - u337.strength * math.clamp((1 - v1) * 1.6, 0, 1)
        else
            u337 = nil
            u361.BackgroundTransparency = 1
        end
    end

    v1 = u235

    if not v1 then
        return
    end

    local v5 = u231

    if v5 then
        v5 = u232

        if v5 then
            v5 = false

            if 0 < u232.Health then
                v5 = not u232.SeatPart

                if v5 then
                    v5 = false

                    if u231:GetAttribute("RRState") == nil then
                        v5 = not LocalPlayer:GetAttribute("RRMenuOpen")
                    end
                end
            end
        end
    end

    if not v5 then
        stopBusy(true)
        return
    end

    if v1.kind == "wait" then
        if not (1 < v4 - v1.t0) then
            return
        end

        u235 = nil

        if u49 then
            LocalPlayer:SetAttribute("LSTouchThrowableReady", nil)
        end

        LocalPlayer:SetAttribute("RRGearBusy", nil)

        return
    end

    if v1.kind == "use" then
        v5 = (v4 - v1.t0) / v1.it.useTime

        if v1.key then
            u95.setUse(v1.key, v5)
        end

        if not (v5 >= 1) then
            return
        end

        Inventory:FireServer("used")

        v2 = u234[v1.it.anim]
        v3 = track(v1.it.finish)

        if v2 then
            v2:Stop(0.1)
        end

        if v3 then
            v3:Play(0.1)
        end

        if v1.key then
            u95.setUse(v1.key, nil)
        end

        u235 = nil

        if u49 then
            LocalPlayer:SetAttribute("LSTouchThrowableReady", nil)
        end

        LocalPlayer:SetAttribute("RRGearBusy", nil)

        return
    end

    if v1.kind == "grenade" and not v1.thrown then
        local v6, v7, v8
        local R_arm_3_jnt = u231 and u231:FindFirstChild("R_arm_3_jnt", true)
        local Head = u231 and u231:FindFirstChild("Head")
        local Position = if not R_arm_3_jnt then
            Head and Head.Position + Vector3.new(0, 0.30000001192092896, 0) or nil
        else
            if not R_arm_3_jnt:IsA("Bone") then
                Head and Head.Position + Vector3.new(0, 0.30000001192092896, 0) or nil
            else
                R_arm_3_jnt.TransformedWorldCFrame.Position

        if not Position then
            return
        end

        v2 = workspace.CurrentCamera.CFrame.LookVector * 62 + Vector3.new(0, 9, 0)
        v3 = Vector3.new(0, -35.03543472290039, 0)
        u375.FilterDescendantsInstances = {u231, workspace.CurrentCamera}
        local v9 = Position
        local v10 = 0

        for i = 1, 24 do
            v6 = i * 0.12
            v7 = Position + v2 * v6 + v3 * (v6 * 0.5 * v6)
            v6 = workspace:Raycast(v9, v7 - v9, u375)
            v10 = v10 + 1
            v8 = u249[v10]

            if not v8 then
                v8 = Instance.new("Part")
                v8.Shape = Enum.PartType.Ball
                v8.Anchored = true
                v8.CanCollide = false
                v8.CanQuery = false
                v8.CanTouch = false
                v8.CastShadow = false
                v8.Material = Enum.Material.Neon
                v8.Color = RobRushUI.palette.Main
                v8.Size = Vector3.new(0.2199999988079071, 0.2199999988079071, 0.2199999988079071)
                u249[v10] = v8
            end

            v8.Position = v6 and v6.Position or v7
            v8.Transparency = i / 24 * 0.5 + 0.25
            v8.Parent = workspace.CurrentCamera

            if v6 then
                break
            end

            v9 = v7
        end

        local v11 = v10 + 1
        local v12 = #u249

        for j = v11, v12 do
            v6 = u249[j]
            v6.Parent = nil
        end
    end
end)

local function onChar(a1)
    -- Line: 309
    -- upvalues: u231 (ref), u232 (ref), u233 (ref), u234 (ref), u235 (ref), u49 (val), LocalPlayer (val), u249 (val)
    -- upvalues: stopBusy (val)
    u231 = a1
    u232 = a1:WaitForChild("Humanoid")
    u233 = u232:WaitForChild("Animator")
    u234 = {}
    u235 = nil

    if u49 then
        LocalPlayer:SetAttribute("LSTouchThrowableReady", nil)
    end

    LocalPlayer:SetAttribute("RRGearBusy", nil)

    for i, j in u249 do
        j.Parent = nil
    end

    u232.Died:Connect(function() -- Line: 316; upvalues: stopBusy (upval)
        stopBusy(false)
    end)
end

if LocalPlayer.Character then
    task.spawn(onChar, LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(onChar)