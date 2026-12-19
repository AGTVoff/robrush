-- Instance: Players.NebulaHub_041.PlayerScripts.HideClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.HideClient
-- Decompile time: 5.11 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local u29 = (ReplicatedStorage:WaitForChild("RobRushHide")):WaitForChild("HideAction")
local Sfx = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Sfx"))
local v1 = {{0, 0, 0}, {0.3, 1, 0}, {0.5, 0, 0}}
local v2 = {{0, 0, -0.3077}, {0.2778, 0.9553, -1.1339}, {0.5, 0, -0.201}}
local u66 = {Lid = {"X", 0.8726646259971648, v2}}
u66.DoorL = {"Y", -0.3490658503988659, v1}
u66.DoorR = {"Y", 1.0471975511965976, v1}
u66.Latch = {"Y", -0.4363323129985824, v2}

local function curve(a1, a2) -- Line: 25
    local v1, v2, v3, v4, v5, v6

    if a2 <= a1[1][1] then
        return a1[1][2]
    end

    local v7 = #a1 - 1

    for i = 1, v7 do
        v2 = a1[i]
        v3 = a1[i + 1]

        if a2 <= v3[1] then
            v4 = v3[1] - v2[1]
            v5 = (a2 - v2[1]) / v4
            v6 = v5 * v5
            v1 = v5 * v5 * v5

            return (2 * v1 - 3 * v6 + 1) * v2[2] + (v1 - 2 * v6 + v5) * v2[3] * v4
                + (-2 * v1 + 3 * v6) * v3[2]
                + (v1 - v6) * v3[3] * v4
        end
    end

    return a1[#a1][2]
end

local u84 = {}
local u85 = {}

local function track(a1) -- Line: 42; upvalues: u84 (val), u66 (val), u85 (val), Sfx (val)
    if not u84[a1] and a1:IsA("Model") then
        local v1, v2
        local Body = a1:WaitForChild("Body", 10)

        if not Body then
            return
        end

        local u71 = {quietUntil = 0, model = a1, body = Body}
        u71.kind = a1:GetAttribute("HideKind") or "wardrobe"
        u71.joints = {}

        for i, j in Body:GetChildren() do
            v1 = j:IsA("Motor6D") and j.Name:match("^J_(.+)$")
            v2 = v1 and u66[v1]

            if v2 then
                table.insert(
                    u71.joints,
                    {joint = j, axis = v2[1], angle = v2[2], curve = v2[3]}
                )
            end
        end

        u84[a1] = u71
        ;(a1:GetAttributeChangedSignal("Flick")):Connect(function()
            -- Line: 53
            -- upvalues: a1 (val), u71 (val), u85 (upval), Sfx (upval), Body (val)
            local Attribute = a1:GetAttribute("Flick")

            if Attribute then
                local v1 = workspace:GetServerTimeNow() - Attribute

                if not (v1 > 1) then
                    u71.t0 = os.clock()
                    u85[u71] = true
                    v1 = os.clock()

                    if u71.quietUntil < v1 then
                        local u24 = u71.kind == "garbage"
                        local v2 = if not u24 then "hide_wardrobe" else "hide_garbage"

                        Sfx.at(v2, Body)

                        task.delay(
                            0.3,
                            function() -- Line: 61; upvalues: u71 (upval), Sfx (upval), u24 (val), Body (upval)
                                if u71.body.Parent then
                                    local v1 = if not u24 then "hide_clap_wardrobe" else "hide_clap_garbage"
                                    Sfx.at(v1, Body)
                                end
                            end
                        )
                    end
                end
            end
        end)

        ;(a1:GetAttributeChangedSignal("Search")):Connect(function()
            -- Line: 64
            -- upvalues: a1 (val), u71 (val), Sfx (upval), Body (val)
            local Attribute = a1:GetAttribute("Search")

            if Attribute and not (1 < workspace:GetServerTimeNow() - Attribute) then
                u71.quietUntil = os.clock() + 0.8
                Sfx.at(if u71.kind ~= "garbage" then "hide_wardrobe_cop" else "hide_garbage_cop", Body)
            end
        end)

        a1.Destroying:Connect(function() -- Line: 70; upvalues: u84 (upval), a1 (val), u85 (upval), u71 (val)
            u84[a1] = nil
            u85[u71] = nil
        end)
    end
end

for i, j in CollectionService:GetTagged("RRHideObject") do
    task.spawn(track, j)
end

;(CollectionService:GetInstanceAddedSignal("RRHideObject")):Connect(function(a1) -- Line: 73; upvalues: track (val)
    task.spawn(track, a1)
end)

RunService.PreRender:Connect(function() -- Line: 75; upvalues: u85 (val), curve (val)
    local joint, v1, v2, v3, v4, v5, v6
    local v7 = os.clock()
    local v8 = nil
    local v9 = nil

    for i in u85, v8, v9 do
        v4 = v7 - i.t0
        v5 = v4 >= 0.5
        v6 = nil
        v1 = nil

        for j, k in i.joints, v6, v1 do
            v2 = if not v5 then k.angle * curve(k.curve, v4) else 0
            joint = k.joint
            v3 = not (k.axis ~= "X") and CFrame.Angles(v2, 0, 0)
                or CFrame.Angles(0, v2, 0)
            joint.Transform = v3
        end

        if v5 then
            u85[i] = nil
        end
    end
end)

local u118 = nil
local u119 = nil
local u120 = nil
local u121 = nil

local function setGroup(a1, a2) -- Line: 93
    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") and j.CollisionGroup ~= "RRBody" then
            j.CollisionGroup = a2
        end
    end
end

local function setLocalHidden(a1, a2) -- Line: 94; upvalues: u121 (ref)
    if u121 then
        u121:Disconnect()

        u121 = nil
    end

    local v1, v2 = a2, a1

    for i, j in a1:GetDescendants() do
        if j:IsA("BasePart") or j:IsA("Decal") then
            j.LocalTransparencyModifier = if not v1 then 0 else 1
        end
    end

    if v1 then
        u121 = v2.DescendantAdded:Connect(function(a1) -- Line: 99
            if a1:IsA("BasePart") or a1:IsA("Decal") then
                a1.LocalTransparencyModifier = 1
            end
        end)
    end
end

local function dropLocals() -- Line: 104; upvalues: u119 (ref), u120 (ref)
    if u119 then
        u119:Destroy()

        u119 = nil
    end

    if u120 then
        u120:Destroy()

        u120 = nil
    end
end

local function enter(a1)
    -- Line: 109
    -- upvalues: LocalPlayer (val), u119 (ref), u120 (ref), u118 (ref), setLocalHidden (val), setGroup (val), u29 (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local Body = a1:FindFirstChild("Body")

    if Humanoid and HumanoidRootPart and Body then
        if u119 then
            u119:Destroy()

            u119 = nil
        end

        if u120 then
            u120:Destroy()

            u120 = nil
        end

        u118 = a1
        local v1 = a1:GetPivot()

        setLocalHidden(Character, true)
        setGroup(Character, "RRSeated")

        HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        local v2 = v1:PointToWorldSpace((a1:GetAttribute("InsidePoint")) or Vector3.new(0, 0, 0))
        HumanoidRootPart.CFrame = CFrame.lookAt(v2, v2 + v1:VectorToWorldSpace((Vector3.new(1, 0, 0))))
        HumanoidRootPart.Anchored = true
        u120 = Instance.new("Part")
        u120.Name = "RRHideCamera"
        u120.Size = Vector3.new(0.20000000298023224, 0.20000000298023224, 0.20000000298023224)
        u120.Transparency = 1
        u120.Anchored = true
        local v3 = u120
        local v4 = u120
        u120.CanCollide = false
        v3.CanQuery = false
        v4.CanTouch = false
        u120.CFrame = CFrame.new(v1:PointToWorldSpace((a1:GetAttribute("CameraPoint")) or Vector3.new(0, 5.400000095367432, 0)))
        u120.Parent = workspace.CurrentCamera
        workspace.CurrentCamera.CameraSubject = u120
        local v5 = Body:FindFirstChild("RRHidePrompt")

        if v5 then
            u119 = Instance.new("ProximityPrompt")
            u119.Name = "GetOut"
            u119.ActionText = "Get Out"
            u119.ObjectText = a1:GetAttribute("HideName") or ""
            u119.KeyboardKeyCode = Enum.KeyCode.E
            u119.GamepadKeyCode = Enum.KeyCode.ButtonX
            u119.HoldDuration = 0
            u119.MaxActivationDistance = 30
            u119.RequiresLineOfSight = false

            u119.Triggered:Connect(function() -- Line: 148; upvalues: u29 (upval), a1 (val)
                u29:FireServer("leave", a1)
            end)

            u119.Parent = v5
        end
    end
end

local function exit(a1, a2)
    -- Line: 153
    -- upvalues: u119 (ref), u120 (ref), u118 (ref), LocalPlayer (val), setGroup (val), setLocalHidden (val)
    if u119 then
        u119:Destroy()

        u119 = nil
    end

    if u120 then
        u120:Destroy()

        u120 = nil
    end

    u118 = nil
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if Humanoid and HumanoidRootPart then
        if typeof(a2) == "CFrame" then
            HumanoidRootPart.CFrame = a2
        end

        HumanoidRootPart.Anchored = false
        HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

        setGroup(Character, "RRCharacters")
        setLocalHidden(Character, false)

        workspace.CurrentCamera.CameraSubject = Humanoid
    end
end

u29.OnClientEvent:Connect(function(a1, a2, a3) -- Line: 168; upvalues: enter (val), exit (val)
    if typeof(a2) ~= "Instance" then
        return
    end

    if a1 == "enter" then
        enter(a2)
        return
    end

    if a1 == "exit" then
        exit(a2, a3)
    end
end)

LocalPlayer.CharacterAdded:Connect(function() -- Line: 175; upvalues: u118 (ref), u121 (ref), u119 (ref), u120 (ref)
    u118 = nil

    if u121 then
        u121:Disconnect()

        u121 = nil
    end

    if u119 then
        u119:Destroy()

        u119 = nil
    end

    if u120 then
        u120:Destroy()

        u120 = nil
    end
end)