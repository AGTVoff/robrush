-- Instance: ReplicatedFirst.RobRushLoading
-- Class: LocalScript
-- Script path: game:GetService("ReplicatedFirst").RobRushLoading
-- Decompile time: 8.10 ms

local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u26 = {sands = "rbxassetid://81715257386566", city = "rbxassetid://86270385103029"}
local u39 = if game.PlaceId == 106029229464386 then
    "sands"
else
    if workspace:GetAttribute("RRPlace") == "sands" then
        "sands"
    else
        if not workspace:FindFirstChild("LS_Homes") then "city" else "sands"
local u41 = {city = "LOOTY BAY", sands = "LOOTY SANDS"}
local u46 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic)
local u51 = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)

local function layoutStatus(a1, a2) -- Line: 23; upvalues: u46 (val), u51 (val)
    local Ring = a1.Ring
    local Text = a1.Text

    if a2 == "sands" then
        Ring.Position = UDim2.new(0, 48, 1, -44)
        Ring.Size = UDim2.fromOffset(26, 26)
        Text.Position = UDim2.new(0, 90, 1, -42)
        Text.Size = UDim2.new(1, -140, 0, 30)
        Text.FontFace = u46
        Text.TextSize = 20

        return
    end

    local AbsoluteSize = a1.AbsoluteSize
    local v1 = math.clamp(math.round(AbsoluteSize.X * 0.025), 16, 48)
    local v2 = math.clamp(math.round(AbsoluteSize.Y * 0.047), 24, 48)
    local v3 = math.clamp(math.round((math.min(AbsoluteSize.X, AbsoluteSize.Y)) * 0.035), 18, 30)
    local v4 = math.clamp(math.round(v3 * 0.5), 10, 15)
    local v5 = v1 + v3 + v4
    v4 = math.clamp(math.round((math.min(AbsoluteSize.Y * 0.045, (AbsoluteSize.X - v5 - v1) / 18))), 13, 30)
    local v6 = math.ceil(v4 * 1.4)
    Ring.Position = UDim2.new(0, v1, 1, -v2)
    Ring.Size = UDim2.fromOffset(v3, v3)
    Text.Position = UDim2.new(0, v5, 1, -v2 + math.round((v6 - v3) * 0.5))
    Text.Size = UDim2.new(1, -v5 - v1, 0, v6)
    Text.FontFace = u51
    Text.TextSize = v4
end

local function build() -- Line: 52; upvalues: u39 (val), u26 (val), u46 (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RobRushLoading"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 1000
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    local Frame = Instance.new("Frame")
    Frame.Name = "All"
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "SandsBackdrop"
    Frame_2.BorderSizePixel = 0
    Frame_2.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame_2.Size = UDim2.fromScale(1, 1)
    Frame_2.Visible = u39 == "sands"
    Frame_2.Parent = Frame
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = 82
    UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(43, 70, 80)),
        ColorSequenceKeypoint.new(0.56, Color3.fromRGB(161, 130, 92)),
        (ColorSequenceKeypoint.new(1, Color3.fromRGB(54, 46, 44))),
    })
    UIGradient.Parent = Frame_2
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "Art"
    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = u26[u39]
    ImageLabel.ScaleType = Enum.ScaleType.Crop
    ImageLabel.Parent = Frame
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Location"
    TextLabel.BackgroundTransparency = 1
    TextLabel.AnchorPoint = Vector2.new(0, 1)
    TextLabel.Position = UDim2.new(0, 44, 1, -88)
    TextLabel.Size = UDim2.new(1, -88, 0, 58)
    TextLabel.ZIndex = 3
    TextLabel.FontFace = u46
    TextLabel.TextSize = 39
    TextLabel.TextColor3 = Color3.fromRGB(245, 243, 225)
    TextLabel.TextStrokeTransparency = 0.5
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Text = "Looty Sands"
    TextLabel.Visible = u39 == "sands"
    TextLabel.Parent = Frame
    local Frame_3 = Instance.new("Frame")
    Frame_3.Name = "Shade"
    Frame_3.AnchorPoint = Vector2.new(0, 1)
    Frame_3.Position = UDim2.fromScale(0, 1)
    Frame_3.Size = UDim2.fromScale(1, 0.3)
    Frame_3.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame_3.BorderSizePixel = 0
    Frame_3.Parent = Frame
    local v1 = Instance.new("UIGradient")
    v1.Rotation = 90
    v1.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0.15))})
    v1.Parent = Frame_3
    local Frame_4 = Instance.new("Frame")
    Frame_4.Name = "Ring"
    Frame_4.AnchorPoint = Vector2.new(0, 1)
    Frame_4.BackgroundTransparency = 1
    Frame_4.Parent = Frame
    v1 = Instance.new("UICorner")
    v1.CornerRadius = UDim.new(1, 0)
    v1.Parent = Frame_4
    v1 = Instance.new("UIStroke")
    v1.Thickness = 3
    v1.Color = Color3.fromRGB(197, 251, 49)
    v1.Parent = Frame_4
    local UIGradient_2 = Instance.new("UIGradient")
    UIGradient_2.Name = "Sweep"
    UIGradient_2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), (NumberSequenceKeypoint.new(1, 1))})
    UIGradient_2.Parent = v1
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "Text"
    TextLabel_2.AnchorPoint = Vector2.new(0, 1)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_2.Text = "...LOADING GAME LOCATION"
    TextLabel_2.Parent = Frame

    return ScreenGui
