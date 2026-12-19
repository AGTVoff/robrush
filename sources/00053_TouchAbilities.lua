-- Instance: StarterPlayer.PlayerModule.ControlModule.TouchAbilities
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.ControlModule.TouchAbilities
-- Decompile time: 2.32 ms

local Players = game:GetService("Players")
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local u24 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer)
local u33 = require(script.Parent:WaitForChild("InputSlots"))
local u42 = require(script.Parent:WaitForChild("AbilityButton"))
local u49 = CommonUtils.get("FlagUtil").getUserFlag("UserAbilitiesUserInterfaceA")
local u50 = {
    {small = {72, 60, 60}, large = {92, 112, 112}},
    {small = {44, 132, 132}, large = {56, 200, 200}},
    {small = {44, 132, 16}, large = {56, 200, 60}},
    {small = {44, 16, 132}, large = {56, 60, 200}},
    {small = {44, 156, 74}, large = {56, 228, 130}},
    {small = {44, 74, 156}, large = {56, 130, 228}},
    {small = {44, 16, 16}, large = {56, 60, 60}},
}
local u114 = {}
u114.__index = u114

function u114.new(a1) -- Line: 52; upvalues: u114 (val)
    local v1 = setmetatable(
        {},
        u114
    )
    v1.parentUIFrame = a1
    v1.managedButtons = {}
    v1.connections = {}
    v1.created = false
    v1.enabled = false
    v1.enabledChangedEvent = Instance.new("BindableEvent")

    return v1
end

function u114.Enable(a1, a2) -- Line: 66
    if a1.enabled == a2 then
        return
    end

    a1.enabled = a2

    if a2 and not a1.created then
        a1:Create()

        a1.created = true
    end

    a1.enabledChangedEvent:Fire()
end

function u114:Create() -- Line: 80; upvalues: u24 (val), u33 (val), u50 (val), u49 (val), u42 (val)
    if not self.parentUIFrame then
        return
    end

    local function CreateButtons()
        -- Line: 85
        -- upvalues: self (val), u24 (upval), u33 (upval), u50 (upval), u49 (upval), u42 (upval)
        local v1 = nil

        for i, j in self.managedButtons, nil, v1 do
            j:Destroy()
        end

        self.managedButtons = {}

        if u24:isEnabled() then
            local AbilityConfig, create, managedButtons_2, v2, v3
            local v4 = u33.GetSlotMap()
            v1 = nil
            local v5 = nil

            for k, n in v4, v1, v5 do
                v3 = u33.GetActionInSlot(k)

                if n and v3 and k <= #u50 then
                    if u49 or k == 1 then
                        AbilityConfig = u24:GetAbilityConfig(n)
                        managedButtons_2 = self.managedButtons
                        create = u42.create
                        v2 = u50[k]

                        table.insert(managedButtons_2, (create(self, n, AbilityConfig, v3, v2, false)))
                    end
                end
            end
        end
    end

    CreateButtons()
    table.insert(self.connections, (u33.GetSlotMapChangedSignal():Connect(CreateButtons)))
    table.insert(self.connections, (u24:GetEnabledChangedSignal():Connect(CreateButtons)))
end

function u114:Destroy() -- Line: 122
    for i, j in self.connections do
        j:Disconnect()
    end

    self.connections = {}

    for k, n in self.managedButtons do
        n:Destroy()
    end

    self.managedButtons = {}
    self.enabledChangedEvent:Destroy()

    self.created = false
    self.enabled = false
end

return u114