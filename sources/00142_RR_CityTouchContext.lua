-- Instance: ReplicatedStorage.RR_CityTouchContext
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_CityTouchContext
-- Decompile time: 7.61 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u21 = {}
local u37 = true

if game.PlaceId ~= 134478737307892 then
    u37 = false

    if game.PlaceId == 0 then
        u37 = RunService:IsStudio()

        if u37 then
            u37 = workspace:GetAttribute("LSTouchRehearsal") == true
        end
    end
end

function u21.active() -- Line: 10; upvalues: u37 (val), UserInputService (val)
    return u37
        and UserInputService.TouchEnabled
            and UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local u50 = nil

if u37 then
    local success, err = pcall(function() -- Line: 16
        local LS_TouchInput = (game:GetService("ReplicatedStorage")):WaitForChild("LS_TouchInput", 10)
        return LS_TouchInput and require(LS_TouchInput)
    end)
    u50 = success and err or nil
end

local function available()
    -- Line: 22
    -- upvalues: u21 (val), LocalPlayer (val), GuiService (val), UserInputService (val)
    return u21.active()
        and not LocalPlayer:GetAttribute("RRMenuOpen")
            and not LocalPlayer:GetAttribute("RRCityMapOpen")
                and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox()
end

local BindableEvent = Instance.new("BindableEvent")
u21.Changed = BindableEvent.Event

local function refresh() -- Line: 28; upvalues: BindableEvent (val)
    BindableEvent:Fire()
