-- Instance: ReplicatedStorage.RR_TouchEditor
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_TouchEditor
-- Decompile time: 10.02 ms

local v1
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local LS_TouchInput = require(ReplicatedStorage:WaitForChild("LS_TouchInput"))
local RR_TouchLayout = require(ReplicatedStorage:WaitForChild("RR_TouchLayout"))
local u32 = Color3.fromRGB(22, 24, 28)
local u37 = Color3.fromRGB(48, 52, 58)
local u43 = Color3.fromRGB(200, 245, 60)
local u49 = Color3.new(1, 1, 1)
local u54 = Color3.fromRGB(192, 198, 202)
local u58 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u62 = Font.new(u58.Family, Enum.FontWeight.Medium)
local u63 = {Fire = "Main action", Aim = "Aim", Crouch = "Crouch", Jump = "Jump"}

local function make(a1, a2, a3) -- Line: 12
    local v1 = Instance.new(a1)

    for i, j in a3 do
        v1[i] = j
    end

    v1.Parent = a2

    return v1
end

local function corner(a1, a2) -- Line: 18
    local v1 = {CornerRadius = UDim.new(0, a2)}
    local UICorner = Instance.new("UICorner")

    for i, j in v1 do
        UICorner[i] = j
    end

    UICorner.Parent = a1
end

