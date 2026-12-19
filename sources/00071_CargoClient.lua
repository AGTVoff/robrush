-- Instance: Players.NebulaHub_041.PlayerScripts.CargoClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CargoClient
-- Decompile time: 15.10 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local RobRushCharacter = ReplicatedStorage:WaitForChild("RobRushCharacter")
local Rig = require(RobRushCharacter:WaitForChild("Rig"))
local Roles = require(RobRushCharacter:WaitForChild("Roles"))
local v1 = ReplicatedStorage:WaitForChild("RobRushCargo")
local CargoEvent = v1:WaitForChild("CargoEvent")
local Kits = v1:WaitForChild("Kits")
local Kinds = require(v1:WaitForChild("Kinds"))
local LocalPlayer = Players.LocalPlayer
local TouchEnabled = UserInputService.TouchEnabled

if TouchEnabled then
    if game.PlaceId == 134478737307892 then
        TouchEnabled = ReplicatedStorage:WaitForChild("LS_TouchInput")
    else
        TouchEnabled = false

        if game.PlaceId == 0 then
            TouchEnabled = game:GetService("RunService"):IsStudio()

            if TouchEnabled then
                TouchEnabled = false

                if workspace:GetAttribute("LSTouchRehearsal") == true then
                    TouchEnabled = ReplicatedStorage:WaitForChild("LS_TouchInput")
                end
            end
        end
    end
end

local u91 = TouchEnabled

if u91 then
    u91 = require(TouchEnabled)
end

local function isCityTouch() -- Line: 29; upvalues: u91 (val)
    return u91 and u91.active()
end

local function U(a1, a2, a3, a4, a5, a6, a7) -- Line: 35
    return CFrame.new(-a1 * 3.571428571428571, a2 * 3.571428571428571, a3 * 3.571428571428571, a4, -a5, -a6, a7)
end

local u103 = CFrame.new(-0.8092857142857142, 0.18285714285714286, 0.1282142857142857, 0.9925, -0.1068, -0.0589, -0.0016)
local u112 = CFrame.new(-0, 0, 0, 0.4999996, 0.50000036, -0.50000006, 0.49999994)
local u113 = {}
u113.bank_cash_bag = {
    kit = "Cargo_CashBag_01",
    cf = (CFrame.new(-0.07857142857142856, -0.15428571428571428, -0.0035714285714285713, 0, -0, -0, 1))
        * CFrame.new(0.003, 0.059, -0.0005),
}
local u138 = CFrame.new(0.8003571428571428, -0.10142857142857142, -0.03464285714285714, 0.508591, -0.566954, -0.4740916, -0.44174165)

local function scaled(a1, a2) -- Line: 44
    return (CFrame.new(a1.Position * a2)) * a1.Rotation
end

local Folder = Instance.new("Folder")
Folder.Name = "RRCargoProps"
Folder.Parent = workspace.CurrentCamera
local u146 = {}

local function letGo(a1) -- Line: 51; upvalues: u146 (val)
    local v1 = u146[a1]

    if v1 then
        for i, j in v1.list do
            j.part:Destroy()
        end

        u146[a1] = nil
    end
end