end

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(refresh)
;(UserInputService:GetPropertyChangedSignal("TouchEnabled")):Connect(refresh)
;(GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(refresh)
;(LocalPlayer:GetAttributeChangedSignal("RRMenuOpen")):Connect(refresh)
;(LocalPlayer:GetAttributeChangedSignal("RRCityMapOpen")):Connect(refresh)
UserInputService.TextBoxFocused:Connect(refresh)

UserInputService.TextBoxFocusReleased:Connect(function() -- Line: 35; upvalues: refresh (val)
    task.defer(refresh)
end)

local function bind(a1, a2, a3)
    -- Line: 39
    -- upvalues: u21 (val), LocalPlayer (val), GuiService (val), UserInputService (val), BindableEvent (val)
    local u3 = nil
    local u4 = nil

    local function release() -- Line: 41; upvalues: u3 (ref), u4 (ref), a3 (val)
        if not u3 then
            return
        end

        u3 = nil

        if u4 then
            u4:Disconnect()

            u4 = nil
        end

        if a3 then
            a3()
        end
    end

    if not a3 then
        a1.Activated:Connect(function(a1)
            -- Line: 57
            -- upvalues: u21 (upval), LocalPlayer (upval), GuiService (upval), UserInputService (upval), a2 (val)
            if a1 and a1.UserInputType == Enum.UserInputType.Touch then
                local v1 = u21.active()
                    and not LocalPlayer:GetAttribute("RRMenuOpen")
                        and not LocalPlayer:GetAttribute("RRCityMapOpen")
                            and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox()

                if v1 then
                    a2()
                end
            end
        end)
    else
        a1.InputBegan:Connect(function(a1)
            -- Line: 48
            -- upvalues: u3 (ref), u21 (upval), LocalPlayer (upval), GuiService (upval), UserInputService (upval)
            -- upvalues: u4 (ref), a3 (val), a2 (val)
            if not u3 and a1.UserInputType == Enum.UserInputType.Touch then
                local v1 = u21.active()
                    and not LocalPlayer:GetAttribute("RRMenuOpen")
                        and not LocalPlayer:GetAttribute("RRCityMapOpen")
                            and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox()

                if v1 then
                    u3 = a1
                    u4 = (a1:GetPropertyChangedSignal("UserInputState")):Connect(function()
                        -- Line: 51
                        -- upvalues: a1 (val), u3 (upval), u4 (upval), a3 (upval)
                        if a1.UserInputState ~= Enum.UserInputState.End
                            and a1.UserInputState ~= Enum.UserInputState.Cancel then
                            return
                        end

                        if not u3 then
                            return
                        end

                        u3 = nil

                        if u4 then
                            u4:Disconnect()

                            u4 = nil
                        end

                        if a3 then
                            a3()
                        end
                    end)

                    a2()
                end
            end
        end)
    end

    local u24 = BindableEvent.Event:Connect(function()
        -- Line: 61
        -- upvalues: u21 (upval), LocalPlayer (upval), GuiService (upval), UserInputService (upval), u3 (ref), u4 (ref)
        -- upvalues: a3 (val)
        local v1 = u21.active()
            and not LocalPlayer:GetAttribute("RRMenuOpen")
                and not LocalPlayer:GetAttribute("RRCityMapOpen")
                    and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox()

        if not v1 then
            if not u3 then
                return
            end

            u3 = nil

            if u4 then
                u4:Disconnect()

                u4 = nil
            end

            if a3 then
                a3()
            end
        end
    end)
    local u31 = UserInputService.WindowFocusReleased:Connect(release)

    a1.Destroying:Once(function() -- Line: 65; upvalues: u3 (ref), u4 (ref), a3 (val), u24 (val), u31 (val)
        if u3 then
            u3 = nil

            if u4 then
                u4:Disconnect()

                u4 = nil
            end

            if a3 then
                a3()
            end
        end

        u24:Disconnect()
        u31:Disconnect()
    end)

    return release
end

function u21.target(a1, a2, a3)
    -- Line: 69
    -- upvalues: bind (val), u21 (val), LocalPlayer (val), GuiService (val), UserInputService (val), BindableEvent (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "TouchTarget"
    TextButton.Text = ""
    TextButton.BackgroundTransparency = 1
    TextButton.Selectable = false
    TextButton.ZIndex = 9
    TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
    TextButton.Position = UDim2.fromScale(0.5, 0.5)
    TextButton.Parent = a1
    local u23 = bind(TextButton, a2, a3)

    local function layout()
        -- Line: 80
        -- upvalues: TextButton (val), u21 (upval), LocalPlayer (upval), GuiService (upval), UserInputService (upval)
        -- upvalues: a1 (val), u23 (val)
        local v1 = u21.active()
            and not LocalPlayer:GetAttribute("RRMenuOpen")
                and not LocalPlayer:GetAttribute("RRCityMapOpen")
                    and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox()
        TextButton.Visible = v1
        local AbsoluteSize = a1.AbsoluteSize
        TextButton.Size = UDim2.fromScale(math.max(1, 44 / (math.max(1, AbsoluteSize.X))), (math.max(1, 44 / (math.max(1, AbsoluteSize.Y)))))

        if not a1.Visible or not TextButton.Visible then
            u23()
        end
    end

    local u30 = BindableEvent.Event:Connect(layout)

    ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
    ;(a1:GetPropertyChangedSignal("Visible")):Connect(layout)

    TextButton.Destroying:Once(function() -- Line: 89; upvalues: u30 (val)
        u30:Disconnect()
    end)

    layout()

    return TextButton
end

local u123 = nil
local u124 = nil
local u125 = nil
local u126 = nil
local u132 = Color3.new(1, 1, 1)
local u137 = Color3.fromRGB(208, 255, 82)

local function brakeSign(a1) -- Line: 100; upvalues: u132 (val)
    local v1, v2
    local Frame = Instance.new("Frame")
    Frame.Name = "Sign"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromScale(0.62, 0.62)
    Frame.BackgroundTransparency = 1
    Frame.Parent = a1

    local function ring(a1, a2) -- Line: 104; upvalues: Frame (val), u132 (upval)
        local Frame_2 = Instance.new("Frame")
        Frame_2.Name = a1
        Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame_2.Position = UDim2.fromScale(0.5, 0.5)
        Frame_2.Size = UDim2.fromScale(a2, a2)
        Frame_2.BackgroundTransparency = 1
        Frame_2.Parent = Frame
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0.5, 0)
        UICorner.Parent = Frame_2
        local UIStroke = Instance.new("UIStroke")
        UIStroke.Name = "Line"
        UIStroke.Color = u132
        UIStroke.Transparency = 0.08
        UIStroke.Thickness = 2
        UIStroke.Parent = Frame_2

        return UIStroke
    end

    ring("Ring", 0.62)

    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = 90
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 1),
        NumberSequenceKeypoint.new(0.25, 0),
        NumberSequenceKeypoint.new(0.75, 0),
        NumberSequenceKeypoint.new(0.8, 1),
        (NumberSequenceKeypoint.new(1, 1)),
    })
    UIGradient.Parent = ring("Arcs", 1)

    for i, j in {
        {"Bar", UDim2.fromScale(0.5, 0.31), (Vector2.new(0.5, 0))},
        {"Dot", UDim2.fromScale(0.5, 0.67), (Vector2.new(0.5, 0.5))},
    } do
        v2 = Instance.new("Frame")
        v2.Name = j[1]
        v2.Position = j[2]
        v2.AnchorPoint = j[3]
        v2.BorderSizePixel = 0
        v2.BackgroundColor3 = u132
        v2.BackgroundTransparency = 0.08
        v2.Parent = Frame
        v1 = Instance.new("UICorner")
        v1.CornerRadius = UDim.new(0.5, 0)
        v1.Parent = v2
    end
