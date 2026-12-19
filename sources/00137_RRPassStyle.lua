-- Instance: ReplicatedStorage.RRPassStyle
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RRPassStyle
-- Decompile time: 0.87 ms

local u0 = {order = {"RRFirstScore", "RRCommander", "RRSyndicate", "RRVip"}}
u0.titles = {
    RRVip = {label = "VIP", color = Color3.fromRGB(255, 209, 83)},
    RRFirstScore = {label = "First Score", color = Color3.fromRGB(197, 251, 49)},
    RRCommander = {label = "Commander", color = Color3.fromRGB(245, 203, 93)},
    RRSyndicate = {label = "Syndicate", color = Color3.fromRGB(193, 142, 255)},
}

function u0.owned(a1, a2) -- Line: 10; upvalues: u0 (val)
    local v1 = false

    if type(a2) == "string" then
        v1 = false

        if u0.titles[a2] ~= nil then
            v1 = a1:GetAttribute(a2) == true
        end
    end

    return v1
end

function u0.first(a1) -- Line: 13; upvalues: u0 (val)
    for i, j in u0.order do
        if u0.owned(a1, j) then
            return j
        end
    end

    return nil
end

function u0.title(a1) -- Line: 19; upvalues: u0 (val)
    local Attribute = a1:GetAttribute("RRPassTitle")

    if Attribute == "None" then
        return nil
    end

    if Attribute ~= nil then
        return u0.owned(a1, Attribute) and Attribute or nil
    end

    local Attribute_2 = a1:GetAttribute("RRRole")

    if Attribute_2 == "Police" and u0.owned(a1, "RRCommander") then
        return "RRCommander"
    end

    if Attribute_2 == "Criminal" and u0.owned(a1, "RRSyndicate") then
        return "RRSyndicate"
    end

    return u0.first(a1)
end

function u0.commander(a1) -- Line: 29; upvalues: u0 (val)
    return u0.owned(a1, "RRCommander") and a1:GetAttribute("RRCommanderUniform") ~= false
end

function u0.syndicate(a1) -- Line: 32; upvalues: u0 (val)
    local v1
    local Attribute = a1:GetAttribute("RRMaskSkin")

    if Attribute == nil then
        v1 = u0.owned(a1, "RRSyndicate")
    else
        v1 = false

        if Attribute == "Syndicate" then
            v1 = u0.owned(a1, "RRSyndicate")
        end
    end

    return v1
end

return u0