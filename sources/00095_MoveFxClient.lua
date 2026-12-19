-- Instance: Players.NebulaHub_041.PlayerScripts.MoveFxClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.MoveFxClient
-- Decompile time: 12.94 ms

local TextLabel_2, UICorner, v1, v2, v3
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer
local AnimationIds = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("AnimationIds"))
local RobRushWeapons = ReplicatedStorage:WaitForChild("RobRushWeapons")
local Sfx = require(RobRushWeapons:WaitForChild("Sfx"))
local Holster = RobRushWeapons:WaitForChild("Holster")
local AnimationPriority = Enum.AnimationPriority
local u333 = {
    {name = "Hello", clip = "Man_Emotion_Greeting", pre = "Man_Emotion_Greeting_Precast"},
    {name = "Great!", clip = "Man_Emotion_Thumbs_up", pre = "Man_Emotion_Thumbs_Precast"},
    {name = "Negative", clip = "Man_Emotion_Negation", pre = "Man_Emotion_Negation_Precast"},
    {
        name = "Point",
        clip = "Man_Emotion_Points_With_a_Finger",
        pre = "Man_Emotion_Points_With_a_Finger_Precast",
    },
    {
        name = "Squat",
        clip = "Man_Emotion_Slavic_Squat",
        pre = "Man_Emotion_Slavic_Squat_Precast",
        loop = true,
    },
}
local u334 = nil
local u335 = nil
local u336 = nil
local u337 = nil
local u338 = {}

local function track(a1, a2, a3)
    -- Line: 32
    -- upvalues: u338 (val), AnimationIds (val), u337 (ref), AnimationPriority (val)
    local v1 = u338[a1]

    if v1 == nil then
        v1 = false

        if AnimationIds[a1] and u337 then
            local Animation = Instance.new("Animation")
            Animation.AnimationId = "rbxassetid://" .. tostring(AnimationIds[a1])
            v1 = u337:LoadAnimation(Animation)
            v1.Priority = a2 or AnimationPriority.Action
            v1.Looped = a3 or false
        end

        u338[a1] = v1
    end

    return v1 or nil
end

local function stop(a1, a2) -- Line: 47; upvalues: u338 (val)
    local v1 = u338[a1]

    if v1 and v1.IsPlaying then
        v1:Stop(a2 or 0.2)
    end
end

local u339 = nil
local u340 = false
local Sound = Instance.new("Sound")
Sound.Name = "RRSwimLoop"
Sound.SoundId = "rbxasset://sounds/action_swim.mp3"
Sound.Looped = true
Sound.Volume = 0
Sound.Parent = SoundService

local function splash(a1) -- Line: 55; upvalues: u336 (ref), SoundService (val)
    local Sound = Instance.new("Sound")
    Sound.SoundId = "rbxasset://sounds/impact_water.mp3"
    Sound.Volume = a1 or 0.8
    Sound.Parent = u336 or SoundService

    Sound:Play()
    ;(game:GetService("Debris")):AddItem(Sound, 3)
end

local u80 = RaycastParams.new()
u80.FilterType = Enum.RaycastFilterType.Include
u80.FilterDescendantsInstances = {workspace.Terrain}
u80.IgnoreWater = false

local function waterSurface() -- Line: 66; upvalues: u336 (ref), u80 (val), CollectionService (val)
    local Y, v1
    local Position = u336.Position
    local v2 = workspace:Raycast(Position + Vector3.new(0, 14, 0), Vector3.new(0, -34, 0), u80)

    if v2
        and v2.Material == Enum.Material.Water
        and Position.Y - 3 < v2.Position.Y then
        return v2.Position.Y
    end

    for i, j in CollectionService:GetTagged("RRWater") do
        if j:IsA("BasePart") then
            v2 = j.CFrame:PointToObjectSpace(Position)
            v1 = j.Size / 2

            if (math.abs(v2.X)) <= v1.X
                and (math.abs(v2.Z)) <= v1.Z
                and v2.Y <= v1.Y + 6 then
                Y = v2.Y

                if -v1.Y - (j:GetAttribute("Depth") or 250) <= Y then
                    return j.Position.Y + v1.Y
                end
            end
        end
    end

    return nil
