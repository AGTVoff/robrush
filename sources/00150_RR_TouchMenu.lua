-- Instance: ReplicatedStorage.RR_TouchMenu
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_TouchMenu
-- Decompile time: 12.05 ms

local Frame_2, u65, v1
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local v2 = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Menus = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Menus"))
local RobRushSettings = require(ReplicatedStorage:WaitForChild("RobRushSettings"))

if game.GameId ~= 10778875696 then
    u65 = false

    if game.PlaceId == 0 then
        u65 = game:GetService("RunService"):IsStudio()
    end
else
    u65 = true

    if game.PlaceId ~= 134478737307892 then
        u65 = true

        if game.PlaceId ~= 106029229464386 then
            u65 = false

            if game.PlaceId == 0 then
                u65 = game:GetService("RunService"):IsStudio()
            end
        end
    end
end

local function hasStore() -- Line: 13; upvalues: u65 (val)
    return u65 and workspace:GetAttribute("RRStoreActive") == true
end

local function desktop() -- Line: 14; upvalues: u65 (val), LocalPlayer (val), UserInputService (val)
    local v1

    if u65 and workspace:GetAttribute("RRStoreActive") == true then
        v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
    else
        v1 = u65

        if v1 then
            v1 = false

            if LocalPlayer:GetAttribute("RRAdmin") == true then
                v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
            end
        end
    end

    return v1
end

local u73 = false
local u74 = {}
local u78 = UDim.new(1, -10)
local u79 = false
local u80 = false
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRTouchMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 41
ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
ScreenGui.Enabled = false
local TextButton = Instance.new("TextButton")
TextButton.Name = "Toggle"
TextButton.AnchorPoint = Vector2.new(1, 0)
TextButton.Size = UDim2.fromOffset(44, 44)
TextButton.Text = ""
TextButton.Selectable = false
TextButton.BackgroundColor3 = Color3.fromRGB(22, 24, 28)
TextButton.BackgroundTransparency = 0.08
TextButton.BorderSizePixel = 0
TextButton.Parent = ScreenGui
local v3 = Instance.new("UICorner", TextButton)
v3.CornerRadius = UDim.new(0, 7)
local Frame = Instance.new("Frame")
Frame.Name = "Arrow"
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.Position = UDim2.fromScale(0.5, 0.5)
Frame.Size = UDim2.fromOffset(22, 11)
Frame.BackgroundTransparency = 1
Frame.Parent = TextButton

for i = 0, 10 do
    Frame_2 = Instance.new("Frame")
    Frame_2.BackgroundColor3 = (Color3.fromRGB(218, 255, 90)):Lerp(Color3.fromRGB(159, 208, 28), i / 10)
    Frame_2.BorderSizePixel = 0
    Frame_2.Position = UDim2.fromOffset(i, i)
    Frame_2.Size = UDim2.fromOffset(22 - i * 2, 1)
    Frame_2.Parent = Frame
end

local u178 = TextButton:Clone()
u178.Arrow:Destroy()

u178.Name = "ShopButton"
u178.Visible = false
u178.Parent = ScreenGui
local ImageLabel = Instance.new("ImageLabel")
ImageLabel.Name = "Icon"
ImageLabel.Position = UDim2.fromOffset(9, 4)
ImageLabel.Size = UDim2.fromOffset(26, 26)
ImageLabel.BackgroundTransparency = 1
ImageLabel.ScaleType = Enum.ScaleType.Fit
ImageLabel.Parent = u178
local TextLabel_2 = Instance.new("TextLabel")
TextLabel_2.BackgroundTransparency = 1
TextLabel_2.Size = UDim2.fromOffset(44, 12)
TextLabel_2.Position = UDim2.fromOffset(0, 29)
TextLabel_2.Font = Enum.Font.GothamBold
TextLabel_2.TextSize = 9
TextLabel_2.TextColor3 = Color3.fromRGB(197, 247, 53)
TextLabel_2.Text = "SHOP"
TextLabel_2.Parent = u178
local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "Shortcuts"
TextLabel.AnchorPoint = Vector2.new(1, 0)
TextLabel.Size = UDim2.fromOffset(78, 24)
TextLabel.BackgroundColor3 = TextButton.BackgroundColor3
TextLabel.BackgroundTransparency = 0.1
TextLabel.BorderSizePixel = 0
TextLabel.Font = Enum.Font.GothamBold
TextLabel.TextSize = 12
TextLabel.TextColor3 = Color3.fromRGB(249, 247, 235)
TextLabel.Visible = false
TextLabel.Parent = ScreenGui
local v4 = Instance.new("UICorner", TextLabel)
v4.CornerRadius = UDim.new(0, 5)
ScreenGui.Parent = PlayerGui
local u256 = nil
local u257 = nil

