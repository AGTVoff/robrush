-- Instance: Players.NebulaHub_041.PlayerScripts.DoorFxClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.DoorFxClient
-- Decompile time: 0.79 ms

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local u10 = {}

local function onDoor(a1) -- Line: 9; upvalues: u10 (val)
    if not a1:IsA("Model") and not a1:IsA("BasePart") then
        return
    end

    ;(a1:GetAttributeChangedSignal("RRSwingAt")):Connect(function() -- Line: 11; upvalues: a1 (val), u10 (upval)
        local Attribute = a1:GetAttribute("RRSwingTo")

        if typeof(Attribute) ~= "CFrame" then
            return
        end

        u10[a1] = {from = a1:GetPivot(), goal = Attribute, t0 = os.clock()}
    end)
end

for i, j in CollectionService:GetTagged("RRDoor") do
    onDoor(j)
end

;(CollectionService:GetInstanceAddedSignal("RRDoor")):Connect(onDoor)

RunService.RenderStepped:Connect(function() -- Line: 20; upvalues: u10 (val)
    local v1, v2, v3
    local v4 = os.clock()

    for i, j in u10 do
        if i.Parent then
            v2 = math.clamp((v4 - j.t0) / 0.18, 0, 1)
            v3 = 1 - (1 - v2) * (1 - v2)
            v1 = j.from:Lerp(j.goal, v3)

            i:PivotTo(v1)

            if v2 >= 1 then
                u10[i] = nil
            end
        else
            u10[i] = nil
        end
    end
end)