end

local function setSwim(a1, a2)
    -- Line: 84
    -- upvalues: u340 (ref), u339 (ref), u334 (ref), Holster (val), u336 (ref), SoundService (val), u335 (ref)
    -- upvalues: track (val), AnimationPriority (val), u338 (val), Sound (val)
    if a1 == u340 then
        if u339 and a2 then
            u339.surface = a2
        end

        return
    end

    u340 = a1
    u334:SetAttribute("RRSwim", a1 or nil)

    if not a1 then
        local v1

        if u339 then
            u339.lift:Destroy()
            u339.att:Destroy()

            u339 = nil
            u335:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        end

        for i, j in {"Man_Swim_Idle", "Man_Swim_Forward_Fast"} do
            v1 = u338[j]

            if v1 and v1.IsPlaying then
                v1:Stop(0.3)
            end
        end

        Sound.Volume = 0

        if Sound.IsPlaying then
            Sound:Stop()
        end

        return
    end

    Holster:Fire()

    local Sound_2 = Instance.new("Sound")
    Sound_2.SoundId = "rbxasset://sounds/impact_water.mp3"
    Sound_2.Volume = 0.9
    Sound_2.Parent = u336 or SoundService

    Sound_2:Play()
    ;(game:GetService("Debris")):AddItem(Sound_2, 3)

    if a2 then
        local Attachment = Instance.new("Attachment")
        Attachment.Name = "RRSwimAtt"
        Attachment.Parent = u336
        local LinearVelocity = Instance.new("LinearVelocity")
        LinearVelocity.Name = "RRSwimLift"
        LinearVelocity.Attachment0 = Attachment
        LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
        LinearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Line
        LinearVelocity.LineDirection = Vector3.new(0, 1, 0)
        LinearVelocity.LineVelocity = 0
        LinearVelocity.MaxForce = u336.AssemblyMass * workspace.Gravity * 6
        LinearVelocity.Parent = u336
        u339 = {lift = LinearVelocity, att = Attachment, surface = a2}

        u335:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
    end

    local v2 = track("Man_Swim_Idle", AnimationPriority.Action, true)

    if not v2 then
        return
    end

    v2:Play(0.3)
end

local function updateSwim(a1)
    -- Line: 122
    -- upvalues: u335 (ref), u334 (ref), waterSurface (val), u336 (ref), u340 (ref), setSwim (val), u339 (ref)
    -- upvalues: track (val), AnimationPriority (val), Sound (val)
    local v1
    local State = u335:GetState()
    local v2 = true

    if not (u335.Health <= 0) then
        v2 = true

        if u335.SeatPart == nil then
            v2 = u334:GetAttribute("RRState") ~= nil
        end
    end

    local v3 = not v2 and waterSurface() or nil
    local v4 = u336.Position.Y - (u335.HipHeight + u336.Size.Y / 2)
    local v5 = v3

    if v5 then
        v1 = v3 - v4
        v5 = (if not u340 then 4.2 else 3.4000000000000004) < v1
    end

    v4 = not v2 and State == Enum.HumanoidStateType.Swimming
    setSwim(if v5 then true else not not v4, v5 and v3 or nil)

    if not u340 then
        return
    end

    local AssemblyLinearVelocity = u336.AssemblyLinearVelocity
    local Magnitude = Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z).Magnitude
    local Sprint = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).down("Sprint")
        or require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad")).sprinting()
    u335.WalkSpeed = if not Sprint then 7 else 11

    if u339 then
        v3 = u339.surface - 1.7 - u336.Position.Y
        u339.lift.LineVelocity = math.clamp(v3 * 5, -14, 14)
    end

    v2 = false

    if 0.1 < u335.MoveDirection.Magnitude then
        v2 = Magnitude > 1
    end

    local v6 = track("Man_Swim_Forward_Fast", AnimationPriority.Action, true)
    v1 = track("Man_Swim_Idle", AnimationPriority.Action, true)

    if not v2 then
        if v1 and not v1.IsPlaying then
            v1:Play(0.4)
        end

        if v6 and v6.IsPlaying then
            v6:Stop(0.4)
        end

        Sound.Volume = 0

        return
    end

    if v6 and not v6.IsPlaying then
        v6:Play(0.3)
    end

    if v6 then
        v6:AdjustSpeed((math.clamp(Magnitude / 11, 0.55, 1.2)))
    end

    if v1 and v1.IsPlaying then
        v1:Stop(0.3)
    end

    if not Sound.IsPlaying then
        Sound:Play()
    end

    Sound.Volume = 0.35
    Sound.PlaybackSpeed = if not Sprint then 1 else 1.3
