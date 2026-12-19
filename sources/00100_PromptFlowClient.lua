-- Instance: Players.NebulaHub_041.PlayerScripts.PromptFlowClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.PromptFlowClient
-- Decompile time: 3.12 ms

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u21 = {}
local u22 = nil
local u23 = nil

local function posOf(a1) -- Line: 17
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

local function keyDown(a1) -- Line: 25; upvalues: UserInputService (val)
    local KeyboardKeyCode = a1.KeyboardKeyCode

    if require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad")).active() then
        local success, err = pcall(function() -- Line: 29; upvalues: UserInputService (upval), a1 (val)
            return UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, a1.GamepadKeyCode)
        end)

        if success and err then
            return true
        end
    end

    local v1 = false

    if KeyboardKeyCode ~= Enum.KeyCode.Unknown then
        v1 = UserInputService:IsKeyDown(KeyboardKeyCode) and UserInputService:GetFocusedTextBox() == nil
    end

    return v1
end

ProximityPromptService.PromptShown:Connect(function(a1) -- Line: 35; upvalues: u21 (val)
    u21[a1] = true
end)

ProximityPromptService.PromptHidden:Connect(function(a1) -- Line: 36; upvalues: u21 (val)
    u21[a1] = nil
end)

local Inventory = ((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCharacter")):WaitForChild("Inventory", 30)

local function nodeOf(a1) -- Line: 38
    local Parent = a1.Parent

    if a1.Name == "RRLootPrompt" and Parent and Parent:IsA("Attachment") then
        return Parent.Parent
    end

    return nil
end

local function isTutorialCase(a1) -- Line: 44; upvalues: LocalPlayer (val)
    local Attribute = LocalPlayer:GetAttribute("RRTutorialStep")

    if Attribute ~= "display" and Attribute ~= "collect" then
        return false
    end

    if not LocalPlayer:GetAttribute("RRTutorialSolo") then
        return false
    end

    local Parent = a1.Parent
    local Parent_2 = if a1.Name ~= "RRLootPrompt" then
        nil
    else
        if not Parent then nil else if not Parent:IsA("Attachment") then nil else Parent.Parent
    local Attribute_2 = LocalPlayer:GetAttribute("RRTutorialDisplay")
    local v1 = Parent_2

    if v1 then
        v1 = Parent_2:IsA("BasePart")

        if v1 then
            v1 = false

            if typeof(Attribute_2) == "Vector3" then
                v1 = (Parent_2.Position - Attribute_2).Magnitude < 1
            end
        end
    end

    return v1
end

local function stopAuto() -- Line: 51; upvalues: u23 (ref), Inventory (val)
    local u0 = u23
    u23 = nil

    if not u0 then
        return
    end

    pcall(function() -- Line: 55; upvalues: u0 (val)
        u0:InputHoldEnd()
    end)

    local Parent = u0.Parent
    local Parent_2 = if u0.Name ~= "RRLootPrompt" then
        nil
    else
        if not Parent then nil else if not Parent:IsA("Attachment") then nil else Parent.Parent

    if Parent_2 and Inventory then
        Inventory:FireServer("flow", Parent_2, false)
    end
end

ProximityPromptService.PromptTriggered:Connect(function(a1, a2)
    -- Line: 59
    -- upvalues: LocalPlayer (val), u23 (ref), stopAuto (val), UserInputService (val), keyDown (val), u22 (ref)
    -- upvalues: posOf (val)
    if a2 ~= LocalPlayer then
        return
    end

    if u23 == a1 then
        stopAuto()
    end

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch and not keyDown(a1) then
        u22 = nil
        return
    end

    u22 = {prompt = a1, pos = posOf(a1), t = os.clock(), key = a1.KeyboardKeyCode}
end)

RunService.Heartbeat:Connect(function()
    -- Line: 67
    -- upvalues: u23 (ref), posOf (val), LocalPlayer (val), keyDown (val), stopAuto (val), u22 (ref), u21 (val)
    -- upvalues: isTutorialCase (val), Inventory (val)
    if u23 then
        local Parent = u23.Parent and posOf(u23)
        local Character = LocalPlayer.Character
            and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

        if not Parent
            or not u23.Enabled
            or not keyDown(u23)
            or u23.HoldDuration <= 0
            or not Character
            or 9 < (Character.Position - Parent).Magnitude then
            stopAuto()
        end

        return
    end

    if u22 and not (3 < os.clock() - u22.t) and u22.pos then
        local Parent_2, Parent_3, v1, v2, v3
        local v4 = nil
        local v5 = nil

        for i in u21, v4, v5 do
            if i.Parent
                and i.Enabled
                and i.KeyboardKeyCode == u22.key
                and keyDown(i)
                and not isTutorialCase(i) then
                v1 = posOf(i)
                v2 = 0 < i.HoldDuration
                v3 = false

                if i ~= u22.prompt then
                    v3 = i:GetAttribute("RRSmash") == true
                end

                if v1 and (v1 - u22.pos).Magnitude <= 5 then
                    if not v2 and not v3 then
                        continue
                    end

                    if 0.15 < os.clock() - u22.t then
                        u23 = i
                        u22.t = os.clock()

                        pcall(function() -- Line: 88; upvalues: i (val)
                            i:InputHoldBegin()
                        end)

                        Parent_3 = v2

                        if Parent_3 then
                            Parent_2 = i.Parent
                            Parent_3 = if i.Name ~= "RRLootPrompt" then
                                nil
                            else
                                if not Parent_2 then
                                    nil
                                else
                                    if not Parent_2:IsA("Attachment") then nil else Parent_2.Parent
                        end

                        if Parent_3 and Inventory then
                            Inventory:FireServer("flow", Parent_3, true)
                        end

                        if v2 then
                            break
                        end

                        pcall(function() -- Line: 92; upvalues: i (val)
                            i:InputHoldEnd()
                        end)

                        u23 = nil

                        return
                    end
                end
            end
        end
    end
end)