local function shortcuts() -- Line: 92; upvalues: u257 (ref), RobRushSettings (val), TextLabel (val)
    local v1
    u257 = Enum.KeyCode.V

    for i, j in RobRushSettings.ACTIONS do
        v1 = RobRushSettings.keys(j.id)

        if v1 then
            if v1[1] ~= u257 and v1[2] ~= u257 then
                continue
            end

            u257 = nil
            break
        end
    end

    TextLabel.Text = if not u257 then "Menu" else "[V] Menu"
end

shortcuts()

RobRushSettings.onChange(function(a1) -- Line: 104; upvalues: shortcuts (val)
    if a1 == "keys" or a1 == "all" then
        shortcuts()
    end
end)

local u268 = false

local function loadArt() -- Line: 106; upvalues: u268 (ref), ReplicatedStorage (val), ImageLabel (val)
    if u268 then
        return
    end

    u268 = true
    task.spawn(function() -- Line: 109; upvalues: ReplicatedStorage (upval), ImageLabel (upval)
        local RR_StoreArt = ReplicatedStorage:WaitForChild("RR_StoreArt", 10)

        if RR_StoreArt then
            require(RR_StoreArt).apply(ImageLabel, "shop")
        end
    end)
end

local function touch() -- Line: 115; upvalues: UserInputService (val)
    return UserInputService.TouchEnabled
        and UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local function expand(a1)
    -- Line: 118
    -- upvalues: u79 (ref), u65 (val), LocalPlayer (val), UserInputService (val), u73 (ref), Menus (val)
    -- upvalues: TweenService (val), Frame (val)
    if u79 == a1 then
        return
    end

    u79 = a1
    local v1 = a1

    if v1 then
        if u65 and workspace:GetAttribute("RRStoreActive") == true then
            v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
        else
            v1 = u65

            if v1 then
                v1 = false

                if LocalPlayer:GetAttribute("RRAdmin") == true then
                    v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                end
            end
        end
    end

    if u73 ~= v1 then
        Menus.set("storeDropdown", v1)
    end

    TweenService:Create(
        Frame,
        TweenInfo.new(0.12, Enum.EasingStyle.Quad),
        {Rotation = if not a1 then 0 else 180}
    ):Play()
end

local u295 = {LS_TouchActions = true, RRCityVehicleTouch = true, TouchGui = true}