local function holdKind(a1, a2, a3) -- Line: 61; upvalues: Kinds (val), Kits (val), Folder (val), u146 (val)
    local RootPart = a1:FindFirstChild("RootPart")
    local R_arm_3_jnt = RootPart and RootPart:FindFirstChild("R_arm_3_jnt", true)
    local L_arm_3_jnt = RootPart

    if L_arm_3_jnt then
        L_arm_3_jnt = RootPart:FindFirstChild("L_arm_3_jnt", true)
    end

    local R_arm_2_jnt = RootPart and RootPart:FindFirstChild("R_arm_2_jnt", true)
    local u34 = a1:FindFirstChild("HumanoidRootPart")

    if R_arm_3_jnt and L_arm_3_jnt and R_arm_2_jnt and u34 then
        local u51 = math.clamp((R_arm_2_jnt.TransformedWorldCFrame.Position - R_arm_3_jnt.TransformedWorldCFrame.Position).Magnitude / 1.0178571428571428, 0.4, 1.6)
        local u52 = {id = a2, k = u51}
        u52.list = {}

        local function piece(a1, a2)
            -- Line: 70
            -- upvalues: Kinds (upval), Kits (upval), a3 (val), Folder (upval), u51 (val), u52 (val), L_arm_3_jnt (val)
            -- upvalues: u34 (val)
            local v1 = Kinds.build(Kits, a3.model, CFrame.identity, Folder, u51)

            if #v1 == 0 then
                return
            end

            local v2 = v1[1].CFrame:Inverse()

            for i, j in v1 do
                j.Name = "Cargo"
                table.insert(
                    u52.list,
                    {
                        part = j,
                        bone = a2,
                        other = L_arm_3_jnt,
                        hrp = u34,
                        mode = a1,
                        cf = v2 * j.CFrame,
                        size = v1[1].Size,
                    }
                )
            end
        end

        if a3.carry == "hands" then
            piece("hand", R_arm_3_jnt)
            piece("hand", L_arm_3_jnt)
        elseif a3.carry ~= "right" then
            piece("front", R_arm_3_jnt)
        else
            piece("hand", R_arm_3_jnt)
        end

        u146[a1] = u52

        return u52
    end

    return nil
end

local function hold(a1, a2)
    -- Line: 89
    -- upvalues: u146 (val), u113 (val), Kinds (val), holdKind (val), Kits (val), Folder (val), u103 (val), u112 (val)
    -- upvalues: u138 (val)
    local v1 = u146[a1]

    if v1 and v1.id == a2 then
        return v1
    end

    local v2 = u146[a1]

    if v2 then
        for i, j in v2.list do
            j.part:Destroy()
        end

        u146[a1] = nil
    end

    if not u113[a2] and Kinds.LIST[a2] then
        return (holdKind(a1, a2, Kinds.LIST[a2]))
    end

    v2 = u113[a2]
    local RootPart = a1:FindFirstChild("RootPart")
    local R_arm_3_jnt = RootPart and RootPart:FindFirstChild("R_arm_3_jnt", true)
    local L_arm_3_jnt = RootPart and RootPart:FindFirstChild("L_arm_3_jnt", true)
    local R_arm_2_jnt = RootPart and RootPart:FindFirstChild("R_arm_2_jnt", true)
    local u78 = v2

    if u78 then
        u78 = Kits:FindFirstChild(v2.kit)
    end

    if R_arm_3_jnt and L_arm_3_jnt and R_arm_2_jnt and u78 then
        local u99 = math.clamp((R_arm_2_jnt.TransformedWorldCFrame.Position - R_arm_3_jnt.TransformedWorldCFrame.Position).Magnitude / 1.0178571428571428, 0.4, 1.6)
        local cf = v2.cf
        local u107 = (CFrame.new(cf.Position * u99)) * cf.Rotation

        local function bag(a1, a2) -- Line: 104; upvalues: u78 (val), u99 (val), Folder (upval), u107 (val)
            local v1 = u78:Clone()
            v1.Name = "Cargo"
            v1.Size = u78.Size * u99
            v1.Anchored = true
            v1.CanCollide = false
            v1.CanQuery = false
            v1.CanTouch = false
            v1.Parent = Folder

            return {part = v1, bone = a1, cf = a2 * u107}
        end

        local v3 = {id = a2, k = u99}
        local v4 = {}
        local v5 = (CFrame.new(u103.Position * u99)) * u103.Rotation
            * ((CFrame.new(u112.Position * u99)) * u112.Rotation)
        local v6 = u78:Clone()
        v6.Name = "Cargo"
        v6.Size = u78.Size * u99
        v6.Anchored = true
        v6.CanCollide = false
        v6.CanQuery = false
        v6.CanTouch = false
        v6.Parent = Folder
        local v7 = {part = v6, bone = R_arm_3_jnt, cf = v5 * u107}
        v6 = (CFrame.new(u138.Position * u99)) * u138.Rotation
        local v8 = u78:Clone()
        v8.Name = "Cargo"
        v8.Size = u78.Size * u99
        v8.Anchored = true
        v8.CanCollide = false
        v8.CanQuery = false
        v8.CanTouch = false
        v8.Parent = Folder
        v5 = {part = v8, bone = L_arm_3_jnt, cf = v6 * u107}
        v4[1] = v7
        v4[2] = v5
        v3.list = v4
        v1 = v3
        u146[a1] = v1

        return v1
    end

    return nil
