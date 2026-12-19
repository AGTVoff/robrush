-- Instance: Players.NebulaHub_041.PlayerScripts.DoorwayClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.DoorwayClient
-- Decompile time: 3.79 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u17 = workspace:WaitForChild("RRDoorPortals", 60)

local function inPortal(a1) -- Line: 14; upvalues: u17 (val)
    local v1, v2

    if not u17 then
        return false
    end

    for i, j in u17:GetChildren() do
        if j:IsA("BasePart") then
            v1 = j.CFrame:PointToObjectSpace(a1)
            v2 = j.Size / 2

            if (math.abs(v1.X)) < v2.X
                and (math.abs(v1.Y)) < v2.Y + 2
                and (math.abs(v1.Z)) < v2.Z then
                return true
            end
        end
    end

    return false
end

local function swap(a1, a2, a3) -- Line: 25
    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and j.CollisionGroup == a2 then
            j.CollisionGroup = a3
        end
    end
end

local u20 = {}
local u21 = {}
local u22 = 0
local u24 = RaycastParams.new()
u24.FilterType = Enum.RaycastFilterType.Exclude
u24.RespectCanCollide = true
u24.CollisionGroup = "RRCharacters"
local u29 = RaycastParams.new()
u29.FilterType = Enum.RaycastFilterType.Exclude
local u32 = RaycastParams.new()
u32.FilterType = Enum.RaycastFilterType.Exclude
u32.RespectCanCollide = true
local u36 = OverlapParams.new()
u36.FilterType = Enum.RaycastFilterType.Include

local function lots() -- Line: 45
    local LootyMap = workspace:FindFirstChild("LootyMap")
    return LootyMap and LootyMap:FindFirstChild("Lots")
end

local function unseen(a1) -- Line: 49
    local LootyMap = workspace:FindFirstChild("LootyMap")
    local v1 = LootyMap and LootyMap:FindFirstChild("Lots")
    local v2 = a1:IsA("BasePart")

    if v2 then
        v2 = false

        if 0.99 <= a1.Transparency then
            v2 = false

            if v1 ~= nil then
                v2 = a1:IsDescendantOf(v1)
            end
        end
    end

    return v2
end

local function drawnAhead(a1, a2, a3, a4) -- Line: 54; upvalues: u29 (val), u17 (val)
    local Instance, v1
    local v2 = {a4}
    local v3, v4, v5 = a1, a2, a3

    for i = 1, 8 do
        u29.FilterDescendantsInstances = v2
        v1 = workspace:Raycast(v3, v4 * v5, u29)

        if not v1 then
            return false
        end

        Instance = v1.Instance

        if not Instance:IsA("Terrain") then
            if Instance.Transparency < 0.99
                and not Instance:IsDescendantOf(u17 or workspace.Terrain) then
                return true
            end

            continue
        end

        return true
    end

    return true
end

local function tryGhost(a1, a2, a3)
    -- Line: 66
    -- upvalues: u24 (val), drawnAhead (val), u21 (val), u32 (val), u20 (val), u22 (ref)
    local v1 = a3.MoveDirection * Vector3.new(1, 0, 1)

    if v1.Magnitude < 0.5 then
        return
    end

    local Unit = v1.Unit
    local Magnitude = (a2.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude

    if a3.WalkSpeed * 0.5 < Magnitude then
        return
    end

    u24.FilterDescendantsInstances = {a1}
    local _workspace = workspace
    local CFrame = a2.CFrame
    local v2 = Unit * 1.6
    local v3 = _workspace:Blockcast(CFrame, Vector3.new(1.399999976158142, 3.200000047683716, 1), v2, u24)

    if v3 then
        local v4 = math.abs(v3.Normal.Y)

        if not (v4 > 0.5) then
            local Instance = v3.Instance
            local LootyMap = workspace:FindFirstChild("LootyMap")
            local v5 = LootyMap and LootyMap:FindFirstChild("Lots")
            v4 = Instance:IsA("BasePart")

            if v4 then
                v4 = false

                if 0.99 <= Instance.Transparency then
                    v4 = false

                    if v5 ~= nil then
                        v4 = Instance:IsDescendantOf(v5)
                    end
                end
            end

            if v4 then
                local Instance_2 = v3.Instance

                if not drawnAhead(a2.Position + Vector3.new(0, 0.800000011920929, 0), Unit, 3.6, a1)
                    and not drawnAhead(a2.Position - Vector3.new(0, 1.399999976158142, 0), Unit, 3.6, a1) then
                    v3 = {a1, Instance_2}

                    for i, j in u21 do
                        table.insert(v3, j)
                    end

                    u32.FilterDescendantsInstances = v3

                    if not workspace:Raycast(a2.Position + Unit * 2.6 + Vector3.new(0, 1, 0), Vector3.new(0, -8, 0), u32) then
                        return
                    end

                    if not u20[Instance_2] then
                        u20[Instance_2] = true
                        table.insert(u21, Instance_2)

                        Instance_2.CollisionGroup = "RRDoorWall"
                    end

                    u22 = os.clock() + 0.8
                end
            end
        end
    end
end

local function insideGhost(a1) -- Line: 90; upvalues: u21 (val), u36 (val)
    if #u21 == 0 then
        return false
    end

    u36.FilterDescendantsInstances = u21

    return #workspace:GetPartsInPart(a1, u36) > 0
end

local u43 = 0

RunService.Heartbeat:Connect(function(a1)
    -- Line: 97
    -- upvalues: u43 (ref), LocalPlayer (val), u21 (val), u36 (val), u22 (ref), inPortal (val), swap (val)
    u43 = u43 + a1

    if u43 < 0.05 then
        return
    end

    u43 = 0
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if HumanoidRootPart and Humanoid then
        local v1
        local CollisionGroup = HumanoidRootPart.CollisionGroup

        if CollisionGroup ~= "RRCharacters"
            and CollisionGroup ~= "RRDoorway"
            and CollisionGroup ~= "RRCarTop" then
            return
        end

        if #u21 ~= 0 then
            u36.FilterDescendantsInstances = u21
            v1 = #workspace:GetPartsInPart(HumanoidRootPart, u36) > 0
        else
            v1 = false
        end

        if v1 then
            u22 = os.clock() + 0.5
        end

        v1 = inPortal(HumanoidRootPart.Position) or os.clock() < u22

        if not v1 then
            if not v1 and CollisionGroup == "RRDoorway" then
                swap(Character, "RRDoorway", "RRCharacters")
            end

            return
        end

        if CollisionGroup ~= "RRCharacters" and CollisionGroup ~= "RRCarTop" then
            if not v1 and CollisionGroup == "RRDoorway" then
                swap(Character, "RRDoorway", "RRCharacters")
            end

            return
        end

        swap(Character, CollisionGroup, "RRDoorway")
    end
end)