end

pcall(function() -- Line: 105; upvalues: ReplicatedFirst (val)
    ReplicatedFirst:RemoveDefaultLoadingScreen()
end)

local u63 = build()
u63.Parent = LocalPlayer:WaitForChild("PlayerGui")
local v1 = TeleportService:GetArrivingTeleportGui()

if v1 then
    v1:Destroy()
end

local All = u63.All
local Text = u63.All.Text
local Sweep = u63.All.Ring.UIStroke.Sweep

RunService.RenderStepped:Connect(function(a1) -- Line: 113; upvalues: u63 (val), Sweep (val)
    if u63.Enabled then
        Sweep.Rotation = (Sweep.Rotation + a1 * 300) % 360
    end
end)

local u98 = Instance.new("NumberValue")
local u100 = u39

;(All:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
    -- Line: 119
    -- upvalues: layoutStatus (val), All (val), u100 (ref)
    layoutStatus(All, u100)
end)

layoutStatus(All, u100)

u98.Changed:Connect(function(a1) -- Line: 123; upvalues: All (val), u100 (ref), Text (val)
    local IsLoaded = All.Art.IsLoaded
    local v1 = false

    if u100 == "sands" then
        v1 = not IsLoaded
    end

    All.SandsBackdrop.Visible = v1
    All.BackgroundTransparency = if IsLoaded then 1 else if not v1 then a1 else 1
    All.SandsBackdrop.BackgroundTransparency = a1
    All.Art.ImageTransparency = a1
    All.Shade.BackgroundTransparency = a1
    All.Location.TextTransparency = a1
    All.Location.TextStrokeTransparency = 0.5 + a1 * 0.5
    All.Ring.UIStroke.Transparency = a1
    Text.TextTransparency = a1
end)

;(All.Art:GetPropertyChangedSignal("IsLoaded")):Connect(function()
    -- Line: 137
    -- upvalues: u98 (val), All (val), u100 (ref), Text (val)
    local Value = u98.Value
    local IsLoaded = All.Art.IsLoaded
    local v1 = false

    if u100 == "sands" then
        v1 = not IsLoaded
    end

    All.SandsBackdrop.Visible = v1
    All.BackgroundTransparency = if IsLoaded then 1 else if not v1 then Value else 1
    All.SandsBackdrop.BackgroundTransparency = Value
    All.Art.ImageTransparency = Value
    All.Shade.BackgroundTransparency = Value
    All.Location.TextTransparency = Value
    All.Location.TextStrokeTransparency = 0.5 + Value * 0.5
    All.Ring.UIStroke.Transparency = Value
    Text.TextTransparency = Value
end)

local IsLoaded = All.Art.IsLoaded
local v2 = false

if u100 == "sands" then
    v2 = not IsLoaded
end

All.SandsBackdrop.Visible = v2
All.BackgroundTransparency = if IsLoaded then 1 else if not v2 then 0 else 1
All.SandsBackdrop.BackgroundTransparency = 0
All.Art.ImageTransparency = 0
All.Shade.BackgroundTransparency = 0
All.Location.TextTransparency = 0
All.Location.TextStrokeTransparency = 0.5
All.Ring.UIStroke.Transparency = 0
Text.TextTransparency = 0
local u159 = nil

local function hide() -- Line: 142; upvalues: u63 (val), u159 (ref), TweenService (val), u98 (val)
    if not u63.Enabled then
        return
    end

    if u159 then
        u159:Cancel()
    end

    u159 = TweenService:Create(
        u98,
        TweenInfo.new(0.6),
        {Value = 1}
    )
    u159.Completed:Connect(function(a1) -- Line: 146; upvalues: u63 (upval)
        if a1 == Enum.PlaybackState.Completed then
            u63.Enabled = false
        end
    end)

    u159:Play()