end

local u156 = 0

RunService:BindToRenderStep(
    "RRCargoProps",
    Enum.RenderPriority.Character.Value + 7,
    function(a1) -- Line: 121; upvalues: u156 (ref), CollectionService (val), Rig (val), hold (val), u146 (val)
        local Rotation, v1, v2, v3, v4, v5
        u156 = u156 + a1

        if u156 > 0.2 then
            local Parent, v6
            u156 = 0

            for i, j in CollectionService:GetTagged(Rig.TAG) do
                Parent = j.Parent and j:GetAttribute("RRCargo")

                if Parent then
                    hold(j, Parent)
                elseif u146[j] then
                    v6 = u146[j]

                    if v6 then
                        for k, n in v6.list do
                            n.part:Destroy()
                        end

                        u146[j] = nil
                    end
                end
            end

            v3 = nil
            v4 = nil

            for m in u146, v3, v4 do
                if not m.Parent then
                    v5 = u146[m]

                    if v5 then
                        for i5, i6 in v5.list do
                            i6.part:Destroy()
                        end

                        u146[m] = nil
                    end
                end
            end
        end

        v3 = nil
        v4 = nil

        for i7, i8 in u146, v3, v4 do
            if i7:GetAttribute("RRCargo") then
                for i9, i10 in i8.list do
                    if i10.mode ~= "hand" then
                        if i10.mode ~= "front" then
                            if i10.bone.Parent then
                                i10.part.CFrame = i10.bone.TransformedWorldCFrame * i10.cf
                            end
                        elseif i10.bone.Parent and i10.other.Parent and i10.hrp.Parent then
                            Rotation = i10.hrp.CFrame.Rotation
                            v2 = (i10.bone.TransformedWorldCFrame.Position
                                + i10.other.TransformedWorldCFrame.Position)
                                / 2
                            i10.part.CFrame = (Rotation
                                + (v2
                                    + Rotation.LookVector
                                        * (i10.size.Z / 2 + 0.55 * i8.k)
                                    + Vector3.new(0, 0.10000000149011612, 0)))
                                * i10.cf
                        end
                    elseif i10.bone.Parent and i10.hrp.Parent then
                        v1 = i10.bone.TransformedWorldCFrame.Position
                            - Vector3.new(0, i10.size.Y / 2 + 0.15 * i8.k, 0)
                        i10.part.CFrame = (i10.hrp.CFrame.Rotation + v1) * i10.cf
                    end
                end
            else
                v5 = u146[i7]

                if v5 then
                    for i11, i12 in v5.list do
                        i12.part:Destroy()
                    end

                    u146[i7] = nil
                end
            end
        end
    end
)

local u177 = Instance.new("ScreenGui")
u177.Name = "RRCargoHint"
u177.ResetOnSpawn = false
u177.IgnoreGuiInset = true
u177.DisplayOrder = 5
u177.Enabled = false
u177.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.5, 1)
Frame.Position = UDim2.new(0.5, 0, 0.86, 0)
Frame.Size = UDim2.fromOffset(190, 30)
Frame.BackgroundTransparency = 1
Frame.Parent = u177
local TextLabel = Instance.new("TextLabel")
TextLabel.Size = UDim2.fromOffset(28, 28)
TextLabel.Position = UDim2.fromOffset(0, 1)
TextLabel.BackgroundColor3 = Color3.fromRGB(24, 26, 30)
TextLabel.BackgroundTransparency = 0.25
TextLabel.TextColor3 = Color3.new(1, 1, 1)
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 16
TextLabel.Text = "F"
TextLabel.Parent = Frame
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 5)
UICorner.Parent = TextLabel
local TextLabel_2 = Instance.new("TextLabel")
TextLabel_2.Size = UDim2.new(1, -38, 1, 0)
TextLabel_2.Position = UDim2.fromOffset(38, 0)
TextLabel_2.BackgroundTransparency = 1
TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
TextLabel_2.TextStrokeTransparency = 0.5
TextLabel_2.Font = Enum.Font.GothamMedium
TextLabel_2.TextSize = 17
TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel_2.Text = "Drop Cargo"
TextLabel_2.Parent = Frame

