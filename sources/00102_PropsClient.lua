-- Instance: Players.NebulaHub_041.PlayerScripts.PropsClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.PropsClient
-- Decompile time: 5.96 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Rig = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Rig"))
local u34 = CFrame.new(0, 0.42, 0.16)
local Folder = Instance.new("Folder")
Folder.Name = "RRProps"
Folder.Parent = workspace.CurrentCamera

local function piece(a1, a2, a3, a4) -- Line: 18
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false

    for i, j in a2 do
        Part[i] = j
    end

    Part.Parent = a1
    table.insert(
        a4,
        {part = Part, cf = a3}
    )

    return Part
end

CFrame.Angles(0, 0, 0)

local Props = (ReplicatedStorage:WaitForChild("RobRushCharacter")):FindFirstChild("Props")

local function realProp(a1, a2) -- Line: 32; upvalues: Props (ref), ReplicatedStorage (val)
    local v1
    Props = Props or ReplicatedStorage.RobRushCharacter:FindFirstChild("Props")
    local v2 = Props and Props:FindFirstChild(a1)

    if not v2 then
        return nil
    end

    local Model = Instance.new("Model")
    Model.Name = a1
    local v3 = {}
    local Pivot = v2:IsA("Model") and v2:GetPivot()
        or v2:IsA("BasePart") and v2.CFrame or CFrame.identity
    local v4 = v2:IsA("BasePart") and {v2} or v2:GetDescendants()
    local v5 = nil
    local v6 = nil

    for i, j in v4, v5, v6 do
        if j:IsA("BasePart") then
            v1 = j:Clone()

            for k, n in v1:GetChildren() do
                if not n:IsA("SurfaceAppearance") and not n:IsA("SpecialMesh") then
                    n:Destroy()
                end
            end

            v1.Anchored = true
            v1.CanCollide = false
            v1.CanQuery = false
            v1.CanTouch = false
            v1.CastShadow = false
            v1.Parent = Model

            table.insert(
                v3,
                {part = v1, cf = a2 * Pivot:ToObjectSpace(j.CFrame)}
            )
        end
    end

    if #v3 ~= 0 then
        return Model, v3
    end

    Model:Destroy()

    return nil
end

local function makeBag() -- Line: 52; upvalues: realProp (val), Props (ref), piece (val)
    local v1, v2 = realProp("RobRush_Bag", Props and Props:GetAttribute("BagOffset") or (CFrame.new(-0.01, 0.06, -0.04)) * CFrame.Angles(0, 3.141592653589793, 0))

    if v1 then
        return v1, v2, true
    end

    local Model = Instance.new("Model")
    Model.Name = "Duffel"
    v1 = {}
    local v3 = Color3.fromRGB(46, 50, 44)
    local v4 = Color3.fromRGB(30, 32, 30)
    local v5 = Color3.fromRGB(92, 94, 90)

    piece(
        Model,
        {
            Size = Vector3.new(2.25, 1, 1),
            Shape = Enum.PartType.Cylinder,
            Color = v3,
            Material = Enum.Material.Fabric,
        },
        CFrame.identity,
        v1
    )

    piece(
        Model,
        {
            Size = Vector3.new(0.10000000149011612, 1.0399999618530273, 1.0399999618530273),
            Shape = Enum.PartType.Cylinder,
            Color = v4,
            Material = Enum.Material.Fabric,
        },
        CFrame.new(1.1, 0, 0),
        v1
    )

    piece(
        Model,
        {
            Size = Vector3.new(0.10000000149011612, 1.0399999618530273, 1.0399999618530273),
            Shape = Enum.PartType.Cylinder,
            Color = v4,
            Material = Enum.Material.Fabric,
        },
        CFrame.new(-1.1, 0, 0),
        v1
    )

    piece(
        Model,
        {
            Size = Vector3.new(1.899999976158142, 0.05000000074505806, 0.10000000149011612),
            Color = v5,
            Material = Enum.Material.Metal,
        },
        CFrame.new(0, 0.5, 0),
        v1
    )

    piece(
        Model,
        {
            Size = Vector3.new(0.8999999761581421, 0.5, 0.10000000149011612),
            Color = v4,
            Material = Enum.Material.Fabric,
        },
        CFrame.new(0, -0.05, 0.5),
        v1
    )

    piece(
        Model,
        {
            Size = Vector3.new(0.11999999731779099, 0.05000000074505806, 1),
            Color = v4,
            Material = Enum.Material.Fabric,
        },
        CFrame.new(0.55, 0.52, 0),
        v1
    )

    piece(
        Model,
        {
            Size = Vector3.new(0.11999999731779099, 0.05000000074505806, 1),
            Color = v4,
            Material = Enum.Material.Fabric,
        },
        CFrame.new(-0.55, 0.52, 0),
        v1
    )

    return Model, v1
