-- Instance: Players.NebulaHub_041.PlayerScripts.PartyMarksClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.PartyMarksClient
-- Decompile time: 19.17 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local RobRushPartyMarks = ReplicatedStorage:WaitForChild("RobRushPartyMarks")
local u27 = RunService:IsStudio()
local u28 = {}
local v1 = Color3.fromRGB(227, 117, 255)
local v2 = Color3.fromRGB(255, 150, 53)
u28[1] = v1
u28[2] = v2
u28[3] = Color3.fromRGB(117, 255, 218)
local u48 = Color3.fromRGB(197, 251, 49)
local u53 = Color3.fromRGB(237, 233, 228)
local u58 = Color3.fromRGB(23, 21, 20)
local A = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local success, err = pcall(function() -- Line: 48; upvalues: ReplicatedStorage (val)
    return require(ReplicatedStorage:WaitForChild("RobRushUI", 10))
end)

if success and type(err) == "table" and err.fonts and err.fonts.A then
    A = err.fonts.A
end

local function smooth(a1) -- Line: 51
    return a1 * a1 * (3 - 2 * a1)
end

local function new(a1, a2, a3) -- Line: 52
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function inParty() -- Line: 58; upvalues: LocalPlayer (val)
    return (LocalPlayer:GetAttribute("RRParty") or "") ~= ""
end

local function slotColor(a1) -- Line: 59; upvalues: u28 (val)
    return u28[not (type(a1) ~= "number") and a1 or 1] or u28[1]
end

local u81 = {m = {}, c = {}}
local u84 = 0
local u85 = {}

local function findModels() -- Line: 64; upvalues: u85 (val)
    local Attribute, v1
    table.clear(u85)

    local v2 = {"Cars", "RRHelicopters"}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        v1 = workspace:FindFirstChild(j)

        if v1 then
            for k, n in v1:GetChildren() do
                Attribute = n:GetAttribute("RRMarkId")

                if Attribute then
                    u85[Attribute] = n
                end
            end
        end
    end
end

local RRPartyPeers = script.Parent:FindFirstChild("RRPartyPeers")

if not RRPartyPeers then
    RRPartyPeers = Instance.new("Folder")
    RRPartyPeers.Name = "RRPartyPeers"
    RRPartyPeers.Parent = script.Parent
end

local u100 = {}
local u101 = {}

local function sync()
    -- Line: 86
    -- upvalues: LocalPlayer (val), u81 (ref), RRPartyPeers (ref), u100 (val), u48 (val), u28 (val), u101 (val)
    local Attribute, Name, sl, v1, v2, v3, v4
    local v5 = (LocalPlayer:GetAttribute("RRParty") or "") ~= ""
    local v6 = tostring(LocalPlayer.UserId)
    local v7 = u81.m[v6]
    local v = v7 and v7.v
    v7 = {}
    local v8 = nil
    local v9 = nil

    for i2, j in u81.m, v8, v9 do
        if i2 ~= v6 then
            if j.v or j.s == 4 or j.s == 5 then
                v7[i2] = true
            end

            v4 = RRPartyPeers:FindFirstChild(i2)

            if v4 then
                v1 = if j.s ~= 1 then nil else "+"

                if v4:GetAttribute("Glyph") ~= v1 then
                    v4:SetAttribute("Glyph", v1)
                end
            end
        end
    end

    for k, n2 in RRPartyPeers:GetChildren() do
        Name = n2.Name

        if tonumber(Name) and Name ~= v6 and not u81.m[Name] then
            v7[Name] = true
        end
    end

    for m2 in u100 do
        if not v7[m2] then
            RRPartyPeers:SetAttribute("Hide" .. m2, nil)

            u100[m2] = nil
        end
    end

    v8 = nil
    v9 = nil

    for i5 in v7, v8, v9 do
        if not u100[i5] then
            RRPartyPeers:SetAttribute("Hide" .. i5, true)

            u100[i5] = true
        end

        v6 = RRPartyPeers:FindFirstChild(i5)

        if v6 then
            v6:Destroy()
        end
    end

    v7 = {}
    v8 = nil
    v9 = nil

    for i6, i7 in u81.c, v8, v9 do
        if typeof(i7.p) == "Vector3" and i7.i ~= nil and i7.i ~= v then
            v4 = i7.o == LocalPlayer.UserId
            v1 = u81.m[tostring(i7.o)]
            v2 = u48

            if not v4 then
                if not v4 then
                    sl = v1 and v1.sl
                    v2 = u28[not (type(sl) ~= "number") and sl or 1] or u28[1]
                end
            elseif v5 then
                Attribute = LocalPlayer:GetAttribute("RRPartySlot")
                v2 = u28[not (type(Attribute) ~= "number") and Attribute or 1] or u28[1]
            elseif not v4 then
                sl = v1 and v1.sl
                v2 = u28[not (type(sl) ~= "number") and sl or 1] or u28[1]
            end

            v3 = u101[i7.i]

            if v3 then
                v3.Value = i7.p

                if v3:GetAttribute("Color") ~= v2 then
                    v3:SetAttribute("Color", v2)
                end
            else
                v3 = Instance.new("Vector3Value")
                v3.Name = "car_" .. tostring(i7.i)

                v3:SetAttribute("Shape", "car")
                v3:SetAttribute("Color", v2)
                v3:SetAttribute("DisplayName", if not v4 then (v1 and v1.n or "Party") .. "'s vehicle" else "Your vehicle")

                v3.Value = i7.p
                v3.Parent = RRPartyPeers
                u101[i7.i] = v3
            end

            v7[i7.i] = true
        end
    end

    for i8, i9 in u101 do
        if not v7[i8] then
            i9:Destroy()

            u101[i8] = nil
        end
    end