local function mine() -- Line: 195; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    return Character and Character:GetAttribute("RRCargo") ~= nil
end

local function labelVan(a1) -- Line: 198; upvalues: LocalPlayer (val)
    local v1 = a1:GetAttribute("RRVanCash") or 0
    local Character = LocalPlayer.Character

    if (not Character or not (Character:GetAttribute("RRCargo") ~= nil)) and v1 > 0 then
        if a1.ActionText ~= "Take Cash" then
            a1.ActionText = "Take Cash"
        end

        if a1.HoldDuration == 0.75 then
            return
        end

        a1.HoldDuration = 0.75

        return
    end

    if a1.ActionText ~= "Place Cargo" then
        a1.ActionText = "Place Cargo"
    end

    if a1.HoldDuration ~= 0 then
        a1.HoldDuration = 0
    end
end

local function labelVans() -- Line: 208; upvalues: CollectionService (val), labelVan (val)
    for i, j in CollectionService:GetTagged("RRCargoVan") do
        labelVan(j)
    end
end

;(CollectionService:GetInstanceAddedSignal("RRCargoVan")):Connect(function(a1) -- Line: 209; upvalues: labelVan (val)
    (a1:GetAttributeChangedSignal("RRVanCash")):Connect(function() -- Line: 210; upvalues: labelVan (upval), a1 (val)
        labelVan(a1)
    end)

    labelVan(a1)
end)

for i, j in CollectionService:GetTagged("RRCargoVan") do
    (j:GetAttributeChangedSignal("RRVanCash")):Connect(function() -- Line: 210; upvalues: labelVan (val), j (val)
        labelVan(j)
    end)

    labelVan(j)
end

local function partyOf(a1) -- Line: 218
    local Attribute = a1:GetAttribute("RRParty")
    return not (type(Attribute) ~= "string") and Attribute or ""
end

local function ownAccess(a1) -- Line: 223; upvalues: LocalPlayer (val), Players (val)
    local v1 = a1:FindFirstAncestorOfClass("Model")
    local Attribute = v1 and (v1:GetAttribute("RROwner") or v1:GetAttribute("RROwnerId"))

    if Attribute == nil then
        return false
    end

    if Attribute == LocalPlayer.UserId then
        return true
    end

    v1 = Players:GetPlayerByUserId(Attribute)

    if not v1 then
        return false
    end

    local Attribute_2 = LocalPlayer:GetAttribute("RRParty")
    local v2 = not (type(Attribute_2) ~= "string") and Attribute_2 or ""

    if v2 ~= "" then
        local Attribute_3 = LocalPlayer:GetAttribute("RRParty")
        v2 = not (type(Attribute_3) ~= "string") and Attribute_3 or ""
        local Attribute_4 = v1:GetAttribute("RRParty")

        if v2 == (not (type(Attribute_4) ~= "string") and Attribute_4 or "") then
            return true
        end
    end

    local Attribute_5 = LocalPlayer:GetAttribute("RRClan")
    v2 = false

    if Attribute_5 ~= nil then
        v2 = v1:GetAttribute("RRClan") == Attribute_5
    end

    return v2
end

local function trunkAccess(a1) -- Line: 234; upvalues: ownAccess (val)
    if a1:GetAttribute("RRBreached") then
        return true
    end

    return (ownAccess(a1))
end

local function labelTrunk(a1) -- Line: 238; upvalues: ownAccess (val), LocalPlayer (val)
    local v1 = a1:GetAttribute("RRTrunkCount") or 0
    local v2 = false
    local v3 = "Place Cargo"

    if if not a1:GetAttribute("RRBreached") then ownAccess(a1) else true then
        local Character = LocalPlayer.Character

        if Character and Character:GetAttribute("RRCargo") ~= nil then
            v2 = true
        elseif v1 > 0 then
            v2 = true
            v3 = "Take Cargo"
        end
    end

    if a1.ActionText ~= v3 then
        a1.ActionText = v3
    end

    local T = v3 == "Take Cargo" and Enum.KeyCode.T or Enum.KeyCode.E

    if a1.KeyboardKeyCode ~= T then
        a1.KeyboardKeyCode = T
        a1.GamepadKeyCode = v1 and Enum.KeyCode.ButtonY or Enum.KeyCode.ButtonX
    end

    if a1.Enabled ~= v2 then
        a1.Enabled = v2
    end

    local Parent = a1.Parent and a1.Parent:FindFirstChild("RRTrunkOpen")

    if Parent then
        local Character_2 = LocalPlayer.Character
        v2 = not (Character_2 and Character_2:GetAttribute("RRCargo") ~= nil)

        if v2 then
            v2 = ownAccess(a1)

            if not v2 then
                v2 = false

                if workspace:GetAttribute("RRNeutralZone") ~= true then
                    v2 = a1:GetAttribute("RRBreached") == true
                end
            end
        end

        if Parent.Enabled ~= v2 then
            Parent.Enabled = v2
        end
    end