end

local function makeHammer() -- Line: 68; upvalues: realProp (val), Props (ref), piece (val)
    local v1, v2 = realProp("RobRush_Hammer", Props and Props:GetAttribute("HammerOffset") or (CFrame.Angles(0, 1.5707963267948966, 0)) * CFrame.new(0.44, 0, 0) * CFrame.Angles(0, 3.141592653589793, 0))

    if v1 then
        return v1, v2
    end

    local Model = Instance.new("Model")
    Model.Name = "Hammer"
    v1 = {}

    piece(
        Model,
        {
            Size = Vector3.new(0.14000000059604645, 0.14000000059604645, 1.25),
            Color = Color3.fromRGB(122, 84, 48),
            Material = Enum.Material.Wood,
        },
        CFrame.new(0, 0, -0.42),
        v1
    )

    piece(
        Model,
        {
            Size = Vector3.new(0.30000001192092896, 0.6200000047683716, 0.30000001192092896),
            Color = Color3.fromRGB(70, 72, 78),
            Material = Enum.Material.Metal,
        },
        CFrame.new(0, 0, -1.02),
        v1
    )

    return Model, v1
end

local u58 = {}

local function dropBag(a1) -- Line: 82; upvalues: u58 (val)
    local v1 = u58[a1]

    if v1 then
        v1.model:Destroy()

        u58[a1] = nil
    end
end

local function wantsBag(a1) -- Line: 86; upvalues: Players (val)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(a1)

    if not PlayerFromCharacter then
        return false
    end

    if PlayerFromCharacter:GetAttribute("RRRole") ~= "Criminal" and not a1:GetAttribute("RRMaskUp") then
        return false
    end

    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local v1 = false

    if Humanoid ~= nil then
        v1 = Humanoid.SeatPart == nil
    end

    return v1
end

local function bagFor(a1) -- Line: 92; upvalues: u58 (val), makeBag (val), Folder (val), u34 (val)
    local v1 = u58[a1]

    if v1 then
        return v1
    end

    local v2 = a1:FindFirstChild("RootPart")
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")
    local bag_jnt = v2 and v2:FindFirstChild("bag_jnt", true)

    if bag_jnt and HumanoidRootPart then
        local v3, v4, v5 = makeBag()
        v3.Parent = Folder
        local CFrame_2 = bag_jnt.CFrame
        local Parent = bag_jnt.Parent

        while Parent do
            if not Parent:IsA("Bone") then
                break
            end

            CFrame_2 = Parent.CFrame * CFrame_2
            Parent = Parent.Parent
        end

        v2 = CFrame_2.Rotation:Inverse()

        if v5 then
            v2 = u34:Inverse()
        end

        v1 = {model = v3, list = v4, bone = bag_jnt, fix = v2}
        u58[a1] = v1

        return v1
    end

    return nil
end

local u62 = {}

