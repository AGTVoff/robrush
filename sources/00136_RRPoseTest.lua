-- Instance: ReplicatedStorage.RRDev.RRPoseTest
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RRDev.RRPoseTest
-- Decompile time: 2.01 ms

return function() -- Line: 7
    local RunService = game:GetService("RunService")
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local u11 = {}

    ;(game:GetService("LogService")).MessageOut:Connect(function(a1, a2) -- Line: 11; upvalues: u11 (val)
        if a2 == Enum.MessageType.MessageError then
            if #u11 < 12 and not table.find(u11, a1) then
                table.insert(u11, a1)
                workspace:SetAttribute("DbgErr", (table.concat(u11, " || ")))
            end
        elseif a2 == Enum.MessageType.MessageWarning
            and #u11 < 12
            and not table.find(u11, a1) then
            table.insert(u11, a1)
            workspace:SetAttribute("DbgErr", (table.concat(u11, " || ")))
        end
    end)

    local v1 = os.clock()

    while true do
        if not LocalPlayer.Character then
            if not (os.clock() - v1 < 20) then
                break
            end
        elseif LocalPlayer.Character:FindFirstChild("RootPart") or not (os.clock() - v1 < 20) then
            break
        end

        task.wait(0.2)
    end

    task.wait(1)

    pcall(function() -- Line: 19; upvalues: RunService (val)
        RunService:UnbindFromRenderStep("RRDbgCam")
    end)

    RunService:BindToRenderStep(
        "RRDbgCam",
        Enum.RenderPriority.Last.Value + 5,
        function() -- Line: 20; upvalues: LocalPlayer (val)
            local Attribute = workspace:GetAttribute("DbgCam")
            local Character = LocalPlayer.Character
            local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

            if Attribute and HumanoidRootPart then
                local v1 = (CFrame.new(HumanoidRootPart.Position))
                    * CFrame.Angles(0, select(2, HumanoidRootPart.CFrame:ToOrientation()), 0)
                local CurrentCamera = workspace.CurrentCamera
                CurrentCamera.CFrame = CFrame.lookAt(v1 * Attribute, HumanoidRootPart.Position + Vector3.new(0, workspace:GetAttribute("DbgLookY") or 0, 0))
            end
        end
    )

    local AnimationIds = require(game:GetService("ReplicatedStorage").RobRushCharacter.AnimationIds)
    local u68 = {}
    local u69 = {
        Enum.AnimationPriority.Action,
        Enum.AnimationPriority.Action2,
        Enum.AnimationPriority.Action3,
        Enum.AnimationPriority.Action4,
    }

    ;(workspace:GetAttributeChangedSignal("DbgAnim")):Connect(function()
        -- Line: 31
        -- upvalues: u68 (val), AnimationIds (val), LocalPlayer (val), u69 (val)
        local Animation, v1
        local v2 = workspace:GetAttribute("DbgAnim") or ""

        for i, j in u68 do
            j:Stop(0)
            j:Destroy()
        end

        table.clear(u68)

        local v3 = 0

        for k, n in v2:gmatch("([%w_]+)@([%d%.]+)") do
            v3 = v3 + 1

            if AnimationIds[k] then
                Animation = Instance.new("Animation")
                Animation.AnimationId = "rbxassetid://" .. AnimationIds[k]
                local u52 = LocalPlayer.Character.Humanoid.Animator:LoadAnimation(Animation)
                v1 = u69[v3] or u69[4]
                u52.Priority = v1

                u52:Play(0, 1, 0)
                table.insert(u68, u52)

                task.spawn(function() -- Line: 44; upvalues: u52 (val), n (val)
                    local v1 = os.clock()

                    while u52.Length == 0 do
                        if not (os.clock() - v1 < 5) then
                            break
                        end

                        task.wait()
                    end

                    u52.TimePosition = u52.Length * tonumber(n)
                end)
            end
        end
    end)

    return "pose test ready"
end