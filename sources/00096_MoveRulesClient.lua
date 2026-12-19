-- Instance: Players.NebulaHub_041.PlayerScripts.MoveRulesClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.MoveRulesClient
-- Decompile time: 0.58 ms

local LocalPlayer = game:GetService("Players").LocalPlayer

local function onCharacter(a1) -- Line: 12; upvalues: LocalPlayer (val)
    a1:WaitForChild("Humanoid", 15)

    local Character = LocalPlayer.Character
    local Humanoid_2 = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid_2 then
        Humanoid_2:SetStateEnabled(Enum.HumanoidStateType.Climbing, workspace:GetAttribute("RRACVersion") == "old")
    end
end

LocalPlayer.CharacterAdded:Connect(onCharacter)

;(workspace:GetAttributeChangedSignal("RRACVersion")):Connect(function() -- Line: 7; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, workspace:GetAttribute("RRACVersion") == "old")
    end
end)

if LocalPlayer.Character then
    task.spawn(onCharacter, LocalPlayer.Character)
end