local function rightEdge() -- Line: 132; upvalues: ScreenGui (val), u78 (ref), u295 (val), PlayerGui (val)
    local SafeArea, avoid, right, v1
    local AbsolutePosition = ScreenGui.AbsolutePosition
    local v2 = math.min(ScreenGui.AbsoluteSize.X - 10, ScreenGui.AbsoluteSize.X * u78.Scale + u78.Offset)
    local u106 = {}
    local v3 = nil
    local v4 = nil

    for i in u295, v3, v4 do
        v1 = PlayerGui:FindFirstChild(i)

        if v1 and v1.Enabled then
            function avoid(a1) -- Line: 139; upvalues: AbsolutePosition (val), u106 (val)
                if a1 and a1.Visible and not (a1.AbsoluteSize.Y <= 0) then
                    local v1 = a1.AbsolutePosition - AbsolutePosition

                    if v1.Y < 98
                        and 0 < v1.Y + a1.AbsoluteSize.Y
                        and 0 < a1.AbsoluteSize.X then
                        table.insert(
                            u106,
                            {left = v1.X, right = v1.X + a1.AbsoluteSize.X}
                        )
                    end
                end
            end

            if i == "LS_TouchActions" then
                SafeArea = v1:FindFirstChild("SafeArea")

                if SafeArea then
                    for j, k in SafeArea:GetChildren() do
                        if k:IsA("GuiButton") then
                            avoid(k)
                        end
                    end
                end
            elseif i ~= "RRCityVehicleTouch" then
                avoid(v1:FindFirstChild("JumpButton", true))
            else
                avoid(v1:FindFirstChild("Actions"))
                avoid(v1:FindFirstChild("Brake"))
            end
        end
    end

    table.sort(
        u106,
        function(a1, a2) -- Line: 160
            return a2.left < a1.left
        end
    )

    for n, m in u106 do
        if m.left < v2 + 4 then
            right = m.right

            if v2 - 148 < right then
                v2 = m.left - 5
            end
        end
    end

    return (math.floor(v2))
end

local function layout()
    -- Line: 167
    -- upvalues: UserInputService (val), u65 (val), LocalPlayer (val), u80 (ref), GuiService (val), u73 (ref)
    -- upvalues: expand (val), ScreenGui (val), u178 (val), u79 (ref), u256 (ref), TextLabel (val), rightEdge (val)
    -- upvalues: TextButton (val), u268 (ref), ReplicatedStorage (val), ImageLabel (val), u74 (val)
    local v1, v2
    local TouchEnabled = UserInputService.TouchEnabled
        and UserInputService.PreferredInput == Enum.PreferredInput.Touch

    if not TouchEnabled then
        if u65 and workspace:GetAttribute("RRStoreActive") == true then
            TouchEnabled = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
        else
            TouchEnabled = u65

            if TouchEnabled then
                TouchEnabled = false

                if LocalPlayer:GetAttribute("RRAdmin") == true then
                    TouchEnabled = UserInputService.PreferredInput
                        == Enum.PreferredInput.KeyboardAndMouse
                end
            end
        end
    end

    local v3 = TouchEnabled
        and not u80
            and not GuiService.MenuIsOpen
                and not UserInputService:GetFocusedTextBox()
                    and (if u73 then
                        not LocalPlayer:GetAttribute("RRCityMapOpen")
                    else
                        not LocalPlayer:GetAttribute("RRMenuOpen")
                            and not LocalPlayer:GetAttribute("RRCityMapOpen"))

    if not v3 then
        expand(false)
    elseif u73 then
        if u65 and workspace:GetAttribute("RRStoreActive") == true then
            v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
        else
            v1 = u65

            if v1 then
                v1 = false

                if LocalPlayer:GetAttribute("RRAdmin") == true then
                    v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                end
            end
        end

        if not v1 then
            expand(false)
        end
    end

    ScreenGui.Enabled = v3
    u178.Visible = v3 and u79 and u65 and workspace:GetAttribute("RRStoreActive") == true

    if u256 then
        u256.Visible = v3 and u79
    end

    local v4 = v3

    if v4 then
        if u65 and workspace:GetAttribute("RRStoreActive") == true then
            v4 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
        else
            v4 = u65

            if v4 then
                v4 = false

                if LocalPlayer:GetAttribute("RRAdmin") == true then
                    v4 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                end
            end
        end
    end

    TextLabel.Visible = v4

    if not TouchEnabled then
        return
    end

    local v5 = v3 and rightEdge() or 0
    TextButton.Position = UDim2.fromOffset(v5, 2)
    u178.Position = UDim2.fromOffset(v5 - 50, 2)

    if v3 and u65 and workspace:GetAttribute("RRStoreActive") == true and not u268 then
        u268 = true
        task.spawn(function() -- Line: 109; upvalues: ReplicatedStorage (upval), ImageLabel (upval)
            local RR_StoreArt = ReplicatedStorage:WaitForChild("RR_StoreArt", 10)

            if RR_StoreArt then
                require(RR_StoreArt).apply(ImageLabel, "shop")
            end
        end)
    end

    v1 = v5 - (if not u178.Visible then 52 else 102)

    if u256 and u256.Visible then
        u256.Position = UDim2.fromOffset(v5 - (if not u178.Visible then 50 else 100), 2)
        v1 = v1 - 50
    end

    TextLabel.Position = UDim2.fromOffset(v1, 12)

    if v3 and u74.Perf then
        u74.Perf.Position = UDim2.fromOffset(v1 - (if not TextLabel.Visible then 0 else 86), 16)
    end

    v4 = {"Party", "Report", "Settings"}
    local v6 = nil
    local v7 = nil

    for i, j in v4, v6, v7 do
        v1 = u74[j]

        if v1 then
            v2 = true

            if j == "Report" then
                v2 = workspace:GetAttribute("RRReportsOff") ~= true
            end

            v1.Visible = v3 and u79 and v2

            if v1.Visible then
                v1.Size = UDim2.fromOffset(44, 44)
                v1.Position = UDim2.fromOffset(v5, 50)
                v5 = v5 - 50
            end
        end
    end