end

RobRushPartyMarks.OnClientEvent:Connect(function(a1)
    -- Line: 152
    -- upvalues: u81 (ref), u84 (ref), findModels (val), sync (val)
    if type(a1) == "table" and type(a1.m) == "table" and type(a1.c) == "table" then
        local v1 = os.clock()
        u81 = a1
        u84 = v1

        findModels()
        sync()
    end
end)

;(LocalPlayer:GetAttributeChangedSignal("RRParty")):Connect(sync)
;(LocalPlayer:GetAttributeChangedSignal("RRPartySlot")):Connect(sync)

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local u142 = Instance.new("ScreenGui")

for i, j in {Name = "RRPartyMarks", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 2} do
    u142[i] = j
end

u142.Parent = PlayerGui

local function arrowDown(a1, a2, a3, a4) -- Line: 164
    local Frame
    local v1 = {
        Name = "Arrow",
        BackgroundTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(a2, a3),
    }
    local v2 = Instance.new("Frame")
    local v3 = nil

    for i, j in v1, nil, v3 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = a3 - 1
    local v4, v5, v6 = a4, a3, a2

    for k = 0, v1 do
        v3 = {
            BorderSizePixel = 0,
            BackgroundColor3 = v4,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, k),
            Size = UDim2.fromOffset(v6 * (1 - k / v5), 1.5),
        }
        Frame = Instance.new("Frame")

        for n, m in v3 do
            Frame[n] = m
        end

        Frame.Parent = v2
    end

    return v2
end

local u156 = {}