end

local function brakeHeld(a1) -- Line: 126; upvalues: u126 (ref), u137 (val), u132 (val)
    if not u126 then
        return
    end

    u126.BackgroundTransparency = if not a1 then 0.51 else 0.35
    local v1 = a1 and u137 or u132
    local v2 = if not a1 then 0.08 else 0

    for i, j in u126:GetDescendants() do
        if not j:IsA("UIStroke") then
            if j:IsA("Frame") then
                if j.Name == "Bar" or j.Name == "Dot" then
                    j.BackgroundColor3 = v1
                    j.BackgroundTransparency = v2
                end
            end
        elseif j.Name == "Line" then
            j.Color = v1
            j.Transparency = v2
        elseif j:IsA("Frame") then
            if j.Name == "Bar" or j.Name == "Dot" then
                j.BackgroundColor3 = v1
                j.BackgroundTransparency = v2
            end
        end
    end
end

local function placeBrake() -- Line: 135; upvalues: u126 (ref), u123 (ref), u50 (ref)
    if u126 and u123 then
        local AbsoluteSize = u123.AbsoluteSize

        if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
            local v1, v2, v3, v4, v5

            if not u50 or not u50.jumpSpot then
                v4 = math.clamp(math.round((math.min(AbsoluteSize.X, AbsoluteSize.Y)) * 0.136), 46, 66)
                v5 = math.clamp(math.round((math.min(AbsoluteSize.X, AbsoluteSize.Y)) * 0.105), 44, 54)
                v2 = math.round(v4 * 1.17)
                v3 = math.clamp(math.round(v4 * 0.16), 8, 12)
                v1 = Vector2.new(AbsoluteSize.X - 8 - v2 * 0.5, AbsoluteSize.Y - 8 - v5 - v3 - v2 * 0.5)
            else
                local v6
                v4, v5, v6 = u50.jumpSpot(AbsoluteSize)
                v1 = v4
                v2 = v5
                v3 = v6
            end

            u126.Size = UDim2.fromOffset(v2, v2)
            u126.Position = UDim2.fromOffset(math.round(v1.X - v2 - v3), (math.round(v1.Y)))
            v3 = math.max(2, (math.round(v2 * 0.045)))

            for i, j in u126:GetDescendants() do
                if j:IsA("UIStroke") and j.Name == "Line" then
                    j.Thickness = v3
                end
            end

            v4 = u126:FindFirstChild("Bar", true)
            local Dot = u126:FindFirstChild("Dot", true)

            if v4 then
                v4.Size = UDim2.new(0, v3, 0.25, 0)
            end

            if Dot then
                Dot.Size = UDim2.fromOffset(v3 + 1, v3 + 1)
            end
        end
    end
end

local function createPanel()
    -- Line: 159
    -- upvalues: LocalPlayer (val), BindableEvent (val), u125 (ref), u21 (val), GuiService (val), UserInputService (val)
    -- upvalues: u123 (ref), u124 (ref), placeBrake (val), u50 (ref)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RRCityVehicleTouch"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 7
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.Enabled = false
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local Frame = Instance.new("Frame")
    Frame.Name = "Actions"
    Frame.AnchorPoint = Vector2.new(1, 1)
    Frame.Position = UDim2.new(1, -12, 1, -118)
    Frame.Size = UDim2.fromOffset(152, 110)
    Frame.BackgroundTransparency = 1
    Frame.Parent = ScreenGui
    local UIGridLayout = Instance.new("UIGridLayout")
    UIGridLayout.CellSize = UDim2.fromOffset(60, 60)
    UIGridLayout.CellPadding = UDim2.fromOffset(6, 6)
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    UIGridLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    UIGridLayout.Parent = Frame

    BindableEvent.Event:Connect(function()
        -- Line: 182
        -- upvalues: ScreenGui (val), u125 (upval), u21 (upval), LocalPlayer (upval), GuiService (upval)
        -- upvalues: UserInputService (upval)
        local v1 = false

        if u125 ~= nil then
            v1 = u21.active()
                and not LocalPlayer:GetAttribute("RRMenuOpen")
                    and not LocalPlayer:GetAttribute("RRCityMapOpen")
                        and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox()
        end

        ScreenGui.Enabled = v1
    end)

    u123 = ScreenGui
    u124 = Frame

    ;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(placeBrake)
    ;(ScreenGui:GetPropertyChangedSignal("Enabled")):Connect(placeBrake)

    if u50 and u50.DockChanged then
        u50.DockChanged.Event:Connect(placeBrake)
    end
