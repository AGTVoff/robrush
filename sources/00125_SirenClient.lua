-- Instance: Players.NebulaHub_041.PlayerScripts.SirenClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.SirenClient
-- Decompile time: 5.96 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local RobRushUI = require(ReplicatedStorage:WaitForChild("RobRushUI"))
local Hud = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Hud"))
local RobRushCars = ReplicatedStorage:WaitForChild("RobRushCars")
local CarData = require(RobRushCars:WaitForChild("CarData"))
local CarAction = RobRushCars:WaitForChild("CarAction")
local u55 = workspace:WaitForChild("Cars")
local LocalPlayer = Players.LocalPlayer
local u61 = NumberRange.new(1.5, 9.5)

local function isPolice(a1) -- Line: 19; upvalues: CarData (val)
    local v1 = a1 and CarData[a1:GetAttribute("CarKey")]
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if type(v1.Name) == "string" then
            v2 = v1.Name:find("Police") ~= nil
        end
    end

    return v2
end

local function myCar() -- Line: 23; upvalues: LocalPlayer (val), u55 (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local SeatPart = Humanoid and Humanoid.SeatPart

    if SeatPart
        and SeatPart.Name == "DriverSeat"
        and SeatPart.Parent
        and SeatPart.Parent.Parent == u55 then
        return SeatPart.Parent
    end

    return nil
end

local u67 = RobRushUI.build("ButtonSiren", Hud.root)
u67.root.AnchorPoint = Vector2.new(1, 1)
u67.root.Position = UDim2.new(1, -38, 1, -143.8)
u67.root.Size = UDim2.fromOffset(42, 64)
u67.root.ZIndex = 3
u67.root.Visible = false

u67:text(u67:find("Letter"), "q")

u67:button(
    u67.top,
    function() -- Line: 39; upvalues: LocalPlayer (val), u55 (val), CarData (val), CarAction (val)
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local SeatPart = Humanoid and Humanoid.SeatPart
        local Parent = if not SeatPart then
            nil
        else
            if SeatPart.Name ~= "DriverSeat" then
                nil
            else
                if not SeatPart.Parent then
                    nil
                else
                    if SeatPart.Parent.Parent ~= u55 then nil else SeatPart.Parent

        if Parent then
            local v1 = Parent and CarData[Parent:GetAttribute("CarKey")]
            local v2 = false

            if v1 ~= nil then
                v2 = false

                if type(v1.Name) == "string" then
                    v2 = v1.Name:find("Police") ~= nil
                end
            end

            if v2 then
                CarAction:FireServer("siren", Parent)
            end
        end
    end
)

if UserInputService.TouchEnabled then
    if game.PlaceId == 134478737307892
        or game.PlaceId == 0
            and game:GetService("RunService"):IsStudio()
                and workspace:GetAttribute("LSTouchRehearsal") == true then
        local u128 = require(ReplicatedStorage:WaitForChild("RR_CityTouchContext"))
        local u134 = LocalPlayer:WaitForChild("PlayerGui")
        local root = u67.root
        local Parent = root.Parent
        local Position = root.Position
        local u142 = u67:find("IconCntHint")
        local Visible = u142

        if Visible then
            Visible = u142.gui.Visible
        end

        local UIScale = Instance.new("UIScale")
        UIScale.Name = "TouchSirenScale"
        UIScale.Parent = root
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "TouchCaption"
        TextLabel.Position = UDim2.fromOffset(-4, 42)
        TextLabel.Size = UDim2.new(1, 8, 0, 19)
        TextLabel.BackgroundTransparency = 1
        TextLabel.Text = "Siren"
        TextLabel.Font = Enum.Font.GothamBold
        TextLabel.TextSize = 13
        TextLabel.TextColor3 = Color3.fromRGB(248, 249, 236)
        TextLabel.TextStrokeTransparency = 0.35
        TextLabel.Parent = root

        local function place()
            -- Line: 64
            -- upvalues: u134 (val), u128 (val), root (val), Parent (val), UIScale (val), Position (val)
            -- upvalues: TextLabel (val), u142 (val), Visible (val)
            local RRCityVehicleTouch = u134:FindFirstChild("RRCityVehicleTouch")
            local Actions = RRCityVehicleTouch and RRCityVehicleTouch:FindFirstChild("Actions")
            local v1 = u128.active() and Actions ~= nil
            root.Parent = v1 and RRCityVehicleTouch or Parent
            UIScale.Scale = if not v1 then 1 else 1.1428571428571428
            local v2 = v1
                and Actions.Position
                    - UDim2.fromOffset(Actions.Size.X.Offset + 8, 0)
                or Position
            root.Position = v2
            TextLabel.Visible = v1

            if u142 then
                v2 = not v1 and Visible
                u142.gui.Visible = v2
            end
        end

        u134.ChildAdded:Connect(function(a1) -- Line: 76; upvalues: place (val)
            if a1.Name == "RRCityVehicleTouch" then
                task.defer(place)
            end
        end)

        u128.Changed:Connect(place)
        place()
    end
end

require(((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad")))

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 84
    -- upvalues: LocalPlayer (val), u55 (val), CarData (val), CarAction (val)
    if not a2
        and require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).wrap(a1, "Siren").KeyCode
            == Enum.KeyCode.Q then
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local SeatPart = Humanoid and Humanoid.SeatPart
        local Parent = if not SeatPart then
            nil
        else
            if SeatPart.Name ~= "DriverSeat" then
                nil
            else
                if not SeatPart.Parent then
                    nil
                else
                    if SeatPart.Parent.Parent ~= u55 then nil else SeatPart.Parent

        if Parent then
            local v1 = Parent and CarData[Parent:GetAttribute("CarKey")]
            local v2 = false

            if v1 ~= nil then
                v2 = false

                if type(v1.Name) == "string" then
                    v2 = v1.Name:find("Police") ~= nil
                end
            end

            if v2 then
                CarAction:FireServer("siren", Parent)
            end
        end
    end
end)

local u225 = {}

local function start(a1) -- Line: 92; upvalues: u225 (val), CarData (val), u61 (val)
    local Y

    if u225[a1] then
        return
    end

    local Chassis = a1:FindFirstChild("Chassis")

    if not Chassis then
        return
    end

    local v1 = CarData[a1:GetAttribute("CarKey")]

    if not v1 or not v1.BodyMax then
        Y = 3
    else
        Y = v1.BodyMax.Y

        if not Y then
            Y = 3
        end
    end

    v1 = Instance.new("Attachment")
    v1.Name = "RRSiren"
    v1.Position = Vector3.new(0, Y + 0.6, 0)
    v1.Parent = Chassis

    local function light(a1, a2) -- Line: 102; upvalues: Y (val), Chassis (val)
        local Attachment = Instance.new("Attachment")
        Attachment.Position = Vector3.new(a2, Y + 0.6, 0)
        Attachment.Parent = Chassis
        local PointLight = Instance.new("PointLight")
        PointLight.Color = a1
        PointLight.Range = 26
        PointLight.Brightness = 0
        PointLight.Shadows = false
        PointLight.Parent = Attachment

        return PointLight, Attachment
    end

    local v2 = Color3.fromRGB(255, 40, 40)
    local Attachment = Instance.new("Attachment")
    Attachment.Position = Vector3.new(-1.6, Y + 0.6, 0)
    Attachment.Parent = Chassis
    local PointLight = Instance.new("PointLight")
    PointLight.Color = v2
    PointLight.Range = 26
    PointLight.Brightness = 0
    PointLight.Shadows = false
    PointLight.Parent = Attachment
    local v3 = Color3.fromRGB(40, 90, 255)
    local Attachment_2 = Instance.new("Attachment")
    Attachment_2.Position = Vector3.new(1.6, Y + 0.6, 0)
    Attachment_2.Parent = Chassis
    local PointLight_2 = Instance.new("PointLight")
    PointLight_2.Color = v3
    PointLight_2.Range = 26
    PointLight_2.Brightness = 0
    PointLight_2.Shadows = false
    PointLight_2.Parent = Attachment_2
    local v4 = Instance.new("Sound")
    v4.Name = "RRSirenSound"
    v4.SoundId = "rbxassetid://9119165420"
    v4.Looped = true
    v4.LoopRegion = u61
    v4.PlaybackRegionsEnabled = true
    v4.Volume = 0.55
    v4.RollOffMode = Enum.RollOffMode.InverseTapered
    v4.RollOffMinDistance = 40
    v4.RollOffMaxDistance = 700
    v4.Parent = v1
    v4.TimePosition = u61.Min

    v4:Play()

    u225[a1] = {
        sound = v4,
        red = PointLight,
        blue = PointLight_2,
        parts = {v1, Attachment, Attachment_2},
    }
end

local function stop(a1) -- Line: 131; upvalues: u225 (val)
    local v1 = u225[a1]

    if not v1 then
        return
    end

    u225[a1] = nil

    for i, j in v1.parts do
        j:Destroy()
    end
end

local function watch(a1) -- Line: 137; upvalues: start (val), u225 (val)
    if not a1:IsA("Model") then
        return
    end

    ;(a1:GetAttributeChangedSignal("RRSiren")):Connect(function()
        -- Line: 139
        -- upvalues: a1 (val), start (upval), u225 (upval)
        if a1:GetAttribute("RRSiren") then
            start(a1)
            return
        end

        local v1 = u225[a1]

        if not v1 then
            return
        end

        u225[a1] = nil

        for i, j in v1.parts do
            j:Destroy()
        end
    end)

    a1.Destroying:Connect(function() -- Line: 141; upvalues: a1 (val), u225 (upval)
        local v1 = u225[a1]

        if not v1 then
            return
        end

        u225[a1] = nil

        for i, j in v1.parts do
            j:Destroy()
        end
    end)

    if a1:GetAttribute("RRSiren") then
        start(a1)
        return
    end

    local v1 = u225[a1]

    if not v1 then
        return
    end

    u225[a1] = nil

    for i, j in v1.parts do
        j:Destroy()
    end
end

for i, j in u55:GetChildren() do
    task.spawn(watch, j)
end

u55.ChildAdded:Connect(function(a1) -- Line: 145; upvalues: watch (val)
    task.defer(watch, a1)
end)

RunService.RenderStepped:Connect(function()
    -- Line: 147
    -- upvalues: LocalPlayer (val), u55 (val), CarData (val), u67 (val), u225 (val)
    local v1
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local SeatPart = Humanoid and Humanoid.SeatPart
    local Parent = if not SeatPart then
        nil
    else
        if SeatPart.Name ~= "DriverSeat" then
            nil
        else
            if not SeatPart.Parent then
                nil
            else
                if SeatPart.Parent.Parent ~= u55 then nil else SeatPart.Parent
    local v2 = false

    if Parent ~= nil then
        v1 = Parent and CarData[Parent:GetAttribute("CarKey")]
        v2 = false

        if v1 ~= nil then
            v2 = false

            if type(v1.Name) == "string" then
                v2 = v1.Name:find("Police") ~= nil
            end
        end
    end

    if u67.root.Visible ~= v2 then
        u67.root.Visible = v2
    end

    if v2 then
        v1 = Parent:GetAttribute("RRSiren") == true

        if u67.on ~= v1 then
            u67.on = v1
            u67:state(if not v1 then "inactive" else "active")
        end
    end

    v2 = os.clock() * 5 % 2
    local v3 = nil
    local v4 = nil

    for i, j in u225, v3, v4 do
        j.red.Brightness = if not (v2 < 1) then 0 else 2.5
        j.blue.Brightness = if not (v2 >= 1) then 0 else 2.5
    end
end)