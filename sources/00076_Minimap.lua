-- Instance: Players.NebulaHub_041.PlayerScripts.CityMapClient.Minimap
-- Class: ModuleScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CityMapClient.Minimap
-- Decompile time: 8.80 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")

return function(a1, a2, a3)
    -- Line: 7
    -- upvalues: Players (val), GuiService (val), UserInputService (val), RunService (val)
    local v1, v2
    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RRCityMinimap"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 5
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = PlayerGui
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "OpenCityMap"
    TextButton.Text = ""
    TextButton.AutoButtonColor = false
    TextButton.Selectable = false
    TextButton.ClipsDescendants = true
    TextButton.BorderSizePixel = 0
    TextButton.BackgroundColor3 = a1.water
    TextButton.Parent = ScreenGui
    local UIStroke = Instance.new("UIStroke")
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Color = Color3.fromRGB(28, 36, 38)
    UIStroke.Transparency = 0.18
    UIStroke.Thickness = 1.5
    UIStroke.Parent = TextButton

    TextButton.Activated:Connect(a3)

    local function picture(a1, a2) -- Line: 37
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = a2
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.BorderSizePixel = 0
        ImageLabel.ScaleType = Enum.ScaleType.Stretch
        ImageLabel.Parent = a1

        return ImageLabel
    end

    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "Survey"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.ScaleType = Enum.ScaleType.Stretch
    ImageLabel.Parent = TextButton
    ImageLabel.Image = a1.image
    local columns = a1.tiles.columns
    local rows = a1.tiles.rows
    local u58 = {}

    for i, j in a1.tiles.images do
        v2 = "Tile" .. i
        v1 = Instance.new("ImageLabel")
        v1.Name = v2
        v1.BackgroundTransparency = 1
        v1.BorderSizePixel = 0
        v1.ScaleType = Enum.ScaleType.Stretch
        v1.Parent = ImageLabel
        v1.Visible = false
        v2 = {image = v1, asset = j, col = (i - 1) % columns, row = (i - 1) // columns}
        u58[i] = v2
    end

    local u70 = {}

    for k = 1, 4 do
        v1 = "Place" .. k
        u70[k] = (a2(TextButton, v1, "bank", 16, 2))
        u70[k].Visible = false
    end

    local u105 = a2(TextButton, "Waypoint", "waypoint", 20, 3)
    u105.Visible = false
    local u113 = a2(TextButton, "PlayerHeading", "player", 20, 4)
    u113.Position = UDim2.fromScale(0.5, 0.5)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "North"
    TextLabel.Text = "N"
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextSize = 11
    TextLabel.TextColor3 = Color3.fromRGB(252, 251, 242)
    TextLabel.BackgroundColor3 = Color3.fromRGB(25, 35, 36)
    TextLabel.BackgroundTransparency = 0.22
    TextLabel.BorderSizePixel = 0
    TextLabel.Size = UDim2.fromOffset(17, 16)
    TextLabel.Position = UDim2.fromOffset(3, 3)
    TextLabel.ZIndex = 5
    TextLabel.Parent = TextButton
    local u146 = nil
    local u147 = nil
    local zero = Vector2.zero
    local u149 = 0
    local u150 = 16
    local u151 = 0
    local u152 = 0

    local function layout()
        -- Line: 84
        -- upvalues: ScreenGui (val), GuiService (upval), UserInputService (upval), zero (ref), TextButton (val)
        -- upvalues: PlayerGui (val), u149 (ref), u151 (ref), a1 (val), u152 (ref), ImageLabel (val), u150 (ref)
        -- upvalues: u113 (val), u105 (val), u70 (val), u58 (val), columns (val), rows (val), u146 (ref), u147 (ref)
        if not ScreenGui.Enabled then
            return
        end

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets)
        local InsetArea_2 = GuiService:GetInsetArea(Enum.ScreenInsets.None)
        local v1 = InsetArea.Max - InsetArea.Min

        if not (v1.X < 1) and not (v1.Y < 1) then
            local v2, v3
            local TouchEnabled = UserInputService.TouchEnabled
                and UserInputService.PreferredInput == Enum.PreferredInput.Touch
            local v4 = math.min(v1.X, v1.Y)
            local v5 = math.round((math.min(if not TouchEnabled then math.clamp(v4 * 0.2 + 38, 130, 278) else math.clamp(v4 * 0.24 + 44, 112, 194), v1.X * 0.36)))
            zero = Vector2.new(v5, (math.round(v5 * 0.73)))
            TextButton.Size = UDim2.fromOffset(zero.X, zero.Y)
            local v6 = TouchEnabled
                and math.max(0, InsetArea.Min.X - InsetArea_2.Min.X)
                or 0
            v4 = 6 + v6
            v1 = math.max(6, InsetArea.Min.Y - InsetArea_2.Min.Y + (if not TouchEnabled then -4 else 2))
            TextButton.Position = UDim2.fromOffset(v4, v1)

            PlayerGui:SetAttribute("RRCityMinimapBottomRight", ScreenGui.AbsolutePosition + Vector2.new(v4, v1) + zero)

            u149 = v5 / 650
            u151 = math.round((a1.xMax - a1.xMin) * u149)
            u152 = math.round((a1.zMax - a1.zMin) * u149)
            ImageLabel.Size = UDim2.fromOffset(u151, u152)
            u150 = math.clamp(math.round(v5 * 0.105), 13, 22)
            u113.Size = UDim2.fromOffset(u150 + 5, u150 + 5)
            u105.Size = UDim2.fromOffset(u150 + 4, u150 + 4)

            for i, j in u70 do
                j.Size = UDim2.fromOffset(u150, u150)
            end

            for k, n in u58 do
                v2 = math.round(u151 * n.col / columns)
                v3 = math.round(u152 * n.row / rows)
                n.image.Position = UDim2.fromOffset(v2, v3)
                n.image.Size = UDim2.fromOffset(math.round(u151 * (n.col + 1) / columns) - v2, math.round(u152 * (n.row + 1) / rows) - v3)
            end

            u146 = nil
            u147 = nil
        end
    end

    local function setPlaces(a1_2)
        -- Line: 118
        -- upvalues: a1 (val), u149 (ref), zero (ref), u150 (ref), u70 (val), ImageLabel (val)
        local Magnitude, v1, v2, v3, v4, v5, v6, v7
        local v8 = {}

        for i, j in a1.places do
            v5 = Vector2.new(j[3], j[4]) - a1_2
            v6 = v5 * u149

            if (math.abs(v6.X)) < zero.X * 0.5 - u150 * 0.5
                and (math.abs(v6.Y)) < zero.Y * 0.5 - u150 * 0.5 then
                Magnitude = v6.Magnitude

                if u150 + 2 < Magnitude then
                    table.insert(
                        v8,
                        {index = i, delta = v5, distance = v5:Dot(v5)}
                    )
                end
            end
        end

        table.sort(
            v8,
            function(a1, a2) -- Line: 128
                return a1.distance < a2.distance
            end
        )

        local v9 = {}
        local v10 = nil
        local v11 = nil

        for k, n in v8, v10, v11 do
            v6 = a1_2 + n.delta
            v7 = true
            v1 = v9
            v2 = nil
            v3 = nil

            for m, i5 in v1, v2, v3 do
                if (v6 - i5).Magnitude * u149 < u150 + 3 then
                    v7 = false
                    break
                end
            end

            if v7 then
                table.insert(v9, v6)

                v1 = a1.places[n.index]
                v2 = u70[#v9]
                v3 = a1.icons[v1[2]]
                v2.ImageRectOffset = Vector2.new(v3[1], v3[2])
                v2.ImageRectSize = Vector2.new(v3[3], v3[4])
                v2.Parent = ImageLabel
                v2.Position = UDim2.fromScale((v6.X - a1.xMin) / (a1.xMax - a1.xMin), (v6.Y - a1.zMin) / (a1.zMax - a1.zMin))
                v2.Visible = true

                if #v9 == #u70 then
                    break
                end
            end
        end

        v11 = #v9 + 1
        local v12 = #u70

        for i6 = v11, v12 do
            v4 = u70[i6]
            v4.Visible = false
        end
    end

    local function refreshPin()
        -- Line: 151
        -- upvalues: LocalPlayer (val), u105 (val), u146 (ref), u149 (ref), zero (ref), u150 (ref), a1 (val)
        local Attribute = LocalPlayer:GetAttribute("RRCityWaypoint")
        local v1 = false

        if typeof(Attribute) == "Vector2" then
            v1 = u146 ~= nil
        end

        u105.Visible = v1

        if not u105.Visible then
            return
        end

        local v2 = (Attribute - u146) * u149
        v1 = zero * 0.5 - Vector2.one * (u150 * 0.5 + 3)
        local v3 = math.max(1, (math.abs(v2.X)) / math.max(1, v1.X), (math.abs(v2.Y)) / (math.max(1, v1.Y)))
        v1 = zero * 0.5 + v2 / v3
        u105.Position = UDim2.fromOffset(math.round(v1.X), (math.round(v1.Y)))
        local Attribute_2 = LocalPlayer:GetAttribute("RRTutorialTarget")
        v1 = false

        if LocalPlayer:GetAttribute("RRTutorialMode") == "drive" then
            v1 = false

            if typeof(Attribute_2) == "Vector3" then
                v1 = (Attribute - Vector2.new(Attribute_2.X, Attribute_2.Z)).Magnitude
                    < 1
            end
        end

        a1.styleWaypoint(u105, LocalPlayer:GetAttribute("RRWaypointOwnerColor"))

        if v1 then
            u105.ImageColor3 = Color3.fromRGB(255, 204, 62)
        end
    end

    local u181 = {}

    local function placeMembers() -- Line: 168; upvalues: u181 (val), u146 (ref), u149 (ref), zero (ref), u150 (ref)
        local Attribute, Value, fromOffset, v1, v2, v3, v4
        local v5 = nil
        local v6 = nil

        for i, j in u181, v5, v6 do
            v1 = u146 ~= nil
            j.Visible = v1

            if u146 then
                Value = i.Value
                v2 = ((Vector2.new(Value.X, Value.Z)) - u146) * u149
                v1 = zero * 0.5 - Vector2.one * (u150 * 0.5 + 3)
                v3 = math.max(1, (math.abs(v2.X)) / math.max(1, v1.X), (math.abs(v2.Y)) / (math.max(1, v1.Y)))
                v1 = zero * 0.5 + v2 / v3
                fromOffset = UDim2.fromOffset
                v4 = math.round(v1.X)
                j.Position = fromOffset(v4, (math.round(v1.Y)))
                v3 = math.max(8, (math.round(u150 * 0.6)))
                j.Size = UDim2.fromOffset(v3, v3)
                Attribute = i:GetAttribute("Color") or Color3.new(1, 1, 1)
                j.BackgroundColor3 = Attribute
            end
        end
    end

    task.spawn(function() -- Line: 184; upvalues: LocalPlayer (val), u181 (val), TextButton (val), placeMembers (val)
        local RRPartyPeers = (LocalPlayer:WaitForChild("PlayerScripts")):WaitForChild("RRPartyPeers")

        local function add(a1) -- Line: 186; upvalues: u181 (upval), TextButton (upval), placeMembers (upval)
            if a1:IsA("Vector3Value") and not u181[a1] then
                local Frame = Instance.new("Frame")
                Frame.Name = "PartyMember_" .. a1.Name
                Frame.AnchorPoint = Vector2.new(0.5, 0.5)
                Frame.BorderSizePixel = 0
                Frame.ZIndex = 3
                local v1 = Instance.new("UICorner", Frame)
                v1.CornerRadius = UDim.new(1, 0)
                v1 = Instance.new("UIStroke", Frame)
                v1.Color = Color3.new(1, 1, 1)
                v1.Thickness = 1.5
                Frame.Parent = TextButton

                if a1:GetAttribute("Shape") == "car" then
                    local UICorner = Frame:FindFirstChildOfClass("UICorner")
                    UICorner.CornerRadius = UDim.new(0, 3)
                end

                local TextLabel = Instance.new("TextLabel")
                TextLabel.Name = "Glyph"
                TextLabel.BackgroundTransparency = 1
                TextLabel.Size = UDim2.fromScale(1, 1)
                TextLabel.Font = Enum.Font.GothamBlack
                TextLabel.TextScaled = true
                TextLabel.TextColor3 = Color3.fromRGB(23, 21, 20)
                TextLabel.Text = ""
                TextLabel.ZIndex = 4
                TextLabel.Parent = Frame

                ;(a1:GetAttributeChangedSignal("Glyph")):Connect(function()
                    -- Line: 203
                    -- upvalues: TextLabel (val), a1 (val)
                    TextLabel.Text = a1:GetAttribute("Glyph") or ""
                end)

                TextLabel.Text = a1:GetAttribute("Glyph") or ""

                if a1:GetAttribute("Shape") == "diamond" then
                    Frame.Rotation = 45
                    local UICorner_2 = Frame:FindFirstChildOfClass("UICorner")
                    UICorner_2.CornerRadius = UDim.new(0, 2)
                    v1.Color = Color3.fromRGB(255, 200, 40)
                end

                u181[a1] = Frame
                a1.Changed:Connect(placeMembers)
                placeMembers()
            end
        end

        RRPartyPeers.ChildAdded:Connect(add)

        RRPartyPeers.ChildRemoved:Connect(function(a1) -- Line: 217; upvalues: u181 (upval)
            local v1 = u181[a1]

            if v1 then
                v1:Destroy()

                u181[a1] = nil
            end
        end)

        for i, j in RRPartyPeers:GetChildren() do
            add(j)
        end
    end)

    local function update()
        -- Line: 223
        -- upvalues: LocalPlayer (val), TextButton (val), zero (ref), u113 (val), a1 (val), u146 (ref), u149 (ref)
        -- upvalues: ImageLabel (val), u58 (val), u151 (ref), u147 (ref), setPlaces (val), refreshPin (val)
        -- upvalues: placeMembers (val)
        local asset, image, v1, v2, v3, v4, v5
        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        local v6 = false

        if HumanoidRootPart ~= nil then
            v6 = 0 < zero.X
        end

        TextButton.Visible = v6

        if not TextButton.Visible then
            return
        end

        local v7 = Vector2.new(HumanoidRootPart.Position.X, HumanoidRootPart.Position.Z)
        local LookVector = HumanoidRootPart.CFrame.LookVector
        u113.Rotation = (math.deg((math.atan2(LookVector.X, -LookVector.Z))))
            + (a1.headingCorrection or 0)

        if u146 and (u146 - v7).Magnitude * u149 < 0.45 then
            return
        end

        u146 = v7
        local v8 = math.round(zero.X * 0.5 - (v7.X - a1.xMin) * u149)
        local v9 = math.round(zero.Y * 0.5 - (v7.Y - a1.zMin) * u149)
        ImageLabel.Position = UDim2.fromOffset(v8, v9)
        local v10 = nil
        local v11 = nil

        for i, j in u58, v10, v11 do
            image = j.image
            v5 = v8 + image.Position.X.Offset
            v1 = v9 + image.Position.Y.Offset
            v2 = if image.Image == "" then 4 else 32
            v3 = false

            if u151 > 1024 then
                v3 = false

                if v5 < zero.X + v2 then
                    v3 = false

                    if v1 < zero.Y + v2 then
                        v3 = false
                        v4 = v5 + image.Size.X.Offset

                        if -v2 < v4 then
                            v4 = v1 + image.Size.Y.Offset
                            v3 = -v2 < v4
                        end
                    end
                end
            end

            asset = v3 and j.asset or ""

            if image.Image ~= asset then
                image.Image = asset
                image.Visible = v3
            end
        end

        if not u147 or 5 < (v7 - u147).Magnitude * u149 then
            setPlaces(v7)

            u147 = v7
        end

        refreshPin()
        placeMembers()
    end

    local u187 = nil

    local function visibility()
        -- Line: 250
        -- upvalues: ScreenGui (val), LocalPlayer (val), GuiService (upval), u187 (ref), PlayerGui (val), layout (val)
        -- upvalues: update (val), RunService (upval)
        ScreenGui.Enabled = not LocalPlayer:GetAttribute("RRMenuOpen")
            and not LocalPlayer:GetAttribute("RRCityMapOpen") and not GuiService.MenuIsOpen

        if u187 then
            u187:Disconnect()

            u187 = nil
        end

        if not ScreenGui.Enabled then
            PlayerGui:SetAttribute("RRCityMinimapBottomRight", nil)
            return
        end

        local u32 = 0
        layout()
        update()

        u187 = RunService.Heartbeat:Connect(function(a1) -- Line: 260; upvalues: u32 (ref), update (upval)
            u32 = u32 + a1

            if u32 >= 0.06666666666666667 then
                u32 = u32 % 0.06666666666666667
                update()
            end
        end)
    end

    for n, m in {"RRCityWaypoint", "RRWaypointOwnerColor", "RRTutorialMode", "RRTutorialTarget"} do
        (LocalPlayer:GetAttributeChangedSignal(m)):Connect(refreshPin)
    end

    for i5, i6 in {"RRMenuOpen", "RRCityMapOpen"} do
        (LocalPlayer:GetAttributeChangedSignal(i6)):Connect(visibility)
    end

    ;(GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(visibility)

    ;(GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(function()
        -- Line: 270
        -- upvalues: ScreenGui (val), layout (val)
        if ScreenGui.Enabled then
            layout()
        end
    end)

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(layout)
    ;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
    ;(ScreenGui:GetPropertyChangedSignal("AbsolutePosition")):Connect(layout)
    visibility()
end