end

local function close() -- Line: 201; upvalues: u79 (ref), expand (val), layout (val)
    if u79 then
        expand(false)
        layout()
    end
end

v2.close = close

function v2.registerAdmin(a1, a2)
    -- Line: 206
    -- upvalues: u256 (ref), LocalPlayer (val), ScreenGui (val), u79 (ref), expand (val), layout (val)
    if not u256 and LocalPlayer:GetAttribute("RRAdmin") == true then
        u256 = a1
        a1.Parent = ScreenGui

        a1.Activated:Connect(function()
            -- Line: 210
            -- upvalues: u79 (upval), ScreenGui (upval), LocalPlayer (upval), expand (upval), layout (upval), a2 (val)
            if u79 and ScreenGui.Enabled and LocalPlayer:GetAttribute("RRAdmin") == true then
                if u79 then
                    expand(false)
                    layout()
                end

                a2()
            end
        end)

        layout()
    end
end

u178.Activated:Connect(function()
    -- Line: 217
    -- upvalues: ScreenGui (val), u65 (val), u79 (ref), expand (val), layout (val), LocalPlayer (val), PlayerGui (val)
    if ScreenGui.Enabled and u65 and workspace:GetAttribute("RRStoreActive") == true then
        if u79 then
            expand(false)
            layout()
        end

        if not LocalPlayer:GetAttribute("RRMenuOpen") and not LocalPlayer:GetAttribute("RRCityMapOpen") then
            PlayerGui:SetAttribute("RROpenStore", (os.clock()))
        end
    end
end)

function v2.place(a1, a2, a3, a4, a5)
    -- Line: 225
    -- upvalues: u74 (val), close (val), u78 (ref), u80 (ref), UserInputService (val), u65 (val), LocalPlayer (val)
    -- upvalues: layout (val)
    local v1

    if u74[a1] ~= a2 then
        u74[a1] = a2
        a2.Activated:Connect(close)
    end

    if a3 then
        v1 = a4 == true
        u78 = a3
        u80 = v1
    end

    if a5 then
        u74.Perf = a5
    end

    local TouchEnabled = UserInputService.TouchEnabled
        and UserInputService.PreferredInput == Enum.PreferredInput.Touch

    if not TouchEnabled then
        if u65 and workspace:GetAttribute("RRStoreActive") == true then
            v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
        else
            v1 = u65

            if v1 then
                v1 = false

                if LocalPlayer:GetAttribute("RRAdmin") == true then
                    v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                end
            end
        end

        if not v1 then
            return false
        end
    end

    layout()

    return true
end

TextButton.Activated:Connect(function() -- Line: 236; upvalues: expand (val), u79 (ref), layout (val)
    expand(not u79)
    layout()
end)

