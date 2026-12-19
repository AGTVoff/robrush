-- Instance: Players.NebulaHub_041.PlayerScripts.LS_DoorsClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.LS_DoorsClient
-- Decompile time: 2.54 ms

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local u10 = {}

local function pose(a1, a2) -- Line: 8
    local v1
    local CFrame_2 = a1.hinge.CFrame

    if a1.slide then
        v1 = CFrame_2 * CFrame.new(a1.slide * a2, 0, 0)
    elseif not a1.garage then
        v1 = CFrame_2 * CFrame.Angles(0, math.rad(a2), 0)
    else
        local height = a1.height
        local v2 = 1.5707963267948966 * a2
        v1 = CFrame_2
            * CFrame.new((Vector3.new(0, height / 2 + math.min(a2 * 4, 1) * 0.3, -(height + 0.3) * a2)) + (Vector3.new(0, -math.cos(v2), (math.sin(v2)))) * (height / 2))
            * CFrame.Angles(-v2, 0, 0)
    end

    for i, j in a1.parts do
        j[1].CFrame = v1 * j[2]
    end
end

local function target(a1) -- Line: 23
    local v1 = a1.model:GetAttribute("Open") or 0

    if not a1.garage and not a1.slide then
        return v1
    end

    if v1 ~= 0 then
        return 1
    end

    return 0
end

local function add(a1) -- Line: 28; upvalues: u10 (val), pose (val)
    if not u10[a1] and a1:IsA("Model") then
        task.wait()

        if not u10[a1] and a1:IsDescendantOf(workspace) then
            local v1 = a1:FindFirstChild("Hinge")
            local v2 = a1:FindFirstChild("Leaf")
            local Blocker = a1:FindFirstChild("Blocker")

            if v1 and v2 then
                local CFrame_2, CFrame_3, parts, v3
                local u29 = {model = a1, hinge = v1}
                u29.parts = {}
                u29.garage = a1:GetAttribute("Kind") == "garage"
                u29.height = Blocker and Blocker.Size.Y or 8
                u29.slide = if a1:GetAttribute("Kind") ~= "slide" then
                    nil
                else
                    a1:GetAttribute("Slide") or 20

                for i, j in v2:GetDescendants() do
                    if j:IsA("BasePart") then
                        parts = u29.parts
                        v3 = {}
                        CFrame_3 = v1.CFrame
                        CFrame_2 = j.CFrame
                        v3[1] = j
                        v3[2] = CFrame_3:ToObjectSpace(CFrame_2)

                        table.insert(parts, v3)
                    end
                end

                local v4 = u29.model:GetAttribute("Open") or 0
                u29.cur = if u29.garage then
                    if v4 == 0 then 0 else 1
                else
                    if not u29.slide then v4 else if v4 == 0 then 0 else 1
                u10[a1] = u29

                if u29.cur ~= 0 then
                    pose(u29, u29.cur)
                end

                ;(a1:GetAttributeChangedSignal("Open")):Connect(function() -- Line: 42; upvalues: u29 (val)
                    local v1 = u29.model:GetAttribute("Open") or 0
                    u29.goal = if u29.garage then
                        if v1 == 0 then 0 else 1
                    else
                        if not u29.slide then v1 else if v1 == 0 then 0 else 1
                end)
            end
        end
    end
end

for i, j in CollectionService:GetTagged("LSDoor") do
    task.spawn(add, j)
end

;(CollectionService:GetInstanceAddedSignal("LSDoor")):Connect(add)

;(CollectionService:GetInstanceRemovedSignal("LSDoor")):Connect(function(a1) -- Line: 46; upvalues: u10 (val)
    u10[a1] = nil
end)

RunService.Heartbeat:Connect(function(a1) -- Line: 47; upvalues: u10 (val), pose (val)
    local goal, v1, v2
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in u10, v3, v4 do
        goal = j.goal

        if goal and goal ~= j.cur then
            v1 = j.slide and v5 / 3 or j.garage and v5 / 1.6 or v5 * 90 / 0.55
            v2 = j.cur < goal and math.min(goal, j.cur + v1)
                or math.max(goal, j.cur - v1)
            j.cur = v2

            if j.model.Parent then
                pose(j, j.cur)
            end

            if j.cur == goal then
                j.goal = nil
            end
        end
    end
end)