end

local u342 = nil

local function endEmote(a1) -- Line: 158; upvalues: u342 (ref), u338 (val), u334 (ref)
    if not u342 then
        return
    end

    local v1 = u338[u342.def.pre]

    if v1 and v1.IsPlaying then
        v1:Stop(a1 or 0.2)
    end

    v1 = u338[u342.def.clip]

    if v1 and v1.IsPlaying then
        v1:Stop(a1 or 0.2)
    end

    u342 = nil

    if u334 then
        u334:SetAttribute("RREmote", nil)
    end
end

local function playEmote(a1)
    -- Line: 164
    -- upvalues: u334 (ref), u335 (ref), u340 (ref), LocalPlayer (val), u342 (ref), u338 (val), track (val)
    -- upvalues: AnimationPriority (val), Holster (val)
    if u334
        and u335
        and not (u335.Health <= 0)
        and not u335.SeatPart
        and not u340
        and not u334:GetAttribute("RRState") then
        if (u335:GetState()) ~= Enum.HumanoidStateType.Freefall
            and not LocalPlayer:GetAttribute("RRGearBusy") then
            if u342 then
                local pre = u342.def.pre
                local v1 = u338[pre]

                if v1 and v1.IsPlaying then
                    v1:Stop(0.1)
                end

                local clip = u342.def.clip
                v1 = u338[clip]

                if v1 and v1.IsPlaying then
                    v1:Stop(0.1)
                end

                u342 = nil

                if u334 then
                    u334:SetAttribute("RREmote", nil)
                end
            end

            local u61 = track(a1.clip, AnimationPriority.Action4, a1.loop)

            if not u61 then
                return
            end

            Holster:Fire()

            local u66 = {def = a1}
            u66.t0 = os.clock()
            u342 = u66

            u334:SetAttribute("RREmote", true)

            local u80 = track(a1.pre, AnimationPriority.Action4, false)
            local v2 = 0

            if u80 then
                u80:Play(0.15)

                v2 = math.max(0.1, (0 < u80.Length and u80.Length or 0.3) - 0.05)
            end

            task.delay(
                v2,
                function()
                    -- Line: 177
                    -- upvalues: u342 (upval), u66 (val), u61 (val), u80 (val), a1 (val), u338 (upval), u334 (upval)
                    if u342 ~= u66 then
                        return
                    end

                    u61:Play(0.1)

                    if u80 then
                        u80:Stop(0.1)
                    end

                    if not a1.loop then
                        task.delay(
                            math.max(0.5, (0 < u61.Length and u61.Length or 2.5) - 0.25),
                            function() -- Line: 182; upvalues: u342 (upval), u66 (upval), u338 (upval), u334 (upval)
                                if u342 == u66 then
                                    if not u342 then
                                        return
                                    end

                                    local pre = u342.def.pre
                                    local v1 = u338[pre]

                                    if v1 and v1.IsPlaying then
                                        v1:Stop(0.25)
                                    end

                                    local clip = u342.def.clip
                                    v1 = u338[clip]

                                    if v1 and v1.IsPlaying then
                                        v1:Stop(0.25)
                                    end

                                    u342 = nil

                                    if u334 then
                                        u334:SetAttribute("RREmote", nil)
                                    end
                                end
                            end
                        )
                    end
                end
            )
        end
    end