end

function u21.clearSeat(a1) -- Line: 189; upvalues: u125 (ref), u123 (ref), u124 (ref), u126 (ref)
    if u125 == a1 and u123 then
        u125 = nil
        u123.Enabled = false

        for i, j in u124:GetChildren() do
            if j:IsA("GuiButton") then
                j:Destroy()
            end
        end

        if u126 then
            u126:Destroy()

            u126 = nil
        end
    end
end

function u21.seat(a1, a2)
    -- Line: 197
    -- upvalues: u37 (val), UserInputService (val), u125 (ref), u21 (val), u123 (ref), createPanel (val)
    -- upvalues: brakeSign (val), u126 (ref), placeBrake (val), bind (val), brakeHeld (val), u124 (ref)
    -- upvalues: LocalPlayer (val), GuiService (val)
    if u37 and UserInputService.TouchEnabled and u125 ~= a1 then
        local TextButton, TextButton_2, UICorner, UICorner_2, UIStroke, UIStroke_2

        if u125 then
            u21.clearSeat(u125)
        end

        if not u123 then
            createPanel()
        end

        u125 = a1
        local v1 = 0

        for i, j in a2 do
            if j[1] ~= "Brake" then
                v1 = v1 + 1
                TextButton_2 = Instance.new("TextButton")
                TextButton_2.Name = j[1]
                TextButton_2.Text = j[1]
                TextButton_2.LayoutOrder = i
                TextButton_2.Selectable = false
                TextButton_2.BorderSizePixel = 0
                TextButton_2.BackgroundColor3 = Color3.fromRGB(29, 35, 32)
                TextButton_2.BackgroundTransparency = 0.2
                TextButton_2.TextColor3 = Color3.fromRGB(249, 249, 238)
                TextButton_2.TextSize = 13
                TextButton_2.Font = Enum.Font.GothamBold
                UICorner_2 = Instance.new("UICorner")
                UICorner_2.CornerRadius = UDim.new(0.5, 0)
                UICorner_2.Parent = TextButton_2
                UIStroke_2 = Instance.new("UIStroke")
                UIStroke_2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                UIStroke_2.Color = Color3.fromRGB(231, 235, 227)
                UIStroke_2.Transparency = 0.6
                UIStroke_2.Parent = TextButton_2
                TextButton_2.Parent = u124

                bind(TextButton_2, j[2], j[3])
            else
                TextButton = Instance.new("TextButton")
                TextButton.Name = "Brake"
                TextButton.Text = ""
                TextButton.AutoButtonColor = false
                TextButton.Selectable = false
                TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
                TextButton.BorderSizePixel = 0
                TextButton.BackgroundColor3 = Color3.fromRGB(28, 33, 32)
                TextButton.BackgroundTransparency = 0.51
                UICorner = Instance.new("UICorner")
                UICorner.CornerRadius = UDim.new(0.5, 0)
                UICorner.Parent = TextButton
                UIStroke = Instance.new("UIStroke")
                UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                UIStroke.Thickness = 1
                UIStroke.Color = Color3.fromRGB(231, 235, 227)
                UIStroke.Transparency = 0.61
                UIStroke.Parent = TextButton

                brakeSign(TextButton)

                u126 = TextButton
                TextButton.Parent = u123

                placeBrake()

                local u111 = j[2]
                local u112 = j[3]

                bind(
                    TextButton,
                    function() -- Line: 218; upvalues: brakeHeld (upval), u111 (val)
                        brakeHeld(true)
                        u111()
                    end,
                    function() -- Line: 218; upvalues: brakeHeld (upval), u112 (val)
                        brakeHeld(false)

                        if u112 then
                            u112()
                        end
                    end
                )
            end
        end

        local v2 = math.ceil(v1 / 2)
        u124.Size = UDim2.fromOffset(152, (math.max(0, v2 * 66 - 6)))
        local v3 = u123
        local v4 = u21.active()
            and not LocalPlayer:GetAttribute("RRMenuOpen")
                and not LocalPlayer:GetAttribute("RRCityMapOpen")
                    and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox()
        v3.Enabled = v4
    end
end

return u21