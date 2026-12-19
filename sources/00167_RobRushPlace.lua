-- Instance: ReplicatedStorage.RobRushPlace
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushPlace
-- Decompile time: 1.03 ms

local v1 = {}

local function read() -- Line: 8
    local Attribute = workspace:GetAttribute("RRPlace")

    if Attribute ~= "city" and Attribute ~= "sands" then
        if workspace:FindFirstChild("LS_Homes") then
            return "sands"
        end

        if workspace:FindFirstChild("LootyMap") then
            return "city"
        end

        return nil
    end

    return Attribute
end

local Attribute = workspace:GetAttribute("RRPlace")
local v2 = if Attribute == "city" then
    Attribute
else
    if Attribute ~= "sands" then
        if not workspace:FindFirstChild("LS_Homes") then
            if not workspace:FindFirstChild("LootyMap") then nil else "city"
        else
            "sands"
    else
        Attribute

if not v2 and game:GetService("RunService"):IsClient() then
    local Attribute_2
    local v3 = os.clock()

    while not v2 do
        if not (os.clock() - v3 < 15) then
            break
        end

        task.wait(0.1)

        Attribute_2 = workspace:GetAttribute("RRPlace")
        v2 = if Attribute_2 == "city" then
            Attribute_2
        else
            if Attribute_2 ~= "sands" then
                if not workspace:FindFirstChild("LS_Homes") then
                    if not workspace:FindFirstChild("LootyMap") then nil else "city"
                else
                    "sands"
            else
                Attribute_2
    end
end

v1.kind = v2 or "city"
v1.isCity = v1.kind == "city"
v1.isSands = v1.kind == "sands"
v1.other = if not v1.isCity then "city" else "sands"
v1.NAMES = {city = "Looty Bay", sands = "Looty Sands"}

return v1