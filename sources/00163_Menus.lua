-- Instance: ReplicatedStorage.RobRushCharacter.Menus
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCharacter.Menus
-- Decompile time: 0.54 ms

local Players = game:GetService("Players")
local v1 = {}
local u6 = {}

local function push() -- Line: 9; upvalues: Players (val), u6 (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        local v1 = true

        if next(u6) == nil then
            v1 = nil
        end

        LocalPlayer:SetAttribute("RRMenuOpen", v1)
    end
end

function v1.set(a1, a2) -- Line: 13; upvalues: u6 (val), Players (val)
    u6[a1] = if not a2 then nil else true
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        local v1 = true

        if next(u6) == nil then
            v1 = nil
        end

        LocalPlayer:SetAttribute("RRMenuOpen", v1)
    end
end

function v1.isOpen(a1) -- Line: 17; upvalues: u6 (val)
    if a1 then
        return u6[a1] == true
    end

    return next(u6) ~= nil
end

return v1