end

local function labelTrunks() -- Line: 261; upvalues: CollectionService (val), labelTrunk (val)
    for i, j in CollectionService:GetTagged("RRCargoTrunk") do
        labelTrunk(j)
    end
end

local function trunkAdded(a1) -- Line: 262; upvalues: labelTrunk (val)
    (a1:GetAttributeChangedSignal("RRTrunkCount")):Connect(function()
        -- Line: 263
        -- upvalues: labelTrunk (upval), a1 (val)
        labelTrunk(a1)
    end)

    ;(a1:GetAttributeChangedSignal("RRBreached")):Connect(function()
        -- Line: 264
        -- upvalues: labelTrunk (upval), a1 (val)
        labelTrunk(a1)
    end)

    local v1 = a1:FindFirstAncestorOfClass("Model")

    if v1 then
        (v1:GetAttributeChangedSignal("RROwner")):Connect(function()
            -- Line: 267
            -- upvalues: labelTrunk (upval), a1 (val)
            labelTrunk(a1)
        end)

        ;(v1:GetAttributeChangedSignal("RROwnerId")):Connect(function()
            -- Line: 268
            -- upvalues: labelTrunk (upval), a1 (val)
            labelTrunk(a1)
        end)
    end

    if a1.Parent then
        a1.Parent.ChildAdded:Connect(function() -- Line: 270; upvalues: labelTrunk (upval), a1 (val)
            task.defer(labelTrunk, a1)
        end)
    end

    labelTrunk(a1)
end

;(CollectionService:GetInstanceAddedSignal("RRCargoTrunk")):Connect(function(a1)
    -- Line: 273
    -- upvalues: trunkAdded (val)
    task.defer(trunkAdded, a1)
end)

for k, n in CollectionService:GetTagged("RRCargoTrunk") do
    trunkAdded(n)
end

;(LocalPlayer:GetAttributeChangedSignal("RRClan")):Connect(labelTrunks)
;(LocalPlayer:GetAttributeChangedSignal("RRParty")):Connect(labelTrunks)

