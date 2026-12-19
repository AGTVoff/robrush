-- Instance: Players.NebulaHub_041.PlayerScripts.WaypointClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.WaypointClient
-- Decompile time: 6.01 ms

if not require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushPlace")).isCity then
    return
end

local Players = game:GetService("Players")
local ReplicatedStorage_2 = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local u45 = require((script.Parent:WaitForChild("CityMapClient")):WaitForChild("MapData"))
local Folder = Instance.new("Folder")
Folder.Name = "RRWaypointPeers"
Folder.Parent = script.Parent
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRWaypointHUD"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 3
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function marker(a1, a2) -- Line: 20; upvalues: u45 (val), ScreenGui (val)
    local v1 = u45.icons[a2]
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = a1
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = u45.atlas
    ImageLabel.ImageRectOffset = Vector2.new(v1[1], v1[2])
    ImageLabel.ImageRectSize = Vector2.new(v1[3], v1[4])
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.AnchorPoint = Vector2.new(0.5, 1)
    ImageLabel.Visible = false
    ImageLabel.Parent = ScreenGui
    v1 = Instance.new("TextLabel")
    v1.Name = "Distance"
    v1.BackgroundTransparency = 1
    v1.AnchorPoint = Vector2.new(0.5, 0)
    v1.Position = UDim2.fromScale(0.5, 1)
    v1.Size = UDim2.fromOffset(160, 18)
    v1.Font = Enum.Font.GothamBold
    v1.TextSize = 13
    v1.TextColor3 = Color3.fromRGB(251, 249, 238)
    v1.TextStrokeColor3 = Color3.fromRGB(22, 31, 34)
    v1.TextStrokeTransparency = 0.2
    v1.Parent = ImageLabel

    return {icon = ImageLabel, distance = v1}
end

local u67 = marker("WorldWaypoint", "waypoint")
local u68 = {}
local u69 = nil
local u70 = nil

local function draw(a1, a2, a3, a4, a5) -- Line: 51
    local v1 = a4:WorldToViewportPoint(a2)
    local ViewportSize = a4.ViewportSize
    local v2 = math.clamp(ViewportSize.Y * 0.033, 23, 36)
    local v3 = v2 / 2
    local v4 = Vector2.new(v3 + 8, v2 + 15)
    local v5 = Vector2.new(ViewportSize.X - v3 - 8, ViewportSize.Y - 28)

    if not (v5.X <= v4.X) and not (v5.Y <= v4.Y) then
        v3 = Vector2.new(v1.X, v1.Y)
        local v6 = false

        if 0 < v1.Z then
            v6 = false

            if v4.X <= v3.X then
                v6 = false

                if v3.X <= v5.X then
                    v6 = false

                    if v4.Y <= v3.Y then
                        v6 = v3.Y <= v5.Y
                    end
                end
            end
        end

        if not v6 then
            v1 = (v4 + v5) / 2
            local v7 = a4.CFrame:PointToObjectSpace(a2)
            local v8 = Vector2.new(v7.X, -v7.Y)

            if v8.Magnitude < 0.1 then
                v8 = Vector2.new(0, 1)
            end

            v7 = (v5 - v4) / 2
            v3 = v1
                + v8
                    / math.max((math.abs(v8.X)) / v7.X, (math.abs(v8.Y)) / v7.Y)
        end

        a1.icon.Visible = true
        a1.icon.Size = UDim2.fromOffset(v2, v2)
        a1.icon.Position = UDim2.fromOffset(v3.X, v3.Y)
        a1.distance.Visible = v6

        if v6 then
            v5 = math.round((a2 - a5.Position).Magnitude * 0.28)

            if v5 ~= a1.meters or a3 ~= a1.name then
                a1.meters = v5
                a1.name = a3
                a1.distance.Text = (a3 and a3 .. " · " or "") .. v5 .. " m"
            end
        end

        return
    end

    a1.icon.Visible = false
end

local function render()
    -- Line: 82
    -- upvalues: LocalPlayer (val), ScreenGui (val), GuiService (val), u69 (ref), draw (val), u67 (val), u68 (val)
    local Attribute, Value
    local CurrentCamera = workspace.CurrentCamera
    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local v1 = false

    if CurrentCamera ~= nil then
        v1 = false

        if Character ~= nil then
            v1 = not GuiService.MenuIsOpen
                and not LocalPlayer:GetAttribute("RRCityMapOpen")
                    and not LocalPlayer:GetAttribute("RRMenuOpen")
        end
    end

    ScreenGui.Enabled = v1

    if not ScreenGui.Enabled then
        return
    end

    if not u69 then
        u67.icon.Visible = false
    else
        draw(u67, u69, nil, CurrentCamera, Character)
    end

    for i, j in u68 do
        Value = i.Value
        Attribute = i:GetAttribute("DisplayName")

        draw(j, Value, Attribute, CurrentCamera, Character)
    end
end

local function updateLoop()
    -- Line: 93
    -- upvalues: u69 (ref), u68 (val), u70 (ref), RunService (val), render (val), u67 (val), ScreenGui (val)
    if not u69 and not next(u68) then
        if u70 then
            u70:Disconnect()

            u70 = nil
        end

        u67.icon.Visible = false
        ScreenGui.Enabled = false

        return
    end

    if not u70 then
        u70 = RunService.RenderStepped:Connect(render)
    end

    render()