local function overlayFor(a1)
    -- Line: 173
    -- upvalues: u156 (val), u142 (val), u58 (val), A (ref), u53 (val), arrowDown (val)
    local v1 = u156[a1]

    if v1 then
        return v1
    end

    local v2 = {
        BackgroundTransparency = 1,
        Visible = false,
        Name = "Member_" .. a1,
        Size = UDim2.fromOffset(0, 0),
    }
    local v3 = Instance.new("Frame")

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = u142
    v2 = Instance.new("UIScale")

    for k, n in {} do
        v2[k] = n
    end

    v2.Parent = v3
    local v4 = {
        Name = "Content",
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 32),
    }
    local v5 = Instance.new("Frame")

    for m, i5 in v4 do
        v5[m] = i5
    end

    v5.Parent = v3
    v4 = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 4),
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local UIListLayout = Instance.new("UIListLayout")

    for i6, i7 in v4 do
        UIListLayout[i6] = i7
    end

    UIListLayout.Parent = v5
    local v6 = {
        Name = "PartyIndicator",
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromOffset(18, 18),
    }
    v4 = Instance.new("Frame")

    for i8, i9 in v6 do
        v4[i8] = i9
    end

    v4.Parent = v5
    v6 = {CornerRadius = UDim.new(1, 0)}
    local UICorner = Instance.new("UICorner")

    for i10, i11 in v6 do
        UICorner[i10] = i11
    end

    UICorner.Parent = v4
    v6 = Instance.new("UIStroke")

    for i12, i13 in {Thickness = 2, Color = u58} do
        v6[i12] = i13
    end

    v6.Parent = v4
    local v7 = {
        Name = "Nickname",
        BackgroundTransparency = 1,
        TextSize = 18,
        TextStrokeTransparency = 0.4,
        Text = "",
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 22),
        FontFace = A,
        TextColor3 = u53,
        TextStrokeColor3 = u58,
    }
    local v8 = Instance.new("TextLabel")

    for i14, i15 in v7 do
        v8[i14] = i15
    end

    v8.Parent = v5
    v1 = {
        near = false,
        alpha = 1,
        root = v3,
        scale = v2,
        content = v5,
        dot = v4,
        rim = v6,
        name = v8,
        arrow = arrowDown(v3, 18, 11, u53),
    }
    u156[a1] = v1

    return v1
end

local function place(a1, a2) -- Line: 191
    local v1, v2

    if a1.state == a2 then
        return
    end

    a1.state = a2
    local content = a1.content
    local arrow = a1.arrow
    arrow.Visible = a2 ~= "show"

    if a2 == "show" then
        v1 = Vector2.new(0.5, 0.5)
        v2 = UDim2.fromOffset(0, -16)
        content.AnchorPoint = v1
        content.Position = v2

        return
    end

    if a2 == "left" then
        v1 = Vector2.new(0, 0.5)
        v2 = UDim2.fromOffset(36, 0)
        content.AnchorPoint = v1
        content.Position = v2
        arrow.Position = (UDim2.fromOffset(16, 0))
        arrow.Rotation = 90

        return
    end

    if a2 == "right" then
        v1 = Vector2.new(1, 0.5)
        v2 = UDim2.fromOffset(-36, 0)
        content.AnchorPoint = v1
        content.Position = v2
        arrow.Position = (UDim2.fromOffset(-16, 0))
        arrow.Rotation = -90

        return
    end

    if a2 == "up" then
        v1 = Vector2.new(0.5, 0)
        v2 = UDim2.fromOffset(0, 36)
        content.AnchorPoint = v1
        content.Position = v2
        arrow.Position = (UDim2.fromOffset(0, 16))
        arrow.Rotation = 180

        return
    end

    v1 = Vector2.new(0.5, 1)
    v2 = UDim2.fromOffset(0, -36)
    content.AnchorPoint = v1
    content.Position = v2
    arrow.Position = (UDim2.fromOffset(0, -16))
    arrow.Rotation = 0
end

local function bodyOf(a1) -- Line: 212; upvalues: Players (val), u27 (val)
    local PlayerByUserId = Players:GetPlayerByUserId(a1)

    if PlayerByUserId then
        return PlayerByUserId.Character
    end

    if u27 then
        return workspace:FindFirstChild("RRPartyDummy_" .. a1)
    end

    return nil
end

local u165 = nil
local u166 = 0

local function aimedBody(a1, a2) -- Line: 219; upvalues: u166 (ref), u165 (ref)
    if os.clock() - u166 < 0.1 then
        return u165
    end

    u166 = os.clock()
    local v1 = RaycastParams.new()
    v1.FilterType = Enum.RaycastFilterType.Exclude
    v1.FilterDescendantsInstances = {a2}
    local v2 = workspace:Raycast(a1.CFrame.Position, a1.CFrame.LookVector * 1000, v1)
    u165 = v2 and v2.Instance:FindFirstAncestorOfClass("Model") or nil

    return u165