end

local function show(a1)
    -- Line: 149
    -- upvalues: u159 (ref), Text (val), u41 (val), u100 (ref), All (val), u26 (val), layoutStatus (val), u98 (val)
    -- upvalues: u63 (val)
    if u159 then
        u159:Cancel()
    end

    Text.Text = "...TRAVELLING TO " .. (u41[a1] or "THE CITY")
    All.Art.Image = u26[a1] or "rbxassetid://86270385103029"
    All.Location.Visible = a1 == "sands"

    layoutStatus(All, a1)

    u98.Value = 0
    local IsLoaded = All.Art.IsLoaded
    local v1 = false

    if a1 == "sands" then
        v1 = not IsLoaded
    end

    All.SandsBackdrop.Visible = v1
    All.BackgroundTransparency = if IsLoaded then 1 else if not v1 then 0 else 1
    All.SandsBackdrop.BackgroundTransparency = 0
    All.Art.ImageTransparency = 0
    All.Shade.BackgroundTransparency = 0
    All.Location.TextTransparency = 0
    All.Location.TextStrokeTransparency = 0.5
    All.Ring.UIStroke.Transparency = 0
    Text.TextTransparency = 0
    u63.Enabled = true
end

local ContentProvider = game:GetService("ContentProvider")

local function heading() -- Line: 169; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("RRHeadingHome") or LocalPlayer:GetAttribute("RRTravelling")
end

local function partsAround(a1) -- Line: 171
    local v1 = {}
    local Position = a1.Position

    for i, j in workspace:GetPartBoundsInRadius(Position, 110) do
        if j:IsA("MeshPart") or j:FindFirstChildWhichIsA("Decal") then
            table.insert(v1, j)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 176; upvalues: Position (val)
            return (a1.Position - Position).Magnitude < (a2.Position - Position).Magnitude
        end
    )

    return v1
end