end

local u75 = nil

;(LocalPlayer:GetAttributeChangedSignal("RRCityWaypoint")):Connect(function()
    -- Line: 110
    -- upvalues: LocalPlayer (val), u69 (ref), updateLoop (val), u75 (ref)
    local Attribute = LocalPlayer:GetAttribute("RRCityWaypoint")
    local Attribute_2 = LocalPlayer:GetAttribute("RRCityWaypointHeight")
    local v1 = typeof(Attribute) == "Vector2"
        and Vector3.new(Attribute.X, Attribute_2 or 0, Attribute.Y)
        or nil

    updateLoop()

    if u75 then
        if v1 then
            u75:FireServer("set", LocalPlayer:GetAttribute("RRCityWaypoint"), (LocalPlayer:GetAttribute("RRCityWaypointHeight")))
            return
        end

        u75:FireServer("clear")
    end
end)

;(LocalPlayer:GetAttributeChangedSignal("RRCityWaypointHeight")):Connect(function()
    -- Line: 103
    -- upvalues: LocalPlayer (val), u69 (ref), updateLoop (val)
    local Attribute = LocalPlayer:GetAttribute("RRCityWaypoint")
    local Attribute_2 = LocalPlayer:GetAttribute("RRCityWaypointHeight")
    u69 = typeof(Attribute) == "Vector2"
        and Vector3.new(Attribute.X, Attribute_2 or 0, Attribute.Y)
        or nil

    updateLoop()
end)

local Attribute = LocalPlayer:GetAttribute("RRCityWaypoint")
local Attribute_2 = LocalPlayer:GetAttribute("RRCityWaypointHeight")
local v1 = typeof(Attribute) == "Vector2"
    and Vector3.new(Attribute.X, Attribute_2 or 0, Attribute.Y)
    or nil

updateLoop()

local function partyColor(a1) -- Line: 121; upvalues: u45 (val)
    if type(a1) == "number" then
        return u45.partyColors[(a1 - 1) % #u45.partyColors + 1]
    end

    return nil
end

local function showParty(a1, a2)
    -- Line: 124
    -- upvalues: u45 (val), LocalPlayer (val), u67 (val), Folder (val), u68 (val), marker (val), updateLoop (val)
    local slot, v1, v2, v3, v4
    LocalPlayer:SetAttribute("RRWaypointOwnerColor", if type(a2) ~= "number" then nil else u45.partyColors[(a2 - 1) % #u45.partyColors + 1])
    u45.styleWaypoint(u67.icon, v2)

    v2 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        if type(j) == "table" then
            v3 = tonumber(i)

            if v3 ~= LocalPlayer.UserId and typeof(j.position) == "Vector2" then
                v3 = tostring(i)
                v4 = Folder:FindFirstChild(v3)

                if not v4 then
                    v4 = Instance.new("Vector3Value")
                    v4.Name = v3
                    u68[v4] = (marker("PartyWorldWaypoint_" .. v3, "landmark"))
                end

                slot = j.slot or tonumber(i) or 1
                v4:SetAttribute("Color", if type(slot) ~= "number" then nil else u45.partyColors[(slot - 1) % #u45.partyColors + 1])
                v4:SetAttribute("DisplayName", j.name)

                v4.Value = Vector3.new(j.position.X, j.height or 0, j.position.Y)
                u68[v4].icon.ImageColor3 = v1
                v4.Parent = Folder
                v2[v4] = true
            end
        end
    end

    for k, n in u68 do
        if not v2[k] then
            n.icon:Destroy()

            u68[k] = nil
            k:Destroy()
        end
    end

    updateLoop()
end

u75 = (ReplicatedStorage_2:WaitForChild("RobRushCharacter")):WaitForChild("WaypointParty")

u75.OnClientEvent:Connect(function(a1, a2, a3) -- Line: 158; upvalues: showParty (val), LocalPlayer (val)
    if a1 == "markers" and type(a2) == "table" then
        showParty(a2, a3)
        return
    end

    if a1 == "resolved" and typeof(a2) == "Vector2" and type(a3) == "number" then
        local Attribute = LocalPlayer:GetAttribute("RRCityWaypoint")

        if typeof(Attribute) == "Vector2" and (a2 - Attribute).Magnitude < 0.05 then
            LocalPlayer:SetAttribute("RRCityWaypointHeight", a3)
        end
    end
end)

u75:FireServer("sync")

if v1 then
    local v2 = LocalPlayer:GetAttribute("RRCityWaypoint")
    local Attribute_3 = LocalPlayer:GetAttribute("RRCityWaypointHeight")
    local v3 = typeof(v2) == "Vector2"
        and Vector3.new(v2.X, Attribute_3 or 0, v2.Y)
        or nil

    updateLoop()

    if u75 then
        if not v3 then
            u75:FireServer("clear")
        else
            local Attribute_4 = LocalPlayer:GetAttribute("RRCityWaypoint")
            local Attribute_5 = LocalPlayer:GetAttribute("RRCityWaypointHeight")

            u75:FireServer("set", Attribute_4, Attribute_5)
        end
    end
end