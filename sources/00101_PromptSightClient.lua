-- Instance: Players.NebulaHub_041.PlayerScripts.PromptSightClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.PromptSightClient
-- Decompile time: 3.58 ms

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local LocalPlayer = Players.LocalPlayer
local u26 = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCharacter")):WaitForChild("ReachLine"))
local u27 = {}
local u28 = {}
local u30 = RaycastParams.new()
u30.FilterType = Enum.RaycastFilterType.Include
u30.RespectCanCollide = true

local function lots() -- Line: 17
    local LootyMap = workspace:FindFirstChild("LootyMap")
    return LootyMap and LootyMap:FindFirstChild("Lots")
end

local function target(a1) -- Line: 21
    local Parent = a1.Parent

    if not Parent then
        return nil
    end

    if Parent:IsA("Attachment") then
        return Parent.WorldPosition
    end

    if Parent:IsA("BasePart") then
        return Parent.Position
    end

    if Parent:IsA("Model") then
        return Parent:GetPivot().Position
    end

    return nil
end

local function wallBetween(a1, a2) -- Line: 29; upvalues: u30 (val)
    local v1 = a2 - a1
    local Magnitude = v1.Magnitude

    if Magnitude < 2 then
        return false
    end

    local v2 = workspace:Raycast(a1, v1.Unit * (Magnitude - 1.5), u30)
    local v3 = false

    if v2 ~= nil then
        v3 = v2.Instance.Transparency < 0.3
    end

    return v3
end

local function hidden(a1) -- Line: 36; upvalues: LocalPlayer (val), target (val), u30 (val), u26 (val)
    local LootyMap = workspace:FindFirstChild("LootyMap")
    local v1 = LootyMap and LootyMap:FindFirstChild("Lots")
    local Character = LocalPlayer.Character
    local Head = Character and Character:FindFirstChild("Head")
    local v2 = target(a1)

    if v1 and Head and v2 then
        local Parent, Parent_2, v3, v4
        local v5 = {v1}
        u30.FilterDescendantsInstances = v5
        local CurrentCamera = workspace.CurrentCamera
        local Position = Head.Position
        local v6 = v2 - Position
        local Magnitude = v6.Magnitude

        if not (Magnitude < 2) then
            v4 = workspace:Raycast(Position, v6.Unit * (Magnitude - 1.5), u30)
            v3 = false

            if v4 ~= nil then
                v3 = v4.Instance.Transparency < 0.3
            end
        else
            v3 = false
        end

        if v3 then
            v5 = Head.Position + Vector3.new(0, 1.5, 0)
            v6 = v2 - v5
            local Magnitude_2 = v6.Magnitude

            if not (Magnitude_2 < 2) then
                v4 = workspace:Raycast(v5, v6.Unit * (Magnitude_2 - 1.5), u30)
                v3 = false

                if v4 ~= nil then
                    v3 = v4.Instance.Transparency < 0.3
                end
            else
                v3 = false
            end

            if v3 then
                if CurrentCamera then
                    local Position_2 = CurrentCamera.CFrame.Position
                    v6 = v2 - Position_2
                    local Magnitude_3 = v6.Magnitude

                    if not (Magnitude_3 < 2) then
                        v4 = workspace:Raycast(Position_2, v6.Unit * (Magnitude_3 - 1.5), u30)
                        v3 = false

                        if v4 ~= nil then
                            v3 = v4.Instance.Transparency < 0.3
                        end
                    else
                        v3 = false
                    end

                    if not v3 then
                        Parent = a1.Parent
                        Parent_2 = false

                        if Parent.Name == "RRLootPromptAt" then
                            Parent_2 = Parent.Parent
                        end

                        return u26.blocked(Character, Parent_2 and Parent_2:IsA("BasePart") and Parent_2.Position or v2)
                    end
                end

                return true
            end
        end

        Parent = a1.Parent
        Parent_2 = false

        if Parent.Name == "RRLootPromptAt" then
            Parent_2 = Parent.Parent
        end

        return u26.blocked(Character, Parent_2 and Parent_2:IsA("BasePart") and Parent_2.Position or v2)
    end

    return false
end

ProximityPromptService.PromptShown:Connect(function(a1) -- Line: 55; upvalues: u27 (val), u28 (val), hidden (val)
    u27[a1] = true

    if not u28[a1] and not a1:GetAttribute("RRCargoGate") and hidden(a1) then
        u28[a1] = a1.MaxActivationDistance
        a1.MaxActivationDistance = 0
    end
end)

ProximityPromptService.PromptHidden:Connect(function(a1) -- Line: 62; upvalues: u27 (val)
    u27[a1] = nil
end)

task.spawn(function() -- Line: 64; upvalues: LocalPlayer (val), u27 (val), u28 (val), hidden (val), target (val)
    local Character, HumanoidRootPart, Magnitude, Parent, v1, v2

    while true do
        task.wait(0.25)

        Character = LocalPlayer.Character
        HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        for i in u27 do
            if not i.Parent then
                u27[i] = nil
            elseif not u28[i] and not i:GetAttribute("RRCargoGate") and hidden(i) then
                u28[i] = i.MaxActivationDistance
                i.MaxActivationDistance = 0
            end
        end

        v1 = nil
        v2 = nil

        for j, k in u28, v1, v2 do
            Parent = j.Parent and target(j)

            if not Parent then
                u28[j] = nil
            elseif not HumanoidRootPart then
                u28[j] = nil

                if j.MaxActivationDistance == 0 then
                    if not j:GetAttribute("RRCargoGate") then
                        j.MaxActivationDistance = k
                    elseif j:GetAttribute("RRBaseDist") == nil then
                        j:SetAttribute("RRBaseDist", k)
                    end
                end
            else
                Magnitude = (Parent - HumanoidRootPart.Position).Magnitude

                if k + 8 < Magnitude or not hidden(j) then
                    u28[j] = nil

                    if j.MaxActivationDistance == 0 then
                        if not j:GetAttribute("RRCargoGate") then
                            j.MaxActivationDistance = k
                        elseif j:GetAttribute("RRBaseDist") == nil then
                            j:SetAttribute("RRBaseDist", k)
                        end
                    end
                end
            end
        end
    end
end)