task.spawn(function()
    -- Line: 179
    -- upvalues: LocalPlayer (val), partsAround (val), ContentProvider (val), Text (val), hide (val)
    local success, err = pcall(function()
        -- Line: 180
        -- upvalues: LocalPlayer (upval), partsAround (upval), ContentProvider (upval), Text (upval)
        local Character
        local v1 = os.clock()

        if not game:IsLoaded() then
            game.Loaded:Wait()
        end

        local v2 = nil

        while true do
            if not (os.clock() - v1 < 45) then
                break
            end

            Character = LocalPlayer.Character
            v2 = Character and Character:FindFirstChild("HumanoidRootPart")

            if LocalPlayer:GetAttribute("RRDataReady") and v2 then
                break
            end

            task.wait(0.2)
        end

        if v2 then
            local Attribute = LocalPlayer:GetAttribute("RRHeadingHome")
                or LocalPlayer:GetAttribute("RRTravelling")

            if not Attribute then
                local Attribute_2, Magnitude, MeshId, Parent
                local u68 = {}
                local v3 = -1
                local v4 = 0
                local v5 = os.clock()

                while true do
                    if not (os.clock() - v5 < 6) or not (v4 < 2) or not v2.Parent then
                        break
                    end

                    u68 = partsAround(v2)
                    v4 = not (#u68 ~= v3) and #u68 > 0 and v4 + 1 or 0
                    v3 = #u68

                    task.wait(0.35)
                end

                local Position = v2.Position
                local u288 = {}
                local u323 = {}

                for i, j in game:GetService("MaterialService"):GetDescendants() do
                    if j:IsA("MaterialVariant") then
                        table.insert(u288, j)
                    end
                end

                v4 = (game:GetService("Lighting")):FindFirstChildOfClass("Sky")

                if v4 then
                    table.insert(u288, v4)
                end

                local v6 = {}
                local v7 = {}

                for k, n in workspace:GetDescendants() do
                    if n:IsA("SurfaceAppearance") then
                        Parent = n.Parent

                        if Parent and Parent:IsA("BasePart") then
                            Magnitude = Parent.Size.Magnitude
                            MeshId = Parent:IsA("MeshPart") and Parent.MeshId or Parent

                            if not (Magnitude > 250) then
                                v1 = (Parent.Position - Position).Magnitude - Magnitude

                                if v1 < 420 then
                                    table.insert(
                                        v6,
                                        {n, v1, MeshId}
                                    )
                                end
                            elseif not v7[MeshId] then
                                v7[MeshId] = true
                                table.insert(u288, n)
                            end
                        end
                    end
                end

                table.sort(
                    v6,
                    function(a1, a2) -- Line: 231
                        return a1[2] < a2[2]
                    end
                )

                for m, i5 in v6 do
                    if #u323 >= 150 then
                        break
                    end

                    if not v7[i5[3]] then
                        v7[i5[3]] = true
                        table.insert(u323, i5[1])
                    end
                end

                local TouchEnabled = game:GetService("UserInputService").TouchEnabled

                if TouchEnabled and #u68 > 220 then
                    u68 = table.move(
                        u68,
                        1,
                        220,
                        1,
                        {}
                    )
                end

                local v8 = #u288 + #u323 + #u68
                local u199 = 0
                local u258 = false
                local u259 = false

                if v8 == 0 then
                    return
                end

                local function fetch(a1, a2) -- Line: 240; upvalues: u199 (ref), ContentProvider (upval)
                    local v1 = #a1

                    for i = 1, v1, a2 do
                        local u14 = math.min(i + a2 - 1, #a1)
                        local u15 = u199
                        local u16 = 0

                        pcall(function()
                            -- Line: 244
                            -- upvalues: ContentProvider (upval), a1 (val), i (val), u14 (val), u16 (ref), u199 (upval)
                            -- upvalues: u15 (val)
                            ContentProvider:PreloadAsync(
                                table.move(
                                    a1,
                                    i,
                                    u14,
                                    1,
                                    {}
                                ),
                                function()
                                    -- Line: 246
                                    -- upvalues: u16 (upval), u14 (upval), i (upval), u199 (upval), u15 (upval)
                                    u16 = math.min(u16 + 0.3, u14 - i + 1)
                                    u199 = u15 + u16
                                end
                            )
                        end)

                        u199 = u15 + (u14 - i + 1)
                    end
                end

                task.spawn(function()
                    -- Line: 254
                    -- upvalues: fetch (val), u288 (val), u259 (ref), u323 (val), u68 (ref), u258 (ref)
                    fetch(u288, 4)

                    u259 = true
                    fetch(u323, 8)
                    fetch(u68, (math.max(math.ceil(#u68 / 14), 8)))

                    u258 = true
                end)

                v5 = os.clock()
                local v9 = if not TouchEnabled then 40 else 55

                while not u258 do
                    Attribute_2 = LocalPlayer:GetAttribute("RRHeadingHome")
                        or LocalPlayer:GetAttribute("RRTravelling")

                    if Attribute_2 then
                        break
                    end

                    v7 = os.clock() - v5

                    if v9 < v7 and (u259 or v9 + 20 < v7) then
                        break
                    end

                    Text.Text = ("...LOADING GAME LOCATION  %d%%"):format((math.clamp(math.floor(u199 / v8 * 100), 0, 99)))
                    task.wait(0.2)
                end
            end
        end
    end)

    if not success then
        warn("[Loading] " .. tostring(err))
    end

    task.wait(0.4)

    local Attribute = LocalPlayer:GetAttribute("RRHeadingHome") or LocalPlayer:GetAttribute("RRTravelling")

    if not Attribute then
        hide()
    end
end)

;(LocalPlayer:GetAttributeChangedSignal("RRHeadingHome")):Connect(function()
    -- Line: 276
    -- upvalues: LocalPlayer (val), show (val), hide (val)
    if not LocalPlayer:GetAttribute("RRHeadingHome") then
        if not LocalPlayer:GetAttribute("RRTravelling") then
            hide()
        end

        return
    end

    if LocalPlayer:GetAttribute("RRTravelling") then
        return
    end

    show("sands")
end)

if LocalPlayer:GetAttribute("RRHeadingHome") then
    if not LocalPlayer:GetAttribute("RRHeadingHome") then
        if not LocalPlayer:GetAttribute("RRTravelling") then
            hide()
        end
    elseif not LocalPlayer:GetAttribute("RRTravelling") then
        show("sands")
    end
end

;(LocalPlayer:GetAttributeChangedSignal("RRTravelling")):Connect(function()
    -- Line: 287
    -- upvalues: LocalPlayer (val), show (val), u63 (val), TeleportService (val), hide (val)
    local Attribute = LocalPlayer:GetAttribute("RRTravelling")

    if not Attribute then
        hide()
        return
    end

    show(Attribute)

    local u11 = u63:Clone()
    u11.All.BackgroundTransparency = 0
    u11.All.SandsBackdrop.Visible = Attribute == "sands"

    pcall(function() -- Line: 294; upvalues: TeleportService (upval), u11 (val)
        TeleportService:SetTeleportGui(u11)
    end)
end)