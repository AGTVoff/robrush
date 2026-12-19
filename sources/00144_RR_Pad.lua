-- Instance: ReplicatedStorage.RR_Pad
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_Pad
-- Decompile time: 18.41 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local GamepadService = game:GetService("GamepadService")
local KeyCode = Enum.KeyCode
local UserInputType = Enum.UserInputType
local LocalPlayer = Players.LocalPlayer
local u28 = {}
u28.Bag = Instance.new("BindableEvent")
u28.Settings = Instance.new("BindableEvent")
u28.Party = Instance.new("BindableEvent")
local u45 = game:GetService("RunService"):IsStudio()

function u28.active() -- Line: 45; upvalues: UserInputService (val), u45 (val)
    local v1 = true

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
        v1 = u45 and workspace:GetAttribute("RRPadTest") == true
    end

    return v1
end

local function isButton(a1) -- Line: 48
    local Name = a1.Name
    local v1 = true

    if Name:sub(1, 6) ~= "Button" then
        v1 = Name:sub(1, 4) == "DPad"
    end

    return v1
end

local u48 = {
    ButtonA = "A",
    ButtonB = "B",
    ButtonX = "X",
    ButtonY = "Y",
    ButtonL1 = "LB",
    ButtonR1 = "RB",
    ButtonL2 = "LT",
    ButtonR2 = "RT",
    ButtonL3 = "LS",
    ButtonR3 = "RS",
    ButtonSelect = "View",
    DPadUp = "Up",
    DPadDown = "Down",
    DPadLeft = "Left",
    DPadRight = "Right",
}

function u28.label(a1) -- Line: 55; upvalues: u48 (val)
    return u48[a1.Name] or a1.Name
end

local u50 = {}

ProximityPromptService.PromptShown:Connect(function(a1) -- Line: 59; upvalues: u50 (val)
    u50[a1] = true
end)

ProximityPromptService.PromptHidden:Connect(function(a1) -- Line: 60; upvalues: u50 (val)
    u50[a1] = nil
end)

local function promptUses(a1) -- Line: 61; upvalues: u50 (val)
    for i in u50 do
        if i.Parent and i.Enabled and i.GamepadKeyCode == a1 then
            return true
        end
    end

    return false
end

local function context() -- Line: 67; upvalues: LocalPlayer (val)
    if not LocalPlayer:GetAttribute("RRMenuOpen") and not LocalPlayer:GetAttribute("RRCityMapOpen") then
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            return "none"
        end

        local Attribute = Character:GetAttribute("RRState")

        if not (Humanoid.Health <= 0) and Attribute ~= "Dead" then
            local SeatPart = Humanoid.SeatPart

            if not SeatPart then
                if Attribute ~= "Knocked" and Attribute ~= "Arrested" then
                    return "foot"
                end

                return "down"
            end

            if SeatPart.Name == "PilotSeat" then
                return "heli"
            end

            if SeatPart.Name ~= "DriverSeat" and not SeatPart:IsA("VehicleSeat") then
                return "passenger"
            end

            return "car"
        end

        return "dead"
    end

    return "menu"
end

u28.context = context

function u28.axes() -- Line: 86; upvalues: UserInputService (val), UserInputType (val), KeyCode (val)
    local KeyCode_2, X, Y
    local v1 = {
        x = 0,
        y = 0,
        l2 = 0,
        r2 = 0,
        l1 = false,
        r1 = false,
    }
    local success, err = pcall(function() -- Line: 88; upvalues: UserInputService (upval), UserInputType (upval)
        return UserInputService:GetGamepadState(UserInputType.Gamepad1)
    end)

    if not success then
        return v1
    end

    local v2 = nil
    local v3 = nil

    for i, j in err, v2, v3 do
        KeyCode_2 = j.KeyCode

        if KeyCode_2 == KeyCode.Thumbstick1 then
            X = j.Position.X
            Y = j.Position.Y
            v1.x = X
            v1.y = Y
        elseif KeyCode_2 == KeyCode.ButtonL2 then
            v1.l2 = j.Position.Z
        elseif KeyCode_2 == KeyCode.ButtonR2 then
            v1.r2 = j.Position.Z
        elseif KeyCode_2 == KeyCode.ButtonL1 then
            v1.l1 = j.UserInputState == Enum.UserInputState.Begin
        elseif KeyCode_2 == KeyCode.ButtonR1 then
            v1.r1 = j.UserInputState == Enum.UserInputState.Begin
        end
    end

    if (math.abs(v1.x)) < 0.15 then
        v1.x = 0
    end

    if (math.abs(v1.y)) < 0.15 then
        v1.y = 0
    end

    return v1