end

local u168 = {}

local function updateOverlays(a1, a2, a3, a4)
    -- Line: 230
    -- upvalues: LocalPlayer (val), aimedBody (val), u81 (ref), Players (val), u27 (val), overlayFor (val), place (val)
    -- upvalues: u28 (val), u168 (val), u156 (val)
    local v1, v2
    local v3 = tostring(LocalPlayer.UserId)
    local v4 = {}

    if a1 and a3 and a4 then
        local Character, Head, HumanoidRootPart, PlayerByUserId, Position, X, Y_2, dot, near, sl, v5, v6, v7, v8, v9,
            v10, v11, v12, v13, v14, v15, v16, v17
        local ViewportSize = a1.ViewportSize
        v1 = math.max(0.5, ViewportSize.Y / 1080)
        v2 = ViewportSize / 2
        local v18 = Vector2.new(ViewportSize.X / 2 - v1 * 50, ViewportSize.Y / 2 - v1 * 50)
        local v19 = a2:GetAttribute("RRAiming") == true
        local v20 = aimedBody(a1, a2)
        local m = u81.m
        local v21 = nil
        local v22 = nil
        local v23, v24 = a3, a1

        for i, j in m, v21, v22 do
            if i ~= v3 and j.s ~= 4 and j.s ~= 5 then
                v5 = tonumber(i)
                PlayerByUserId = Players:GetPlayerByUserId(v5)
                Character = if PlayerByUserId then
                    PlayerByUserId.Character
                else
                    if not u27 then nil else workspace:FindFirstChild("RRPartyDummy_" .. v5)
                Head = Character and Character:FindFirstChild("Head")
                HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
                v7 = false

                if Head ~= nil then
                    v7 = false

                    if HumanoidRootPart ~= nil then
                        v7 = Head:IsA("BasePart") and Character:IsDescendantOf(workspace)
                    end
                end

                Position = nil
                v8 = nil

                if v7 then
                    Position = HumanoidRootPart.Position
                    v8 = Head.Position
                        + Vector3.new(0, Head.Size.Y / 2 + 0.35714285714285715, 0)
                elseif typeof(j.p) == "Vector3" then
                    Position = j.p
                    v8 = j.p + Vector3.new(0, 2.857142925262451, 0)
                end

                if v8 then
                    v4[i] = true
                    v6 = overlayFor(i)
                    v9 = (Position - v23.Position).Magnitude / 3.571428571428571
                    v10 = 20
                    v11 = 22

                    if j.v then
                        v10 = 10
                        v11 = 13
                    end

                    if v9 <= v10 then
                        v6.near = true
                    elseif v11 < v9 then
                        v6.near = false
                    end

                    v11 = v24.CFrame:PointToObjectSpace(v8)
                    v10 = v24:WorldToViewportPoint(v8)
                    X = v10.X
                    Y_2 = v10.Y
                    v10 = false

                    if v11.Z < 0 then
                        v10 = false

                        if (math.abs(X - v2.X)) <= v18.X then
                            v10 = (math.abs(Y_2 - v2.Y)) <= v18.Y
                        end
                    end

                    v14 = "show"

                    if not v10 then
                        v15 = Vector2.new(v11.X, -v11.Y)

                        if v15.Magnitude < 0.001 then
                            v15 = Vector2.new(0, 1)
                        end

                        v16 = v2
                            + v15
                                * math.min(v18.X / math.max(math.abs(v15.X), 1e-06), v18.Y / (math.max(math.abs(v15.Y), 1e-06)))
                        X = v16.X
                        Y_2 = v16.Y
                        v14 = if (math.abs(Y_2 - (v2.Y + v18.Y))) < 0.5 then
                            "down"
                        else
                            if not ((math.abs(Y_2 - (v2.Y - v18.Y))) < 0.5) then
                                if not ((math.abs(X - (v2.X - v18.X))) < 0.5) then
                                    "right"
                                else
                                    "left"
                            else
                                "up"
                    end

                    if not v10 then
                        v15 = true
                    elseif not v7 then
                        v15 = false
                    else
                        near = v6.near

                        if not near then
                            near = false

                            if v20 ~= nil then
                                near = v20 == Character
                            end
                        end

                        v15 = near
                    end

                    if not v10 then
                        v11 = 1
                    else
                        v17 = math.clamp(v9 / 18, 0, 1)
                        v11 = 1.5 + -0.5 * (v17 * v17 * (3 - 2 * v17)) or 1
                    end

                    place(v6, v14)

                    v6.scale.Scale = v1 * v11
                    v6.root.Position = UDim2.fromOffset(X, Y_2)
                    v6.name.Visible = v15

                    if v6.name.Text ~= j.n then
                        v6.name.Text = tostring(j.n or "")
                    end

                    dot = v6.dot
                    sl = j.sl
                    v16 = u28[not (type(sl) ~= "number") and sl or 1] or u28[1]
                    dot.BackgroundColor3 = v16
                    v13 = if not v10 then 1 else if not v19 then 1 else 0.5

                    if v6.alpha ~= v13 then
                        v6.alpha = v13
                        v6.dot.BackgroundTransparency = 1 - v13
                        v6.rim.Transparency = 1 - v13
                        v6.name.TextTransparency = 1 - v13
                        v6.name.TextStrokeTransparency = 1 - 0.6 * v13
                    end

                    v6.root.Visible = true

                    if v7 then
                        v12 = Head:FindFirstChild("RRNameTag")
                        v10 = v12 and v12:FindFirstChildWhichIsA("TextLabel")

                        if v10 and v10.Visible then
                            v10.Visible = false
                            u168[v10] = i
                        end
                    end

                    if u27 then
                        v6.root:SetAttribute("Dist", v9)
                        v6.root:SetAttribute("State", v14)
                        v6.root:SetAttribute("Loaded", v7)
                        v6.root:SetAttribute("Factor", v11)
                        v6.root:SetAttribute("Name", v15)
                        v6.root:SetAttribute("Alpha", v13)
                    end
                end
            end
        end
    end

    v1 = nil
    v2 = nil

    for k, n2 in u156, v1, v2 do
        if not v4[k] then
            if not a4 or not u81.m[k] then
                n2.root:Destroy()

                u156[k] = nil
            else
                n2.root.Visible = false
            end
        end
    end

    v1 = nil
    v2 = nil

    for m2, i5 in u168, v1, v2 do
        if not m2.Parent then
            u168[m2] = nil
        elseif not a4 or not u81.m[i5] then
            m2.Visible = true
            u168[m2] = nil
        end
    end
