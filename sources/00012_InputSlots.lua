-- Instance: StarterPlayer.PlayerModule.ControlModule.InputSlots
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.ControlModule.InputSlots
-- Decompile time: 9.46 ms

local FlagUtil = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local u17 = game:GetService("StarterPlayer")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local InputReplication = require(script.Parent:WaitForChild("InputReplication"))
local u51 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer)
local u59 = FlagUtil.getUserFlag("UserPlayerScriptsPlayerControlState2")

if not u59 then
    u59 = FlagUtil.getUserFlag("UserPlayerScriptsPlayerControlState2GA")
end

local u64 = FlagUtil.getUserFlag("UserAbilitiesUserInterfaceB")
local UserPSUseBindToAnimation = FlagUtil.getUserFlag("UserPSUseBindToAnimation")
local u69 = if not u64 then "PlayerControlState" else "ControlState"
local u70 = {}
u70.__index = u70
local u71 = {}
local u72 = {}
local u73 = {}
local u74 = 0
local u75 = {}
local u76 = {}
local u77 = {}
local BindableEvent = Instance.new("BindableEvent")
local u81 = 0
local BindableEvent_2 = Instance.new("BindableEvent")

local function shallow_equal(a1, a2) -- Line: 43
    if a1 == a2 then
        return true
    end

    for i, j in a1 do
        if a2[i] ~= j then
            return false
        end
    end

    for k, n in a2 do
        if a1[k] == nil then
            return false
        end
    end

    return true
end

local function findInSparseTable(a1, a2) -- Line: 60
    for i, j in a1 do
        if j == a2 then
            return i
        end
    end

    return nil
end

local u87 = {"ButtonAssetId", "ButtonPressedAssetId", "ButtonInvalidAssetId"}

local function updateAbilityActionMetadata()
    -- Line: 71
    -- upvalues: u75 (val), u71 (val), u51 (val), u87 (val), u76 (val)
    local AbilityDisplayName, updateAction, v1, v2, v3, v4

    for i = 1, 11 do
        v2 = u75[i]

        if v2 then
            v3 = u71[i]
            local u12 = false

            if v3 ~= nil then
                u12 = v3 ~= ""
            end

            if not u12 then
                u16 = ""
            else
                local u16 = v3
            end

            if u12 then
                AbilityDisplayName = u51:GetAbilityDisplayName(v3)

                if type(AbilityDisplayName) == "string" and AbilityDisplayName ~= "" then
                    u16 = AbilityDisplayName
                end
            end

            if not u12 then
                AbilityConfig = nil
            else
                local AbilityConfig = u51:GetAbilityConfig(v3)
            end

            function updateAction(a1) -- Line: 86; upvalues: u12 (val), u16 (ref), u87 (upval), AbilityConfig (val)
                local v1, v2
                a1.Enabled = u12
                a1.DisplayName = u16
                local v3 = nil
                local v4 = nil

                for i, j in u87, v3, v4 do
                    v2 = if not AbilityConfig then nil else AbilityConfig[j]
                    v1 = if type(v2) ~= "string" then "" else v2

                    v5:SetAttribute(j, v1)
                end
            end

            updateAction(v2)

            v4 = u76[i]

            if v4 and v4 ~= v2 then
                updateAction(v4)
            end
        end
    end
end

function u70.GetNumAbilitySlots() -- Line: 107
    return 11
end

function u70.GetNumOverflowSlots() -- Line: 111
    return 3
end

function u70.getOverflowScrollIndex() -- Line: 115; upvalues: u81 (ref)
    return u81
end