local function inside(a1, a2) -- Line: 239
    if a1 and a1.Visible then
        local v1 = a2 - a1.AbsolutePosition
        local v2 = false

        if 0 <= v1.X then
            v2 = false

            if v1.X < a1.AbsoluteSize.X then
                v2 = false

                if 0 <= v1.Y then
                    v2 = v1.Y < a1.AbsoluteSize.Y
                end
            end
        end

        return v2
    end

    return false
end

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 244
    -- upvalues: u65 (val), LocalPlayer (val), UserInputService (val), ScreenGui (val), GuiService (val), u257 (ref)
    -- upvalues: expand (val), u79 (ref), layout (val), u73 (ref), TextButton (val), u256 (ref), u178 (val), u74 (val)
    local v1, v2, v3

    if a1.UserInputType == Enum.UserInputType.Keyboard then
        if u65 and workspace:GetAttribute("RRStoreActive") == true then
            v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
        else
            v1 = u65

            if v1 then
                v1 = false

                if LocalPlayer:GetAttribute("RRAdmin") == true then
                    v1 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                end
            end
        end

        if v1 and ScreenGui.Enabled then
            if not a2
                and not UserInputService:GetFocusedTextBox()
                and not GuiService.MenuIsOpen
                and u257
                and a1.KeyCode == u257 then
                expand(not u79)
                layout()

                return
            end

            if u73 and u79 then
                expand(false)
                layout()
            end

            return
        end
    end

    if not u79 then
        return
    end

    if a1.UserInputType ~= Enum.UserInputType.Touch
        and a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
    end

    v1 = Vector2.new(a1.Position.X, a1.Position.Y)

    if not TextButton then
        v2 = false
    elseif TextButton.Visible then
        v3 = v1 - TextButton.AbsolutePosition
        v2 = false

        if 0 <= v3.X then
            v2 = false

            if v3.X < TextButton.AbsoluteSize.X then
                v2 = false

                if 0 <= v3.Y then
                    v2 = v3.Y < TextButton.AbsoluteSize.Y
                end
            end
        end
    else
        v2 = false
    end

    if not v2 then
        local v4 = u256

        if not v4 then
            v2 = false
        elseif v4.Visible then
            v3 = v1 - v4.AbsolutePosition
            v2 = false

            if 0 <= v3.X then
                v2 = false

                if v3.X < v4.AbsoluteSize.X then
                    v2 = false

                    if 0 <= v3.Y then
                        v2 = v3.Y < v4.AbsoluteSize.Y
                    end
                end
            end
        else
            v2 = false
        end

        if not v2 then
            if not u178 then
                v2 = false
            elseif u178.Visible then
                v3 = v1 - u178.AbsolutePosition
                v2 = false

                if 0 <= v3.X then
                    v2 = false

                    if v3.X < u178.AbsoluteSize.X then
                        v2 = false

                        if 0 <= v3.Y then
                            v2 = v3.Y < u178.AbsoluteSize.Y
                        end
                    end
                end
            else
                v2 = false
            end

            if not v2 then
                local Party = u74.Party

                if not Party then
                    v2 = false
                elseif Party.Visible then
                    v3 = v1 - Party.AbsolutePosition
                    v2 = false

                    if 0 <= v3.X then
                        v2 = false

                        if v3.X < Party.AbsoluteSize.X then
                            v2 = false

                            if 0 <= v3.Y then
                                v2 = v3.Y < Party.AbsoluteSize.Y
                            end
                        end
                    end
                else
                    v2 = false
                end

                if not v2 then
                    local Report = u74.Report

                    if not Report then
                        v2 = false
                    elseif Report.Visible then
                        v3 = v1 - Report.AbsolutePosition
                        v2 = false

                        if 0 <= v3.X then
                            v2 = false

                            if v3.X < Report.AbsoluteSize.X then
                                v2 = false

                                if 0 <= v3.Y then
                                    v2 = v3.Y < Report.AbsoluteSize.Y
                                end
                            end
                        end
                    else
                        v2 = false
                    end

                    if not v2 then
                        local Settings = u74.Settings

                        if not Settings then
                            v2 = false
                        elseif Settings.Visible then
                            v3 = v1 - Settings.AbsolutePosition
                            v2 = false

                            if 0 <= v3.X then
                                v2 = false

                                if v3.X < Settings.AbsoluteSize.X then
                                    v2 = false

                                    if 0 <= v3.Y then
                                        v2 = v3.Y < Settings.AbsoluteSize.Y
                                    end
                                end
                            end
                        else
                            v2 = false
                        end

                        if not v2 then
                            if u79 then
                                expand(false)
                                layout()
                            end
                        end
                    end
                end
            end
        end
    end