end

local function carShape(a1, a2) -- Line: 336; upvalues: u58 (val)
    local Frame_2, Frame_3, v1
    local u93 = {}

    local function bar(a1) -- Line: 338; upvalues: u93 (val), a2 (val)
        local v1 = Instance.new("Frame")

        for i, j in a1 do
            v1[i] = j
        end

        v1.Parent = a2
        table.insert(u93, v1)
    end

    if a1 == "own" then
        local Frame, v2, v3, v4, v5
        local v6 = {UDim2.fromScale(0.76, 0.36), (UDim2.fromScale(0.673, 0.231))}
        local v7 = nil
        local v8 = nil

        for i6, i7 in v6, v7, v8 do
            v5 = {{0.31, 55.6}, {0.69, -55.6}}
            v2 = nil
            v3 = nil

            for i8, i9 in v5, v2, v3 do
                v4 = {
                    BorderSizePixel = 0,
                    Name = if i6 ~= 1 then "Fill" else "Edge",
                    BackgroundColor3 = u58,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(i9[1], 0.5),
                    Size = i7,
                    Rotation = i9[2],
                    ZIndex = i6,
                }
                Frame = Instance.new("Frame")

                for i10, i11 in v4 do
                    Frame[i10] = i11
                end

                Frame.Parent = a2
                table.insert(u93, Frame)
            end
        end

        return u93
    end

    for i = 0, 13 do
        v1 = {
            Name = "Edge",
            BorderSizePixel = 0,
            ZIndex = 1,
            BackgroundColor3 = u58,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, i / 14),
            Size = UDim2.fromScale(1 - i / 14, 0.08142857142857142),
        }
        Frame_2 = Instance.new("Frame")

        for j, k in v1 do
            Frame_2[j] = k
        end

        Frame_2.Parent = a2
        table.insert(u93, Frame_2)
    end

    for n = 0, 13 do
        v1 = {
            Name = "Fill",
            BorderSizePixel = 0,
            ZIndex = 2,
            BackgroundColor3 = u58,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, n * 0.7 / 14 + 0.1),
            Size = UDim2.fromScale((1 - n / 14) * 0.7, 0.06),
        }
        Frame_3 = Instance.new("Frame")

        for m, i5 in v1 do
            Frame_3[m] = i5
        end

        Frame_3.Parent = a2
        table.insert(u93, Frame_3)
    end

    return u93