local function labelBreach()
    -- Line: 279
    -- upvalues: CollectionService (val), ownAccess (val), Players (val), LocalPlayer (val)
    local Attribute, Parent, RRTrunkBreach, RRTrunkRepair, v1, v2, v3, v4

    for i, j in CollectionService:GetTagged("RRCargoTrunk") do
        Parent = j.Parent
        RRTrunkBreach = Parent and Parent:FindFirstChild("RRTrunkBreach")
        RRTrunkRepair = Parent and Parent:FindFirstChild("RRTrunkRepair")

        if RRTrunkBreach and RRTrunkRepair then
            v2 = j:GetAttribute("RRBreached") == true
            v3 = ownAccess(j)
            v4 = j:FindFirstAncestorOfClass("Model")
            Attribute = v4 and (v4:GetAttribute("RROwner") or v4:GetAttribute("RROwnerId"))
            v4 = Attribute and Players:GetPlayerByUserId(Attribute)
            v1 = not v2

            if v1 then
                v1 = not v3

                if v1 then
                    v1 = false

                    if v4 ~= nil then
                        v1 = v4:GetAttribute("RRRole") ~= "Civilian"
                    end
                end
            end

            if RRTrunkBreach.Enabled ~= v1 then
                RRTrunkBreach.Enabled = v1
            end

            v1 = v2 and (v3 or LocalPlayer:GetAttribute("RRRole") == "Police")

            if RRTrunkRepair.Enabled ~= v1 then
                RRTrunkRepair.Enabled = v1
            end

            if v1 then
                v4 = math.max(0, (math.ceil((j:GetAttribute("RRBreachEnd") or 0) - (workspace:GetServerTimeNow()))))
                v3 = v4 > 0 and string.format("Trunk %d:%02d", v4 // 60, v4 % 60) or "Trunk"

                if RRTrunkRepair.ObjectText ~= v3 then
                    RRTrunkRepair.ObjectText = v3
                end
            end
        end
    end
end

task.spawn(function() -- Line: 302; upvalues: labelBreach (val)
    while true do
        labelBreach()
        task.wait(0.5)
    end
end)

local function refresh()
    -- Line: 309
    -- upvalues: u177 (val), LocalPlayer (val), CollectionService (val), labelVan (val), labelTrunk (val)
    local Character = LocalPlayer.Character
    u177.Enabled = Character and Character:GetAttribute("RRCargo") ~= nil
        and not LocalPlayer:GetAttribute("RRMarkersHidden")

    for i, j in CollectionService:GetTagged("RRCargoVan") do
        labelVan(j)
    end

    for k, n in CollectionService:GetTagged("RRCargoTrunk") do
        labelTrunk(n)
    end

    local Character_2 = LocalPlayer.Character
    local Humanoid = Character_2 and Character_2:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        local Jumping = Enum.HumanoidStateType.Jumping
        local Character_3 = LocalPlayer.Character

        Humanoid:SetStateEnabled(Jumping, not (Character_3 and Character_3:GetAttribute("RRCargo") ~= nil))
    end
end

if LocalPlayer.Character then
    (LocalPlayer.Character:GetAttributeChangedSignal("RRCargo")):Connect(refresh)
    refresh()
end

LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 318; upvalues: refresh (val)
    (a1:GetAttributeChangedSignal("RRCargo")):Connect(refresh)
    refresh()
end)

;(LocalPlayer:GetAttributeChangedSignal("RRMarkersHidden")):Connect(refresh)

local ProximityPromptService = game:GetService("ProximityPromptService")
local u382 = {}

ProximityPromptService.PromptShown:Connect(function(a1) -- Line: 330; upvalues: u382 (val)
    u382[a1] = true
end)

ProximityPromptService.PromptHidden:Connect(function(a1) -- Line: 331; upvalues: u382 (val)
    u382[a1] = nil
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 332
    -- upvalues: LocalPlayer (val), u382 (val), Roles (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.E then
        local Character = LocalPlayer.Character

        if Character and Character:GetAttribute("RRCargo") ~= nil then
            local v1 = nil
            local v2 = nil

            for i in u382, v1, v2 do
                if i.Parent and i.Enabled and i.KeyboardKeyCode == Enum.KeyCode.E then
                    return
                end

                if not i.Parent then
                    u382[i] = nil
                end
            end

            local Character_2 = LocalPlayer.Character
            local HumanoidRootPart = Character_2 and Character_2:FindFirstChild("HumanoidRootPart")
            local RRPromptSet = _G.RRPromptSet

            if HumanoidRootPart and RRPromptSet then
                local Attribute, Parent, WorldPosition, v3, v4
                local v5 = nil
                local v6 = nil

                for j in RRPromptSet, v5, v6 do
                    Attribute = j:GetAttribute("RRForRole")
                    v3 = true

                    if Attribute ~= nil then
                        v3 = table.find(string.split(Attribute, ","), Roles.of(LocalPlayer))
                            ~= nil
                    end

                    if v3 and j:GetAttribute("RRCargoGate") and j.Enabled and j.Parent then
                        Parent = j.Parent
                        WorldPosition = Parent:IsA("Attachment") and Parent.WorldPosition
                            or Parent:IsA("BasePart") and Parent.Position or nil
                        v4 = j:GetAttribute("RRBaseDist")

                        if WorldPosition
                            and v4
                            and (WorldPosition - HumanoidRootPart.Position).Magnitude <= v4 then
                            Roles.tip("Cannot perform action")
                            return
                        end
                    end
                end
            end
        end
    end
end)

local function dropCargo() -- Line: 357; upvalues: LocalPlayer (val), CargoEvent (val)
    local Character = LocalPlayer.Character

    if Character and Character:GetAttribute("RRCargo") ~= nil then
        CargoEvent:FireServer("drop")
        Character:SetAttribute("RRCargo", nil)
    end
end

require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad"))

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 365; upvalues: LocalPlayer (val), CargoEvent (val)
    if not a2
        and require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).wrap(a1, "DropCargo").KeyCode
            == Enum.KeyCode.F then
        local Character = LocalPlayer.Character

        if Character and Character:GetAttribute("RRCargo") ~= nil then
            CargoEvent:FireServer("drop")
            Character:SetAttribute("RRCargo", nil)
        end
    end