function u70.setOverflowScrollIndex(a1) -- Line: 119; upvalues: u81 (ref), u72 (ref), BindableEvent_2 (val)
    local v1 = u81
    u81 = math.max(0, (math.min(#u72 - 3, a1)))

    if u81 ~= v1 then
        BindableEvent_2:Fire()
    end
end

function u70.getScrollIndexChangedEvent() -- Line: 127; upvalues: BindableEvent_2 (val)
    return BindableEvent_2.Event
end

function u70.setupSlotActions(a1, a2, a3)
    -- Line: 131
    -- upvalues: u59 (val), UserPSUseBindToAnimation (val), RunService (val), u51 (val), InputReplication (val)
    -- upvalues: u71 (val), u72 (ref), UserInputService (val), u17 (val), u73 (val), u74 (ref), u70 (val)
    -- upvalues: updateAbilityActionMetadata (val), BindableEvent (val), u64 (val), u69 (val), u75 (val), u76 (val)
    -- upvalues: u77 (val), u81 (ref)
    local function getAbilityAction(a1_2) -- Line: 132; upvalues: u59 (upval), a2 (ref), a1 (val)
        if not a1_2 then
            return nil
        end

        local InputContexts = if not u59 then
            a1:FindFirstChild("InputContexts")
        else
            if not a2 then
                script.Parent.Parent:FindFirstChild("InputContexts")
            else
                a1:FindFirstChild("InputContexts")

        if not InputContexts then
            return nil
        end

        local CharacterContext = InputContexts:FindFirstChild("CharacterContext")

        if not CharacterContext then
            return nil
        end

        return (CharacterContext:FindFirstChild(a1_2 .. "Action"))
    end

    if not u59 then
        if not UserPSUseBindToAnimation then
            local Hz60_2 = Enum.StepFrequency.Hz60
            RunService:BindToSimulation(
                function(a1_2) -- Line: 160; upvalues: u51 (upval), InputReplication (upval), a1 (val)
                    if u51:isEnabled() then
                        InputReplication.FireCustomInputs(a1)
                        InputReplication.SendInputToCCLCharacter(a1)
                    end
                end,
                Hz60_2
            )
        else
            local Hz60 = Enum.StepFrequency.Hz60
            RunService:BindToAnimation(
                function(a1_2) -- Line: 153; upvalues: u51 (upval), InputReplication (upval), a1 (val)
                    if u51:isEnabled() then
                        InputReplication.FireCustomInputs(a1)
                        InputReplication.SendInputToCCLCharacter(a1)
                    end
                end,
                Hz60
            )
        end
    end

    local u18 = {}

    local function updateSlotMap()
        -- Line: 171
        -- upvalues: u71 (upval), u72 (upval), u51 (upval), UserInputService (upval), u17 (upval), u18 (val)
        -- upvalues: u73 (upval), u74 (upval), u70 (upval), updateAbilityActionMetadata (upval), BindableEvent (upval)
        local v1, v2, v3
        local v4 = table.clone(u71)
        local v5 = table.clone(u72)
        local Abilities = u51:GetAbilities()
        local v6 = if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 11 else 7
        local v7 = nil
        local v8 = nil

        for i, j in u71, v7, v8 do
            for k, n in Abilities do
                if n == j then
                    if not k or v6 < i then
                        u71[i] = nil
                    end

                    break
                end
            end

            if true then
                u71[i] = nil
            end
        end

        u72 = {}
        local v9 = {}
        v7 = Abilities
        v8 = nil
        local v10 = nil

        for m, i5 in v7, v8, v10 do
            for i6, i7 in u71 do
                if i7 == i5 then
                    if not i6 then
                        table.insert(v9, i5)
                    end

                    break
                end
            end

            if true then
                table.insert(v9, i5)
            end
        end

        local v11 = u17:FindFirstChild("AbilitySlotConflictFifo")
        local Value = false

        if v11 ~= nil then
            Value = v11:IsA("BoolValue") and v11.Value
        end

        v10 = nil
        local v12 = nil

        for i8, i9 in v9, v10, v12 do
            v11 = u51:GetAbilityConfig(i9)

            if v11 then
                v1 = tonumber(v11.Slot)

                if v1 > 0 then
                    v2 = u71[v1]

                    for i10, i11 in v4 do
                        if i11 == i9 then
                            v3 = not i10 and not table.find(v5, i9)

                            if not (v1 <= v6) then
                                if not (v1 <= v6) or not Value or not v3 then
                                    table.insert(u72, i9)
                                else
                                    table.insert(u72, v2)

                                    u71[v1] = i9
                                end
                            elseif not v2 then
                                u71[v1] = i9
                            elseif not (v1 <= v6) or not Value or not v3 then
                                table.insert(u72, i9)
                            else
                                table.insert(u72, v2)

                                u71[v1] = i9
                            end

                            break
                        end
                    end

                    v3 = not table.find(v5, i9)

                    if not (v1 <= v6) then
                        if not (v1 <= v6) or not Value or not v3 then
                            table.insert(u72, i9)
                        else
                            table.insert(u72, v2)

                            u71[v1] = i9
                        end
                    elseif not v2 then
                        u71[v1] = i9
                    elseif not (v1 <= v6) or not Value or not v3 then
                        table.insert(u72, i9)
                    else
                        table.insert(u72, v2)

                        u71[v1] = i9
                    end
                end
            end
        end

        v10 = nil
        v12 = nil

        for i12, i13 in v9, v10, v12 do
            v7 = u51:GetAbilityConfig(i13)

            if v7 and tonumber(v7.Slot) == 0 then
                v2 = u18[i13]

                if not v2 then
                    v3 = -1

                    for i14 = 1, v6 do
                        if not u71[i14] then
                            v3 = i14
                            break
                        end
                    end

                    if v3 == -1 then
                        table.insert(u72, i13)
                    else
                        u71[v3] = i13
                        u18[i13] = v3
                    end
                elseif not (v2 <= v6) or u71[v2] then
                    table.insert(u72, i13)
                else
                    u71[v2] = i13
                end
            end
        end

        v9 = {}

        for i15, i16 in u72 do
            v9[i16] = true

            if u73[i16] == nil then
                u74 = u74 + 1
                u73[i16] = u74
            end
        end

        for i17 in u73 do
            if not v9[i17] then
                u73[i17] = nil
            end
        end

        table.sort(
            u72,
            function(a1, a2) -- Line: 268; upvalues: u73 (upval)
                return u73[a1] < u73[a2]
            end
        )

        v10 = u72

        if v10 ~= v5 then
            for i18, i19 in v10 do
                if v5[i18] ~= i19 then
                    v9 = true

                    if not v9 then
                        u70.setOverflowScrollIndex(u70.getOverflowScrollIndex())
                    else
                        u70.setOverflowScrollIndex(#u72 - 3)
                    end

                    v10 = u71

                    if v10 ~= v4 then
                        for i20, i21 in v10 do
                            if v4[i20] ~= i21 then
                                if true then
                                    updateAbilityActionMetadata()
                                    BindableEvent:Fire()
                                end

                                return
                            end
                        end

                        for i22, i23 in v4 do
                            if v10[i22] == nil then
                                if true then
                                    updateAbilityActionMetadata()
                                    BindableEvent:Fire()
                                end

                                return
                            end
                        end
                    end

                    if v9 then
                        updateAbilityActionMetadata()
                        BindableEvent:Fire()
                    end

                    return
                end
            end

            for i24, i25 in v5 do
                if v10[i24] == nil then
                    v9 = true

                    if not v9 then
                        u70.setOverflowScrollIndex(u70.getOverflowScrollIndex())
                    else
                        u70.setOverflowScrollIndex(#u72 - 3)
                    end

                    v10 = u71

                    if v10 ~= v4 then
                        for i26, i27 in v10 do
                            if v4[i26] ~= i27 then
                                if true then
                                    updateAbilityActionMetadata()
                                    BindableEvent:Fire()
                                end

                                return
                            end
                        end

                        for i28, i29 in v4 do
                            if v10[i28] == nil then
                                if true then
                                    updateAbilityActionMetadata()
                                    BindableEvent:Fire()
                                end

                                return
                            end
                        end
                    end

                    if v9 then
                        updateAbilityActionMetadata()
                        BindableEvent:Fire()
                    end

                    return
                end
            end
        end

        v9 = false

        if not v9 then
            u70.setOverflowScrollIndex(u70.getOverflowScrollIndex())
        else
            u70.setOverflowScrollIndex(#u72 - 3)
        end

        v10 = u71

        if v10 ~= v4 then
            for i30, i31 in v10 do
                if v4[i30] ~= i31 then
                    if true then
                        updateAbilityActionMetadata()
                        BindableEvent:Fire()
                    end

                    return
                end
            end

            for i32, i33 in v4 do
                if v10[i32] == nil then
                    if true then
                        updateAbilityActionMetadata()
                        BindableEvent:Fire()
                    end

                    return
                end
            end
        end

        if v9 then
            updateAbilityActionMetadata()
            BindableEvent:Fire()
        end
    end

    u51:GetAbilitiesChangedSignal():Connect(updateSlotMap)
    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(updateSlotMap)
    updateSlotMap()

    local u39 = {}

    local function watchAbilityDisplayNames()
        -- Line: 291
        -- upvalues: u51 (upval), u39 (val), updateAbilityActionMetadata (upval)
        local AbilityDisplayNameChangedSignal

        for i, j in u51:GetAbilities() do
            if not u39[j] then
                AbilityDisplayNameChangedSignal = u51:GetAbilityDisplayNameChangedSignal(j)
                u39[j] = (AbilityDisplayNameChangedSignal:Connect(updateAbilityActionMetadata))
            end
        end
    end

    ;(u51:GetAbilitiesChangedSignal()):Connect(function()
        -- Line: 301
        -- upvalues: watchAbilityDisplayNames (val), updateAbilityActionMetadata (upval)
        watchAbilityDisplayNames()
        updateAbilityActionMetadata()
    end)

    watchAbilityDisplayNames()

    local function UpdateAbilityInPCS(a1, a2, a3) -- Line: 307; upvalues: u64 (upval), u69 (upval)
        local v1
        local Character = a1.Character

        if not Character then
            return
        end

        if not (if not u64 then Character:FindFirstChild(u69) else Character:FindFirstChildOfClass(u69)) then
            return
        end

        v1:UpdateFields({[a2] = a3})
    end

    local u52 = {}
    local u53 = {}

    local function resolveHeldAbility(a1, a2, a3, a4) -- Line: 328
        if a4 then
            a1[a2] = a3
            return a3
        end

        local v1 = a1[a2]
        a1[a2] = nil

        if v1 ~= nil then
            return v1
        end

        return a3
    end

    local u55 = {}
    local u56 = 0

    local function resolveAndWireActions()
        -- Line: 340
        -- upvalues: u56 (ref), u55 (val), u59 (upval), a2 (ref), a1 (val), u75 (upval), u76 (upval), u52 (val)
        -- upvalues: u71 (upval), UpdateAbilityInPCS (val), getAbilityAction (val), updateAbilityActionMetadata (upval)
        -- upvalues: u77 (upval), u53 (val), u72 (upval), u81 (upval), BindableEvent (upval)
        local v1, v2
        u56 = u56 + 1
        local v3 = u56
        local v4 = nil

        for i, j in u55, nil, v4 do
            j:Disconnect()
        end

        table.clear(u55)

        local CharacterContext = (if not u59 then a1:WaitForChild("InputContexts", (1 / 0)) else if not a2 then script.Parent.Parent:WaitForChild("InputContexts", (1 / 0)) else a1:WaitForChild("InputContexts", (1 / 0))):WaitForChild("CharacterContext")

        if v3 ~= u56 then
            return
        end

        local v5 = script.Parent.Parent:FindFirstChild("InputContexts")
        local CharacterContext_2 = v5 and v5:FindFirstChild("CharacterContext")

        for k = 1, 11 do
            v5 = CharacterContext:WaitForChild("AbilityAction" .. (tostring(k)))

            if v3 ~= u56 then
                return
            end

            u75[k] = v5
            v1 = u76
            v2 = if not CharacterContext_2 then
                nil
            else
                CharacterContext_2:FindFirstChild("AbilityAction" .. (tostring(k)))
            v1[k] = v2

            table.insert(
                u55,
                (v5.StateChanged:Connect(function(a1_2)
                    -- Line: 374
                    -- upvalues: u52 (upval), k (val), u71 (upval), u59 (upval), UpdateAbilityInPCS (upval), a1 (upval)
                    -- upvalues: getAbilityAction (upval)
                    local v1
                    local v2 = u52
                    local v3 = u71[k]

                    if not a1_2 then
                        local v4 = v2[k]
                        v2[k] = nil
                        v1 = if v4 == nil then v3 else v4
                    else
                        v2[k] = v3
                        v1 = v3
                    end

                    if u59 then
                        if v1 ~= nil and v1 ~= "" then
                            UpdateAbilityInPCS(a1, v1, a1_2)
                            return
                        end

                        return
                    end

                    v2 = getAbilityAction(v1)

                    if v2 then
                        local ScriptableBinding = v2:FindFirstChild("ScriptableBinding")

                        if ScriptableBinding then
                            ScriptableBinding:Fire(a1_2)
                        end
                    end
                end))
            )
        end

        updateAbilityActionMetadata()

        if u59 then
            for n = 1, 3 do
                v4 = CharacterContext:WaitForChild("OverflowAction" .. (tostring(n)))

                if v3 ~= u56 then
                    return
                end

                u77[n] = v4
                table.insert(
                    u55,
                    (v4.StateChanged:Connect(function(a1_2)
                        -- Line: 404
                        -- upvalues: u53 (upval), n (val), u72 (upval), u81 (upval), UpdateAbilityInPCS (upval)
                        -- upvalues: a1 (upval)
                        local v1
                        local v2 = u53
                        local v3 = u72[n + u81]

                        if not a1_2 then
                            local v4 = v2[n]
                            v2[n] = nil
                            v1 = if v4 == nil then v3 else v4
                        else
                            v2[n] = v3
                            v1 = v3
                        end

                        if v1 ~= nil and v1 ~= "" then
                            UpdateAbilityInPCS(a1, v1, a1_2)
                        end
                    end))
                )
            end
        end

        BindableEvent:Fire()
    end

    task.spawn(resolveAndWireActions)

    if a3 then
        (a3:subscribe("SERVER_AUTHORITY_CHANGED")):Connect(function(a1)
            -- Line: 425
            -- upvalues: a2 (ref), resolveAndWireActions (val)
            if a1 == a2 then
                return
            end

            a2 = a1
            task.spawn(resolveAndWireActions)
        end)
    end
end

function u70.GetSlotMapChangedSignal() -- Line: 435; upvalues: BindableEvent (val)
    return BindableEvent.Event
end

function u70.GetSlotMap() -- Line: 439; upvalues: u71 (val)
    return u71
end

function u70.GetAbilitiesInOverflow() -- Line: 443; upvalues: u72 (ref)
    return u72
end

function u70.GetActionInSlot(a1) -- Line: 447; upvalues: u75 (val)
    return u75[a1]
end

function u70.GetOverflowAction(a1) -- Line: 451; upvalues: u77 (val)
    return u77[a1]
end

return u70