local function swing(a1) -- Line: 114; upvalues: u62 (val), makeHammer (val), Folder (val), ReplicatedStorage (val)
    if typeof(a1) == "Instance" and a1:IsA("Model") then
        local v1 = u62[a1]

        if v1 then
            v1.model:Destroy()
        end

        local v2, v3 = makeHammer()
        v2.Parent = Folder
        v1 = os.clock()
        u62[a1] = {model = v2, list = v3, from = v1 + 0.12, till = v1 + 0.8}

        task.delay(
            0.4,
            function() -- Line: 123; upvalues: a1 (val), ReplicatedStorage (upval)
                local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

                if not HumanoidRootPart then
                    return
                end

                local success, err = pcall(function() -- Line: 126; upvalues: ReplicatedStorage (upval)
                    return require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Sfx"))
                end)

                if success and err then
                    err.at("melee_metal", HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 2.2 + Vector3.new(0, 1, 0), 1)
                end
            end
        )
    end
end

task.spawn(function() -- Line: 130; upvalues: ReplicatedStorage (val), swing (val)
    local CharacterEvent = (ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("CharacterEvent", 30)

    if CharacterEvent then
        CharacterEvent.OnClientEvent:Connect(function(a1, a2) -- Line: 132; upvalues: swing (upval)
            if a1 == "smash" then
                swing(a2)
            end
        end)
    end
end)

local u67 = 0
local u68 = nil

RunService:BindToRenderStep(
    "RRProps",
    Enum.RenderPriority.Character.Value + 6,
    function(a1)
        -- Line: 137
        -- upvalues: u67 (ref), CollectionService (val), Rig (val), wantsBag (val), bagFor (val), u58 (val), Props (ref)
        -- upvalues: u68 (ref), u34 (val), u62 (val)
        local Parent, RightHand, v1, v2, v3, v4, v5, v6, v7
        u67 = u67 + a1

        if u67 > 0.5 then
            local v8
            u67 = 0

            for i, j in CollectionService:GetTagged(Rig.TAG) do
                if not j.Parent then
                    if u58[j] then
                        v8 = u58[j]

                        if v8 then
                            v8.model:Destroy()

                            u58[j] = nil
                        end
                    end
                elseif wantsBag(j) then
                    bagFor(j)
                elseif u58[j] then
                    v8 = u58[j]

                    if v8 then
                        v8.model:Destroy()

                        u58[j] = nil
                    end
                end
            end

            for k in u58 do
                if not k.Parent then
                    v8 = u58[k]

                    if v8 then
                        v8.model:Destroy()

                        u58[k] = nil
                    end
                end
            end
        end

        local Attribute = Props and Props:GetAttribute("BagOffset")

        if Attribute ~= u68 then
            u68 = Attribute

            for n in u58 do
                v6 = u58[n]

                if v6 then
                    v6.model:Destroy()

                    u58[n] = nil
                end
            end
        end

        local v9 = nil
        local v10 = nil

        for m, i5 in u58, v9, v10 do
            if i5.bone.Parent then
                v1 = i5.bone.TransformedWorldCFrame * i5.fix * u34
                v6 = if m:GetAttribute("RRState") ~= "Hidden" then 0 else 1

                for i6, i7 in i5.list do
                    i7.part.CFrame = v1 * i7.cf

                    if i7.part.LocalTransparencyModifier ~= v6 then
                        i7.part.LocalTransparencyModifier = v6
                    end
                end
            end
        end

        local v11 = os.clock()
        v10 = nil
        local v12 = nil

        for i8, i9 in u62, v10, v12 do
            Parent = i8.Parent and Rig.grip(i8)

            if i9.till < v11 then
                i9.model:Destroy()

                u62[i8] = nil
            elseif Parent then
                RightHand = i8:FindFirstChild("RightHand")
                v2 = RightHand
                    and (CFrame.new(Parent.Position)) * RightHand.CFrame.Rotation
                    or Parent
                v7 = i9.from <= v11
                v3 = nil
                v4 = nil

                for i10, i11 in i9.list, v3, v4 do
                    i11.part.CFrame = v2 * i11.cf
                    v5 = if not v7 then 1 else 0
                    i11.part.LocalTransparencyModifier = v5
                end
            else
                i9.model:Destroy()

                u62[i8] = nil
            end
        end
    end
)