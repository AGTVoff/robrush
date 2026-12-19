-- Instance: Players.NebulaHub_041.PlayerScripts.RRTutorialSkipClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRTutorialSkipClient
-- Decompile time: 7.84 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local Menus = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Menus"))
local LocalPlayer = Players.LocalPlayer
local u40 = LocalPlayer:WaitForChild("PlayerGui")
local K = Enum.KeyCode.K
local DPadRight = Enum.KeyCode.DPadRight
local u47 = Color3.fromRGB(19, 18, 18)
local u52 = Color3.fromRGB(246, 245, 240)
local u57 = Color3.fromRGB(196, 250, 48)
local u58 = {
    joining_public = true,
    joining_tutorial = true,
    travel_retry = true,
    preview_retry = true,
    preview_handoff_error = true,
    complete = true,
    public_welcome = true,
}

local function make(a1, a2, a3) -- Line: 27
    local v1 = Instance.new(a1)

    for i, j in a3 do
        v1[i] = j
    end

    v1.Parent = a2

    return v1
end

local v1 = {
    Name = "RRTutorialSkip",
    ResetOnSpawn = false,
    DisplayOrder = 121,
    Enabled = false,
    ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
    SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u67 = Instance.new("ScreenGui")

for i, j in v1 do
    u67[i] = j
end

u67.Parent = u40
local v2 = {Name = "SafeArea", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
local u88 = Instance.new("Frame")

for k, n in v2 do
    u88[k] = n
end

u88.Parent = u67
local v3 = {
    Name = "Skip",
    AutoButtonColor = true,
    Text = "Skip tutorial",
    TextTransparency = 0.1,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    Visible = false,
    Selectable = false,
    AnchorPoint = Vector2.new(1, 0),
    Font = Enum.Font.GothamMedium,
    TextColor3 = u52,
    BackgroundColor3 = u47,
}
local u112 = Instance.new("TextButton")

for m, i5 in v3 do
    u112[m] = i5
end

u112.Parent = u88
v3 = {
    Transparency = 0.7,
    Thickness = 1,
    Color = u52,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}
local UIStroke = Instance.new("UIStroke")

for i6, i7 in v3 do
    UIStroke[i6] = i7
end

UIStroke.Parent = u112
local v4 = {
    Name = "Confirm",
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Visible = false,
    Selectable = false,
    ZIndex = 5,
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(0, 0, 0),
}
local u156 = Instance.new("TextButton")

for i8, i9 in v4 do
    u156[i8] = i9
end

u156.Parent = u88
local v5 = {
    Name = "Panel",
    BackgroundTransparency = 0.03,
    BorderSizePixel = 0,
    ZIndex = 6,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    BackgroundColor3 = u47,
}
local u182 = Instance.new("Frame")

for i10, i11 in v5 do
    u182[i10] = i11
end

u182.Parent = u156
v5 = {Thickness = 1, Color = u57, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
local UIStroke_2 = Instance.new("UIStroke")

for i12, i13 in v5 do
    UIStroke_2[i12] = i13
end

UIStroke_2.Parent = u182
local v6 = {
    Name = "Title",
    Text = "Skip the tutorial?",
    BackgroundTransparency = 1,
    ZIndex = 7,
    Font = Enum.Font.GothamBold,
    TextColor3 = u57,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
}
local u221 = Instance.new("TextLabel")

for i14, i15 in v6 do
    u221[i14] = i15
end

u221.Parent = u182
local v7 = {
    Name = "Body",
    Text = "This game is pretty complicated. Are you sure you want to skip the tutorial?",
    TextWrapped = true,
    BackgroundTransparency = 1,
    ZIndex = 7,
    Font = Enum.Font.GothamMedium,
    TextColor3 = u52,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
}
local u242 = Instance.new("TextLabel")

for i16, i17 in v7 do
    u242[i16] = i17
end

u242.Parent = u182

local function choice(a1, a2, a3) -- Line: 65; upvalues: u182 (val), u47 (val), u52 (val), u57 (val)
    local v1 = u182
    local v2 = {
        BorderSizePixel = 0,
        AutoButtonColor = true,
        ZIndex = 7,
        Name = a1,
        Text = a2,
        Font = Enum.Font.GothamBold,
    }
    v2.TextColor3 = a3 and u47 or u52
    v2.BackgroundColor3 = a3 and u57 or Color3.fromRGB(40, 40, 36)
    local v3 = Instance.new("TextButton")

    for i, j in v2 do
        v3[i] = j
    end

    v3.Parent = v1

    if not a3 then
        v1 = {
            Transparency = 0.6,
            Thickness = 1,
            Color = u52,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }
        local UIStroke = Instance.new("UIStroke")

        for k, n in v1 do
            UIStroke[k] = n
        end

        UIStroke.Parent = v3
    end

    return v3
end

local v8 = {
    Name = "No",
    Text = "No, keep playing",
    BorderSizePixel = 0,
    AutoButtonColor = true,
    ZIndex = 7,
    Font = Enum.Font.GothamBold,
    TextColor3 = u47 or u52,
}
local v9 = u57 or Color3.fromRGB(40, 40, 36)
v8.BackgroundColor3 = v9
local u277 = Instance.new("TextButton")

for i18, i19 in v8 do
    u277[i18] = i19
end

u277.Parent = u182
local u295 = choice("Yes", "Yes, skip", false)
u277.NextSelectionRight = u295
u295.NextSelectionLeft = u277
local u296 = false
local u297 = false

local function inputKind() -- Line: 79; upvalues: UserInputService (val)
    local PreferredInput = UserInputService.PreferredInput

    if PreferredInput == Enum.PreferredInput.Touch then
        return "touch"
    end

    if PreferredInput == Enum.PreferredInput.Gamepad then
        return "pad"
    end

    return "keys"
end

local function lesson() -- Line: 85; upvalues: u40 (val), LocalPlayer (val), u58 (val)
    local RobRushLoading = u40:FindFirstChild("RobRushLoading")

    if RobRushLoading and RobRushLoading.Enabled then
        return false
    end

    local Attribute = LocalPlayer:GetAttribute("RRTutorialStep")
    local v1 = false

    if Attribute ~= nil then
        v1 = not u58[Attribute]

        if v1 then
            v1 = false

            if LocalPlayer:GetAttribute("RRTutorialSolo") == true then
                v1 = not LocalPlayer:GetAttribute("RRTravelling")
            end
        end
    end

    return v1
end

local function card() -- Line: 92; upvalues: u40 (val)
    local RRTutorial = u40:FindFirstChild("RRTutorial")
    local Enabled = RRTutorial and RRTutorial.Enabled and RRTutorial:FindFirstChild("Objective", true)

    return Enabled and Enabled:IsA("GuiObject") and Enabled or nil
end

local function layout()
    -- Line: 98
    -- upvalues: u88 (val), UserInputService (val), u112 (val), u40 (val), u221 (val), u242 (val), u277 (val)
    -- upvalues: u295 (val), u182 (val)
    local AbsoluteSize = u88.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local u15 = math.clamp(AbsoluteSize.X / 1280, 0.75, (math.max(1, AbsoluteSize.Y / 720)))

        local function px(a1) -- Line: 103; upvalues: u15 (val)
            return (math.round(a1 * u15))
        end

        local PreferredInput = UserInputService.PreferredInput
        local v1 = if PreferredInput ~= Enum.PreferredInput.Touch then
            if PreferredInput ~= Enum.PreferredInput.Gamepad then "keys" else "pad"
        else
            "touch"
        u112.Text = if v1 ~= "keys" then
            if v1 ~= "pad" then "Skip tutorial" else "Skip tutorial  [D-pad →]"
        else
            "Skip tutorial  [K]"
        u112.TextSize = math.round(15 * u15)
        local fromOffset = UDim2.fromOffset
        local v2 = math.round((if v1 ~= "pad" then if v1 ~= "keys" then 130 else 168 else 212) * u15)
        local v3 = math.round(30 * u15)
        u112.Size = fromOffset(v2, (math.max(if v1 ~= "touch" then 26 else 36, v3)))
        local RRTutorial = u40:FindFirstChild("RRTutorial")
        local Enabled = RRTutorial
            and RRTutorial.Enabled and RRTutorial:FindFirstChild("Objective", true)
        v1 = Enabled and Enabled:IsA("GuiObject") and Enabled or nil

        if v1 then
            local AbsolutePosition = u88.AbsolutePosition
            u112.Position = UDim2.fromOffset(v1.AbsolutePosition.X + v1.AbsoluteSize.X - AbsolutePosition.X, v1.AbsolutePosition.Y + v1.AbsoluteSize.Y - AbsolutePosition.Y + math.round(6 * u15))
        end

        v1 = math.round(22 * u15)
        local v4 = math.min(math.round(560 * u15), AbsoluteSize.X - 2 * (math.round(16 * u15)))
        local v5 = v4 - 2 * v1
        local v6 = math.round(26 * u15)
        local v7 = math.round(22 * u15)
        u221.TextSize = v6
        u242.TextSize = v7
        v6 = math.round(19 * u15)
        v7 = math.round(19 * u15)
        u277.TextSize = v6
        u295.TextSize = v7
        local v8 = u221.TextSize + math.round(6 * u15)
        v2 = (math.ceil(((game:GetService("TextService")):GetTextSize(u242.Text, u242.TextSize, u242.Font, (Vector2.new(v5 - 3, 2048)))).Y))
            + math.round(4 * u15)
        v6 = math.max(44, (math.round(48 * u15)))
        v7 = math.round(14 * u15)
        local v9 = v5 < 360 and v6 * 2 + math.round(10 * u15) or v6
        u182.Size = UDim2.fromOffset(v4, v1 + v8 + math.round(8 * u15) + v2 + v7 + v9 + v1)
        local v10 = UDim2.fromOffset(v1, v1)
        local v11 = UDim2.fromOffset(v5, v8)
        u221.Position = v10
        u221.Size = v11
        v10 = UDim2.fromOffset(v1, v1 + v8 + math.round(8 * u15))
        v11 = UDim2.fromOffset(v5, v2)
        u242.Position = v10
        u242.Size = v11
        v9 = v1 + v8 + math.round(8 * u15) + v2 + v7

        if v3 then
            v10 = UDim2.fromOffset(v1, v9)
            v11 = UDim2.fromOffset(v5, v6)
            u277.Position = v10
            u277.Size = v11
            v10 = UDim2.fromOffset(v1, v9 + v6 + math.round(10 * u15))
            v11 = UDim2.fromOffset(v5, v6)
            u295.Position = v10
            u295.Size = v11

            return
        end

        v7 = math.floor((v5 - (math.round(12 * u15))) / 2)
        v10 = UDim2.fromOffset(v1, v9)
        v11 = UDim2.fromOffset(v7, v6)
        u277.Position = v10
        u277.Size = v11
        v10 = UDim2.fromOffset(v1 + v7 + math.round(12 * u15), v9)
        v11 = UDim2.fromOffset(v5 - v7 - math.round(12 * u15), v6)
        u295.Position = v10
        u295.Size = v11
    end
end

local function setAsking(a1)
    -- Line: 139
    -- upvalues: u296 (ref), u156 (val), Menus (val), layout (val), UserInputService (val), GuiService (val), u277 (val)
    -- upvalues: u67 (val)
    if u296 == a1 then
        return
    end

    u296 = a1
    u156.Visible = a1

    Menus.set("tutorialSkip", a1)

    if not a1 then
        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(u67) then
            GuiService.SelectedObject = nil
        end

        return
    end

    layout()

    local PreferredInput = UserInputService.PreferredInput

    if (if PreferredInput ~= Enum.PreferredInput.Touch then
        if PreferredInput ~= Enum.PreferredInput.Gamepad then "keys" else "pad"
    else
        "touch")
        ~= "pad" then
        return
    end

    GuiService.SelectedObject = u277
end

local function ask()
    -- Line: 152
    -- upvalues: u296 (ref), u297 (ref), lesson (val), u40 (val), LocalPlayer (val), u156 (val), Menus (val)
    -- upvalues: layout (val), UserInputService (val), GuiService (val), u277 (val)
    if not u296 and not u297 and lesson() then
        local RRTutorial = u40:FindFirstChild("RRTutorial")
        local Enabled = RRTutorial
            and RRTutorial.Enabled and RRTutorial:FindFirstChild("Objective", true)

        if Enabled and Enabled:IsA("GuiObject") and Enabled or nil then
            if not LocalPlayer:GetAttribute("RRMenuOpen") and not LocalPlayer:GetAttribute("RRCityMapOpen") then
                if u296 == true then
                    return
                end

                u296 = true
                u156.Visible = true

                Menus.set("tutorialSkip", true)
                layout()

                local PreferredInput = UserInputService.PreferredInput

                if (if PreferredInput ~= Enum.PreferredInput.Touch then
                    if PreferredInput ~= Enum.PreferredInput.Gamepad then "keys" else "pad"
                else
                    "touch")
                    == "pad" then
                    GuiService.SelectedObject = u277
                end
            end
        end
    end
end

local function answer(a1)
    -- Line: 157
    -- upvalues: u296 (ref), u156 (val), Menus (val), GuiService (val), u67 (val), u297 (ref), ReplicatedStorage (val)
    -- upvalues: lesson (val)
    if not u296 then
        return
    end

    if u296 ~= false then
        u296 = false
        u156.Visible = false

        Menus.set("tutorialSkip", false)

        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(u67) then
            GuiService.SelectedObject = nil
        end
    end

    if a1 and not u297 then
        local RRTutorialInput = ReplicatedStorage:FindFirstChild("RRTutorialInput")

        if not RRTutorialInput then
            return
        end

        u297 = true
        RRTutorialInput:FireServer("skip")

        task.delay(
            5,
            function() -- Line: 166; upvalues: lesson (upval), u297 (upval)
                if lesson() then
                    u297 = false
                end
            end
        )
    end
end

u112.Activated:Connect(ask)

u277.Activated:Connect(function()
    -- Line: 170
    -- upvalues: u296 (ref), u156 (val), Menus (val), GuiService (val), u67 (val)
    if not u296 or u296 == false then
        return
    end

    u296 = false
    u156.Visible = false

    Menus.set("tutorialSkip", false)

    local SelectedObject = GuiService.SelectedObject

    if SelectedObject and SelectedObject:IsDescendantOf(u67) then
        GuiService.SelectedObject = nil
    end
end)

u295.Activated:Connect(function() -- Line: 171; upvalues: answer (val)
    answer(true)
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 172
    -- upvalues: u296 (ref), u156 (val), Menus (val), GuiService (val), u67 (val), UserInputService (val), K (val)
    -- upvalues: DPadRight (val), ask (val)
    if not u296 then
        if not a2 and not UserInputService:GetFocusedTextBox() then
            if a1.KeyCode == K or a1.KeyCode == DPadRight then
                ask()
            end

            return
        end

        return
    end

    if a1.KeyCode == Enum.KeyCode.ButtonB then
        if not u296 or u296 == false then
            return
        end

        u296 = false
        u156.Visible = false

        Menus.set("tutorialSkip", false)

        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(u67) then
            GuiService.SelectedObject = nil
        end
    end
end)

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(layout)
;(u88:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)

local u356 = 0
RunService.Heartbeat:Connect(function(a1)
    -- Line: 184
    -- upvalues: u356 (ref), lesson (val), u296 (ref), u156 (val), Menus (val), GuiService (val), u67 (val), u40 (val)
    -- upvalues: u297 (ref), LocalPlayer (val), u112 (val), layout (val)
    local v1
    u356 = u356 + a1

    if u356 < 0.15 then
        return
    end

    u356 = 0
    local v2 = lesson()

    if u296 and not v2 and u296 ~= false then
        u296 = false
        u156.Visible = false

        Menus.set("tutorialSkip", false)

        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(u67) then
            GuiService.SelectedObject = nil
        end
    end

    if not v2 then
        v1 = nil
    else
        local RRTutorial = u40:FindFirstChild("RRTutorial")
        local Enabled = RRTutorial
            and RRTutorial.Enabled and RRTutorial:FindFirstChild("Objective", true)
        v1 = Enabled and Enabled:IsA("GuiObject") and Enabled or nil
    end

    v2 = false

    if v1 ~= nil then
        v2 = not u297
            and not u296
                and not LocalPlayer:GetAttribute("RRMenuOpen")
                    and not LocalPlayer:GetAttribute("RRCityMapOpen")
    end

    u67.Enabled = u296 or v2
    u112.Visible = v2

    if v2 then
        layout()
    end
end)