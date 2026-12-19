-- Instance: Players.NebulaHub_041.PlayerScripts.TargetHintClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.TargetHintClient
-- Decompile time: 5.25 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local LocalPlayer = Players.LocalPlayer
local u36 = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushUI")):WaitForChild("Finish"))
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRTargetHints"
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = -5
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function diamond() -- Line: 24; upvalues: u36 (val), ScreenGui (val)
    if u36.sands then
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.Size = UDim2.fromOffset(23, 23)
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Visible = false

        u36.target(ImageLabel, false)

        local UIScale_2 = Instance.new("UIScale")
        UIScale_2.Parent = ImageLabel
        ImageLabel.Parent = ScreenGui

        return {hovered = false, holder = ImageLabel, scale = UIScale_2}
    end

    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(33, 33)
    Frame.Visible = false
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_2.Position = UDim2.fromScale(0.5, 0.5)
    Frame_2.Size = UDim2.fromOffset(15, 15)
    Frame_2.Rotation = 45
    Frame_2.BackgroundTransparency = 1
    Frame_2.BorderSizePixel = 0
    Frame_2.ZIndex = 1
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(28, 33, 38)
    UIStroke.Thickness = 3.5
    UIStroke.Transparency = 0.12
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke.Parent = Frame_2
    Frame_2.Parent = Frame
    local v1 = Instance.new("Frame")
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.fromScale(0.5, 0.5)
    v1.Size = UDim2.fromOffset(10, 10)
    v1.Rotation = 45
    v1.BackgroundColor3 = Color3.new(1, 1, 1)
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.ZIndex = 2
    local UIStroke_2 = Instance.new("UIStroke")
    UIStroke_2.Color = Color3.new(1, 1, 1)
    UIStroke_2.Thickness = 2
    UIStroke_2.LineJoinMode = Enum.LineJoinMode.Miter
    UIStroke_2.Parent = v1
    v1.Parent = Frame
    Frame.Parent = ScreenGui

    return {
        holder = Frame,
        scale = UIScale,
        white = v1,
        ws = UIStroke_2,
        ds = UIStroke,
    }
end

local u49 = {}
local u50 = {}

ProximityPromptService.PromptShown:Connect(function(a1) -- Line: 56; upvalues: u50 (val)
    u50[a1] = true
end)

ProximityPromptService.PromptHidden:Connect(function(a1) -- Line: 57; upvalues: u50 (val)
    u50[a1] = nil
end)

local function scan() -- Line: 59; upvalues: CollectionService (val), u49 (val), diamond (val), u50 (val)
    local RRLootPrompt, RRLootPromptAt, _workspace
    local Tagged = CollectionService:GetTagged("RRLootNode")

    for i, j in CollectionService:GetTagged("RRPickup") do
        table.insert(Tagged, j)
    end

    local v1 = nil
    local v2 = nil

    for k, n in Tagged, v1, v2 do
        RRLootPromptAt = n:FindFirstChild("RRLootPromptAt")
        RRLootPrompt = RRLootPromptAt and RRLootPromptAt:FindFirstChild("RRLootPrompt")

        if RRLootPrompt and not u49[RRLootPrompt] then
            u49[RRLootPrompt] = {
                blocked = false,
                nextRay = 0,
                ui = diamond(),
                node = n,
                at = RRLootPromptAt,
            }
        end
    end

    v1 = nil
    v2 = nil

    for m, i5 in u49, v1, v2 do
        if not m.Parent then
            i5.ui.holder:Destroy()

            u49[m] = nil
            u50[m] = nil
        else
            _workspace = workspace

            if not m:IsDescendantOf(_workspace) then
                i5.ui.holder:Destroy()

                u49[m] = nil
                u50[m] = nil
            end
        end
    end
end

task.spawn(function() -- Line: 73; upvalues: scan (val)
    while true do
        scan()
        task.wait(1)
    end
end)

local u65 = false
local u66 = {Label = true, RRParkingSign = true}
local u67 = nil
local u68 = {}

local function worldMarkers() -- Line: 80; upvalues: u67 (ref), u66 (val), u65 (ref), u68 (val)
    if u67 then
        return u67
    end

    u67 = {}

    for i, j in workspace:GetDescendants() do
        if j:IsA("BillboardGui") and u66[j.Name] then
            table.insert(u67, j)
        end
    end

    workspace.DescendantAdded:Connect(function(a1)
        -- Line: 86
        -- upvalues: u66 (upval), u67 (upval), u65 (upval), u68 (upval)
        if a1:IsA("BillboardGui") and u66[a1.Name] then
            table.insert(u67, a1)

            if u65 and a1.Enabled then
                u68[a1] = true
                a1.Enabled = false
            end
        end
    end)

    return u67
end