end

local function updateEmote() -- Line: 186; upvalues: u342 (ref), u335 (ref), u338 (val), u334 (ref)
    local v1

    if not u342 then
        return
    end

    if 0.1 < u335.MoveDirection.Magnitude and 0.25 < os.clock() - u342.t0 then
        if not u342 then
            return
        end

        v1 = u338[u342.def.pre]

        if v1 and v1.IsPlaying then
            v1:Stop(0.2)
        end

        v1 = u338[u342.def.clip]

        if v1 and v1.IsPlaying then
            v1:Stop(0.2)
        end

        u342 = nil

        if u334 then
            u334:SetAttribute("RREmote", nil)
        end

        return
    end

    if not (u335.Health <= 0)
        and not u335.SeatPart
        and not u334:GetAttribute("RRState")
        and (u335:GetState()) ~= Enum.HumanoidStateType.Freefall then
        return
    end

    if not u342 then
        return
    end

    v1 = u338[u342.def.pre]

    if v1 and v1.IsPlaying then
        v1:Stop(0.1)
    end

    v1 = u338[u342.def.clip]

    if v1 and v1.IsPlaying then
        v1:Stop(0.1)
    end

    u342 = nil

    if u334 then
        u334:SetAttribute("RREmote", nil)
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RREmoteWheel"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 40
ScreenGui.Enabled = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local v4 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u347 = Color3.fromRGB(197, 251, 49)
local Finish = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("Finish"))
local v5 = Instance.new("Frame")
v5.AnchorPoint = Vector2.new(0.5, 0.5)
v5.Position = UDim2.fromScale(0.5, 0.5)
v5.Size = UDim2.fromOffset(420, 420)
v5.BackgroundTransparency = 1
v5.Parent = ScreenGui
local TextLabel = Instance.new("TextLabel")
TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
TextLabel.Position = UDim2.fromScale(0.5, 0.5)
TextLabel.Size = UDim2.fromOffset(140, 30)
TextLabel.BackgroundTransparency = 1
TextLabel.FontFace = v4
TextLabel.TextSize = 20
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.Text = "EMOTES"
TextLabel.Parent = v5
local UIScale = Instance.new("UIScale")
UIScale.Parent = v5
local u324 = {}
local v6 = nil
local v7 = nil

for i, j in u333, v6, v7 do
    v1 = (i - 1) / #u333 * 3.141592653589793 * 2 - 1.5707963267948966
    TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel_2.Position = UDim2.new(0.5, math.cos(v1) * 150, 0.5, math.sin(v1) * 150)
    TextLabel_2.Size = UDim2.fromOffset(128, 44)
    TextLabel_2.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
    TextLabel_2.BackgroundTransparency = 0.25
    TextLabel_2.BorderSizePixel = 0
    TextLabel_2.FontFace = v4
    TextLabel_2.TextSize = 17
    TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
    TextLabel_2.Text = j.name
    UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 6)
    UICorner.Parent = TextLabel_2
    TextLabel_2.Parent = v5
    v2 = Finish.edge(TextLabel_2, "control")
    v3 = nil

    if not v2 then
        v3 = Instance.new("UIStroke")
        v3.Color = u347
        v3.Thickness = 2
        v3.Transparency = 1
        v3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        v3.Parent = TextLabel_2
    end

    u324[i] = {label = TextLabel_2, edge = v2, stroke = v3, angle = v1}
end

local u178 = false
local u179 = nil

