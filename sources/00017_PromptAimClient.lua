-- Instance: Players.NebulaHub_041.PlayerScripts.PromptAimClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.PromptAimClient
-- Decompile time: 2.22 ms

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local LocalPlayer = Players.LocalPlayer
local u11 = {}

local function target(a1) -- Line: 10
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

    return nil
end

ProximityPromptService.PromptShown:Connect(function(a1) -- Line: 17; upvalues: u11 (val)
    if a1.Name == "RRSummon" then
        u11[a1] = true
    end
end)

task.spawn(function() -- Line: 20; upvalues: u11 (val), LocalPlayer (val)
    local Cars, Character, CurrentCamera, HumanoidRootPart, LookVector, Magnitude, MaxActivationDistance, Parent,
        Parent_2, Parent_3, Position_2, WorldPosition, v1, v2, v3, v4

    while true do
        task.wait(0.1)

        if next(u11) then
            Character = LocalPlayer.Character
            HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
            CurrentCamera = workspace.CurrentCamera
            Cars = workspace:FindFirstChild("Cars")
            v3 = nil
            v4 = nil

            for i in u11, v3, v4 do
                Parent = i.Parent

                if Parent then
                    Parent_2 = i.Parent
                    Parent = if Parent_2 then
                        if not Parent_2:IsA("Attachment") then
                            if not Parent_2:IsA("BasePart") then nil else Parent_2.Position
                        else
                            Parent_2.WorldPosition
                    else
                        nil
                end

                MaxActivationDistance = i.MaxActivationDistance

                if not Parent or not HumanoidRootPart or not CurrentCamera then
                    if i.Parent and not i.Enabled then
                        i.Enabled = true
                    end

                    u11[i] = nil
                else
                    Magnitude = (Parent - HumanoidRootPart.Position).Magnitude

                    if not (math.max(MaxActivationDistance, 8) + 3 < Magnitude) then
                        Position_2 = CurrentCamera.CFrame.Position
                        LookVector = CurrentCamera.CFrame.LookVector
                        v1 = math.acos((math.clamp(LookVector:Dot((Parent - Position_2).Unit), -1, 1)))
                        v2 = false

                        if Cars then
                            for j, k in Cars:GetDescendants() do
                                if k:IsA("ProximityPrompt")
                                    and k.Enabled
                                    and 0 < k.MaxActivationDistance
                                    and k.KeyboardKeyCode == i.KeyboardKeyCode then
                                    Parent_3 = k.Parent
                                    WorldPosition = if Parent_3 then
                                        if not Parent_3:IsA("Attachment") then
                                            if not Parent_3:IsA("BasePart") then
                                                nil
                                            else
                                                Parent_3.Position
                                        else
                                            Parent_3.WorldPosition
                                    else
                                        nil

                                    if WorldPosition
                                        and (WorldPosition - HumanoidRootPart.Position).Magnitude
                                            <= k.MaxActivationDistance
                                        and math.acos((math.clamp(LookVector:Dot((WorldPosition - Position_2).Unit), -1, 1)))
                                            + 0.06981317007977318
                                            < v1 then
                                        v2 = true
                                        break
                                    end
                                end
                            end
                        end

                        if i.Enabled == v2 then
                            i.Enabled = not v2
                        end
                    else
                        if i.Parent and not i.Enabled then
                            i.Enabled = true
                        end

                        u11[i] = nil
                    end
                end
            end
        end
    end
end)