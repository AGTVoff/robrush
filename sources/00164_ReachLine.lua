-- Instance: ReplicatedStorage.RobRushCharacter.ReachLine
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCharacter.ReachLine
-- Decompile time: 1.41 ms

local CollectionService = game:GetService("CollectionService")
local u5 = {
    PLATE = 0.9,
    NEAR_THING = 2,
    NEAR_HEAD = 0.25,
    HIGH = 1.5,
    FAR = 200,
}
local u12 = RaycastParams.new()
u12.FilterType = Enum.RaycastFilterType.Include
u12.RespectCanCollide = true
local u15 = (-1 / 0)
local u16 = 0

local function include() -- Line: 21; upvalues: u15 (ref), u16 (ref), CollectionService (val), u12 (val)
    local v1 = os.clock()

    if v1 - u15 < 3 then
        return u16
    end

    u15 = v1
    v1 = {}
    local LootyMap = workspace:FindFirstChild("LootyMap")
    local Lots = LootyMap and LootyMap:FindFirstChild("Lots")

    if Lots then
        table.insert(v1, Lots)

        for i, j in CollectionService:GetTagged("RRDoor") do
            table.insert(v1, j)
        end
    end

    u12.FilterDescendantsInstances = v1
    u16 = #v1

    return u16
end

local function closed(a1, a2) -- Line: 36; upvalues: u5 (val), u12 (val)
    local v1 = a1 - a2
    local Magnitude = v1.Magnitude

    if Magnitude < u5.NEAR_THING + u5.NEAR_HEAD + 0.2 or u5.FAR < Magnitude then
        return false
    end

    local v2 = workspace:Blockcast(CFrame.lookAt(a2, a1), Vector3.new(u5.PLATE, u5.PLATE, 0.05), v1.Unit * (Magnitude - u5.NEAR_HEAD), u12)
    local v3 = false

    if v2 ~= nil then
        v3 = false

        if u5.NEAR_THING < v2.Distance then
            v3 = v2.Instance.Transparency < 0.3
        end
    end

    return v3
end

function u5.blocked(a1, a2) -- Line: 44; upvalues: include (val), closed (val), u5 (val)
    if typeof(a1) == "Instance" and typeof(a2) == "Vector3" then
        if include() == 0 then
            return false
        end

        local Head = a1:FindFirstChild("Head")
        local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")
        local Position = Head and Head:IsA("BasePart") and Head.Position
            or HumanoidRootPart and HumanoidRootPart.Position + Vector3.new(0, 1.5, 0)

        if not Position then
            return false
        end

        return closed(Position, a2)
            and closed(Position + Vector3.new(0, u5.HIGH, 0), a2)
    end

    return false
end

function u5.blockedFrom(a1, a2) -- Line: 54; upvalues: include (val), closed (val), u5 (val)
    if typeof(a1) == "Vector3" and typeof(a2) == "Vector3" then
        if include() == 0 then
            return false
        end

        return closed(a1, a2) and closed(a1 + Vector3.new(0, u5.HIGH, 0), a2)
    end

    return false
end

return u5