local function pickAt() -- Line: 231; upvalues: UserInputService (val), UIScale (val), u324 (val)
    local CurrentCamera = workspace.CurrentCamera
    local v1 = (UserInputService:GetMouseLocation()) - CurrentCamera.ViewportSize / 2

    if v1.Magnitude < 45 * UIScale.Scale then
        return nil
    end

    local v2 = math.atan2(v1.Y, v1.X)
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6 = nil

    for i, j in u324, v5, v6 do
        v1 = math.abs((v2 - j.angle + 3.141592653589793) % 6.283185307179586 - 3.141592653589793)

        if not v4 or v1 < v4 then
            v3 = i
            v4 = v1
        end
    end

    return v3
end

local function setWheel(a1)
    -- Line: 243
    -- upvalues: u178 (ref), ScreenGui (val), UIScale (val), UserInputService (val), u179 (ref), playEmote (val)
    -- upvalues: u333 (val)
    if a1 == u178 then
        return
    end

    u178 = a1
    ScreenGui.Enabled = a1

    if a1 then
        UIScale.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1080, 0.5, 1)
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true

        return
    end

    local v1 = u179
    u179 = nil

    if v1 then
        playEmote(u333[v1])
    end
end

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 257
    -- upvalues: u342 (ref), u338 (val), u334 (ref), u335 (ref), u178 (ref), ScreenGui (val), UIScale (val)
    -- upvalues: UserInputService (val)
    if a2 then
        return
    end

    if (require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).remap(a1, "EmoteWheel"))
        == Enum.KeyCode.B then
        if u342 and u342.def.loop then
            if not u342 then
                return
            end

            local v1 = u338[u342.def.pre]

            if v1 and v1.IsPlaying then
                v1:Stop(0.25)
            end

            v1 = u338[u342.def.clip]

            if v1 and v1.IsPlaying then
                v1:Stop(0.25)
            end

            u342 = nil

            if u334 then
                u334:SetAttribute("RREmote", nil)
            end

            return
        end

        if u334
            and u335
            and 0 < u335.Health
            and not u335.SeatPart
            and not u334:GetAttribute("RRState") then
            if _G.RRAimMode and _G.RRAimMode.holds() then
                return
            end

            if u178 == true then
                return
            end

            u178 = true
            ScreenGui.Enabled = true
            UIScale.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1080, 0.5, 1)
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = true
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 265
    -- upvalues: u178 (ref), ScreenGui (val), u179 (ref), playEmote (val), u333 (val)
    local v1 = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).remap(a1, "EmoteWheel")

    if v1 == Enum.KeyCode.B then
        if u178 == false then
            return
        end

        u178 = false
        ScreenGui.Enabled = false
        v1 = u179
        u179 = nil

        if v1 then
            playEmote(u333[v1])
        end
    end
end)

local u202 = {}

local function stepSound(a1) -- Line: 272
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return nil
    end

    local Sound = Instance.new("Sound")
    Sound.Name = "RRSteps"
    Sound.SoundId = "rbxasset://sounds/action_footsteps_plastic.mp3"
    Sound.Looped = true
    Sound.Volume = 0
    Sound.RollOffMode = Enum.RollOffMode.InverseTapered
    Sound.RollOffMinDistance = 6
    Sound.RollOffMaxDistance = 70
    Sound.Parent = HumanoidRootPart

    return {sound = Sound, root = HumanoidRootPart}
end