end)

for j, k in {"RRMenuOpen", "RRCityMapOpen"} do
    (LocalPlayer:GetAttributeChangedSignal(k)):Connect(layout)
end

;(workspace:GetAttributeChangedSignal("RRStoreActive")):Connect(function()
    -- Line: 258
    -- upvalues: expand (val), layout (val)
    expand(false)
    layout()
end)

;(UserInputService:GetPropertyChangedSignal("TouchEnabled")):Connect(layout)

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
    -- Line: 260
    -- upvalues: expand (val), layout (val)
    expand(false)
    layout()
end)

;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
;(ScreenGui:GetPropertyChangedSignal("AbsolutePosition")):Connect(layout)
;(GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(layout)
UserInputService.TextBoxFocused:Connect(layout)

UserInputService.TextBoxFocusReleased:Connect(function() -- Line: 265; upvalues: layout (val)
    task.defer(layout)
end)

UserInputService.WindowFocusReleased:Connect(close)

local u414 = false

local function schedule() -- Line: 268; upvalues: u414 (ref), UserInputService (val), layout (val)
    if not u414 then
        local TouchEnabled = UserInputService.TouchEnabled
            and UserInputService.PreferredInput == Enum.PreferredInput.Touch

        if TouchEnabled then
            u414 = true
            task.defer(function() -- Line: 271; upvalues: u414 (upval), layout (upval)
                u414 = false
                layout()
            end)
        end
    end
end

local function watch(a1)
    -- Line: 273
    -- upvalues: u295 (val), schedule (val), u414 (ref), UserInputService (val), layout (val)
    local TouchEnabled

    if a1:IsA("ScreenGui") and u295[a1.Name] then
        (a1:GetPropertyChangedSignal("Enabled")):Connect(schedule)

        if not u414 then
            TouchEnabled = UserInputService.TouchEnabled
                and UserInputService.PreferredInput == Enum.PreferredInput.Touch

            if not TouchEnabled then
                return
            end

            u414 = true
            task.defer(function() -- Line: 271; upvalues: u414 (upval), layout (upval)
                u414 = false
                layout()
            end)
        end

        return
    end

    if not a1:IsA("GuiButton") and a1.Name ~= "Actions" then
        return
    end

    local v1 = a1:FindFirstAncestorOfClass("ScreenGui")

    if v1 and u295[v1.Name] then
        for i, j in {"Visible", "AbsolutePosition", "AbsoluteSize"} do
            (a1:GetPropertyChangedSignal(j)):Connect(schedule)
        end

        if not u414 then
            TouchEnabled = UserInputService.TouchEnabled
                and UserInputService.PreferredInput == Enum.PreferredInput.Touch

            if not TouchEnabled then
                return
            end

            u414 = true
            task.defer(function() -- Line: 271; upvalues: u414 (upval), layout (upval)
                u414 = false
                layout()
            end)
        end
    end
end

local v5 = nil
local v6 = nil

for n in u295, v5, v6 do
    v1 = PlayerGui:FindFirstChild(n)

    if v1 then
        watch(v1)

        for m, i5 in v1:GetDescendants() do
            watch(i5)
        end
    end
end

PlayerGui.DescendantAdded:Connect(watch)
layout()

return v2