end)

if u91 then
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "TouchDropCargo"
    TextButton.AnchorPoint = Vector2.new(1, 1)
    TextButton.Size = UDim2.new(0.2, -8, 0, 44)
    local UISizeConstraint = Instance.new("UISizeConstraint")
    UISizeConstraint.MinSize = Vector2.new(64, 44)
    UISizeConstraint.MaxSize = Vector2.new(114, 44)
    UISizeConstraint.Parent = TextButton
    TextButton.TextScaled = true
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MinTextSize = 12
    UITextSizeConstraint.MaxTextSize = 15
    UITextSizeConstraint.Parent = TextButton

    local function placeDrop() -- Line: 382; upvalues: TextButton (val), u177 (val), u91 (val)
        TextButton.Position = UDim2.new(1, -math.clamp(math.round(u177.AbsoluteSize.X * 0.045), 12, 48), 1, -u91.promptLift())
    end

    ;(u177:GetPropertyChangedSignal("AbsoluteSize")):Connect(placeDrop)

    if u91.DockChanged then
        u91.DockChanged.Event:Connect(placeDrop)
    end

    TextButton.Position = UDim2.new(1, -math.clamp(math.round(u177.AbsoluteSize.X * 0.045), 12, 48), 1, -u91.promptLift())
    TextButton.BackgroundColor3 = Color3.fromRGB(29, 33, 31)
    TextButton.BackgroundTransparency = 0.16
    TextButton.TextColor3 = Color3.new(1, 1, 1)
    TextButton.TextSize = 15
    TextButton.Font = Enum.Font.GothamBold
    TextButton.Text = "Drop cargo"
    TextButton.Selectable = false
    TextButton.Parent = u177
    local UICorner_2 = Instance.new("UICorner")
    UICorner_2.CornerRadius = UDim.new(0, 8)
    UICorner_2.Parent = TextButton

    local function visibility()
        -- Line: 399
        -- upvalues: u91 (val), Frame (val), u177 (val), TextButton (val), LocalPlayer (val)
        local v1 = u91 and u91.active()
        Frame.Visible = not v1
        u177.ScreenInsets = v1 and Enum.ScreenInsets.DeviceSafeInsets
            or Enum.ScreenInsets.None
        TextButton.Visible = v1
            and not LocalPlayer:GetAttribute("RRMenuOpen")
                and not LocalPlayer:GetAttribute("RRCityMapOpen")
    end

    TextButton.Activated:Connect(function(a1)
        -- Line: 405
        -- upvalues: u91 (val), u177 (val), TextButton (val), UserInputService (val), LocalPlayer (val)
        -- upvalues: CargoEvent (val)
        if a1
            and a1.UserInputType == Enum.UserInputType.Touch
            and u91
            and u91.active()
            and u177.Enabled
            and TextButton.Visible
            and not game:GetService("GuiService").MenuIsOpen
            and not UserInputService:GetFocusedTextBox() then
            local Character = LocalPlayer.Character

            if Character and Character:GetAttribute("RRCargo") ~= nil then
                CargoEvent:FireServer("drop")
                Character:SetAttribute("RRCargo", nil)
            end
        end
    end)

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(visibility)
    ;(LocalPlayer:GetAttributeChangedSignal("RRMenuOpen")):Connect(visibility)
    ;(LocalPlayer:GetAttributeChangedSignal("RRCityMapOpen")):Connect(visibility)
    visibility()
end

CargoEvent.OnClientEvent:Connect(function(a1, a2) -- Line: 415; upvalues: Roles (val)
    if a1 == "tip" and typeof(a2) == "string" then
        Roles.tip(a2)
    end
end)