local function updateSteps()
    -- Line: 281
    -- upvalues: u202 (val), stepSound (val), CollectionService (val), Players (val)
    local Character, Humanoid
    local Position = workspace.CurrentCamera.CFrame.Position
    local u75 = {}

    local function one(a1, a2) -- Line: 284; upvalues: u75 (val), u202 (upval), Position (val), stepSound (upval)
        u75[a1] = true
        local v1 = u202[a1]
        local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")
        local v2 = HumanoidRootPart and (HumanoidRootPart.Position - Position).Magnitude < 75

        if v2 and not v1 then
            v1 = stepSound(a1)
            u202[a1] = v1
        end

        if not v1 then
            return
        end

        if v2 and v1.root.Parent then
            local AssemblyLinearVelocity = v1.root.AssemblyLinearVelocity
            local Magnitude = Vector2.new(AssemblyLinearVelocity.X, AssemblyLinearVelocity.Z).Magnitude
            v2 = false

            if Magnitude > 2 then
                v2 = not v1.root.Anchored and a1:GetAttribute("RRState") == nil
            end

            if v2 and a2 then
                local v3 = false

                if a2.FloorMaterial ~= Enum.Material.Air then
                    v3 = false

                    if a2.SeatPart == nil then
                        v3 = not a1:GetAttribute("RRSwim") and 0 < a2.Health
                    end
                end

                v2 = v3
            end

            if not v2 then
                if v1.sound.IsPlaying then
                    v1.sound:Stop()
                end

                return
            end

            if not v1.sound.IsPlaying then
                v1.sound:Play()
            end

            local v4 = if not a2 then 0.45 else 0.35
            v1.sound.Volume = v4
            v1.sound.PlaybackSpeed = math.clamp(0.75 + Magnitude / 16, 0.9, 1.9)

            return
        end

        v1.sound:Destroy()

        u202[a1] = nil
    end

    for i, j in CollectionService:GetTagged("RRCharacter") do
        if j:GetAttribute("RRKind") and j.Parent then
            one(j, nil)
        end
    end

    for k, n in Players:GetPlayers() do
        Character = n.Character
        Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if Humanoid and Character.Parent then
            one(Character, Humanoid)
        end
    end

    local v1 = nil
    local v2 = nil

    for m, i5 in u202, v1, v2 do
        if not u75[m] or not m.Parent then
            i5.sound:Destroy()

            u202[m] = nil
        end
    end
end

workspace.DescendantAdded:Connect(function(a1) -- Line: 318; upvalues: Sfx (val)
    if a1:IsA("Explosion") then
        Sfx.at("car_crash", a1.Position, 1.6, 0.55)
    end
end)

local function onCharacter(a1)
    -- Line: 323
    -- upvalues: u342 (ref), u338 (val), u334 (ref), u340 (ref), u339 (ref), u335 (ref), u336 (ref), u337 (ref)
    if u342 then
        local v1 = u338[u342.def.pre]

        if v1 and v1.IsPlaying then
            v1:Stop(0)
        end

        v1 = u338[u342.def.clip]

        if v1 and v1.IsPlaying then
            v1:Stop(0)
        end

        u342 = nil

        if u334 then
            u334:SetAttribute("RREmote", nil)
        end
    end

    u340 = false
    u339 = nil

    table.clear(u338)

    u334 = a1
    u335 = a1:WaitForChild("Humanoid")
    u336 = a1:WaitForChild("HumanoidRootPart")
    u337 = u335:WaitForChild("Animator")
end

if LocalPlayer.Character then
    task.spawn(onCharacter, LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(onCharacter)

local u232 = 0
RunService.RenderStepped:Connect(function(a1)
    -- Line: 336
    -- upvalues: u178 (ref), u179 (ref), pickAt (val), u324 (val), u347 (val), u334 (ref), u335 (ref), u336 (ref)
    -- upvalues: updateSwim (val), updateEmote (val), u232 (ref), updateSteps (val)
    if u178 then
        u179 = pickAt()
        local v1 = nil
        local v2 = nil

        for i, j in u324, v1, v2 do
            if not j.edge then
                j.stroke.Transparency = if i ~= u179 then 1 else 0
            else
                j.edge.ImageColor3 = not (i ~= u179) and u347 or Color3.new(1, 1, 1)
            end

            j.label.TextColor3 = not (i ~= u179) and u347 or Color3.new(1, 1, 1)
        end
    end

    if u334 and u334.Parent and u335 and u336 and u336.Parent then
        updateSwim(a1)
        updateEmote()
    end

    u232 = u232 + a1

    if u232 > 0.2 then
        u232 = 0
        updateSteps()
    end
end)