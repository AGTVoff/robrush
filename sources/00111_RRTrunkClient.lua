-- Instance: Players.NebulaHub_041.PlayerScripts.RRTrunkClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRTrunkClient
-- Decompile time: 2.49 ms

if require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushPlace")).isCity then
    return
end

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = Players.LocalPlayer

local function partyOf(a1) -- Line: 8
    local Attribute = a1:GetAttribute("RRParty")
    return not (type(Attribute) ~= "string") and Attribute or ""
end

local function ownAccess(a1) -- Line: 12; upvalues: LocalPlayer (val), Players (val)
    local v1 = a1:FindFirstAncestorOfClass("Model")
    local Attribute = v1 and (v1:GetAttribute("RROwner") or v1:GetAttribute("RROwnerId"))

    if Attribute == nil then
        return false
    end

    if Attribute == LocalPlayer.UserId then
        return true
    end

    v1 = Players:GetPlayerByUserId(Attribute)

    if not v1 then
        return false
    end

    local v2 = LocalPlayer:GetAttribute("RRParty")
    local v3 = not (type(v2) ~= "string") and v2 or ""

    if v3 ~= "" then
        local Attribute_2 = LocalPlayer:GetAttribute("RRParty")
        v3 = not (type(Attribute_2) ~= "string") and Attribute_2 or ""
        local Attribute_3 = v1:GetAttribute("RRParty")

        if v3 == (not (type(Attribute_3) ~= "string") and Attribute_3 or "") then
            return true
        end
    end

    local Attribute_4 = LocalPlayer:GetAttribute("RRClan")
    local v4 = false

    if Attribute_4 ~= nil then
        v4 = v1:GetAttribute("RRClan") == Attribute_4
    end

    return v4
end

local function label(a1) -- Line: 23; upvalues: ownAccess (val)
    local v1 = ownAccess(a1)

    if a1.Enabled ~= v1 then
        a1.Enabled = v1
    end
end

local function labelAll() -- Line: 27; upvalues: CollectionService (val), ownAccess (val)
    local v1

    for i, j in CollectionService:GetTagged("RRTrunkOpen") do
        v1 = ownAccess(j)

        if j.Enabled ~= v1 then
            j.Enabled = v1
        end
    end
end

local function added(a1) -- Line: 28; upvalues: ownAccess (val)
    local v1 = a1:FindFirstAncestorOfClass("Model")

    if v1 then
        (v1:GetAttributeChangedSignal("RROwner")):Connect(function()
            -- Line: 31
            -- upvalues: a1 (val), ownAccess (upval)
            local v1 = ownAccess(a1)

            if a1.Enabled ~= v1 then
                a1.Enabled = v1
            end
        end)

        ;(v1:GetAttributeChangedSignal("RROwnerId")):Connect(function()
            -- Line: 32
            -- upvalues: a1 (val), ownAccess (upval)
            local v1 = ownAccess(a1)

            if a1.Enabled ~= v1 then
                a1.Enabled = v1
            end
        end)
    end

    v1 = ownAccess(a1)

    if a1.Enabled ~= v1 then
        a1.Enabled = v1
    end
end

;(CollectionService:GetInstanceAddedSignal("RRTrunkOpen")):Connect(function(a1) -- Line: 36; upvalues: added (val)
    task.defer(added, a1)
end)

for i, j in CollectionService:GetTagged("RRTrunkOpen") do
    added(j)
end

;(LocalPlayer:GetAttributeChangedSignal("RRClan")):Connect(labelAll)
;(LocalPlayer:GetAttributeChangedSignal("RRParty")):Connect(labelAll)

task.spawn(function() -- Line: 40; upvalues: CollectionService (val), ownAccess (val)
    local v1

    while true do
        task.wait(3)

        for i, j in CollectionService:GetTagged("RRTrunkOpen") do
            v1 = ownAccess(j)

            if j.Enabled ~= v1 then
                j.Enabled = v1
            end
        end
    end
end)