;(game:GetService("UserInputService")).InputBegan:Connect(function(a1, a2)
    -- Line: 94
    -- upvalues: u65 (ref), ScreenGui (val), worldMarkers (val), u68 (val), LocalPlayer (val)
    if a2 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.N then
        u65 = not u65
        ScreenGui.Enabled = not u65

        for i, j in worldMarkers() do
            if j.Parent then
                if not u65 then
                    if u68[j] then
                        j.Enabled = true
                    end
                elseif j.Enabled then
                    u68[j] = true
                    j.Enabled = false
                end
            end
        end

        if not u65 then
            table.clear(u68)
        end

        LocalPlayer:SetAttribute("RRMarkersHidden", u65 or nil)
    end
end)

local u81 = RaycastParams.new()
u81.FilterType = Enum.RaycastFilterType.Exclude
u81.RespectCanCollide = true
local u84 = -100

local function refreshFilter()
    -- Line: 117
    -- upvalues: u84 (ref), CollectionService (val), LocalPlayer (val), u81 (val)
    if os.clock() - u84 < 10 then
        return
    end

    u84 = os.clock()
    local Tagged = CollectionService:GetTagged("RRGlass")

    if LocalPlayer.Character then
        table.insert(Tagged, LocalPlayer.Character)
    end

    u81.FilterDescendantsInstances = Tagged
end

RunService.RenderStepped:Connect(function()
    -- Line: 125
    -- upvalues: LocalPlayer (val), u49 (val), u84 (ref), CollectionService (val), u81 (val), u50 (val), u36 (val)
    local CurrentCamera = workspace.CurrentCamera
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if CurrentCamera and HumanoidRootPart then
        local Magnitude, Parent, Position, Size, WorldPosition, ui, v1, v2, v3, v4, v5, v6, v7, v8, v9

        if not (os.clock() - u84 < 10) then
            u84 = os.clock()
            local v10 = CollectionService:GetTagged("RRGlass")

            if LocalPlayer.Character then
                table.insert(v10, LocalPlayer.Character)
            end

            u81.FilterDescendantsInstances = v10
        end

        local v11 = CurrentCamera.ViewportSize.Y / 1080
        local v12 = os.clock()
        local v13 = 0
        local v14 = nil
        local v15 = nil

        for i, j in u49, v14, v15 do
            ui = j.ui

            if not i.Enabled then
                ui.holder.Visible = false
            elseif j.at.Parent then
                WorldPosition = j.at.WorldPosition
                Magnitude = (WorldPosition - HumanoidRootPart.Position).Magnitude

                if not (Magnitude > 35.71428571428571) then
                    v3, v4 = CurrentCamera:WorldToViewportPoint(WorldPosition)

                    if v4 then
                        if j.nextRay <= v12 and v13 < 6 then
                            v13 = v13 + 1
                            j.nextRay = v12 + 0.2 + math.random() * 0.1
                            Position = CurrentCamera.CFrame.Position
                            v5 = WorldPosition - Position
                            v6 = workspace:Raycast(Position, v5, u81)
                            Parent = j.node.Parent
                            v4 = false

                            if v6 and j.node:IsA("BasePart") then
                                v7 = j.node.CFrame:PointToObjectSpace(v6.Position)
                                Size = j.node.Size
                                v9 = false

                                if (math.abs(v7.X)) <= Size.X / 2 + 0.5 then
                                    v9 = false

                                    if (math.abs(v7.Y)) <= Size.Y / 2 + 0.5 then
                                        v9 = (math.abs(v7.Z)) <= Size.Z / 2 + 0.5
                                    end
                                end

                                v4 = v9
                            end

                            v7 = false

                            if v6 ~= nil then
                                v7 = not v4

                                if v7 then
                                    v7 = false

                                    if 0.6 < (WorldPosition - v6.Position).Magnitude then
                                        v8 = true

                                        if v6.Instance ~= j.node then
                                            v8 = Parent

                                            if v8 then
                                                v8 = false

                                                if Parent ~= workspace then
                                                    v8 = v6.Instance:IsDescendantOf(Parent)
                                                end
                                            end
                                        end

                                        v7 = not v8
                                    end
                                end
                            end

                            j.blocked = v7
                        end

                        if not j.blocked then
                            v1 = math.clamp((Magnitude - 10.714285714285714) / 24.999999999999993, 0, 1)
                            ui.scale.Scale = (v1 * -0.1499999999999999 + 0.7) * v11
                            v1 = math.clamp((35.71428571428571 - Magnitude) / 4.285714285714285, 0, 1)
                            v2 = u50[i] == true

                            if not ui.white then
                                if v2 ~= ui.hovered then
                                    ui.hovered = v2
                                    u36.target(ui.holder, v2)
                                end

                                ui.holder.ImageTransparency = 1 - v1
                            else
                                ui.white.BackgroundTransparency = v2 and 1 - v1 or 1
                                ui.ws.Transparency = 1 - v1
                                ui.ds.Transparency = 1 - v1 * 0.88
                            end

                            ui.holder.Position = UDim2.fromOffset(v3.X, v3.Y)
                            ui.holder.Visible = true
                        else
                            ui.holder.Visible = false
                        end
                    else
                        ui.holder.Visible = false
                    end
                else
                    ui.holder.Visible = false
                end
            else
                ui.holder.Visible = false
            end
        end

        return
    end

    for k, n in u49 do
        n.ui.holder.Visible = false
    end
end)