local function label(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 19; upvalues: u58 (val), u49 (val)
    local v1 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(a3, a4),
        Size = UDim2.fromOffset(a5, a6),
        FontFace = a9 or u58,
        TextColor3 = a8 or u49,
        Text = a2,
        TextSize = a7,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function button(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 23
    -- upvalues: u58 (val), u32 (val), u49 (val), u43 (val), u37 (val)
    local v1 = {
        Selectable = false,
        BorderSizePixel = 0,
        Name = a2,
        Position = UDim2.fromOffset(a4, a5),
        Size = UDim2.fromOffset(a6, 44),
        FontFace = u58,
    }
    v1.TextSize = if a6 ~= 44 then 14 else 22
    v1.Text = a3
    v1.TextColor3 = a8 and u32 or u49
    v1.BackgroundColor3 = a8 and u43 or u37
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {CornerRadius = UDim.new(0, 6)}
    local UICorner = Instance.new("UICorner")

    for k, n in v1 do
        UICorner[k] = n
    end

    UICorner.Parent = v2
    v2.Activated:Connect(a7)

    return v2
end

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: u32 (val), LS_TouchInput (val), label (val), u54 (val), u62 (val), u43 (val), u58 (val), u49 (val)
    -- upvalues: RR_TouchLayout (val), u63 (val), button (val), ReplicatedStorage (val), GuiService (val)
    -- upvalues: UserInputService (val)
    local JumpButton, TouchGui, UICorner_4, v1, v2, v3, v4, v5, v6
    local v7 = {
        Name = "RRTouchEditor",
        DisplayOrder = 160,
        ResetOnSpawn = false,
        ClipToDeviceSafeArea = false,
        ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
        SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local u10 = Instance.new("ScreenGui")

    for i, j in v7 do
        u10[i] = j
    end

    u10.Parent = a1
    local v8 = {Name = "Canvas", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local u813 = Instance.new("Frame")

    for k, n in v8 do
        u813[k] = n
    end

    u813.Parent = u10
    v8 = {
        Name = "Backdrop",
        Text = "",
        AutoButtonColor = false,
        Modal = true,
        Selectable = false,
        BackgroundTransparency = 0.44,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(2, 2),
        BackgroundColor3 = Color3.fromRGB(9, 12, 15),
    }
    local TextButton = Instance.new("TextButton")

    for m, i5 in v8 do
        TextButton[m] = i5
    end

    TextButton.Parent = u813
    local v9 = {
        Name = "Panel",
        BorderSizePixel = 0,
        ZIndex = 4,
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.fromOffset(252, 252),
        BackgroundColor3 = u32,
    }
    local u90 = Instance.new("Frame")

    for i6, i7 in v9 do
        u90[i6] = i7
    end

    u90.Parent = u813
    v9 = {CornerRadius = UDim.new(0, 10)}
    local UICorner = Instance.new("UICorner")

    for i8, i9 in v9 do
        UICorner[i8] = i9
    end

    UICorner.Parent = u90
    local u127 = Instance.new("UIScale")

    for i10, i11 in {} do
        u127[i10] = i11
    end

    u127.Parent = u90
    local u140 = "Jump"
    local u856 = {}
    local u833 = {}
    local u143 = false
    local u145 = a2
    local u146 = nil
    local u147 = nil
    local u835 = nil

    local function watch(a1, a2) -- Line: 48; upvalues: u833 (val)
        table.insert(u833, (a1:Connect(a2)))
    end

    local function finish(a1)
        -- Line: 49
        -- upvalues: u143 (ref), u833 (val), LS_TouchInput (upval), u10 (val), a3 (val), u145 (ref)
        if u143 then
            return
        end

        u143 = true

        for i, j in u833 do
            j:Disconnect()
        end

        if LS_TouchInput.previewHUD then
            LS_TouchInput.previewHUD(false)
        end

        u10:Destroy()
        a3(a1 and u145 or nil)
    end

    label(u90, "CUSTOMIZE HUD", 14, 9, 224, 24, 17)

    local u172 = label(u90, "Drag a button to move it.", 14, 33, 224, 20, 13, u54, u62)
    local u182 = label(u90, "", 14, 58, 224, 24, 16, u43)

    label(u90, "Size", 14, 87, 72, 44, 14)
    label(u90, "Opacity", 14, 139, 72, 44, 14)

    local u209 = label(u90, "", 128, 87, 66, 44, 14)
    local u218 = label(u90, "", 128, 139, 66, 44, 14)
    u209.TextXAlignment = Enum.TextXAlignment.Center
    u218.TextXAlignment = Enum.TextXAlignment.Center
    local v10 = {
        Name = "SightPreview",
        Text = "SIGHT",
        TextSize = 10,
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        FontFace = u58,
        AnchorPoint = Vector2.new(0.5, 0.5),
        TextColor3 = u49,
        BackgroundColor3 = u32,
    }
    local u232 = Instance.new("TextLabel")

    for i12, i13 in v10 do
        u232[i12] = i13
    end

    u232.Parent = u813
    v10 = {CornerRadius = UDim.new(0, 32)}
    local UICorner_2 = Instance.new("UICorner")

    for i14, i15 in v10 do
        UICorner_2[i14] = i15
    end

    UICorner_2.Parent = u232
    v10 = {Transparency = 0.61, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u49}
    local UIStroke = Instance.new("UIStroke")

    for i16, i17 in v10 do
        UIStroke[i16] = i17
    end

    UIStroke.Parent = u232
    local u290 = Instance.new("TextLabel")

    for i18, i19 in {
        Name = "ReloadPreview",
        Text = "RELOAD",
        TextSize = 13,
        BackgroundTransparency = 0.23,
        BorderSizePixel = 0,
        FontFace = u58,
        TextColor3 = u49,
        BackgroundColor3 = u32,
    } do
        u290[i18] = i19
    end

    u290.Parent = u813
    local v11 = {CornerRadius = UDim.new(0, 8)}
    local UICorner_3 = Instance.new("UICorner")

    for i20, i21 in v11 do
        UICorner_3[i20] = i21
    end

    UICorner_3.Parent = u290
    v11 = {Transparency = 0.55, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u49}
    local UIStroke_2 = Instance.new("UIStroke")

    for i22, i23 in v11 do
        UIStroke_2[i22] = i23
    end

    UIStroke_2.Parent = u290

    local function render()
        -- Line: 74
        -- upvalues: u147 (ref), u146 (ref), u290 (val), RR_TouchLayout (upval), u232 (val), u182 (val), u63 (upval)
        -- upvalues: u140 (ref), u856 (val), u43 (upval), u49 (upval), u209 (val), u218 (val)
        local base, v1, v2

        if not u147 then
            return
        end

        local reload = u146.reload
        u290.Position = UDim2.fromOffset(reload.x, reload.y)
        u290.Size = UDim2.fromOffset(reload.w, reload.h)
        local v3 = RR_TouchLayout.sight(u146, u147)
        u232.Visible = v3 ~= nil

        if v3 then
            u232.Position = UDim2.fromOffset(v3.x, v3.y)
            u232.Size = UDim2.fromOffset(v3.d, v3.d)
        end

        u182.Text = u63[u140]
        local v4 = nil
        local v5 = nil

        for i, j in u856, v4, v5 do
            v3 = u147[i]
            base = j.base
            base.Position = UDim2.fromOffset(v3.x, v3.y)
            base.Size = UDim2.fromOffset(v3.d, v3.d)
            v2 = i == u140 and u43 or u49
            j.line.Color = v2
            v2 = if not v1 then 1 else 2.5
            j.line.Thickness = v2
            j.line.Transparency = if not v1 then 1 - 0.65 * v3.a / 100 else 0
            base.BackgroundTransparency = 1 - 0.5 * v3.a / 100
            j.icon.ImageTransparency = 1 - 0.92 * v3.a / 100
            j.text.TextTransparency = 1 - v3.a / 100
        end

        u209.Text = u147[u140].s .. "%"
        u218.Text = u147[u140].a .. "%"
    end

    local function refit()
        -- Line: 102
        -- upvalues: u813 (val), u143 (ref), u835 (ref), u146 (ref), RR_TouchLayout (upval), LS_TouchInput (upval)
        -- upvalues: u127 (val), u90 (val), u147 (ref), u145 (ref), render (val)
        local AbsoluteSize = u813.AbsoluteSize

        if not u143 and not (AbsoluteSize.X < 100) and not (AbsoluteSize.Y < 100) then
            u835 = nil
            u146 = RR_TouchLayout.region(LS_TouchInput, AbsoluteSize)
            u127.Scale = math.min(1.15, (AbsoluteSize.X * 0.4 - 14) / 252, (AbsoluteSize.Y - u146.top - 12) / 252)
            u90.Position = UDim2.fromOffset(8, (math.round((u146.top + AbsoluteSize.Y) * 0.5)))
            u147 = RR_TouchLayout.resolve(u146, u145)

            render()
        end
    end

    local function change(a1, a2, a3, a4)
        -- Line: 112
        -- upvalues: RR_TouchLayout (upval), u146 (ref), u147 (ref), u140 (ref), u172 (val), u145 (ref), render (val)
        local v1 = RR_TouchLayout.place(u146, u147, u140, a1, a2, a3, a4)

        if not v1 then
            u172.Text = "Move another button for space."
            return
        end

        local v2 = table.clone(u147)
        v2[u140] = v1

        if not RR_TouchLayout.sight(u146, v2) then
            u172.Text = "Leave room for SIGHT."
            return
        end

        u145 = RR_TouchLayout.pack(u146, v2)
        render()
    end

    local function step(a1, a2)
        -- Line: 122
        -- upvalues: u147 (ref), u835 (ref), u140 (ref), u146 (ref), u172 (val), u145 (ref), RR_TouchLayout (upval)
        -- upvalues: render (val), change (val)
        if u147 and not u835 then
            local v1 = u147[u140]
            local v2 = u140
            local v3 = math.max(80, (math.ceil(4350 / u146.base[v2].d)))
            local v4 = math.clamp(v1.s + a1, v3, 140)
            v3 = math.clamp(v1.a + a2, 30, 100)
            u172.Text = "Drag a button to move it."

            if a1 ~= 0 and v1.s == v4 then
                u172.Text = if not (a1 < 0) then "Maximum size reached." else "Minimum tap size reached."
                return
            end

            if v4 ~= v1.s then
                change(v1.x, v1.y, v4, v3)
                return
            end

            u147[u140] = (table.clone(v1))
            u147[u140].a = v3
            u145 = RR_TouchLayout.pack(u146, u147)

            render()
        end
    end

    button(
        u90,
        "Smaller",
        "−",
        84,
        87,
        44,
        function() -- Line: 139; upvalues: step (val)
            step(-10, 0)
        end
    )

    button(
        u90,
        "Larger",
        "+",
        194,
        87,
        44,
        function() -- Line: 140; upvalues: step (val)
            step(10, 0)
        end
    )

    button(
        u90,
        "Dimmer",
        "−",
        84,
        139,
        44,
        function() -- Line: 141; upvalues: step (val)
            step(0, -10)
        end
    )

    button(
        u90,
        "Brighter",
        "+",
        194,
        139,
        44,
        function() -- Line: 142; upvalues: step (val)
            step(0, 10)
        end
    )

    button(
        u90,
        "Reset",
        "Reset",
        12,
        196,
        67,
        function() -- Line: 143; upvalues: u145 (ref), refit (val), u172 (val)
            u145 = {}
            refit()

            u172.Text = "Save to apply defaults."
        end
    )

    button(
        u90,
        "Cancel",
        "Cancel",
        85,
        196,
        76,
        function() -- Line: 148; upvalues: finish (val)
            finish(false)
        end
    )

    button(
        u90,
        "Save",
        "Save",
        167,
        196,
        73,
        function() -- Line: 149; upvalues: finish (val)
            finish(true)
        end,
        true
    )

    local v12 = ReplicatedStorage.LS_TouchInput:GetAttribute("IconAtlas") or ""
    local v13 = {
        Crouch = Vector2.zero,
        Aim = Vector2.new(128, 0),
        Fire = Vector2.new(0, 128),
    }
    local v14 = nil
    local v15 = nil

    for i24, i25 in RR_TouchLayout.order, v14, v15 do
        v2 = {
            Active = true,
            BorderSizePixel = 0,
            ZIndex = 2,
            Name = i25,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = u32,
        }
        v1 = Instance.new("Frame")

        for i26, i27 in v2 do
            v1[i26] = i27
        end

        v1.Parent = u813
        v2 = {CornerRadius = UDim.new(0, 100)}
        UICorner_4 = Instance.new("UICorner")

        for i28, i29 in v2 do
            UICorner_4[i28] = i29
        end

        UICorner_4.Parent = v1
        v3 = {ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
        v2 = Instance.new("UIStroke")

        for i30, i31 in v3 do
            v2[i30] = i31
        end

        v2.Parent = v1
        v4 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            ScaleType = Enum.ScaleType.Fit,
        }
        v3 = Instance.new("ImageLabel")

        for i32, i33 in v4 do
            v3[i32] = i33
        end

        v3.Parent = v1

        if not v13[i25] then
            TouchGui = v16:FindFirstChild("TouchGui")
            JumpButton = TouchGui and TouchGui:FindFirstChild("JumpButton", true)

            if JumpButton and JumpButton:IsA("ImageButton") then
                v3.Image = JumpButton.Image
                v3.ImageRectSize = JumpButton.ImageRectSize
                v3.ImageRectOffset = JumpButton.ImageRectOffset
            end
        else
            v3.Image = v12
            v3.ImageRectSize = Vector2.new(128, 128)
            v3.ImageRectOffset = v13[i25]
        end

        v6 = if i25 ~= "Jump" then 11 else 26
        v4 = label(v1, if i25 ~= "Jump" then if i25 ~= "Fire" then i25 else "Action" else "↑", 0, 0, 1, 1, v6)
        v4.Size = UDim2.fromScale(1, 1)
        v4.TextXAlignment = Enum.TextXAlignment.Center

        LS_TouchInput.watchImage(v3, v4)()

        u856[i25] = {base = v1, line = v2, icon = v3, text = v4}
        v5 = {ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset}
        v4 = Instance.new("UIDragDetector")

        for i34, i35 in v5 do
            v4[i34] = i35
        end

        v4.Parent = v1
        v4.DragStart:Connect(function(a1)
            -- Line: 177
            -- upvalues: u835 (ref), u147 (ref), u140 (ref), i25 (val), u172 (val), render (val)
            if not u835 and u147 then
                u140 = i25
                local v1 = u147[i25]
                u835 = {name = i25, at = a1, from = Vector2.new(v1.x, v1.y)}
                u172.Text = if i25 ~= "Aim" then
                    "Drag a button to move it."
                else
                    "SIGHT follows Aim automatically."

                render()
            end
        end)

        v4.DragContinue:Connect(function(a1) -- Line: 185; upvalues: u835 (ref), i25 (val), u147 (ref), change (val)
            if u835 and u835.name == i25 then
                local v1 = u835.from + (a1 - u835.at)
                local v2 = u147[i25]

                change(v1.X, v1.Y, v2.s, v2.a)
            end
        end)

        v4.DragEnd:Connect(function() -- Line: 191; upvalues: u835 (ref), i25 (val)
            if u835 and u835.name == i25 then
                u835 = nil
            end
        end)
    end

    table.insert(u833, ((u813:GetPropertyChangedSignal("AbsoluteSize")):Connect(refit)))
    table.insert(u833, ((GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(refit)))

    table.insert(
        u833,
        ((UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
            -- Line: 197
            -- upvalues: UserInputService (upval), finish (val)
            if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
                finish(false)
            end
        end))
    )

    table.insert(
        u833,
        (UserInputService.WindowFocusReleased:Connect(function() -- Line: 200; upvalues: u835 (ref)
            u835 = nil
        end))
    )

    refit()

    if LS_TouchInput.previewHUD then
        LS_TouchInput.previewHUD(true)
    end

    return function() -- Line: 203; upvalues: finish (val)
        finish(false)
    end
end