end

local u64 = false
local u65 = nil
local u66 = false

function u28.sprinting()
    -- Line: 109
    -- upvalues: u28 (val), context (val), u64 (ref), u66 (ref), LocalPlayer (val), u65 (ref)
    if u28.active() and context() == "foot" then
        local v1 = u28.axes()
        local v2 = v1.x * v1.x + v1.y * v1.y
        local v3 = false

        if (if not u66 then 0.9 else 0.8) <= (math.min(1, (math.sqrt(v2)))) then
            v3 = false

            if (if not u66 then 0.68 else 0.56) <= v1.y then
                v3 = LocalPlayer:GetAttribute("RRTutorialStep") ~= "mask"
            end
        end

        if v3 then
            return true
        end

        if not u64 then
            return false
        end

        if not (v1.x * v1.x + v1.y * v1.y < 0.04) then
            u65 = nil
            return true
        end

        u65 = u65 or os.clock()

        if not (0.3 < os.clock() - u65) then
            return true
        end

        u64 = false

        return false
    end

    u64 = false
    u66 = false

    return false
end

local u68 = {}
u68[KeyCode.DPadLeft] = KeyCode.Three
u68[KeyCode.DPadUp] = KeyCode.Four
u68[KeyCode.DPadRight] = KeyCode.Five
u68[KeyCode.DPadDown] = KeyCode.Six
u28.hot = nil
u28.Hotbar = Instance.new("BindableEvent")

local function lootModule() -- Line: 139
    local RobRushCharacter = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushCharacter")
    local Loot = RobRushCharacter and RobRushCharacter:FindFirstChild("Loot")

    if not Loot then
        return nil
    end

    local success, err = pcall(require, Loot)

    return success and not (type(err) ~= "table") and err or nil
end

local function weaponsEvent(a1) -- Line: 146
    local RobRushWeapons = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushWeapons")
    local v1 = RobRushWeapons and RobRushWeapons:FindFirstChild(a1)

    return v1 and v1:IsA("BindableEvent") and v1 or nil
end

local function pocketKinds() -- Line: 151; upvalues: lootModule (val), LocalPlayer (val)
    local v1 = {}
    local u45 = lootModule()

    if not u45 then
        return v1, 0
    end

    local success, err = pcall(function() -- Line: 155; upvalues: u45 (val), LocalPlayer (upval)
        return (u45.decode(LocalPlayer:GetAttribute("RRPockets")))
    end)

    if success and type(err) == "table" then
        local v2
        local v3 = u45.pockets(LocalPlayer)

        for i = 1, v3 do
            v2 = err[i] and u45.ITEMS[err[i]]

            if v2 then
                v1[i] = v2.kind or "item"
            end
        end

        return v1, v3
    end

    return v1, 0
end

local function setHot(a1, a2) -- Line: 164; upvalues: u28 (val)
    if u28.hot == a1 then
        return
    end

    u28.hot = a1
    u28.Hotbar:Fire(a1, a2 == true)
end