end

local u174 = {}

local function updateCars(a1, a2, a3)
    -- Line: 360
    -- upvalues: LocalPlayer (val), u81 (ref), u85 (val), u174 (val), carShape (val), u48 (val), u28 (val), u27 (val)
    local Attribute, BoundingBox, BoundingBox_2, Parent, PlayerGui, sl, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
        v12, v13, v14, v15
    local v16 = {}
    local v17 = LocalPlayer:GetAttribute("RRTutorialStep") ~= nil
    local v18 = nil
    local v19 = nil

    for i2, j in u81.c, v18, v19 do
        v3 = u85[j.i]
        Parent = v3
            and v3.Parent and (v3.PrimaryPart or v3:FindFirstChildWhichIsA("BasePart", true))

        if Parent then
            v4 = j.o == LocalPlayer.UserId
            v5 = u81.m[tostring(j.o)]
            v6 = nil

            if not v17 and not j.u and not j.x then
                if v4 then
                    v6 = "own"
                elseif v12 and v5 then
                    v6 = "party"
                end
            end

            v4 = u174[j.i]

            if v6 then
                if not v4 then
                    v8 = {
                        AlwaysOnTop = false,
                        LightInfluence = 0,
                        ResetOnSpawn = false,
                        ClipsDescendants = false,
                        Enabled = false,
                        Name = "RRVehicleMark_" .. tostring(j.i),
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        Size = UDim2.fromScale(1, 1),
                    }
                    PlayerGui = LocalPlayer.PlayerGui
                    v7 = Instance.new("BillboardGui")

                    for k, n in v8 do
                        v7[k] = n
                    end

                    v7.Parent = PlayerGui
                    v8 = {alpha = 0, shown = -1, gui = v7}
                    v10 = {Name = "Icon", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
                    v9 = Instance.new("Frame")

                    for m2, i5 in v10 do
                        v9[m2] = i5
                    end

                    v9.Parent = v7
                    v8.holder = v9
                    u174[j.i] = v8
                end

                v16[j.i] = true

                if v6 and v6 ~= v4.kind then
                    v4.kind = v6
                    v4.holder:ClearAllChildren()

                    v4.frames = carShape(v6, v4.holder)
                    v4.shown = -1
                end

                if not v4.off or v4.part ~= Parent or 1 < os.clock() - v4.offAt then
                    BoundingBox, BoundingBox_2 = v3:GetBoundingBox()
                    v4.off = Parent.CFrame:PointToObjectSpace(BoundingBox * (Vector3.new(0, BoundingBox_2.Y / 2, 0)))
                    v4.offAt = os.clock()
                    v4.part = Parent
                end

                v7 = Parent.CFrame:PointToWorldSpace(v4.off)
                v8 = v2 and (v7 - v2.Position).Magnitude / 3.571428571428571 or (1 / 0)
                v9 = if not v6 then 0 else if not (v8 <= 30) then 0 else 1

                if not (v4.alpha < v9) then
                    v4.alpha = math.max(v9, v4.alpha - 1.5 * v1)
                else
                    v4.alpha = math.min(v9, v4.alpha + 1.5 * v1)
                end

                v9 = u48

                if v4.kind ~= "own" then
                    sl = v5 and v5.sl
                    v9 = u28[not (type(sl) ~= "number") and sl or 1] or u28[1]
                elseif v12 then
                    Attribute = LocalPlayer:GetAttribute("RRPartySlot")
                    v9 = u28[not (type(Attribute) ~= "number") and Attribute or 1] or u28[1]
                end

                v10 = math.clamp((v8 - 4) / 21, 0, 1) * 0.4 + 0.5
                v11 = os.clock() % 2 / 1

                if v11 > 1 then
                    v11 = 2 - v11
                end

                v13 = 0.3 + 0.39999999999999997 * (v11 * v11 * (3 - 2 * v11))
                v14 = 0.6
                v15 = 0.4

                if v4.kind == "own" then
                    v14 = 0.82
                    v15 = 0.65
                end

                v4.gui.Adornee = Parent
                v4.gui.Size = UDim2.fromScale(v14 * 0.8 * v10 * 3.571428571428571, v15 * 0.8 * v10 * 3.571428571428571)
                v4.gui.StudsOffsetWorldSpace = v7 - Parent.Position
                    + Vector3.new(0, v13 * v10 * 3.571428571428571, 0)
                v4.gui.Enabled = 0 < v4.alpha

                if v4.frames then
                    if v4.shown ~= v4.alpha then
                        v4.shown = v4.alpha
                        v4.color = v9

                        for i6, i7 in v4.frames do
                            i7.BackgroundTransparency = 1 - v4.alpha

                            if i7.Name == "Fill" then
                                i7.BackgroundColor3 = v9
                            end
                        end
                    elseif v4.color ~= v9 then
                        v4.shown = v4.alpha
                        v4.color = v9

                        for i8, i9 in v4.frames do
                            i9.BackgroundTransparency = 1 - v4.alpha

                            if i9.Name == "Fill" then
                                i9.BackgroundColor3 = v9
                            end
                        end
                    end
                end

                if u27 then
                    v4.gui:SetAttribute("Dist", v8)
                    v4.gui:SetAttribute("Factor", v10)
                    v4.gui:SetAttribute("Alpha", v4.alpha)
                    v4.gui:SetAttribute("Bob", v13)
                    v4.gui:SetAttribute("Kind", v6 or "")
                    v4.gui:SetAttribute("Roof", v7)
                end
            elseif v4 then
                if not v4 then
                    v8 = {
                        AlwaysOnTop = false,
                        LightInfluence = 0,
                        ResetOnSpawn = false,
                        ClipsDescendants = false,
                        Enabled = false,
                        Name = "RRVehicleMark_" .. tostring(j.i),
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        Size = UDim2.fromScale(1, 1),
                    }
                    PlayerGui = LocalPlayer.PlayerGui
                    v7 = Instance.new("BillboardGui")

                    for i10, i11 in v8 do
                        v7[i10] = i11
                    end

                    v7.Parent = PlayerGui
                    v8 = {alpha = 0, shown = -1, gui = v7}
                    v10 = {Name = "Icon", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
                    v9 = Instance.new("Frame")

                    for i12, i13 in v10 do
                        v9[i12] = i13
                    end

                    v9.Parent = v7
                    v8.holder = v9
                    u174[j.i] = v8
                end

                v16[j.i] = true

                if v6 and v6 ~= v4.kind then
                    v4.kind = v6
                    v4.holder:ClearAllChildren()

                    v4.frames = carShape(v6, v4.holder)
                    v4.shown = -1
                end

                if not v4.off or v4.part ~= Parent or 1 < os.clock() - v4.offAt then
                    BoundingBox, BoundingBox_2 = v3:GetBoundingBox()
                    v4.off = Parent.CFrame:PointToObjectSpace(BoundingBox * (Vector3.new(0, BoundingBox_2.Y / 2, 0)))
                    v4.offAt = os.clock()
                    v4.part = Parent
                end

                v7 = Parent.CFrame:PointToWorldSpace(v4.off)
                v8 = v2 and (v7 - v2.Position).Magnitude / 3.571428571428571 or (1 / 0)
                v9 = if not v6 then 0 else if not (v8 <= 30) then 0 else 1

                if not (v4.alpha < v9) then
                    v4.alpha = math.max(v9, v4.alpha - 1.5 * v1)
                else
                    v4.alpha = math.min(v9, v4.alpha + 1.5 * v1)
                end

                v9 = u48

                if v4.kind ~= "own" then
                    sl = v5 and v5.sl
                    v9 = u28[not (type(sl) ~= "number") and sl or 1] or u28[1]
                elseif v12 then
                    Attribute = LocalPlayer:GetAttribute("RRPartySlot")
                    v9 = u28[not (type(Attribute) ~= "number") and Attribute or 1] or u28[1]
                end

                v10 = math.clamp((v8 - 4) / 21, 0, 1) * 0.4 + 0.5
                v11 = os.clock() % 2 / 1

                if v11 > 1 then
                    v11 = 2 - v11
                end

                v13 = 0.3 + 0.39999999999999997 * (v11 * v11 * (3 - 2 * v11))
                v14 = 0.6
                v15 = 0.4

                if v4.kind == "own" then
                    v14 = 0.82
                    v15 = 0.65
                end

                v4.gui.Adornee = Parent
                v4.gui.Size = UDim2.fromScale(v14 * 0.8 * v10 * 3.571428571428571, v15 * 0.8 * v10 * 3.571428571428571)
                v4.gui.StudsOffsetWorldSpace = v7 - Parent.Position
                    + Vector3.new(0, v13 * v10 * 3.571428571428571, 0)
                v4.gui.Enabled = 0 < v4.alpha

                if v4.frames then
                    if v4.shown ~= v4.alpha then
                        v4.shown = v4.alpha
                        v4.color = v9

                        for i14, i15 in v4.frames do
                            i15.BackgroundTransparency = 1 - v4.alpha

                            if i15.Name == "Fill" then
                                i15.BackgroundColor3 = v9
                            end
                        end
                    elseif v4.color ~= v9 then
                        v4.shown = v4.alpha
                        v4.color = v9

                        for i16, i17 in v4.frames do
                            i17.BackgroundTransparency = 1 - v4.alpha

                            if i17.Name == "Fill" then
                                i17.BackgroundColor3 = v9
                            end
                        end
                    end
                end

                if u27 then
                    v4.gui:SetAttribute("Dist", v8)
                    v4.gui:SetAttribute("Factor", v10)
                    v4.gui:SetAttribute("Alpha", v4.alpha)
                    v4.gui:SetAttribute("Bob", v13)
                    v4.gui:SetAttribute("Kind", v6 or "")
                    v4.gui:SetAttribute("Roof", v7)
                end
            end
        end
    end

    for i18, i19 in u174 do
        if not v16[i18] then
            i19.gui:Destroy()

            u174[i18] = nil
        end
    end
end

RunService.RenderStepped:Connect(function(a1)
    -- Line: 439
    -- upvalues: u81 (ref), u84 (ref), sync (val), LocalPlayer (val), GuiService (val), u142 (val), updateOverlays (val)
    -- upvalues: updateCars (val)
    local v1

    if next(u81.m) ~= nil then
        if 1.6 < os.clock() - u84 then
            u81 = {m = {}, c = {}}
            sync()
        end
    elseif next(u81.c) ~= nil and 1.6 < os.clock() - u84 then
        u81 = {m = {}, c = {}}
        sync()
    end

    local CurrentCamera = workspace.CurrentCamera
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local v2 = not GuiService.MenuIsOpen
        and not LocalPlayer:GetAttribute("RRCityMapOpen") and not LocalPlayer:GetAttribute("RRMenuOpen")
    u142.Enabled = v2

    updateOverlays(v2 and CurrentCamera or nil, Character, HumanoidRootPart, (LocalPlayer:GetAttribute("RRParty") or "") ~= "")
    updateCars(a1, HumanoidRootPart, v1)
end)