local function hotbar(a1) -- Line: 169; upvalues: pocketKinds (val), LocalPlayer (val), u28 (val), KeyCode (val)
    local v1, v2 = pocketKinds()
    local v3 = {}
    local Attribute = LocalPlayer:GetAttribute("RRRole")

    if Attribute ~= nil and Attribute ~= "Civilian" then
        local Attribute_2

        for i = 0, 1 do
            Attribute_2 = LocalPlayer:GetAttribute("RREq_weapon_" .. i)

            if Attribute_2 ~= nil and Attribute_2 ~= "" then
                table.insert(
                    v3,
                    {gun = i}
                )
            end
        end
    end

    for j = 1, v2 do
        if v1[j] then
            table.insert(
                v3,
                {pocket = j, kind = v1[j]}
            )
        end
    end

    if #v3 == 0 then
        if u28.hot ~= nil then
            u28.hot = nil
            u28.Hotbar:Fire(nil, false)
        end

        return nil
    end

    local Attribute_3 = LocalPlayer:GetAttribute("RRWeaponSlot")
    v2 = nil
    local v4 = v3
    local v5 = nil
    local v6 = nil

    for k, n in v4, v5, v6 do
        if u28.hot ~= nil and n.pocket == u28.hot then
            v2 = k
            break
        end

        if u28.hot == nil and Attribute_3 ~= nil and n.gun == Attribute_3 then
            v2 = k
            break
        end
    end

    local v7 = v2 and v3[(v2 - 1 + a1) % #v3 + 1]
        or v3[if not (a1 > 0) then #v3 else 1]

    if v7.gun then
        if u28.hot ~= nil then
            u28.hot = nil
            u28.Hotbar:Fire(nil, true)
        end

        v4 = {}
        local One = not (v7.gun ~= 0) and KeyCode.One or KeyCode.Two
        v4.key = One

        return v4
    end

    if v2 and #v3 == 1 then
        if u28.hot ~= nil then
            u28.hot = nil
            u28.Hotbar:Fire(nil, true)
        end

        return nil
    end

    v2 = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushWeapons")
    v1 = v2 and v2:FindFirstChild("Holster")
    v3 = v1 and v1:IsA("BindableEvent") and v1 or nil

    if v3 then
        v3:Fire()
    end

    local pocket = v7.pocket

    if u28.hot ~= pocket then
        u28.hot = pocket
        u28.Hotbar:Fire(pocket, true)
    end

    if v7.kind == "grenade" then
        local RobRushWeapons = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushWeapons")
        local UseItem = RobRushWeapons and RobRushWeapons:FindFirstChild("UseItem")
        v3 = UseItem and UseItem:IsA("BindableEvent") and UseItem or nil

        if v3 then
            v3:Fire("pocket", v7.pocket)
        end
    end

    return nil
end

local function hotCheck() -- Line: 203; upvalues: u28 (val), LocalPlayer (val), pocketKinds (val)
    if u28.hot == nil then
        return
    end

    if LocalPlayer:GetAttribute("RRWeaponSlot") == nil and pocketKinds()[u28.hot] then
        return
    end

    if u28.hot == nil then
        return
    end

    u28.hot = nil
    u28.Hotbar:Fire(nil, false)
end

;(LocalPlayer:GetAttributeChangedSignal("RRPockets")):Connect(hotCheck)
;(LocalPlayer:GetAttributeChangedSignal("RREq_belt")):Connect(hotCheck)
;(LocalPlayer:GetAttributeChangedSignal("RRWeaponSlot")):Connect(hotCheck)

local u111 = {}

local function settings() -- Line: 215
    local RobRushSettings = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushSettings")

    if not RobRushSettings then
        return nil
    end

    local success, err = pcall(require, RobRushSettings)

    return success and not (type(err) ~= "table") and err.padLogical and err or nil
end

local u113 = {l3 = false, r3 = false, at = 0}

local function translate(a1)
    -- Line: 222
    -- upvalues: context (val), LocalPlayer (val), KeyCode (val), u113 (val), u28 (val), UserInputType (val), u50 (val)
    -- upvalues: u111 (val), hotbar (val), u68 (val)
    local Attribute_2, Character, G, RobRushWeapons, UseItem, v1, v2
    local v3 = context()
    local Attribute = LocalPlayer:GetAttribute("RRTutorialStep")
    local v4 = a1

    if v3 ~= "foot" and v3 ~= "car" then
        if v3 == "menu" then
            if a1 == KeyCode.ButtonB then
                return {key = KeyCode.Escape}
            end

            if a1 == KeyCode.ButtonX then
                return {key = KeyCode.E}
            end

            return nil
        end

        if v3 == "dead" then
            if a1 == KeyCode.ButtonX then
                return {key = KeyCode.E}
            end

            return nil
        end

        if v3 == "down" then
            if a1 == KeyCode.ButtonY then
                return {key = KeyCode.F}
            end

            if a1 == KeyCode.ButtonL1 then
                return {key = KeyCode.G}
            end

            return nil
        end

        if v3 == "car" then
            if a1 == KeyCode.ButtonR1 then
                return {key = KeyCode.Q}
            end

            if a1 == KeyCode.ButtonL3 then
                return {key = KeyCode.H}
            end

            if a1 == KeyCode.DPadUp then
                return {key = KeyCode.LeftAlt}
            end

            return nil
        end

        if v3 == "passenger" then
            if a1 == KeyCode.ButtonY then
                return {key = KeyCode.F}
            end

            return nil
        end

        if v3 ~= "foot" then
            return nil
        end

        if a1 == KeyCode.ButtonR2 then
            if u28.hot ~= nil and not LocalPlayer:GetAttribute("RRGearBusy") then
                RobRushWeapons = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushWeapons")
                UseItem = RobRushWeapons and RobRushWeapons:FindFirstChild("UseItem")
                v3 = UseItem and UseItem:IsA("BindableEvent") and UseItem or nil

                if v3 then
                    v3:Fire("pocket", u28.hot)
                end

                return nil
            end

            return {type = UserInputType.MouseButton1}
        end

        if a1 == KeyCode.ButtonL2 then
            return {type = UserInputType.MouseButton2}
        end

        if a1 == KeyCode.ButtonX then
            for j in u50 do
                if j.Parent and j.Enabled and j.GamepadKeyCode == v4 then
                    return nil
                end
            end

            return {key = KeyCode.R} or nil
        end

        if a1 ~= KeyCode.ButtonY then
            if a1 == KeyCode.ButtonB then
                return {key = KeyCode.C}
            end

            if a1 ~= KeyCode.ButtonR1 and a1 ~= KeyCode.ButtonL1 then
                if a1 == KeyCode.DPadRight and LocalPlayer:GetAttribute("RRTutorialSolo") then
                    return nil
                end

                if not u68[a1] then
                    return nil
                end

                if a1 == KeyCode.DPadUp and Attribute == "equip" then
                    return nil
                end

                return {key = u68[a1]}
            end

            v4 = u111[a1]

            if v4 and os.clock() - v4.at < 0.06 then
                return v4.map
            end

            v4 = hotbar(if a1 ~= KeyCode.ButtonR1 then -1 else 1)
            u111[a1] = {at = os.clock(), map = v4}

            return v4
        end

        v2 = u50

        for i in v2 do
            if i.Parent and i.Enabled and i.GamepadKeyCode == v4 then
                if true then
                    return nil
                end

                Character = LocalPlayer.Character

                if Character and Character:GetAttribute("RRCargo") ~= nil then
                    return {key = KeyCode.F}
                end

                Attribute_2 = LocalPlayer:GetAttribute("RRRole")
                v2 = {}
                G = if Attribute_2 == nil then
                    KeyCode.G or KeyCode.Q
                else
                    not (Attribute_2 ~= "Civilian") and KeyCode.G or KeyCode.Q
                v2.key = G

                return v2
            end
        end

        if false then
            return nil
        end

        Character = LocalPlayer.Character

        if Character and Character:GetAttribute("RRCargo") ~= nil then
            return {key = KeyCode.F}
        end

        Attribute_2 = LocalPlayer:GetAttribute("RRRole")
        v2 = {}
        G = if Attribute_2 == nil then
            KeyCode.G or KeyCode.Q
        else
            not (Attribute_2 ~= "Civilian") and KeyCode.G or KeyCode.Q
        v2.key = G

        return v2
    end

    if a1 == KeyCode.ButtonL3 and u113.r3 then
        return nil
    end

    local RobRushSettings = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushSettings")

    if RobRushSettings then
        local success, err = pcall(require, RobRushSettings)
        v1 = success and not (type(err) ~= "table") and err.padLogical and err or nil
    else
        v1 = nil
    end

    if v1 then
        a1 = v1.padLogical(a1, v3)

        if not a1 then
            return nil
        end
    end

    if v3 == "menu" then
        if a1 == KeyCode.ButtonB then
            return {key = KeyCode.Escape}
        end

        if a1 == KeyCode.ButtonX then
            return {key = KeyCode.E}
        end

        return nil
    end

    if v3 == "dead" then
        if a1 == KeyCode.ButtonX then
            return {key = KeyCode.E}
        end

        return nil
    end

    if v3 == "down" then
        if a1 == KeyCode.ButtonY then
            return {key = KeyCode.F}
        end

        if a1 == KeyCode.ButtonL1 then
            return {key = KeyCode.G}
        end

        return nil
    end

    if v3 == "car" then
        if a1 == KeyCode.ButtonR1 then
            return {key = KeyCode.Q}
        end

        if a1 == KeyCode.ButtonL3 then
            return {key = KeyCode.H}
        end

        if a1 == KeyCode.DPadUp then
            return {key = KeyCode.LeftAlt}
        end

        return nil
    end

    if v3 == "passenger" then
        if a1 == KeyCode.ButtonY then
            return {key = KeyCode.F}
        end

        return nil
    end

    if v3 ~= "foot" then
        return nil
    end

    if a1 == KeyCode.ButtonR2 then
        if u28.hot ~= nil and not LocalPlayer:GetAttribute("RRGearBusy") then
            RobRushWeapons = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushWeapons")
            UseItem = RobRushWeapons and RobRushWeapons:FindFirstChild("UseItem")
            v3 = UseItem and UseItem:IsA("BindableEvent") and UseItem or nil

            if v3 then
                v3:Fire("pocket", u28.hot)
            end

            return nil
        end

        return {type = UserInputType.MouseButton1}
    end

    if a1 == KeyCode.ButtonL2 then
        return {type = UserInputType.MouseButton2}
    end

    if a1 == KeyCode.ButtonX then
        for n in u50 do
            if n.Parent and n.Enabled and n.GamepadKeyCode == v4 then
                return nil
            end
        end

        return {key = KeyCode.R} or nil
    end

    if a1 ~= KeyCode.ButtonY then
        if a1 == KeyCode.ButtonB then
            return {key = KeyCode.C}
        end

        if a1 ~= KeyCode.ButtonR1 and a1 ~= KeyCode.ButtonL1 then
            if a1 == KeyCode.DPadRight and LocalPlayer:GetAttribute("RRTutorialSolo") then
                return nil
            end

            if not u68[a1] then
                return nil
            end

            if a1 == KeyCode.DPadUp and Attribute == "equip" then
                return nil
            end

            return {key = u68[a1]}
        end

        v4 = u111[a1]

        if v4 and os.clock() - v4.at < 0.06 then
            return v4.map
        end

        v4 = hotbar(if a1 ~= KeyCode.ButtonR1 then -1 else 1)
        u111[a1] = {at = os.clock(), map = v4}

        return v4
    end

    v2 = u50

    for k in v2 do
        if k.Parent and k.Enabled and k.GamepadKeyCode == v4 then
            if true then
                return nil
            end

            Character = LocalPlayer.Character

            if Character and Character:GetAttribute("RRCargo") ~= nil then
                return {key = KeyCode.F}
            end

            Attribute_2 = LocalPlayer:GetAttribute("RRRole")
            v2 = {}
            G = if Attribute_2 == nil then
                KeyCode.G or KeyCode.Q
            else
                not (Attribute_2 ~= "Civilian") and KeyCode.G or KeyCode.Q
            v2.key = G

            return v2
        end
    end

    if false then
        return nil
    end

    Character = LocalPlayer.Character

    if Character and Character:GetAttribute("RRCargo") ~= nil then
        return {key = KeyCode.F}
    end

    Attribute_2 = LocalPlayer:GetAttribute("RRRole")
    v2 = {}
    G = if Attribute_2 == nil then
        KeyCode.G or KeyCode.Q
    else
        not (Attribute_2 ~= "Civilian") and KeyCode.G or KeyCode.Q
    v2.key = G

    return v2
end

local u115 = {}
local u116 = {}

local function proxy(a1, a2) -- Line: 294; upvalues: KeyCode (val)
    local v1 = {}
    local key = a1.key or KeyCode.Unknown
    v1.KeyCode = key
    local type_2 = a1.type or a2.UserInputType
    v1.UserInputType = type_2

    return (setmetatable(
        v1,
        {
            __index = function(a1, a2_2) -- Line: 296; upvalues: a2 (val)
                return a2[a2_2]
            end,
        }
    ))
end

function u28.wrap(a1) -- Line: 299; upvalues: u115 (val), translate (val), u116 (val), proxy (val)
    local v1
    local Name = a1.KeyCode.Name
    local v2 = true

    if Name:sub(1, 6) ~= "Button" then
        v2 = Name:sub(1, 4) == "DPad"
    end

    if not v2 then
        return a1
    end

    local UserInputState = a1.UserInputState
    local KeyCode = a1.KeyCode
    local v3 = u115[KeyCode]

    if v3 and v3.state == UserInputState and os.clock() - v3.at < 0.03 then
        return v3.result
    end

    v3 = a1

    if UserInputState == Enum.UserInputState.Begin then
        v1 = translate(KeyCode)
        u116[KeyCode] = v1

        if v1 then
            v3 = proxy(v1, a1)
        end
    elseif UserInputState == Enum.UserInputState.End then
        v1 = u116[KeyCode]
        u116[KeyCode] = nil

        if v1 then
            v3 = proxy(v1, a1)
        end
    end

    u115[KeyCode] = {state = UserInputState, at = os.clock(), result = v3}

    return v3
end

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 320
    -- upvalues: KeyCode (val), u113 (val), u64 (ref), u28 (val), context (val), LocalPlayer (val), u65 (ref)
    local Name = a1.KeyCode.Name
    local v1 = true

    if Name:sub(1, 6) ~= "Button" then
        v1 = Name:sub(1, 4) == "DPad"
    end

    if not v1 then
        return
    end

    if a1.KeyCode == KeyCode.ButtonL3 then
        u113.l3 = true

        if u113.r3 and 0.5 < os.clock() - u113.at then
            u113.at = os.clock()
            u64 = false

            u28.Settings:Fire()

            return
        end
    end

    if a2 then
        return
    end

    local KeyCode_2 = a1.KeyCode

    if context() == "foot" then
        local v2
        local RobRushSettings = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushSettings")

        if RobRushSettings then
            local success, err = pcall(require, RobRushSettings)
            v2 = success and not (type(err) ~= "table") and err.padLogical and err or nil
        else
            v2 = nil
        end

        if v2 then
            KeyCode_2 = v2.padLogical(KeyCode_2, "foot")
        end
    end

    if KeyCode_2 ~= KeyCode.ButtonL3 then
        if KeyCode_2 == KeyCode.ButtonB then
            u64 = false
        end

        return
    end

    if context() == "foot"
        and LocalPlayer:GetAttribute("RRTutorialStep") ~= "mask"
        and not u113.r3 then
        u64 = not u64
        u65 = nil

        if u64 then
            u28.uncrouch = true
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 350; upvalues: KeyCode (val), u113 (val)
    if a1.KeyCode == KeyCode.ButtonL3 then
        u113.l3 = false
    end
end)

local u129 = nil
local ButtonR3 = KeyCode.ButtonR3

ContextActionService:BindActionAtPriority(
    "RRPadBag",
    function(a1, a2) -- Line: 355; upvalues: u113 (val), u129 (ref), u64 (ref), u28 (val)
        if a2 ~= Enum.UserInputState.Begin then
            if a2 ~= Enum.UserInputState.End then
                u113.r3 = false
            else
                u113.r3 = false

                if u129 and 0.5 < os.clock() - u113.at then
                    u28.Bag:Fire()
                end
            end

            u129 = nil

            return Enum.ContextActionResult.Sink
        end

        u113.r3 = true

        if u113.l3 and 0.5 < os.clock() - u113.at then
            u113.at = os.clock()
            u129 = nil
            u64 = false

            u28.Settings:Fire()

            return Enum.ContextActionResult.Sink
        end

        local u25 = os.clock()
        u129 = u25

        task.delay(
            0.45,
            function() -- Line: 367; upvalues: u129 (upval), u25 (val), u113 (upval), u28 (upval)
                if u129 == u25 and 0.5 < os.clock() - u113.at then
                    u129 = nil
                    u28.Party:Fire()
                end
            end
        )

        return Enum.ContextActionResult.Sink
    end,
    false,
    3000,
    ButtonR3
)

local u138 = false

local function cursor() -- Line: 383; upvalues: u28 (val), LocalPlayer (val), u138 (ref), GamepadService (val)
    local u9 = u28.active()

    if u9 then
        u9 = LocalPlayer:GetAttribute("RRMenuOpen") == true
    end

    if u9 == u138 then
        return
    end

    u138 = u9
    pcall(function() -- Line: 387; upvalues: u9 (val), GamepadService (upval)
        if u9 then
            GamepadService:EnableGamepadCursor(nil)
            return
        end

        GamepadService:DisableGamepadCursor()
    end)
end

;(LocalPlayer:GetAttributeChangedSignal("RRMenuOpen")):Connect(cursor)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(cursor)

pcall(function() -- Line: 395
    local GuiService = game:GetService("GuiService")
    GuiService.AutoSelectGuiEnabled = false
end)

local u164 = game:GetService("GuiService")
local u165 = false
local u166 = nil
local u167 = 0

local function cursorOn() -- Line: 404; upvalues: GamepadService (val)
    local success, err = pcall(function() -- Line: 405; upvalues: GamepadService (upval)
        return GamepadService.GamepadCursorEnabled
    end)
    return success and err == true
end

local function onScreen(a1) -- Line: 408
    local Parent = a1

    while Parent do
        if not Parent:IsA("GuiObject") then
            if Parent:IsA("LayerCollector") then
                return Parent.Enabled
            end
        elseif not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    return false
end

local function pickButton() -- Line: 420; upvalues: LocalPlayer (val), u166 (ref), onScreen (val)
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local CurrentCamera = workspace.CurrentCamera

    if PlayerGui and CurrentCamera then
        local AbsolutePosition, AbsoluteSize, Magnitude
        local ViewportSize = CurrentCamera.ViewportSize
        local v1 = u166 or ViewportSize / 2
        local v2 = nil
        local v3 = nil

        for i, v in ipairs(PlayerGui:GetDescendants()) do
            if v:IsA("GuiButton") and v.Selectable and v.Active then
                AbsoluteSize = v.AbsoluteSize
                AbsolutePosition = v.AbsolutePosition

                if 8 < AbsoluteSize.X
                    and 8 < AbsoluteSize.Y
                    and AbsoluteSize.X * AbsoluteSize.Y
                        < ViewportSize.X * ViewportSize.Y * 0.4
                    and 0 < AbsolutePosition.X + AbsoluteSize.X
                    and 0 < AbsolutePosition.Y + AbsoluteSize.Y
                    and AbsolutePosition.X < ViewportSize.X
                    and AbsolutePosition.Y < ViewportSize.Y
                    and onScreen(v) then
                    Magnitude = (AbsolutePosition + AbsoluteSize / 2 - v1).Magnitude

                    if not v3 or Magnitude < v3 then
                        v2 = v
                        v3 = Magnitude
                    end
                end
            end
        end

        return v2
    end

    return nil
end

;(game:GetService("RunService")).Heartbeat:Connect(function()
    -- Line: 439
    -- upvalues: u28 (val), LocalPlayer (val), GamepadService (val), u165 (ref), u166 (ref), u164 (val), onScreen (val)
    -- upvalues: u167 (ref), pickButton (val)
    if u28.active() and LocalPlayer:GetAttribute("RRMenuOpen") == true then
        local success, err = pcall(function() -- Line: 405; upvalues: GamepadService (upval)
            return GamepadService.GamepadCursorEnabled
        end)
        local v1 = success and err == true

        if not v1 then
            local SelectedObject = u164.SelectedObject

            if SelectedObject and onScreen(SelectedObject) then
                u165 = true
                u166 = SelectedObject.AbsolutePosition + SelectedObject.AbsoluteSize / 2

                return
            end

            v1 = os.clock()

            if v1 - u167 < 0.12 then
                return
            end

            u167 = v1
            v1 = pickButton()

            if v1 then
                u165 = true
                u164.SelectedObject = v1
            end

            return
        end
    end

    if u165 then
        u165 = false
        u166 = nil
        u164.SelectedObject = nil
    end
end)

local u181 = {
    RRHud = {
        G = "Y",
        Q = "Y",
        F = "Y",
        TAB = "RS",
        ["1"] = "RB",
        ["2"] = "RB",
        ["3"] = "←",
        ["4"] = "↑",
        ["5"] = "→",
        ["6"] = "↓",
    },
    RRBollardHint = {Alt = "↑"},
    RRCargoHint = {F = "Y"},
    RRInventory = {E = "X", ESC = "B"},
}
local u196 = {
    RRHud = {
        G = "Mask",
        Q = "Mask",
        ["1"] = "NextWeapon",
        ["2"] = "NextWeapon",
        ["3"] = "QuickSlot1",
        ["4"] = "QuickSlot2",
        ["5"] = "QuickSlot3",
        ["6"] = "QuickSlot4",
    },
    RRBollardHint = {Alt = "Bollard"},
    RRCargoHint = {F = "Mask"},
}
local u208 = {DPadLeft = "←", DPadUp = "↑", DPadRight = "→", DPadDown = "↓"}

local function capFor(a1, a2, a3) -- Line: 479; upvalues: u196 (val), u208 (val), u28 (val)
    local v1 = u196[a1] and u196[a1][a2]
    local v2 = v1

    if v2 then
        local RobRushSettings = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushSettings")

        if RobRushSettings then
            local success, err = pcall(require, RobRushSettings)
            v2 = success and not (type(err) ~= "table") and err.padLogical and err or nil
        else
            v2 = nil
        end
    end

    local v3 = v2 and v2.padButton(v1)

    if not v3 then
        return a3
    end

    return u208[v3.Name] or u28.label(v3)
end

local function capSet(a1, a2) -- Line: 486; upvalues: u181 (val), u196 (val), u208 (val), u28 (val)
    if not a1:IsA("TextLabel") and not a1:IsA("TextButton") then
        return
    end

    if a1.Name ~= "Count" and a1.Name ~= "Ammo" then
        local v1 = a1:FindFirstAncestorOfClass("ScreenGui")
        local v2 = v1 and u181[v1.Name]

        if not v2 then
            return
        end

        local Attribute = a1:GetAttribute("RRKeyText")
        local Text = Attribute or a1.Text
        local v3 = v2[Text]

        if not v3 then
            return
        end

        local Name = v1.Name
        local v4 = v3
        v2 = u196[Name] and u196[Name][Text]
        local v5 = v2

        if v5 then
            local RobRushSettings = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushSettings")

            if RobRushSettings then
                local success, err = pcall(require, RobRushSettings)
                v5 = success and not (type(err) ~= "table") and err.padLogical and err or nil
            else
                v5 = nil
            end
        end

        local v6 = v5 and v5.padButton(v2)
        v3 = if v6 then u208[v6.Name] or u28.label(v6) else v4

        if Text == "G" and a1:FindFirstAncestor("ArrestPanel") then
            v3 = "LB"
        end

        if Text == "Q" and a1:FindFirstAncestor("ButtonSiren") then
            local v7
            local RobRushSettings_2 = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushSettings")

            if RobRushSettings_2 then
                local success_2, err_2 = pcall(require, RobRushSettings_2)
                v7 = success_2 and not (type(err_2) ~= "table") and err_2.padLogical and err_2
                    or nil
            else
                v7 = nil
            end

            local Siren = v7 and v7.padButton("Siren")
            v3 = if not Siren then "RB" else u208[Siren.Name] or u28.label(Siren) or "RB"
        end

        if tonumber(Text) then
            local Parent = a1.Parent
            v4 = false

            while Parent do
                if Parent == v1 then
                    break
                end

                if Parent.Name:find("QuickSlot", 1, true) then
                    v4 = true
                    break
                end

                Parent = Parent.Parent
            end

            if not v4 then
                return
            end
        end

        if a2 then
            if not Attribute then
                a1:SetAttribute("RRKeyText", Text)
            end

            a1.Text = v3

            return
        end

        if Attribute then
            a1:SetAttribute("RRKeyText", nil)

            a1.Text = Text
        end
    end
end

local function capsAll() -- Line: 520; upvalues: LocalPlayer (val), u28 (val), capSet (val)
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return
    end

    local v1 = u28.active()

    for i, v in ipairs(PlayerGui:GetDescendants()) do
        capSet(v, v1)
    end
end

task.defer(function() -- Line: 526; upvalues: LocalPlayer (val), u28 (val), capSet (val), capsAll (val)
    local v1
    ;(LocalPlayer:WaitForChild("PlayerGui")).DescendantAdded:Connect(function(a1)
        -- Line: 528
        -- upvalues: u28 (upval), capSet (upval)
        if a1:IsA("TextLabel") then
            if u28.active() then
                task.defer(capSet, a1, true)
            end
        elseif a1:IsA("TextButton") and u28.active() then
            task.defer(capSet, a1, true)
        end
    end)

    capsAll()
    task.delay(6, capsAll)

    local RobRushSettings = (game:GetService("ReplicatedStorage")):FindFirstChild("RobRushSettings")

    if RobRushSettings then
        local success, err = pcall(require, RobRushSettings)
        v1 = success and not (type(err) ~= "table") and err.padLogical and err or nil
    else
        v1 = nil
    end

    if v1 then
        v1.onChange(function(a1) -- Line: 534; upvalues: capsAll (upval)
            if a1 == "pad" or a1 == "all" then
                task.defer(capsAll)
            end
        end)
    end
end)

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(capsAll)

;(LocalPlayer:GetAttributeChangedSignal("RRMenuOpen")):Connect(function()
    -- Line: 537
    -- upvalues: u28 (val), capsAll (val)
    if u28.active() then
        task.defer(capsAll)
    end
end)

if u45 then
    (workspace:GetAttributeChangedSignal("RRPadTest")):Connect(capsAll)
end

return u28