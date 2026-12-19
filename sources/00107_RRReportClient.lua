-- Instance: Players.NebulaHub_041.PlayerScripts.RRReportClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRReportClient
-- Decompile time: 85.01 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local RRReport = ReplicatedStorage:WaitForChild("RRReport")
local Y = Enum.KeyCode.Y
local DPadLeft = Enum.KeyCode.DPadLeft
local u2028 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u1947 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
local u2031 = Color3.fromRGB(22, 24, 28)
local u2034 = Color3.fromRGB(46, 49, 44)
local u1950 = Color3.fromRGB(104, 111, 96)
local u2037 = Color3.fromRGB(197, 247, 53)
local u2040 = Color3.fromRGB(249, 247, 235)
local u2043 = Color3.fromRGB(170, 172, 160)
local u2046 = Color3.fromRGB(240, 96, 84)
local u2049 = {
    {"fly", "Flying"},
    {"wall", "Through a wall"},
    {"aim", "Aimbot"},
    {"speed", "Speed or teleport"},
    {"other", "Something else"},
}
local u2052 = {}

for i, j in u2049 do
    u2052[j[1]] = j[2]
end

local u2055 = {city = "Looty Bay", sands = "Looty Sands"}

local function v10(a1, a2, a3) -- Line: 26
    local v1 = Instance.new(a1)

    for i, j in a3 do
        v1[i] = j
    end

    v1.Parent = a2

    return v1
end

local function v11(a1, a2) -- Line: 32
    local v1 = {CornerRadius = UDim.new(0, a2 or 6)}
    local v2 = Instance.new("UICorner")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function v12(a1, a2, a3) -- Line: 33; upvalues: u1950 (val)
    local v1 = {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Thickness = a3 or 1,
        Color = a2 or u1950,
    }
    local v2 = Instance.new("UIStroke")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    return v2
end

local function text(a1, a2) -- Line: 36; upvalues: u1947 (val), u2040 (val)
    local v1 = {
        BackgroundTransparency = 1,
        TextSize = 12,
        Text = "",
        FontFace = u1947,
        TextColor3 = u2040,
        TextXAlignment = Enum.TextXAlignment.Left,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    for k, n in a2 do
        v2[k] = n
    end

    return v2
end

local function button(a1, a2) -- Line: 42; upvalues: u2034 (val), u2028 (val), u2040 (val)
    local v1 = Instance.new("TextButton")

    for i, j in {
        BorderSizePixel = 0,
        TextSize = 13,
        AutoButtonColor = true,
        Text = "",
        BackgroundColor3 = u2034,
        FontFace = u2028,
        TextColor3 = u2040,
    } do
        v1[i] = j
    end

    v1.Parent = a1

    for k, n in a2 do
        v1[k] = n
    end

    local v2 = {CornerRadius = UDim.new(0, 6)}
    local v3 = Instance.new("UICorner")

    for m, i5 in v2 do
        v3[m] = i5
    end

    v3.Parent = v1

    return v1
end

local function v13() -- Line: 49
    return workspace:GetAttribute("RRReportsOff") == true
end

local function inputKind() -- Line: 50; upvalues: UserInputService (val)
    local success, err = pcall(function() -- Line: 51; upvalues: UserInputService (upval)
        return UserInputService.PreferredInput
    end)

    if success and err == Enum.PreferredInput.Gamepad then
        return "pad"
    end

    if success and err == Enum.PreferredInput.Touch then
        return "touch"
    end

    if not success and UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        return "touch"
    end

    return "keys"
end

local function viewport() -- Line: 57
    local CurrentCamera = workspace.CurrentCamera
    return CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(1280, 720)
end

local u2066 = nil

task.spawn(function() -- Line: 63; upvalues: ReplicatedStorage (val), u2066 (ref)
    local RobRushCharacter = ReplicatedStorage:WaitForChild("RobRushCharacter", 30)
    local Menus = RobRushCharacter and RobRushCharacter:WaitForChild("Menus", 10)

    if Menus then
        local success, err = pcall(require, Menus)

        if success and type(err) == "table" and err.set then
            u2066 = err
        end
    end
end)

local function v14(a1, a2) -- Line: 71; upvalues: u2066 (ref)
    if u2066 then
        u2066.set(a1, a2)
    end
end

local v15 = {
    Name = "RRReportTop",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 157,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local v16 = Instance.new("ScreenGui")

for k, n in v15 do
    v16[k] = n
end

v16.Parent = PlayerGui
local v17 = {
    Name = "Toast",
    BackgroundTransparency = 0.05,
    BorderSizePixel = 0,
    TextSize = 14,
    Text = "",
    Visible = false,
    ZIndex = 50,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 96),
    Size = UDim2.fromOffset(440, 36),
    BackgroundColor3 = u2031,
    FontFace = u2028,
    TextColor3 = u2037,
}
local u2072 = Instance.new("TextLabel")

for m, i5 in v17 do
    u2072[m] = i5
end

u2072.Parent = v16
local v18 = {CornerRadius = UDim.new(0, 6)}
v17 = Instance.new("UICorner")

for i6, i7 in v18 do
    v17[i6] = i7
end

v17.Parent = u2072
v18 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
v17 = Instance.new("UIStroke")

for i8, i9 in v18 do
    v17[i8] = i9
end

v17.Parent = u2072
local u2075 = 0

function v18(a1, a2) -- Line: 83; upvalues: u2075 (ref), u2072 (val), u2046 (val), u2037 (val)
    u2075 = u2075 + 1
    local u4 = u2075
    u2072.Text = a1
    u2072.TextColor3 = a2 and u2046 or u2037
    u2072.Visible = true

    task.delay(
        4,
        function() -- Line: 89; upvalues: u2075 (upval), u4 (val), u2072 (upval)
            if u2075 == u4 then
                u2072.Visible = false
            end
        end
    )
end

local function v19(a1, a2, a3)
    -- Line: 93
    -- upvalues: RRReport (val), u2075 (ref), u2072 (val), u2037 (val), u2046 (val)
    task.spawn(function()
        -- Line: 94
        -- upvalues: RRReport (upval), a1 (val), a2 (val), u2075 (upval), u2072 (upval), u2037 (upval), u2046 (upval)
        -- upvalues: a3 (val)
        local err, success, u114, u131, u31, u58, u7, u76, u95, v1, v2, v3, v4, v5
        local dispatch = 0

        while true do
            if dispatch < 19 then
                if dispatch < 9 then
                    if dispatch < 4 then
                        if dispatch < 2 then
                            if dispatch < 1 then
                                success, err, v1 = pcall(function()
                                    -- Line: 95
                                    -- upvalues: RRReport (upval), a1 (upval), a2 (upval)
                                    return RRReport:InvokeServer("report", a1, a2)
                                end)
                                dispatch = if not success then 3 else 1
                            else
                                dispatch = if err ~= "sent" then 3 else 2
                            end
                        elseif dispatch < 3 then
                            u2075 = u2075 + 1
                            u7 = u2075
                            u2072.Text = "Report sent. Thanks."
                            u2072.TextColor3 = u2037
                            u2072.Visible = true

                            task.delay(
                                4,
                                function() -- Line: 89; upvalues: u2075 (upval), u7 (val), u2072 (upval)
                                    if u2075 == u7 then
                                        u2072.Visible = false
                                    end
                                end
                            )

                            dispatch = 31
                        else
                            dispatch = if not success then 8 else 4
                        end
                    elseif dispatch < 6 then
                        if dispatch < 5 then
                            dispatch = if err ~= "same" then 8 else 5
                        else
                            v2 = ("You already reported this player. Try again in %d min."):format((tonumber(v1)) or 5)
                            u2075 = u2075 + 1
                            u31 = u2075
                            u2072.Text = v2
                            v4 = u2072
                            v5 = u2046
                            dispatch = if v5 then 7 else 6
                        end
                    elseif dispatch < 7 then
                        v5 = u2037
                        dispatch = 7
                    elseif dispatch < 8 then
                        v4.TextColor3 = v5
                        u2072.Visible = true

                        task.delay(
                            4,
                            function() -- Line: 89; upvalues: u2075 (upval), u31 (val), u2072 (upval)
                                if u2075 == u31 then
                                    u2072.Visible = false
                                end
                            end
                        )

                        dispatch = 31
                    else
                        dispatch = if not success then 13 else 9
                    end
                elseif dispatch < 14 then
                    if dispatch < 11 then
                        if dispatch < 10 then
                            dispatch = if err ~= "many" then 13 else 10
                        else
                            v2 = ("That is a lot of reports. Try again in %d min."):format((tonumber(v1)) or 10)
                            u2075 = u2075 + 1
                            u58 = u2075
                            u2072.Text = v2
                            v4 = u2072
                            v5 = u2046
                            dispatch = if v5 then 12 else 11
                        end
                    elseif dispatch < 12 then
                        v5 = u2037
                        dispatch = 12
                    elseif dispatch < 13 then
                        v4.TextColor3 = v5
                        u2072.Visible = true

                        task.delay(
                            4,
                            function() -- Line: 89; upvalues: u2075 (upval), u58 (val), u2072 (upval)
                                if u2075 == u58 then
                                    u2072.Visible = false
                                end
                            end
                        )

                        dispatch = 31
                    else
                        dispatch = if not success then 18 else 14
                    end
                elseif dispatch < 16 then
                    if dispatch < 15 then
                        dispatch = if err ~= "wait" then 18 else 15
                    else
                        u2075 = u2075 + 1
                        u76 = u2075
                        u2072.Text = "One moment, then try again."
                        v3 = u2072
                        v4 = u2046
                        dispatch = if v4 then 17 else 16
                    end
                elseif dispatch < 17 then
                    v4 = u2037
                    dispatch = 17
                elseif dispatch < 18 then
                    v3.TextColor3 = v4
                    u2072.Visible = true

                    task.delay(
                        4,
                        function() -- Line: 89; upvalues: u2075 (upval), u76 (val), u2072 (upval)
                            if u2075 == u76 then
                                u2072.Visible = false
                            end
                        end
                    )

                    dispatch = 31
                else
                    dispatch = if not success then 23 else 19
                end
            elseif dispatch < 28 then
                if dispatch < 23 then
                    if dispatch < 21 then
                        if dispatch < 20 then
                            dispatch = if err ~= "gone" then 23 else 20
                        else
                            u2075 = u2075 + 1
                            u95 = u2075
                            u2072.Text = "That player has left."
                            v3 = u2072
                            v4 = u2046
                            dispatch = if v4 then 22 else 21
                        end
                    elseif dispatch < 22 then
                        v4 = u2037
                        dispatch = 22
                    else
                        v3.TextColor3 = v4
                        u2072.Visible = true

                        task.delay(
                            4,
                            function() -- Line: 89; upvalues: u2075 (upval), u95 (val), u2072 (upval)
                                if u2075 == u95 then
                                    u2072.Visible = false
                                end
                            end
                        )

                        dispatch = 31
                    end
                elseif dispatch < 25 then
                    dispatch = if dispatch < 24 then
                        if not success then 28 else 24
                    else
                        if err ~= "off" then 28 else 25
                elseif dispatch < 26 then
                    u2075 = u2075 + 1
                    u114 = u2075
                    u2072.Text = "Reports are switched off right now."
                    v3 = u2072
                    v4 = u2046
                    dispatch = if v4 then 27 else 26
                elseif dispatch < 27 then
                    v4 = u2037
                    dispatch = 27
                else
                    v3.TextColor3 = v4
                    u2072.Visible = true

                    task.delay(
                        4,
                        function() -- Line: 89; upvalues: u2075 (upval), u114 (val), u2072 (upval)
                            if u2075 == u114 then
                                u2072.Visible = false
                            end
                        end
                    )

                    dispatch = 31
                end
            elseif dispatch < 33 then
                if dispatch < 30 then
                    if dispatch < 29 then
                        u2075 = u2075 + 1
                        u131 = u2075
                        u2072.Text = "The report could not be sent. Try again."
                        v3 = u2072
                        v4 = u2046
                        dispatch = if v4 then 30 else 29
                    else
                        v4 = u2037
                        dispatch = 30
                    end
                elseif dispatch < 31 then
                    v3.TextColor3 = v4
                    u2072.Visible = true

                    task.delay(
                        4,
                        function() -- Line: 89; upvalues: u2075 (upval), u131 (val), u2072 (upval)
                            if u2075 == u131 then
                                u2072.Visible = false
                            end
                        end
                    )

                    dispatch = 31
                elseif dispatch < 32 then
                    dispatch = if not a3 then 37 else 32
                else
                    v2 = a3
                    v3 = success
                    dispatch = if not v3 then 36 else 33
                end
            elseif dispatch < 35 then
                if dispatch < 34 then
                    dispatch = if err == "sent" then 35 else 34
                else
                    v3 = false
                    dispatch = 36
                end
            elseif dispatch < 36 then
                v3 = true
                dispatch = 36
            else
                if not (dispatch < 37) then
                    return
                end

                v2(v3)

                dispatch = 37
            end
        end
    end)
end

local v20 = {
    Name = "RRReport",
    ResetOnSpawn = false,
    DisplayOrder = 39,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u2078 = Instance.new("ScreenGui")

for i10, i11 in v20 do
    u2078[i10] = i11
end

u2078.Parent = PlayerGui
local v21 = {
    Name = "ReportButton",
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = true,
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -10, 0, 56),
    Size = UDim2.fromOffset(44, 44),
    BackgroundColor3 = u2031,
}
local u2081 = Instance.new("TextButton")

for i12, i13 in v21 do
    u2081[i12] = i13
end

u2081.Parent = u2078
local v22 = {CornerRadius = UDim.new(0, 6)}
v21 = Instance.new("UICorner")

for i14, i15 in v22 do
    v21[i14] = i15
end

v21.Parent = u2081
v21 = {
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(14, 7),
    Size = UDim2.fromOffset(3, 21),
    BackgroundColor3 = u2040,
}
v22 = Instance.new("Frame")

for i16, i17 in v21 do
    v22[i16] = i17
end

v22.Parent = u2081
v21 = {
    BorderSizePixel = 0,
    Position = UDim2.fromOffset(17, 8),
    Size = UDim2.fromOffset(14, 10),
    BackgroundColor3 = u2046,
}
v22 = Instance.new("Frame")

for i18, i19 in v21 do
    v22[i18] = i19
end

v22.Parent = u2081
text(
    u2081,
    {
        TextSize = 8,
        Text = "REPORT",
        Position = UDim2.fromOffset(0, 30),
        Size = UDim2.new(1, 0, 0, 10),
        FontFace = u2028,
        TextXAlignment = Enum.TextXAlignment.Center,
    }
)

v22 = {
    Name = "KeyHint",
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    TextSize = 10,
    Text = "Y",
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -60, 0, 68),
    Size = UDim2.fromOffset(22, 20),
    BackgroundColor3 = u2031,
    FontFace = u2028,
    TextColor3 = u2040,
}
local u2084 = Instance.new("TextLabel")

for i20, i21 in v22 do
    u2084[i20] = i21
end

u2084.Parent = u2078
local v23 = {CornerRadius = UDim.new(0, 5)}
v22 = Instance.new("UICorner")

for i22, i23 in v23 do
    v22[i22] = i23
end

v22.Parent = u2084
v23 = {
    Name = "Shade",
    BackgroundTransparency = 0.55,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Modal = true,
    Visible = false,
    ZIndex = 10,
    Position = UDim2.fromOffset(0, -120),
    Size = UDim2.new(1, 0, 1, 120),
    BackgroundColor3 = Color3.new(0, 0, 0),
}
local u2087 = Instance.new("TextButton")

for i24, i25 in v23 do
    u2087[i24] = i25
end

u2087.Parent = u2078
local v24 = {
    Name = "Menu",
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 11,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(440, 510),
    BackgroundColor3 = u2031,
}
local u2089 = Instance.new("Frame")

for i26, i27 in v24 do
    u2089[i26] = i27
end

u2089.Parent = u2078
local v25 = {CornerRadius = UDim.new(0, 8)}
v24 = Instance.new("UICorner")

for i28, i29 in v25 do
    v24[i28] = i29
end

v24.Parent = u2089
v25 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u2037 or u1950}
v24 = Instance.new("UIStroke")

for i30, i31 in v25 do
    v24[i30] = i31
end

v24.Parent = u2089
local u2092 = Instance.new("UIScale")

for i32, i33 in {} do
    u2092[i32] = i33
end

u2092.Parent = u2089
local u2095 = text(
    u2089,
    {
        TextSize = 18,
        Text = "REPORT A PLAYER",
        Position = UDim2.fromOffset(18, 14),
        Size = UDim2.fromOffset(300, 24),
        FontFace = u2028,
        TextColor3 = u2037,
    }
)
local u2098 = text(
    u2089,
    {
        TextSize = 11,
        Text = "Players in your server, nearest first",
        Position = UDim2.fromOffset(18, 38),
        Size = UDim2.new(1, -36, 0, 16),
        TextColor3 = u2043,
    }
)
local v26 = {
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    Position = UDim2.fromOffset(18, 62),
    Size = UDim2.new(1, -36, 0, 172),
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}
local u2101 = Instance.new("ScrollingFrame")

for i34, i35 in v26 do
    u2101[i34] = i35
end

u2101.Parent = u2089
v26 = {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}
local v27 = Instance.new("UIListLayout")

for i36, i37 in v26 do
    v27[i36] = i37
end

v27.Parent = u2101
local u2104 = text(
    u2089,
    {
        TextSize = 12,
        Text = "What did you see?",
        Position = UDim2.fromOffset(18, 244),
        Size = UDim2.fromOffset(300, 16),
        FontFace = u2028,
    }
)
local u2107 = {}
local u2110 = {}
local u2113 = nil
local u2116 = nil
local u643 = nil

local function paint()
    -- Line: 136
    -- upvalues: u2110 (val), u2113 (ref), u2037 (val), u1950 (val), u2107 (val), u2116 (ref), u2034 (val), u2031 (val)
    -- upvalues: u2040 (val), u643 (ref), u2043 (val)
    local v1
    local v2 = nil
    local v3 = nil

    for i, j in u2110, v2, v3 do
        j.stroke.Color = not (i ~= u2113) and u2037 or u1950
        j.stroke.Thickness = if i ~= u2113 then 1 else 2
    end

    v2 = nil
    v3 = nil

    for k, n in u2107, v2, v3 do
        v1 = not (k ~= u2116) and u2037 or u2034
        n.BackgroundColor3 = v1
        v1 = not (k ~= u2116) and u2031 or u2040
        n.TextColor3 = v1
    end

    local v4 = false

    if u2113 ~= nil then
        v4 = u2116 ~= nil
    end

    u643.BackgroundColor3 = v4 and u2037 or u2034
    u643.TextColor3 = v4 and u2031 or u2043
end

local v28 = nil
local v29 = nil

for i38, i39 in u2049, v28, v29 do
    v3 = {}
    v4 = UDim2.fromOffset
    v6 = (i38 - 1) / 2
    v3.Position = v4(if i38 % 2 ~= 1 then 224 else 18, math.floor(v6) * 46 + 266)
    v3.Size = UDim2.fromOffset(if not (i38 == 5) then 198 else 404, 40)
    v3.FontFace = u1947
    v3.Text = i39[2]
    v1 = button(u2089, v3)
    v3 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v2 = Instance.new("UIStroke")

    for i40, i41 in v3 do
        v2[i40] = i41
    end

    v2.Parent = v1
    u2107[i39[1]] = v1

    v1.Activated:Connect(function() -- Line: 155; upvalues: u2116 (ref), i39 (val), paint (val)
        u2116 = i39[1]
        paint()
    end)
end

local u677 = text(
    u2089,
    {
        TextSize = 11,
        TextWrapped = true,
        Text = "Their last 20 seconds are sent to the admins. They are not told who reported them.",
        Position = UDim2.fromOffset(18, 406),
        Size = UDim2.fromOffset(404, 32),
        TextColor3 = u2043,
        TextYAlignment = Enum.TextYAlignment.Top,
    }
)
local u691 = button(
    u2089,
    {
        Text = "Cancel",
        Position = UDim2.fromOffset(18, 450),
        Size = UDim2.fromOffset(130, 44),
        BackgroundColor3 = u2031,
    }
)
local v30 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
v29 = Instance.new("UIStroke")

for i42, i43 in v30 do
    v29[i42] = i43
end

v29.Parent = u691
u643 = button(
    u2089,
    {
        Text = "Send report",
        Position = UDim2.fromOffset(292, 450),
        Size = UDim2.fromOffset(130, 44),
    }
)
local u726 = 40

local function rebuild()
    -- Line: 167
    -- upvalues: LocalPlayer (val), Players (val), u2110 (val), button (val), u2101 (val), u726 (ref), u1950 (val)
    -- upvalues: text (val), u2028 (val), u2043 (val), u2113 (ref), paint (val), u2098 (val)
    local Character_2, Magnitude, v1, v2, v3, v4, v5
    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local v6 = {}

    for i, j in Players:GetPlayers() do
        if j ~= LocalPlayer or LocalPlayer:GetAttribute("RRAdmin") == true then
            Character_2 = j.Character and j.Character:FindFirstChild("HumanoidRootPart")
            Magnitude = Character
                and Character_2 and (Character.Position - Character_2.Position).Magnitude
                or nil

            table.insert(
                v6,
                {
                    p = j,
                    d = if j ~= LocalPlayer then Magnitude or 100000000 else 1000000000,
                    shown = Magnitude,
                }
            )
        end
    end

    table.sort(
        v6,
        function(a1, a2) -- Line: 177
            return a1.d < a2.d
        end
    )

    local v7 = {}
    local v8 = nil
    local v9 = nil

    for k, n in v6, v8, v9 do
        local UserId = n.p.UserId
        v7[UserId] = true
        v4 = u2110[UserId]

        if not v4 then
            v5 = button(
                u2101,
                {Size = UDim2.new(1, -6, 0, u726)}
            )
            v1 = {button = v5}
            v3 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
            v2 = Instance.new("UIStroke")

            for m, i5 in v3 do
                v2[m] = i5
            end

            v2.Parent = v5
            v1.stroke = v2
            v4 = v1
            v4.name = text(
                v5,
                {
                    TextSize = 14,
                    Position = UDim2.fromOffset(12, 0),
                    Size = UDim2.new(0.6, -12, 1, 0),
                    FontFace = u2028,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            )
            v4.right = text(
                v5,
                {
                    TextSize = 11,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -12, 0, 0),
                    Size = UDim2.new(0.4, 0, 1, 0),
                    TextColor3 = u2043,
                    TextXAlignment = Enum.TextXAlignment.Right,
                }
            )

            v5.Activated:Connect(function() -- Line: 189; upvalues: u2113 (upval), UserId (val), paint (upval)
                u2113 = UserId
                paint()
            end)

            u2110[UserId] = v4
        end

        v4.button.LayoutOrder = k
        v4.name.Text = n.p.DisplayName
        v4.right.Text = if n.p == LocalPlayer then
            "you, to try it out"
        else
            n.shown and ("%d studs away"):format((math.floor(n.shown))) or "far away"
    end

    for i6, i7 in u2110 do
        if not v7[i6] then
            i7.button:Destroy()

            u2110[i6] = nil

            if u2113 == i6 then
                u2113 = nil
            end
        end
    end

    u2098.Text = if #v6 ~= 0 then "Players in your server, nearest first" else "Nobody else is in this server."
    paint()
end

local u1422 = false
local u740 = {}

for i44, i45 in {u2089, u2095, u2098, u2101, u2104, u677, u691, u643} do
    v5 = {i45.Position, i45.Size}
    u740[i45] = v5
end

for i46, i47 in u2107 do
    v5 = {i47.Position, i47.Size}
    u740[i47] = v5
end

local function fitReport()
    -- Line: 216
    -- upvalues: u1422 (ref), u2078 (val), inputKind (val), u726 (ref), u2110 (val), u740 (val), u2092 (val)
    -- upvalues: u2089 (val), u2095 (val), u2098 (val), u2101 (val), u677 (val), u2104 (val), u2049 (val), u2107 (val)
    -- upvalues: u691 (val), u643 (ref)
    if not u1422 then
        return
    end

    local AbsoluteSize = u2078.AbsoluteSize

    if not (AbsoluteSize.X <= 16) and not (AbsoluteSize.Y <= 12) then
        local v1, v2, v3, v4, v5
        local v6 = false

        if inputKind() == "touch" then
            v6 = AbsoluteSize.Y < AbsoluteSize.X
        end

        u726 = if not v6 then 40 else 44

        for i, j in u2110 do
            j.button.Size = UDim2.new(1, -6, 0, u726)
        end

        if not v6 then
            local v7

            for m, i5 in u740 do
                v5 = i5[1]
                v7 = i5[2]
                m.Position = v5
                m.Size = v7
            end

            u2092.Scale = math.clamp(math.min((AbsoluteSize.Y - 16) / 510, (AbsoluteSize.X - 16) / 440), 0.45, 1)

            return
        end

        v6 = math.min(1, (AbsoluteSize.X - 16) / 552, (AbsoluteSize.Y - 12) / 246)
        local v8 = math.clamp(math.floor((AbsoluteSize.X - 16) / v6), 552, 732)
        local v9 = math.clamp(math.floor((AbsoluteSize.Y - 12) / v6), 246, 316)
        u2092.Scale = v6
        u2089.Size = UDim2.fromOffset(v8, v9)
        v6 = math.floor((v8 - 40) * 0.45)
        local v10 = v6 + 28
        local v11 = v8 - 40 - v6
        v8 = math.floor((v11 - 8) / 2)
        local v12 = math.floor((v9 - 246) / 4) + 34
        v5 = v9 - 54
        local v13 = math.floor((v5 - v12 - 22) / 3)

        local function place(a1, a2, a3, a4, a5) -- Line: 239
            a1.Position = UDim2.fromOffset(a2, a3)
            a1.Size = UDim2.fromOffset(a4, a5)
        end

        u2095.Position = UDim2.fromOffset(12, 7)
        u2095.Size = UDim2.fromOffset(v6, 24)
        u2098.Position = UDim2.fromOffset(12, 31)
        u2098.Size = UDim2.fromOffset(v6, 16)
        local v14 = v9 - 115
        u2101.Position = UDim2.fromOffset(12, 53)
        u2101.Size = UDim2.fromOffset(v6, v14)
        u677.Position = UDim2.fromOffset(12, v9 - 57)
        u677.Size = UDim2.fromOffset(v6, 50)
        u2104.Position = UDim2.fromOffset(v10, (math.floor((v12 - 20) / 2)))
        u2104.Size = UDim2.fromOffset(v11, 20)
        v14 = nil
        local v15 = nil

        for k, n in u2049, v14, v15 do
            v1 = (k - 1) % 2
            v2 = math.floor((k - 1) / 2)
            v3 = u2107[n[1]]
            v4 = v12 + v2 * (v13 + 6)
            v3.Position = UDim2.fromOffset(v10 + v1 * (v8 + 8), v4)
            v3.Size = UDim2.fromOffset(not (k ~= 5) and v11 or v8, v13)
        end

        u691.Position = UDim2.fromOffset(v10, v5)
        u691.Size = UDim2.fromOffset(v8, 44)
        local v16 = u643
        v16.Position = UDim2.fromOffset(v10 + v8 + 8, v5)
        v16.Size = UDim2.fromOffset(v8, 44)
    end
end

;(u2078:GetPropertyChangedSignal("AbsoluteSize")):Connect(fitReport)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fitReport)

local RR_TouchMenu = require(ReplicatedStorage:WaitForChild("RR_TouchMenu"))

local function setMenu(a1, a2)
    -- Line: 258
    -- upvalues: RR_TouchMenu (val), u2075 (ref), u2072 (val), u2046 (val), u2037 (val), u1422 (ref), u2087 (val)
    -- upvalues: u2089 (val), u2066 (ref), u2113 (ref), u2116 (ref), fitReport (val), rebuild (val), GuiService (val)
    -- upvalues: u2101 (val), u2107 (val)
    if a1 then
        RR_TouchMenu.close()
    end

    if a1 and workspace:GetAttribute("RRReportsOff") == true then
        u2075 = u2075 + 1
        local u16 = u2075
        u2072.Text = "Reports are switched off right now."
        u2072.TextColor3 = u2046 or u2037
        u2072.Visible = true

        task.delay(
            4,
            function() -- Line: 89; upvalues: u2075 (upval), u16 (val), u2072 (upval)
                if u2075 == u16 then
                    u2072.Visible = false
                end
            end
        )

        return
    end

    u1422 = a1
    u2087.Visible = a1
    u2089.Visible = a1

    if u2066 then
        u2066.set("report", a1)
    end

    if not a1 then
        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2089) then
            GuiService.SelectedObject = nil
        end

        return
    end

    u2113 = nil
    u2116 = nil

    fitReport()
    rebuild()

    if not a2 then
        return
    end

    local TextButton = u2101:FindFirstChildWhichIsA("TextButton") or u2107.fly
    GuiService.SelectedObject = TextButton
end

task.spawn(function() -- Line: 273; upvalues: u1422 (ref), rebuild (val)
    while true do
        task.wait(1)

        if u1422 then
            rebuild()
        end
    end
end)

u2081.Activated:Connect(function() -- Line: 279; upvalues: setMenu (val), u1422 (ref)
    setMenu(not u1422)
end)

u2087.Activated:Connect(function()
    -- Line: 280
    -- upvalues: u1422 (ref), u2087 (val), u2089 (val), u2066 (ref), GuiService (val)
    u1422 = false
    u2087.Visible = false
    u2089.Visible = false

    if u2066 then
        u2066.set("report", false)
    end

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2089) then
        GuiService.SelectedObject = nil
    end
end)

u691.Activated:Connect(function()
    -- Line: 281
    -- upvalues: u1422 (ref), u2087 (val), u2089 (val), u2066 (ref), GuiService (val)
    u1422 = false
    u2087.Visible = false
    u2089.Visible = false

    if u2066 then
        u2066.set("report", false)
    end

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2089) then
        GuiService.SelectedObject = nil
    end
end)

u643.Activated:Connect(function()
    -- Line: 282
    -- upvalues: u2113 (ref), u2116 (ref), u2075 (ref), u2072 (val), u2046 (val), u2037 (val), u1422 (ref), u2087 (val)
    -- upvalues: u2089 (val), u2066 (ref), GuiService (val), RRReport (val)
    if u2113 and u2116 then
        local u2 = u2113
        local u3 = u2116
        u1422 = false
        u2087.Visible = false
        u2089.Visible = false

        if u2066 then
            u2066.set("report", false)
        end

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2089) then
            GuiService.SelectedObject = nil
        end

        local spawn = task.spawn
        local u26 = nil

        spawn(function()
            -- Line: 94
            -- upvalues: RRReport (upval), u2 (val), u3 (val), u2075 (upval), u2072 (upval), u2037 (upval)
            -- upvalues: u2046 (upval), u26 (val)
            local err, success, u114, u131, u31, u58, u7, u76, u95, v1, v2, v3, v4, v5
            local dispatch = 0

            while true do
                if dispatch < 19 then
                    if dispatch < 9 then
                        if dispatch < 4 then
                            if dispatch < 2 then
                                if dispatch < 1 then
                                    success, err, v1 = pcall(function()
                                        -- Line: 95
                                        -- upvalues: RRReport (upval), u2 (upval), u3 (upval)
                                        return RRReport:InvokeServer("report", u2, u3)
                                    end)
                                    dispatch = if not success then 3 else 1
                                else
                                    dispatch = if err ~= "sent" then 3 else 2
                                end
                            elseif dispatch < 3 then
                                u2075 = u2075 + 1
                                u7 = u2075
                                u2072.Text = "Report sent. Thanks."
                                u2072.TextColor3 = u2037
                                u2072.Visible = true

                                task.delay(
                                    4,
                                    function() -- Line: 89; upvalues: u2075 (upval), u7 (val), u2072 (upval)
                                        if u2075 == u7 then
                                            u2072.Visible = false
                                        end
                                    end
                                )

                                dispatch = 31
                            else
                                dispatch = if not success then 8 else 4
                            end
                        elseif dispatch < 6 then
                            if dispatch < 5 then
                                dispatch = if err ~= "same" then 8 else 5
                            else
                                v2 = ("You already reported this player. Try again in %d min."):format((tonumber(v1)) or 5)
                                u2075 = u2075 + 1
                                u31 = u2075
                                u2072.Text = v2
                                v4 = u2072
                                v5 = u2046
                                dispatch = if v5 then 7 else 6
                            end
                        elseif dispatch < 7 then
                            v5 = u2037
                            dispatch = 7
                        elseif dispatch < 8 then
                            v4.TextColor3 = v5
                            u2072.Visible = true

                            task.delay(
                                4,
                                function() -- Line: 89; upvalues: u2075 (upval), u31 (val), u2072 (upval)
                                    if u2075 == u31 then
                                        u2072.Visible = false
                                    end
                                end
                            )

                            dispatch = 31
                        else
                            dispatch = if not success then 13 else 9
                        end
                    elseif dispatch < 14 then
                        if dispatch < 11 then
                            if dispatch < 10 then
                                dispatch = if err ~= "many" then 13 else 10
                            else
                                v2 = ("That is a lot of reports. Try again in %d min."):format((tonumber(v1)) or 10)
                                u2075 = u2075 + 1
                                u58 = u2075
                                u2072.Text = v2
                                v4 = u2072
                                v5 = u2046
                                dispatch = if v5 then 12 else 11
                            end
                        elseif dispatch < 12 then
                            v5 = u2037
                            dispatch = 12
                        elseif dispatch < 13 then
                            v4.TextColor3 = v5
                            u2072.Visible = true

                            task.delay(
                                4,
                                function() -- Line: 89; upvalues: u2075 (upval), u58 (val), u2072 (upval)
                                    if u2075 == u58 then
                                        u2072.Visible = false
                                    end
                                end
                            )

                            dispatch = 31
                        else
                            dispatch = if not success then 18 else 14
                        end
                    elseif dispatch < 16 then
                        if dispatch < 15 then
                            dispatch = if err ~= "wait" then 18 else 15
                        else
                            u2075 = u2075 + 1
                            u76 = u2075
                            u2072.Text = "One moment, then try again."
                            v3 = u2072
                            v4 = u2046
                            dispatch = if v4 then 17 else 16
                        end
                    elseif dispatch < 17 then
                        v4 = u2037
                        dispatch = 17
                    elseif dispatch < 18 then
                        v3.TextColor3 = v4
                        u2072.Visible = true

                        task.delay(
                            4,
                            function() -- Line: 89; upvalues: u2075 (upval), u76 (val), u2072 (upval)
                                if u2075 == u76 then
                                    u2072.Visible = false
                                end
                            end
                        )

                        dispatch = 31
                    else
                        dispatch = if not success then 23 else 19
                    end
                elseif dispatch < 28 then
                    if dispatch < 23 then
                        if dispatch < 21 then
                            if dispatch < 20 then
                                dispatch = if err ~= "gone" then 23 else 20
                            else
                                u2075 = u2075 + 1
                                u95 = u2075
                                u2072.Text = "That player has left."
                                v3 = u2072
                                v4 = u2046
                                dispatch = if v4 then 22 else 21
                            end
                        elseif dispatch < 22 then
                            v4 = u2037
                            dispatch = 22
                        else
                            v3.TextColor3 = v4
                            u2072.Visible = true

                            task.delay(
                                4,
                                function() -- Line: 89; upvalues: u2075 (upval), u95 (val), u2072 (upval)
                                    if u2075 == u95 then
                                        u2072.Visible = false
                                    end
                                end
                            )

                            dispatch = 31
                        end
                    elseif dispatch < 25 then
                        dispatch = if dispatch < 24 then
                            if not success then 28 else 24
                        else
                            if err ~= "off" then 28 else 25
                    elseif dispatch < 26 then
                        u2075 = u2075 + 1
                        u114 = u2075
                        u2072.Text = "Reports are switched off right now."
                        v3 = u2072
                        v4 = u2046
                        dispatch = if v4 then 27 else 26
                    elseif dispatch < 27 then
                        v4 = u2037
                        dispatch = 27
                    else
                        v3.TextColor3 = v4
                        u2072.Visible = true

                        task.delay(
                            4,
                            function() -- Line: 89; upvalues: u2075 (upval), u114 (val), u2072 (upval)
                                if u2075 == u114 then
                                    u2072.Visible = false
                                end
                            end
                        )

                        dispatch = 31
                    end
                elseif dispatch < 33 then
                    if dispatch < 30 then
                        if dispatch < 29 then
                            u2075 = u2075 + 1
                            u131 = u2075
                            u2072.Text = "The report could not be sent. Try again."
                            v3 = u2072
                            v4 = u2046
                            dispatch = if v4 then 30 else 29
                        else
                            v4 = u2037
                            dispatch = 30
                        end
                    elseif dispatch < 31 then
                        v3.TextColor3 = v4
                        u2072.Visible = true

                        task.delay(
                            4,
                            function() -- Line: 89; upvalues: u2075 (upval), u131 (val), u2072 (upval)
                                if u2075 == u131 then
                                    u2072.Visible = false
                                end
                            end
                        )

                        dispatch = 31
                    elseif dispatch < 32 then
                        dispatch = if not u26 then 37 else 32
                    else
                        v2 = u26
                        v3 = success
                        dispatch = if not v3 then 36 else 33
                    end
                elseif dispatch < 35 then
                    if dispatch < 34 then
                        dispatch = if err == "sent" then 35 else 34
                    else
                        v3 = false
                        dispatch = 36
                    end
                elseif dispatch < 36 then
                    v3 = true
                    dispatch = 36
                else
                    if not (dispatch < 37) then
                        return
                    end

                    v2(v3)

                    dispatch = 37
                end
            end
        end)

        return
    end

    u2075 = u2075 + 1
    local u35 = u2075
    u2072.Text = "Pick a player and what you saw."
    u2072.TextColor3 = u2046 or u2037
    u2072.Visible = true

    task.delay(
        4,
        function() -- Line: 89; upvalues: u2075 (upval), u35 (val), u2072 (upval)
            if u2075 == u35 then
                u2072.Visible = false
            end
        end
    )
end)

local function hintUpdate()
    -- Line: 288
    -- upvalues: inputKind (val), RR_TouchMenu (val), u2081 (val), u2066 (ref), u2084 (val)
    local v1 = inputKind()
    local v2 = RR_TouchMenu.place("Report", u2081)

    if not v2 then
        local v3 = not (workspace:GetAttribute("RRReportsOff") == true)

        if v3 then
            local bag = false

            if v1 == "touch" then
                bag = u2066 and u2066.isOpen("bag")
            end

            v3 = not bag
        end

        u2081.Visible = v3
        u2081.Position = UDim2.new(1, -10, 0, 56)
    end

    u2084.Visible = not v2 and u2081.Visible and v1 ~= "touch"
    u2084.Text = if v1 ~= "pad" then "Y" else "D-PAD LEFT"
    u2084.Size = UDim2.fromOffset(if v1 ~= "pad" then 22 else 78, 20)
end

hintUpdate()

pcall(function() -- Line: 300; upvalues: UserInputService (val), hintUpdate (val)
    (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(hintUpdate)
end)

;(workspace:GetAttributeChangedSignal("RRReportsOff")):Connect(hintUpdate)
;(workspace:GetAttributeChangedSignal("RRStoreActive")):Connect(hintUpdate)
;(LocalPlayer:GetAttributeChangedSignal("RRMenuOpen")):Connect(hintUpdate)

v5 = {
    Name = "Death",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
}
local u897 = Instance.new("Frame")

for i48, i49 in v5 do
    u897[i48] = i49
end

u897.Parent = v16
local u914 = Instance.new("UIScale")

for i50, i51 in {} do
    u914[i50] = i51
end

u914.Parent = u897
local u1429 = button(
    u897,
    {
        Name = "ReportKiller",
        BackgroundTransparency = 0.1,
        TextSize = 20,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0.5, 262),
        Size = UDim2.fromOffset(358, 42),
        BackgroundColor3 = u2031,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
)
local v31 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
local v32 = Instance.new("UIStroke")

for i52, i53 in v31 do
    v32[i52] = i53
end

v32.Parent = u1429
v31 = {
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    TextSize = 14,
    Text = "Y",
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 12, 0.5, 0),
    Size = UDim2.fromOffset(20, 22),
    BackgroundColor3 = Color3.new(0, 0, 0),
    FontFace = u2028,
    TextColor3 = u2040,
}
local u992 = Instance.new("TextLabel")

for i54, i55 in v31 do
    u992[i54] = i55
end

u992.Parent = u1429
v6 = {CornerRadius = UDim.new(0, 4)}
v31 = Instance.new("UICorner")

for i56, i57 in v6 do
    v31[i56] = i57
end

v31.Parent = u992
v6 = {
    Name = "Reasons",
    BorderSizePixel = 0,
    Visible = false,
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0.5, 240, 0.5, 110),
    Size = UDim2.fromOffset(330, 330),
    BackgroundColor3 = u2031,
}
local u1430 = Instance.new("Frame")

for i58, i59 in v6 do
    u1430[i58] = i59
end

u1430.Parent = u897
local v33 = {CornerRadius = UDim.new(0, 8)}
v6 = Instance.new("UICorner")

for i60, i61 in v33 do
    v6[i60] = i61
end

v6.Parent = u1430
v33 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u2037 or u1950}
v6 = Instance.new("UIStroke")

for i62, i63 in v33 do
    v6[i62] = i63
end

v6.Parent = u1430
text(
    u1430,
    {
        TextSize = 20,
        Text = "WHAT DID THEY DO?",
        Position = UDim2.fromOffset(16, 12),
        Size = UDim2.new(1, -32, 0, 26),
        FontFace = u2028,
        TextColor3 = u2037,
    }
)

local u1351 = {}
local u1431 = false
local u1356 = false
local u1357 = false

local function killer() -- Line: 322; upvalues: LocalPlayer (val)
    local v1 = LocalPlayer:GetAttribute("RRReportKiller")
    local Attribute = LocalPlayer:GetAttribute("RRReportKillerAt")

    if type(v1) == "number"
        and type(Attribute) == "number"
        and v1 ~= LocalPlayer.UserId
        and not (120 < workspace:GetServerTimeNow() - Attribute) then
        return v1, (tostring((LocalPlayer:GetAttribute("RRReportKillerName")) or "that player"))
    end

    return nil
end

local function dUpdate()
    -- Line: 327
    -- upvalues: killer (val), u1431 (ref), u1357 (ref), u1429 (val), u1430 (val), u1356 (ref), u2043 (val), u2040 (val)
    local v1, v2 = killer()
    local v3 = u1431

    if v3 then
        v3 = false

        if v1 ~= nil then
            v3 = not (workspace:GetAttribute("RRReportsOff") == true)
        end
    end

    if not v3 then
        u1357 = false
    end

    u1429.Visible = v3 and not u1357
    u1430.Visible = v3 and u1357 and not u1356

    if v3 then
        u1429.Text = if not u1356 then "REPORT " .. string.upper(v2) else "REPORT SENT"
        u1429.TextColor3 = u1356 and u2043 or u2040
    end
end

local function dLayout()
    -- Line: 338
    -- upvalues: u914 (val), u897 (val), inputKind (val), u1429 (val), u992 (val), u1351 (val), u1430 (val)
    local v1
    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(1280, 720)
    local v2 = math.max(0.5, ViewportSize.Y / 1080)
    u914.Scale = v2
    u897.Size = UDim2.fromOffset(ViewportSize.X / v2, ViewportSize.Y / v2)
    v2 = inputKind()
    local v3 = v2 == "touch" and Vector2.new(0, 0) or Vector2.new(0.5, 0)
    u1429.AnchorPoint = v3
    v3 = v1 and UDim2.new(0.5, 240, 0.5, 80) or UDim2.new(0.5, 0, 0.5, 262)
    u1429.Position = v3
    v3 = v1 and UDim2.fromOffset(330, 84) or UDim2.fromOffset(358, 42)
    u1429.Size = v3
    u1429.TextSize = if not v1 then 20 else 26
    u992.Visible = v2 == "keys"
    v2 = if not v1 then 46 else 72
    v3 = nil
    local v4 = nil

    for i, j in u1351, v3, v4 do
        j.Position = UDim2.fromOffset(16, 48 + (i - 1) * (v2 + 8))
        j.Size = UDim2.new(1, -32, 0, v2)
        j.TextSize = if not v1 then 18 else 26
    end

    u1430.Size = UDim2.fromOffset(330, 48 + 5 * (v2 + 8) + 8)
    v3 = v1 and UDim2.new(0.5, 240, 0.5, 20) or UDim2.new(0.5, 240, 0.5, 110)
    u1430.Position = v3
end

local v34 = nil
local v35 = nil

for i64, i65 in u2049, v34, v35 do
    v7 = button(
        u1430,
        {FontFace = u1947, Text = i65[2]}
    )
    v9 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v8 = Instance.new("UIStroke")

    for i66, i67 in v9 do
        v8[i66] = i67
    end

    v8.Parent = v7
    u1351[i64] = v7

    v7.Activated:Connect(function()
        -- Line: 363
        -- upvalues: killer (val), u1356 (ref), u1357 (ref), dUpdate (val), i65 (val), RRReport (val), u2075 (ref)
        -- upvalues: u2072 (val), u2037 (val), u2046 (val)
        local u1 = killer()

        if u1 and not u1356 then
            u1356 = true
            u1357 = false

            dUpdate()

            local u8 = i65[1]

            local function u9(a1) -- Line: 368; upvalues: u1356 (upval), dUpdate (upval)
                if not a1 then
                    u1356 = false
                end

                dUpdate()
            end

            task.spawn(function()
                -- Line: 94
                -- upvalues: RRReport (upval), u1 (val), u8 (val), u2075 (upval), u2072 (upval), u2037 (upval)
                -- upvalues: u2046 (upval), u9 (val)
                local err, success, u114, u131, u31, u58, u7, u76, u95, v1, v2, v3, v4, v5
                local dispatch = 0

                while true do
                    if dispatch < 19 then
                        if dispatch < 9 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        success, err, v1 = pcall(function()
                                            -- Line: 95
                                            -- upvalues: RRReport (upval), u1 (upval), u8 (upval)
                                            return RRReport:InvokeServer("report", u1, u8)
                                        end)
                                        dispatch = if not success then 3 else 1
                                    else
                                        dispatch = if err ~= "sent" then 3 else 2
                                    end
                                elseif dispatch < 3 then
                                    u2075 = u2075 + 1
                                    u7 = u2075
                                    u2072.Text = "Report sent. Thanks."
                                    u2072.TextColor3 = u2037
                                    u2072.Visible = true

                                    task.delay(
                                        4,
                                        function() -- Line: 89; upvalues: u2075 (upval), u7 (val), u2072 (upval)
                                            if u2075 == u7 then
                                                u2072.Visible = false
                                            end
                                        end
                                    )

                                    dispatch = 31
                                else
                                    dispatch = if not success then 8 else 4
                                end
                            elseif dispatch < 6 then
                                if dispatch < 5 then
                                    dispatch = if err ~= "same" then 8 else 5
                                else
                                    v2 = ("You already reported this player. Try again in %d min."):format((tonumber(v1)) or 5)
                                    u2075 = u2075 + 1
                                    u31 = u2075
                                    u2072.Text = v2
                                    v4 = u2072
                                    v5 = u2046
                                    dispatch = if v5 then 7 else 6
                                end
                            elseif dispatch < 7 then
                                v5 = u2037
                                dispatch = 7
                            elseif dispatch < 8 then
                                v4.TextColor3 = v5
                                u2072.Visible = true

                                task.delay(
                                    4,
                                    function() -- Line: 89; upvalues: u2075 (upval), u31 (val), u2072 (upval)
                                        if u2075 == u31 then
                                            u2072.Visible = false
                                        end
                                    end
                                )

                                dispatch = 31
                            else
                                dispatch = if not success then 13 else 9
                            end
                        elseif dispatch < 14 then
                            if dispatch < 11 then
                                if dispatch < 10 then
                                    dispatch = if err ~= "many" then 13 else 10
                                else
                                    v2 = ("That is a lot of reports. Try again in %d min."):format((tonumber(v1)) or 10)
                                    u2075 = u2075 + 1
                                    u58 = u2075
                                    u2072.Text = v2
                                    v4 = u2072
                                    v5 = u2046
                                    dispatch = if v5 then 12 else 11
                                end
                            elseif dispatch < 12 then
                                v5 = u2037
                                dispatch = 12
                            elseif dispatch < 13 then
                                v4.TextColor3 = v5
                                u2072.Visible = true

                                task.delay(
                                    4,
                                    function() -- Line: 89; upvalues: u2075 (upval), u58 (val), u2072 (upval)
                                        if u2075 == u58 then
                                            u2072.Visible = false
                                        end
                                    end
                                )

                                dispatch = 31
                            else
                                dispatch = if not success then 18 else 14
                            end
                        elseif dispatch < 16 then
                            if dispatch < 15 then
                                dispatch = if err ~= "wait" then 18 else 15
                            else
                                u2075 = u2075 + 1
                                u76 = u2075
                                u2072.Text = "One moment, then try again."
                                v3 = u2072
                                v4 = u2046
                                dispatch = if v4 then 17 else 16
                            end
                        elseif dispatch < 17 then
                            v4 = u2037
                            dispatch = 17
                        elseif dispatch < 18 then
                            v3.TextColor3 = v4
                            u2072.Visible = true

                            task.delay(
                                4,
                                function() -- Line: 89; upvalues: u2075 (upval), u76 (val), u2072 (upval)
                                    if u2075 == u76 then
                                        u2072.Visible = false
                                    end
                                end
                            )

                            dispatch = 31
                        else
                            dispatch = if not success then 23 else 19
                        end
                    elseif dispatch < 28 then
                        if dispatch < 23 then
                            if dispatch < 21 then
                                if dispatch < 20 then
                                    dispatch = if err ~= "gone" then 23 else 20
                                else
                                    u2075 = u2075 + 1
                                    u95 = u2075
                                    u2072.Text = "That player has left."
                                    v3 = u2072
                                    v4 = u2046
                                    dispatch = if v4 then 22 else 21
                                end
                            elseif dispatch < 22 then
                                v4 = u2037
                                dispatch = 22
                            else
                                v3.TextColor3 = v4
                                u2072.Visible = true

                                task.delay(
                                    4,
                                    function() -- Line: 89; upvalues: u2075 (upval), u95 (val), u2072 (upval)
                                        if u2075 == u95 then
                                            u2072.Visible = false
                                        end
                                    end
                                )

                                dispatch = 31
                            end
                        elseif dispatch < 25 then
                            dispatch = if dispatch < 24 then
                                if not success then 28 else 24
                            else
                                if err ~= "off" then 28 else 25
                        elseif dispatch < 26 then
                            u2075 = u2075 + 1
                            u114 = u2075
                            u2072.Text = "Reports are switched off right now."
                            v3 = u2072
                            v4 = u2046
                            dispatch = if v4 then 27 else 26
                        elseif dispatch < 27 then
                            v4 = u2037
                            dispatch = 27
                        else
                            v3.TextColor3 = v4
                            u2072.Visible = true

                            task.delay(
                                4,
                                function() -- Line: 89; upvalues: u2075 (upval), u114 (val), u2072 (upval)
                                    if u2075 == u114 then
                                        u2072.Visible = false
                                    end
                                end
                            )

                            dispatch = 31
                        end
                    elseif dispatch < 33 then
                        if dispatch < 30 then
                            if dispatch < 29 then
                                u2075 = u2075 + 1
                                u131 = u2075
                                u2072.Text = "The report could not be sent. Try again."
                                v3 = u2072
                                v4 = u2046
                                dispatch = if v4 then 30 else 29
                            else
                                v4 = u2037
                                dispatch = 30
                            end
                        elseif dispatch < 31 then
                            v3.TextColor3 = v4
                            u2072.Visible = true

                            task.delay(
                                4,
                                function() -- Line: 89; upvalues: u2075 (upval), u131 (val), u2072 (upval)
                                    if u2075 == u131 then
                                        u2072.Visible = false
                                    end
                                end
                            )

                            dispatch = 31
                        elseif dispatch < 32 then
                            dispatch = if not u9 then 37 else 32
                        else
                            v2 = u9
                            v3 = success
                            dispatch = if not v3 then 36 else 33
                        end
                    elseif dispatch < 35 then
                        if dispatch < 34 then
                            dispatch = if err == "sent" then 35 else 34
                        else
                            v3 = false
                            dispatch = 36
                        end
                    elseif dispatch < 36 then
                        v3 = true
                        dispatch = 36
                    else
                        if not (dispatch < 37) then
                            return
                        end

                        v2(v3)

                        dispatch = 37
                    end
                end
            end)
        end
    end)
end

u1429.Activated:Connect(function() -- Line: 374; upvalues: u1356 (ref), u1357 (ref), dUpdate (val)
    if u1356 then
        return
    end

    u1357 = true
    dUpdate()
end)

task.spawn(function()
    -- Line: 379
    -- upvalues: PlayerGui (val), u1431 (ref), u1357 (ref), u1356 (ref), killer (val), dLayout (val), dUpdate (val)
    -- upvalues: Players (val), RR_TouchMenu (val), u2075 (ref), u2072 (val), u2046 (val), u2037 (val), u1422 (ref)
    -- upvalues: u2087 (val), u2089 (val), u2066 (ref), u2113 (ref), u2116 (ref), fitReport (val), rebuild (val)
    -- upvalues: u2110 (val), paint (val)
    local RRDeathScreen = PlayerGui:WaitForChild("RRDeathScreen", 120)

    if not RRDeathScreen then
        return
    end

    local function changed()
        -- Line: 382
        -- upvalues: u1431 (upval), RRDeathScreen (val), u1357 (upval), u1356 (upval), killer (upval), dLayout (upval)
        -- upvalues: dUpdate (upval), Players (upval), RR_TouchMenu (upval), u2075 (upval), u2072 (upval), u2046 (upval)
        -- upvalues: u2037 (upval), u1422 (upval), u2087 (upval), u2089 (upval), u2066 (upval), u2113 (upval)
        -- upvalues: u2116 (upval), fitReport (upval), rebuild (upval), u2110 (upval), paint (upval)
        u1431 = RRDeathScreen.Enabled
        local v1 = not u1431 and u1357 and not u1356 and killer() or nil

        if not u1431 then
            u1356 = false
            u1357 = false
        end

        dLayout()
        dUpdate()

        if v1 and Players:GetPlayerByUserId(v1) then
            RR_TouchMenu.close()

            if not (workspace:GetAttribute("RRReportsOff") == true) then
                u1422 = true
                local v2 = u2089
                u2087.Visible = true
                v2.Visible = true

                if u2066 then
                    u2066.set("report", true)
                end

                u2113 = nil
                u2116 = nil

                fitReport()
                rebuild()
            else
                u2075 = u2075 + 1
                local u35 = u2075
                u2072.Text = "Reports are switched off right now."
                u2072.TextColor3 = u2046 or u2037
                u2072.Visible = true

                task.delay(
                    4,
                    function() -- Line: 89; upvalues: u2075 (upval), u35 (val), u2072 (upval)
                        if u2075 == u35 then
                            u2072.Visible = false
                        end
                    end
                )
            end

            if u1422 and u2110[v1] then
                u2113 = v1
                paint()
            end
        end
    end

    ;(RRDeathScreen:GetPropertyChangedSignal("Enabled")):Connect(changed)
    changed()
end)

;(LocalPlayer:GetAttributeChangedSignal("RRReportKillerAt")):Connect(dUpdate)

local u1321 = false
UserInputService.InputBegan:Connect(function(a1)
    -- Line: 403
    -- upvalues: u1422 (ref), u2087 (val), u2089 (val), u2066 (ref), GuiService (val), Y (val), DPadLeft (val)
    -- upvalues: UserInputService (val), u1321 (ref), u1431 (ref), killer (val), u1356 (ref), u1357 (ref), dUpdate (val)
    -- upvalues: u1351 (val), setMenu (val)
    local KeyCode = a1.KeyCode

    if u1422 and KeyCode == Enum.KeyCode.ButtonB then
        u1422 = false
        u2087.Visible = false
        u2089.Visible = false

        if u2066 then
            u2066.set("report", false)
        end

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u2089) then
            GuiService.SelectedObject = nil
        end

        return
    end

    if KeyCode ~= Y and KeyCode ~= DPadLeft then
        return
    end

    if KeyCode == Y and UserInputService:GetFocusedTextBox() then
        return
    end

    if not GuiService.MenuIsOpen and not u1321 then
        if u1431 and killer() and not u1356 then
            if KeyCode == DPadLeft and u1357 then
                return
            end

            u1357 = not u1357
            dUpdate()

            if u1357 and KeyCode == DPadLeft then
                GuiService.SelectedObject = u1351[1]
            end

            return
        end

        if KeyCode == DPadLeft and u1422 then
            return
        end

        local v1 = KeyCode == DPadLeft
        setMenu(not u1422, v1)
    end
end)

local u1196 = false

local function watchCharacter(a1) -- Line: 425; upvalues: u1196 (ref), RRReport (val)
    for i, j in a1:GetDescendants() do
        if not u1196 and j:IsA("Highlight") then
            task.delay(
                2,
                function() -- Line: 428; upvalues: u1196 (upval), j (val), a1 (val), RRReport (upval)
                    if not u1196
                        and j.Parent
                        and j:IsDescendantOf(a1)
                        and a1:IsDescendantOf(workspace) then
                        u1196 = true
                        pcall(function() -- Line: 431; upvalues: RRReport (upval)
                            RRReport:InvokeServer("trip", "esp")
                        end)
                    end
                end
            )
        end
    end

    a1.DescendantAdded:Connect(function(a1_2) -- Line: 426; upvalues: u1196 (upval), a1 (val), RRReport (upval)
        if not u1196 and a1_2:IsA("Highlight") then
            task.delay(
                2,
                function() -- Line: 428; upvalues: u1196 (upval), a1_2 (val), a1 (upval), RRReport (upval)
                    if not u1196
                        and a1_2.Parent
                        and a1_2:IsDescendantOf(a1)
                        and a1:IsDescendantOf(workspace) then
                        u1196 = true
                        pcall(function() -- Line: 431; upvalues: RRReport (upval)
                            RRReport:InvokeServer("trip", "esp")
                        end)
                    end
                end
            )
        end
    end)
end

local function v36(a1) -- Line: 437; upvalues: LocalPlayer (val), watchCharacter (val)
    if a1 == LocalPlayer then
        return
    end

    if a1.Character then
        watchCharacter(a1.Character)
    end

    a1.CharacterAdded:Connect(watchCharacter)
end

for i68, i69 in Players:GetPlayers() do
    if i69 ~= LocalPlayer then
        if i69.Character then
            watchCharacter(i69.Character)
        end

        i69.CharacterAdded:Connect(watchCharacter)
    end
end

Players.PlayerAdded:Connect(v36)

local u1219 = false

function v36(a1) -- Line: 448; upvalues: u1219 (ref), RRReport (val)
    a1.DescendantAdded:Connect(function(a1_2) -- Line: 449; upvalues: u1219 (upval), a1 (val), RRReport (upval)
        if u1219 then
            return
        end

        if not a1_2:IsA("Highlight") and not a1_2:IsA("GuiBase3d") and not a1_2:IsA("LayerCollector") then
            return
        end

        task.delay(
            2,
            function() -- Line: 451; upvalues: u1219 (upval), a1_2 (val), a1 (upval), RRReport (upval)
                if not u1219
                    and a1_2.Parent
                    and a1_2:IsDescendantOf(a1)
                    and a1:IsDescendantOf(workspace) then
                    u1219 = true
                    pcall(function() -- Line: 454; upvalues: RRReport (upval)
                        RRReport:InvokeServer("trip", "decoy")
                    end)
                end
            end
        )
    end)
end

workspace.ChildAdded:Connect(function(a1) -- Line: 458; upvalues: u1219 (ref), RRReport (val)
    if a1.Name == "RRAmbient" then
        a1.DescendantAdded:Connect(function(a1_2) -- Line: 449; upvalues: u1219 (upval), a1 (val), RRReport (upval)
            if u1219 then
                return
            end

            if not a1_2:IsA("Highlight")
                and not a1_2:IsA("GuiBase3d")
                and not a1_2:IsA("LayerCollector") then
                return
            end

            task.delay(
                2,
                function() -- Line: 451; upvalues: u1219 (upval), a1_2 (val), a1 (upval), RRReport (upval)
                    if not u1219
                        and a1_2.Parent
                        and a1_2:IsDescendantOf(a1)
                        and a1:IsDescendantOf(workspace) then
                        u1219 = true
                        pcall(function() -- Line: 454; upvalues: RRReport (upval)
                            RRReport:InvokeServer("trip", "decoy")
                        end)
                    end
                end
            )
        end)
    end
end)

local RRAmbient = workspace:FindFirstChild("RRAmbient")

if RRAmbient then
    RRAmbient.DescendantAdded:Connect(function(a1)
        -- Line: 449
        -- upvalues: u1219 (ref), RRAmbient (val), RRReport (val)
        if u1219 then
            return
        end

        if not a1:IsA("Highlight") and not a1:IsA("GuiBase3d") and not a1:IsA("LayerCollector") then
            return
        end

        task.delay(
            2,
            function() -- Line: 451; upvalues: u1219 (upval), a1 (val), RRAmbient (upval), RRReport (upval)
                if not u1219
                    and a1.Parent
                    and a1:IsDescendantOf(RRAmbient)
                    and RRAmbient:IsDescendantOf(workspace) then
                    u1219 = true
                    pcall(function() -- Line: 454; upvalues: RRReport (upval)
                        RRReport:InvokeServer("trip", "decoy")
                    end)
                end
            end
        )
    end)
end

task.spawn(function()
    -- Line: 465
    -- upvalues: LocalPlayer (val), PlayerGui (val), u2031 (val), u2037 (val), u1950 (val), text (val), u2028 (val)
    -- upvalues: u2043 (val), button (val), u2034 (val), u2046 (val), u2052 (val), u2040 (val), u2055 (val)
    -- upvalues: RRReport (val), u2066 (ref), UserInputService (val), u1321 (ref), Players (val), RunService (val)
    local drawList, u936, v1, v2, v3, v4, v5, v6

    while LocalPlayer:GetAttribute("RRAdmin") ~= true do
        LocalPlayer:GetAttributeChangedSignal("RRAdmin"):Wait()
    end

    local v7 = PlayerGui
    local v8 = {
        Name = "RRReportAdmin",
        ResetOnSpawn = false,
        DisplayOrder = 901,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v9 = Instance.new("ScreenGui")

    for i, j in v8 do
        v9[i] = j
    end

    v9.Parent = v7
    v8 = {
        Name = "Window",
        BackgroundTransparency = 0.03,
        BorderSizePixel = 0,
        Visible = false,
        Active = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(880, 540),
        BackgroundColor3 = u2031,
    }
    local u2419 = Instance.new("Frame")

    for k, n in v8 do
        u2419[k] = n
    end

    u2419.Parent = v9
    local v10 = {CornerRadius = UDim.new(0, 8)}
    v8 = Instance.new("UICorner")

    for m, i5 in v10 do
        v8[m] = i5
    end

    v8.Parent = u2419
    local v11 = {
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Color = u2037 or u1950,
    }
    v10 = Instance.new("UIStroke")

    for i6, i7 in v11 do
        v10[i6] = i7
    end

    v10.Parent = u2419
    local u2424 = Instance.new("UIScale")

    for i8, i9 in {} do
        u2424[i8] = i9
    end

    u2424.Parent = u2419
    v10 = {BackgroundTransparency = 1, Text = "", Modal = true, Size = UDim2.fromOffset(0, 0)}
    v11 = Instance.new("TextButton")

    for i10, i11 in v10 do
        v11[i10] = i11
    end

    v11.Parent = u2419
    text(
        u2419,
        {
            TextSize = 20,
            Text = "REPORTS",
            Position = UDim2.fromOffset(18, 12),
            Size = UDim2.fromOffset(150, 26),
            FontFace = u2028,
            TextColor3 = u2037,
        }
    )

    local u2429 = text(
        u2419,
        {
            TextSize = 11,
            Position = UDim2.fromOffset(150, 14),
            Size = UDim2.fromOffset(530, 22),
            TextColor3 = u2043,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }
    )
    v11 = button(
        u2419,
        {
            Text = "Refresh",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -106, 0, 10),
            Size = UDim2.fromOffset(90, 30),
            BackgroundColor3 = u2031,
        }
    )
    local v12 = button(
        u2419,
        {
            Text = "Close",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -16, 0, 10),
            Size = UDim2.fromOffset(80, 30),
            BackgroundColor3 = u2031,
        }
    )
    local v13 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    local v14 = Instance.new("UIStroke")

    for i12, i13 in v13 do
        v14[i12] = i13
    end

    v14.Parent = v11
    v13 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v14 = Instance.new("UIStroke")

    for i14, i15 in v13 do
        v14[i14] = i15
    end

    v14.Parent = v12
    v13 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        Position = UDim2.fromOffset(16, 52),
        Size = UDim2.fromOffset(336, 472),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }
    local u2444 = Instance.new("ScrollingFrame")

    for i16, i17 in v13 do
        u2444[i16] = i17
    end

    u2444.Parent = u2419
    v13 = {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}
    local v15 = Instance.new("UIListLayout")

    for i18, i19 in v13 do
        v15[i18] = i19
    end

    v15.Parent = u2444
    v15 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(364, 52),
        Size = UDim2.fromOffset(500, 472),
    }
    v13 = Instance.new("Frame")

    for i20, i21 in v15 do
        v13[i20] = i21
    end

    v13.Parent = u2419
    local v16 = {CornerRadius = UDim.new(0, 8)}
    v15 = Instance.new("UICorner")

    for i22, i23 in v16 do
        v15[i22] = i23
    end

    v15.Parent = v13
    v16 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v15 = Instance.new("UIStroke")

    for i24, i25 in v16 do
        v15[i24] = i25
    end

    v15.Parent = v13
    local u2449 = text(
        v13,
        {
            TextSize = 20,
            Position = UDim2.fromOffset(14, 10),
            Size = UDim2.fromOffset(330, 26),
            FontFace = u2028,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }
    )
    local u2454 = text(
        v13,
        {
            TextSize = 11,
            Position = UDim2.fromOffset(14, 36),
            Size = UDim2.fromOffset(472, 14),
            TextColor3 = u2043,
        }
    )
    local u2458 = button(
        v13,
        {
            TextSize = 11,
            Visible = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -14, 0, 8),
            Size = UDim2.fromOffset(150, 26),
            BackgroundColor3 = u2031,
        }
    )
    local v17 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    local v18 = Instance.new("UIStroke")

    for i26, i27 in v17 do
        v18[i26] = i27
    end

    v18.Parent = u2458
    local u2462 = text(
        v13,
        {
            TextWrapped = true,
            Position = UDim2.fromOffset(14, 56),
            Size = UDim2.fromOffset(472, 34),
            TextYAlignment = Enum.TextYAlignment.Top,
        }
    )

    text(
        v13,
        {
            TextSize = 11,
            Text = "WHAT THE SERVER SAW IN THE CLIP",
            Position = UDim2.fromOffset(14, 96),
            Size = UDim2.fromOffset(472, 14),
            FontFace = u2028,
            TextColor3 = u2043,
        }
    )

    local u454 = {}

    for i28 = 1, 6 do
        v2 = {
            BorderSizePixel = 0,
            Position = UDim2.fromOffset((i28 - 1) % 3 * 160 + 14, math.floor((i28 - 1) / 3) * 62 + 116),
            Size = UDim2.fromOffset(152, 54),
            BackgroundColor3 = u2034,
        }
        v1 = Instance.new("Frame")

        for i29, i30 in v2 do
            v1[i29] = i30
        end

        v1.Parent = v13
        v3 = {CornerRadius = UDim.new(0, 6)}
        v2 = Instance.new("UICorner")

        for i31, i32 in v3 do
            v2[i31] = i32
        end

        v2.Parent = v1
        v2 = {
            label = text(
                v1,
                {
                    TextSize = 10,
                    Position = UDim2.fromOffset(10, 6),
                    Size = UDim2.new(1, -16, 0, 12),
                    TextColor3 = u2043,
                }
            ),
            value = text(
                v1,
                {
                    TextSize = 12,
                    TextWrapped = true,
                    Position = UDim2.fromOffset(10, 20),
                    Size = UDim2.new(1, -16, 0, 30),
                    FontFace = u2028,
                    TextYAlignment = Enum.TextYAlignment.Top,
                }
            ),
        }
        u454[i28] = v2
    end

    text(
        v13,
        {
            TextSize = 11,
            Text = "HISTORY",
            Position = UDim2.fromOffset(14, 246),
            Size = UDim2.fromOffset(472, 14),
            FontFace = u2028,
            TextColor3 = u2043,
        }
    )

    local u2305 = text(
        v13,
        {
            TextWrapped = true,
            Position = UDim2.fromOffset(14, 264),
            Size = UDim2.fromOffset(472, 50),
            TextYAlignment = Enum.TextYAlignment.Top,
        }
    )
    local u2306 = text(
        v13,
        {
            TextSize = 11,
            TextWrapped = true,
            Position = UDim2.fromOffset(14, 320),
            Size = UDim2.fromOffset(472, 44),
            TextColor3 = u2043,
            TextYAlignment = Enum.TextYAlignment.Top,
        }
    )
    v1 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(14, 414),
        Size = UDim2.fromOffset(472, 44),
    }
    local u2307 = Instance.new("Frame")

    for i33, i34 in v1 do
        u2307[i33] = i34
    end

    u2307.Parent = v13
    v1 = button(
        u2307,
        {
            Text = "Watch the clip",
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromOffset(150, 44),
            BackgroundColor3 = u2037,
            TextColor3 = u2031,
        }
    )
    v2 = button(
        u2307,
        {
            Text = "Dismiss",
            Position = UDim2.fromOffset(160, 0),
            Size = UDim2.fromOffset(100, 44),
            BackgroundColor3 = u2031,
        }
    )
    v3 = button(
        u2307,
        {
            Text = "Warn",
            Position = UDim2.fromOffset(270, 0),
            Size = UDim2.fromOffset(90, 44),
            BackgroundColor3 = u2031,
        }
    )
    local v19 = button(
        u2307,
        {
            Text = "Ban",
            Position = UDim2.fromOffset(370, 0),
            Size = UDim2.fromOffset(102, 44),
            BackgroundColor3 = u2031,
            TextColor3 = u2046,
        }
    )
    local v20 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    local v21 = Instance.new("UIStroke")

    for i35, i36 in v20 do
        v21[i35] = i36
    end

    v21.Parent = v2
    v20 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v21 = Instance.new("UIStroke")

    for i37, i38 in v20 do
        v21[i37] = i38
    end

    v21.Parent = v3
    local v22 = {
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Color = u2046 or u1950,
    }
    v20 = Instance.new("UIStroke")

    for i39, i40 in v22 do
        v20[i39] = i40
    end

    v20.Parent = v19
    v20 = {
        BackgroundTransparency = 1,
        Visible = false,
        Position = UDim2.fromOffset(14, 414),
        Size = UDim2.fromOffset(472, 44),
    }
    local u2312 = Instance.new("Frame")

    for i41, i42 in v20 do
        u2312[i41] = i42
    end

    u2312.Parent = v13
    text(
        u2312,
        {Text = "Ban for", Size = UDim2.fromOffset(62, 44), FontFace = u2028}
    )

    v20 = {{"30m", "30 minutes"}, {"1d", "1 day"}, {"7d", "7 days"}, {"perm", "For good"}}
    v22 = {}
    local v23 = nil
    local v24 = nil

    for i43, i44 in v20, v23, v24 do
        v4 = button
        v5 = {
            TextSize = 11,
            Position = UDim2.fromOffset(62 + (i43 - 1) * 86, 0),
            Size = UDim2.fromOffset(80, 44),
            BackgroundColor3 = u2031,
            TextColor3 = u2046,
            Text = i44[2],
        }
        v22[i43] = (v4(u2312, v5))
        v4 = v22[i43]
        v6 = {
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = u2046 or u1950,
        }
        v5 = Instance.new("UIStroke")

        for i45, i46 in v6 do
            v5[i45] = i46
        end

        v5.Parent = v4
    end

    local v25 = button(
        u2312,
        {
            TextSize = 11,
            Text = "Cancel",
            Position = UDim2.fromOffset(406, 0),
            Size = UDim2.fromOffset(66, 44),
            BackgroundColor3 = u2031,
        }
    )
    v24 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v23 = Instance.new("UIStroke")

    for i47, i48 in v24 do
        v23[i47] = i48
    end

    v23.Parent = v25
    v24 = {
        BackgroundTransparency = 1,
        Visible = false,
        Position = UDim2.fromOffset(14, 414),
        Size = UDim2.fromOffset(472, 44),
    }
    local u848 = Instance.new("Frame")

    for i49, i50 in v24 do
        u848[i49] = i50
    end

    u848.Parent = v13
    local u870 = text(
        u848,
        {TextWrapped = true, Size = UDim2.fromOffset(240, 44), FontFace = u2028}
    )
    v24 = button(
        u848,
        {
            Text = "No",
            Position = UDim2.fromOffset(250, 0),
            Size = UDim2.fromOffset(146, 44),
            BackgroundColor3 = u2031,
        }
    )
    local v26 = button(
        u848,
        {
            TextSize = 11,
            Text = "Yes, ban",
            Position = UDim2.fromOffset(406, 0),
            Size = UDim2.fromOffset(66, 44),
            BackgroundColor3 = u2046,
            TextColor3 = u2031,
        }
    )
    v4 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    local v27 = Instance.new("UIStroke")

    for i51, i52 in v4 do
        v27[i51] = i52
    end

    v27.Parent = v24

    function v27(a1) -- Line: 532; upvalues: u2307 (val), u2312 (val), u848 (val)
        local v1 = a1 == "acts"
        local v2 = a1 == "ban"
        local v3 = a1 == "sure"
        u2307.Visible = v1
        u2312.Visible = v2
        u848.Visible = v3
    end

    local u921 = nil
    local u922 = {}
    local u923 = nil
    local u924 = 1
    local u925 = {}
    local u926 = false
    local u927 = nil

    local function ago(a1) -- Line: 539
        local v1 = math.max(0, (os.time()) - ((tonumber(a1)) or 0))

        if v1 < 90 then
            return "just now"
        end

        if v1 < 5400 then
            return ("%d min ago"):format((math.floor(v1 / 60 + 0.5)))
        end

        if v1 < 129600 then
            return ("%d hours ago"):format((math.floor(v1 / 3600 + 0.5)))
        end

        return ("%d days ago"):format((math.floor(v1 / 86400 + 0.5)))
    end

    local u929 = {aim = "aim", esp = "wallhack outlines", decoy = "hidden dummy"}

    local function reasonOf(a1) -- Line: 547; upvalues: u929 (val), u2052 (upval)
        local v1

        if not a1.auto then
            v1 = u2052[a1.reason] or tostring(a1.reason)
        else
            local v2 = u929[a1.reason] or tostring(a1.reason)
            v1 = "Anti-cheat: " .. v2 or u2052[a1.reason] or tostring(a1.reason)
        end

        return v1
    end

    local function flagsText(a1) -- Line: 550
        local v1 = {}

        if type(a1) == "table" then
            for i, j in a1 do
                table.insert(v1, (tostring(i)) .. " x" .. (tostring(j)))
            end
        end

        table.sort(v1)

        return table.concat(v1, ", ")
    end

    local function setCell(a1, a2, a3, a4) -- Line: 558; upvalues: u454 (val), u2046 (upval), u2040 (upval)
        u454[a1].label.Text = a2
        u454[a1].value.Text = a3
        local value = u454[a1].value
        value.TextColor3 = a4 and u2046 or u2040
    end

    local function current() -- Line: 563; upvalues: u923 (ref), u924 (ref)
        return u923 and u923.reports[u924] or nil
    end

    function u936()
        -- Line: 565
        -- upvalues: u2307 (val), u2312 (val), u848 (val), u923 (ref), u924 (ref), u2449 (val), u2454 (val), u2462 (val)
        -- upvalues: u2305 (val), u2306 (val), u2458 (val), u454 (val), u2040 (upval), u929 (val), u2052 (upval)
        -- upvalues: ago (val), u2055 (upval), u925 (ref), RRReport (upval), u936 (ref), u2046 (upval), flagsText (val)
        -- upvalues: u921 (ref)
        local u11, v1, v2, v3, v4, v5, v6
        u2307.Visible = true
        u2312.Visible = false
        u848.Visible = false

        if not u923 then
            u11 = nil
        else
            u11 = u923.reports[u924]

            if not u11 then
                u11 = nil
            end
        end

        u2307.Visible = u11 ~= nil

        if not u11 then
            v4 = u2306
            u2449.Text = "No open reports"
            u2454.Text = ""
            u2462.Text = "When a player is reported, or the anti-cheat counts a strike, it shows up here."
            u2305.Text = ""
            v4.Text = ""
            u2458.Visible = false

            for m = 1, 6 do
                u454[m].label.Text = ""
                u454[m].value.Text = ""
                u454[m].value.TextColor3 = u2040
            end

            return
        end

        u2449.Text = tostring(u11.td or u11.tn)
        u2454.Text = ("User ID %s    @%s"):format(tostring(u11.tid), (tostring(u11.tn)))
        u2458.Visible = #u923.reports > 1
        u2458.Text = ("Next report (%d of %d)"):format(u924, #u923.reports)

        if not u11.auto then
            v1 = u2052[u11.reason] or tostring(u11.reason)
        else
            v3 = u929[u11.reason] or tostring(u11.reason)
            v1 = "Anti-cheat: " .. v3 or u2052[u11.reason] or tostring(u11.reason)
        end

        if not u11.auto then
            v3 = ("Reported by %s for %s, %s, in %s."):format(tostring(u11.rn), v1, ago(u11.t), u2055[u11.p] or tostring(u11.p))
        else
            v5 = ago(u11.t)
            v6 = u2055[u11.p] or tostring(u11.p)
            v3 = ("Saved by the %s, %s, in %s."):format((string.lower(v1:sub(1, 1))) .. v1:sub(2), v5, v6)

            if not v3 then
                v3 = ("Reported by %s for %s, %s, in %s."):format(tostring(u11.rn), v1, ago(u11.t), u2055[u11.p] or tostring(u11.p))
            end
        end

        u2462.Text = v3
        v1 = u925[u11.id]

        if not v1 then
            for n2 = 1, 6 do
                u454[n2].label.Text = ""
                u454[n2].value.Text = "..."
                u454[n2].value.TextColor3 = u2040
            end

            v3 = u2306
            u2305.Text = ""
            v3.Text = ""

            task.spawn(function()
                -- Line: 586
                -- upvalues: RRReport (upval), u11 (val), u925 (upval), u923 (upval), u924 (upval), u936 (upval)
                -- upvalues: u2306 (upval)
                local success, err = pcall(function() -- Line: 587; upvalues: RRReport (upval), u11 (upval)
                    return RRReport:InvokeServer("detail", u11.id)
                end)

                if success and type(err) == "table" and type(err.report) == "table" then
                    u925[u11.id] = err

                    if (u923 and u923.reports[u924] or nil) ~= u11 then
                        return
                    end

                    u936()

                    return
                end

                if (u923 and u923.reports[u924] or nil) == u11 then
                    u2306.Text = "This report could not be loaded. Press Refresh."
                end
            end)

            return
        end

        local facts_2 = not (type(v1.report.facts) ~= "table") and v1.report.facts
            or {}
        local kill_2 = not (type(facts_2.kill) ~= "table") and facts_2.kill or nil
        local v7 = if facts_2.up ~= nil then
            if not (400 <= facts_2.up) then
                facts_2.up .. " studs at the most"
            else
                "nothing under them"
        else
            "not on foot"
        v4 = false

        if facts_2.up ~= nil then
            v4 = 12 < facts_2.up
        end

        u454[1].label.Text = "Height off the ground"
        u454[1].value.Text = v7
        v6 = v4 and u2046 or u2040
        u454[1].value.TextColor3 = v6
        v7 = (facts_2.speed or 0) .. " studs a second"
        v4 = 32 < (facts_2.speed or 0)
        u454[2].label.Text = "Top speed on foot"
        u454[2].value.Text = v7
        v6 = v4 and u2046 or u2040
        u454[2].value.TextColor3 = v6
        v7 = if not kill_2 then
            "Last kill or knock"
        else
            if not kill_2.knock then "Last kill" else "Last knock"
        v4 = kill_2
            and ("%s studs, %d s before%s"):format(tostring(kill_2.dist or "?"), kill_2.ago or 0, if not kill_2.wall then "" else "; a wall between")
            or "none in the last minute"
        v5 = false

        if kill_2 ~= nil then
            v5 = kill_2.wall == true
        end

        u454[3].label.Text = v7
        u454[3].value.Text = v4
        local v8 = v5 and u2046 or u2040
        u454[3].value.TextColor3 = v8
        local aim_2 = not (type(facts_2.aim) ~= "table") and facts_2.aim or {}
        v7 = (aim_2.hid or 0) + (aim_2.lock or 0)
        v5 = 0 < (aim_2.n or 0) and ("%d of %d shots hit"):format(aim_2.hit or 0, aim_2.n)
            or "no shots"
        v4 = v5 .. ("; %d at hidden players"):format(v7)
        v5 = v7 >= 3
        u454[4].label.Text = "Aim"
        u454[4].value.Text = v4
        v8 = v5 and u2046 or u2040
        u454[4].value.TextColor3 = v8
        v4 = facts_2.hits or 0
        v5 = facts_2.heads or 0
        v6 = v4 > 0 and ("%d of the last %d hits"):format(v5, v4) or "no hits on players"
        v8 = false

        if v4 >= 10 then
            v8 = 0.85 <= v5 / v4
        end

        u454[5].label.Text = "Headshots"
        u454[5].value.Text = v6
        local v9 = v8 and u2046 or u2040
        u454[5].value.TextColor3 = v9
        v5 = flagsText(facts_2.flags)
        v6 = (not (v5 == "") and v5 or "no reports")
            .. (0 < (facts_2.strikes or 0) and "; strike " .. facts_2.strikes or "")
        v8 = v5 ~= ""
        u454[6].label.Text = "Anti-cheat, last 10 min"
        u454[6].value.Text = v6
        v9 = v8 and u2046 or u2040
        u454[6].value.TextColor3 = v9
        local log_2 = type(v1.hist) == "table"
            and not (type(v1.hist.log) ~= "table") and v1.hist.log
            or {}
        local acts_2 = type(v1.hist) == "table"
            and not (type(v1.hist.acts) ~= "table") and v1.hist.acts
            or {}
        v6 = 0
        v8 = 0
        local v10 = {}

        for i, j in log_2 do
            if (os.time()) - (tonumber(j.t) or 0) < 604800 and not j.test then
                v6 = v6 + 1

                if j.auto then
                    v8 = v8 + 1
                elseif j.rid then
                    v10[j.rid] = true
                end
            end
        end

        v5 = 0

        for k in v10 do
            v5 = v5 + 1
        end

        v10 = acts_2[#acts_2]
        v4 = {dismiss = "dismissed a report", warn = "warned them", ban = "banned them"}

        if not v10 then
            v2 = "No admin has acted on them before."
        else
            local v11 = v4[v10.act] or tostring(v10.act)
            v2 = "Last time an admin " .. v11 .. ", " .. (ago(v10.t)) .. "."
                or "No admin has acted on them before."
        end

        u2305.Text = ("%d reports in the last 7 days: %d from players (%d different people), %d from the anti-cheat. %s"):format(v6, v6 - v8, v5, v8, v2)
        v10 = {}

        if u11.test then
            table.insert(v10, "A test: an admin reported themselves, or tried the cheat tester.")
        end

        if v1.report.detail then
            table.insert(v10, "Anti-cheat: " .. (tostring(v1.report.detail)) .. ".")
        end

        if u921 and u11.p ~= u921.place then
            table.insert(v10, "Recorded in " .. (u2055[u11.p] or tostring(u11.p)) .. ": the clip can be watched there.")
        end

        if u921 and u921.mem then
            table.insert(v10, "Studio: reports are kept in memory here and are gone when play stops.")
        end

        u2306.Text = table.concat(v10, " ")
    end

    local u943 = {
        decoy = 0.85,
        flood = 0.9,
        esp = 0.7,
        vault = 0.6,
        wall = 0.5,
        fly = 0.5,
        teleport = 0.5,
        speed = 0.4,
        door = 0.4,
        aim = 0.4,
    }

    local function group() -- Line: 636; upvalues: u922 (ref), u921 (ref), u943 (val)
        local v1, v2, v3, v4, v5, v6
        u922 = {}
        local v7 = {}
        local rep_2 = u921 and not (type(u921.rep) ~= "table") and u921.rep or {}
        local list = u921 and u921.list or {}
        local v8 = nil
        local v9 = nil

        for i, j in list, v8, v9 do
            v4 = v7[j.tid]

            if not v4 then
                v4 = {
                    weight = 0,
                    newest = 0,
                    tid = j.tid,
                    reports = {},
                    who = {},
                }
                v7[j.tid] = v4

                table.insert(u922, v4)
            end

            table.insert(v4.reports, j)

            if v4.newest < (j.t or 0) then
                v4.newest = j.t or 0
            end

            if j.auto then
                v4.weight = v4.weight + 1
            elseif j.rid and not v4.who[j.rid] then
                v4.who[j.rid] = true
                v5 = rep_2[tostring(j.rid)]
                v6 = false

                if type(v5) == "table" then
                    v6 = false

                    if 3 <= (v5.d or 0) then
                        v6 = 0.6 < (v5.d or 0) / math.max(v5.s or 1, 1)
                    end
                end

                v4.weight = v4.weight + (if not v6 then 1 else 0.3)
            end
        end

        v8 = nil
        v9 = nil

        for k, n in u922, v8, v9 do
            table.sort(
                n.reports,
                function(a1, a2) -- Line: 660
                    local v1 = a1.t or 0
                    return (a2.t or 0) < v1
                end
            )

            v7 = 0

            for m in n.who do
                v7 = v7 + 1
            end

            n.reporters = v7
            v4 = 1
            v5 = {}
            v1 = nil
            v2 = nil

            for i5, i6 in n.reports, v1, v2 do
                if not i6.auto then
                    if not i6.auto and i6.rid and not v5[i6.rid] then
                        v5[i6.rid] = true
                        v7 = rep_2[tostring(i6.rid)]
                        v3 = false

                        if type(v7) == "table" then
                            v3 = false

                            if 3 <= (v7.d or 0) then
                                v3 = 0.6 < (v7.d or 0) / math.max(v7.s or 1, 1)
                            end
                        end

                        v4 = v4 * (1 - (if not v3 then 0.15 else 0.04))
                    end
                elseif not i6.test then
                    v4 = v4 * (1 - (u943[i6.reason] or 0.45))
                elseif not i6.auto and i6.rid and not v5[i6.rid] then
                    v5[i6.rid] = true
                    v7 = rep_2[tostring(i6.rid)]
                    v3 = false

                    if type(v7) == "table" then
                        v3 = false

                        if 3 <= (v7.d or 0) then
                            v3 = 0.6 < (v7.d or 0) / math.max(v7.s or 1, 1)
                        end
                    end

                    v4 = v4 * (1 - (if not v3 then 0.15 else 0.04))
                end
            end

            v1 = math.floor((1 - v4) * 100 + 0.5)
            n.score = math.clamp(v1, 0, 99)
        end

        table.sort(
            u922,
            function(a1, a2) -- Line: 680
                if a1.score ~= a2.score then
                    return a2.score < a1.score
                end

                if a1.weight ~= a2.weight then
                    return a2.weight < a1.weight
                end

                return a2.newest < a1.newest
            end
        )
    end

    function drawList()
        -- Line: 686
        -- upvalues: u2444 (val), u922 (ref), button (upval), u923 (ref), u2037 (upval), u1950 (upval), text (upval)
        -- upvalues: u2028 (upval), u2043 (upval), ago (val), u929 (val), u2052 (upval), u924 (ref), drawList (val)
        -- upvalues: u936 (ref)
        local reporters, v1, v2, v3, v4, v5, v6, v7, v8

        for i, j in u2444:GetChildren() do
            if j:IsA("GuiObject") then
                j:Destroy()
            end
        end

        local v9 = nil
        local v10 = nil

        for k, n in u922, v9, v10 do
            v4 = n.reports[1]
            v5 = button(
                u2444,
                {Size = UDim2.new(1, -6, 0, 70), LayoutOrder = k}
            )
            v6 = not (n ~= u923) and u2037 or u1950
            v1 = {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Thickness = (if n ~= u923 then 1 else 2) or 1,
                Color = v6 or u1950,
            }
            v8 = Instance.new("UIStroke")
            v2 = nil

            for m, i5 in v1, nil, v2 do
                v8[m] = i5
            end

            v8.Parent = v5
            text(
                v5,
                {
                    TextSize = 14,
                    Position = UDim2.fromOffset(12, 6),
                    Size = UDim2.new(1, -110, 0, 18),
                    FontFace = u2028,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = tostring(v4.td or v4.tn),
                }
            )

            text(
                v5,
                {
                    TextSize = 10,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -10, 0, 8),
                    Size = UDim2.fromOffset(90, 14),
                    TextColor3 = u2043,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    Text = ago(n.newest),
                }
            )

            text(
                v5,
                {
                    TextSize = 10,
                    RichText = true,
                    Position = UDim2.fromOffset(12, 26),
                    Size = UDim2.new(1, -24, 0, 12),
                    TextColor3 = u2043,
                    Text = ("User ID %s      <font color=\"#C5F735\"><b>Suspicion %d%%</b></font>"):format(tostring(v4.tid), n.score or 0),
                }
            )

            v6 = if #n.reports ~= 1 then #n.reports .. " reports" else "1 report"

            if 0 < n.reporters then
                reporters = n.reporters
                v6 = v6
                    .. (" from %d %s"):format(reporters, if n.reporters ~= 1 then "players" else "player")
            end

            v7 = text
            v1 = {
                TextSize = 11,
                RichText = true,
                Position = UDim2.fromOffset(12, 44),
                Size = UDim2.new(1, -24, 0, 18),
                TextTruncate = Enum.TextTruncate.AtEnd,
            }

            if not v4.auto then
                v2 = u2052[v4.reason] or tostring(v4.reason)
            else
                v3 = u929[v4.reason] or tostring(v4.reason)
                v2 = "Anti-cheat: " .. v3 or u2052[v4.reason] or tostring(v4.reason)
            end

            v1.Text = ("<font color=\"#C5F735\"><b>%s</b></font>   %s"):format(v2, v6)
            v7(v5, v1)

            v5.Activated:Connect(function()
                -- Line: 703
                -- upvalues: u923 (upval), u924 (upval), n (val), drawList (upval), u936 (upval)
                u923 = n
                u924 = 1

                drawList()
                u936()
            end)
        end
    end

    local function refresh(a1)
        -- Line: 710
        -- upvalues: RRReport (upval), u2429 (val), u921 (ref), u923 (ref), group (val), u924 (ref), u922 (ref)
        -- upvalues: drawList (val), u936 (ref), u927 (ref)
        task.spawn(function()
            -- Line: 711
            -- upvalues: RRReport (upval), u2429 (upval), u921 (upval), u923 (upval), group (upval), u924 (upval)
            -- upvalues: u922 (upval), drawList (upval), u936 (upval), u927 (upval), a1 (val)
            local success, err = pcall(function() -- Line: 712; upvalues: RRReport (upval)
                return RRReport:InvokeServer("list")
            end)

            if success and type(err) == "table" and type(err.list) == "table" then
                u921 = err
                local tid = u923 and u923.tid

                group()

                u923 = u922[1]
                u924 = 1
                local v1 = u922
                local v2 = nil

                for i, j in v1, v2 do
                    if j.tid == tid then
                        u923 = j
                    end
                end

                drawList()
                u936()

                if u927 then
                    v1 = u927
                    v2 = #u922 > 0 and "Reports  (" .. #u922 .. ")" or "Reports"
                    v1.Text = v2
                end

                local v3 = a1
                    or ("%d open, about %d %s."):format(#err.list, #u922, if #u922 ~= 1 then "players" else "player")

                if err.reached == false then
                    v3 = v3 .. "  Storage not reached: this server's own only."
                end

                if type(err.cost) == "table" then
                    v3 = v3
                        .. ("  Recording costs %.2f ms a second (%d in the server)."):format((err.cost.avg or 0) * 10 * 1000, err.cost.players or 0)
                end

                u2429.Text = v3

                return
            end

            u2429.Text = "The reports could not be loaded. Press Refresh."
        end)
    end

    local function setWin(a1)
        -- Line: 735
        -- upvalues: u2419 (val), u2066 (upval), u2424 (val), RRReport (upval), u2429 (val), u921 (ref), u923 (ref)
        -- upvalues: group (val), u924 (ref), u922 (ref), drawList (val), u936 (ref), u927 (ref)
        u2419.Visible = a1

        if u2066 then
            u2066.set("reports", a1)
        end

        if a1 then
            local CurrentCamera = workspace.CurrentCamera
            local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize
                or Vector2.new(1280, 720)
            u2424.Scale = math.clamp(math.min((ViewportSize.Y - 20) / 540, (ViewportSize.X - 20) / 880), 0.5, 1)
            local spawn = task.spawn
            local u32 = nil

            spawn(function()
                -- Line: 711
                -- upvalues: RRReport (upval), u2429 (upval), u921 (upval), u923 (upval), group (upval), u924 (upval)
                -- upvalues: u922 (upval), drawList (upval), u936 (upval), u927 (upval), u32 (val)
                local success, err = pcall(function() -- Line: 712; upvalues: RRReport (upval)
                    return RRReport:InvokeServer("list")
                end)

                if success and type(err) == "table" and type(err.list) == "table" then
                    u921 = err
                    local tid = u923 and u923.tid

                    group()

                    u923 = u922[1]
                    u924 = 1
                    local v1 = u922
                    local v2 = nil

                    for i, j in v1, v2 do
                        if j.tid == tid then
                            u923 = j
                        end
                    end

                    drawList()
                    u936()

                    if u927 then
                        v1 = u927
                        v2 = #u922 > 0 and "Reports  (" .. #u922 .. ")" or "Reports"
                        v1.Text = v2
                    end

                    local v3 = u32
                        or ("%d open, about %d %s."):format(#err.list, #u922, if #u922 ~= 1 then "players" else "player")

                    if err.reached == false then
                        v3 = v3 .. "  Storage not reached: this server's own only."
                    end

                    if type(err.cost) == "table" then
                        v3 = v3
                            .. ("  Recording costs %.2f ms a second (%d in the server)."):format((err.cost.avg or 0) * 10 * 1000, err.cost.players or 0)
                    end

                    u2429.Text = v3

                    return
                end

                u2429.Text = "The reports could not be loaded. Press Refresh."
            end)
        end
    end

    v12.Activated:Connect(function() -- Line: 744; upvalues: u2419 (val), u2066 (upval)
        u2419.Visible = false

        if u2066 then
            u2066.set("reports", false)
        end
    end)

    v11.Activated:Connect(function()
        -- Line: 745
        -- upvalues: u925 (ref), RRReport (upval), u2429 (val), u921 (ref), u923 (ref), group (val), u924 (ref)
        -- upvalues: u922 (ref), drawList (val), u936 (ref), u927 (ref)
        u925 = {}
        local spawn = task.spawn
        local u2 = nil

        spawn(function()
            -- Line: 711
            -- upvalues: RRReport (upval), u2429 (upval), u921 (upval), u923 (upval), group (upval), u924 (upval)
            -- upvalues: u922 (upval), drawList (upval), u936 (upval), u927 (upval), u2 (val)
            local success, err = pcall(function() -- Line: 712; upvalues: RRReport (upval)
                return RRReport:InvokeServer("list")
            end)

            if success and type(err) == "table" and type(err.list) == "table" then
                u921 = err
                local tid = u923 and u923.tid

                group()

                u923 = u922[1]
                u924 = 1
                local v1 = u922
                local v2 = nil

                for i, j in v1, v2 do
                    if j.tid == tid then
                        u923 = j
                    end
                end

                drawList()
                u936()

                if u927 then
                    v1 = u927
                    v2 = #u922 > 0 and "Reports  (" .. #u922 .. ")" or "Reports"
                    v1.Text = v2
                end

                local v3 = u2
                    or ("%d open, about %d %s."):format(#err.list, #u922, if #u922 ~= 1 then "players" else "player")

                if err.reached == false then
                    v3 = v3 .. "  Storage not reached: this server's own only."
                end

                if type(err.cost) == "table" then
                    v3 = v3
                        .. ("  Recording costs %.2f ms a second (%d in the server)."):format((err.cost.avg or 0) * 10 * 1000, err.cost.players or 0)
                end

                u2429.Text = v3

                return
            end

            u2429.Text = "The reports could not be loaded. Press Refresh."
        end)
    end)

    u2458.Activated:Connect(function() -- Line: 749; upvalues: u923 (ref), u924 (ref), u936 (ref)
        if not u923 then
            return
        end

        u924 = u924 % #u923.reports + 1
        u936()
    end)

    local function act(a1, a2, a3)
        -- Line: 754
        -- upvalues: u923 (ref), u924 (ref), u926 (ref), u2429 (val), RRReport (upval), u921 (ref), group (val)
        -- upvalues: u922 (ref), drawList (val), u936 (ref), u927 (ref)
        local u8

        if not u923 then
            u8 = nil
        else
            u8 = u923.reports[u924]

            if not u8 then
                u8 = nil
            end
        end

        if u8 and not u926 then
            u926 = true
            u2429.Text = "Working..."
            local u18 = tostring(u8.td or u8.tn)

            task.spawn(function()
                -- Line: 760
                -- upvalues: RRReport (upval), a1 (val), u8 (val), a2 (val), u926 (upval), u18 (val), a3 (val)
                -- upvalues: u2429 (upval), u921 (upval), u923 (upval), group (upval), u924 (upval), u922 (upval)
                -- upvalues: drawList (upval), u936 (upval), u927 (upval)
                local err, success, u50
                local dispatch = 0

                while true do
                    if dispatch < 15 then
                        if dispatch < 7 then
                            if dispatch < 3 then
                                if dispatch < 1 then
                                    success, err = pcall(function()
                                        -- Line: 761
                                        -- upvalues: RRReport (upval), a1 (upval), u8 (upval), a2 (upval)
                                        local v1 = a2
                                        return RRReport:InvokeServer(a1, u8.id, v1)
                                    end)
                                    u926 = false
                                    u50 = "That did not go through. Try again."
                                    dispatch = if not success then 3 else 1
                                elseif dispatch < 2 then
                                    dispatch = if err ~= "gone" then 3 else 2
                                else
                                    u50 = "That report is no longer there."
                                    dispatch = 29
                                end
                            elseif dispatch < 5 then
                                dispatch = if dispatch < 4 then
                                    if not success then 6 else 4
                                else
                                    if err ~= "admin" then 6 else 5
                            elseif dispatch < 6 then
                                u50 = "An admin cannot be banned from here."
                                dispatch = 29
                            else
                                dispatch = if not success then 9 else 7
                            end
                        elseif dispatch < 11 then
                            if not (dispatch < 9) then
                                dispatch = if dispatch < 10 then
                                    if not success then 13 else 10
                                else
                                    if a1 ~= "dismiss" then 13 else 11
                            elseif dispatch < 8 then
                                dispatch = if err ~= "failed" then 9 else 8
                            else
                                u50 = "Roblox did not take the ban. Try again."
                                dispatch = 29
                            end
                        elseif not (dispatch < 13) then
                            dispatch = if dispatch < 14 then
                                if not success then 17 else 14
                            else
                                if a1 ~= "warn" then 17 else 15
                        elseif dispatch < 12 then
                            dispatch = if err ~= "ok" then 13 else 12
                        else
                            u50 = "Report dismissed."
                            dispatch = 29
                        end
                    elseif dispatch < 22 then
                        if dispatch < 18 then
                            if dispatch < 16 then
                                dispatch = if err ~= "ok" then 17 else 16
                            elseif dispatch < 17 then
                                u50 = "Warning sent to " .. u18 .. "."
                                dispatch = 29
                            else
                                dispatch = if not success then 21 else 18
                            end
                        elseif dispatch < 20 then
                            dispatch = if dispatch < 19 then
                                if a1 ~= "warn" then 21 else 19
                            else
                                if err ~= "later" then 21 else 20
                        elseif dispatch < 21 then
                            u50 = u18
                                .. " is not in this server: they get the warning in theirs, or when they next join."
                            dispatch = 29
                        else
                            dispatch = if not success then 25 else 22
                        end
                    elseif dispatch < 26 then
                        if dispatch < 24 then
                            dispatch = if dispatch < 23 then
                                if a1 ~= "ban" then 25 else 23
                            else
                                if err ~= "ok" then 25 else 24
                        elseif dispatch < 25 then
                            u50 = u18 .. " is banned (" .. (tostring(a3)) .. ")."
                            dispatch = 29
                        else
                            dispatch = if not success then 29 else 26
                        end
                    elseif dispatch < 28 then
                        dispatch = if dispatch < 27 then
                            if a1 ~= "ban" then 29 else 27
                        else
                            if err ~= "studio" then 29 else 28
                    else
                        if not (dispatch < 29) then
                            task.spawn(function()
                                -- Line: 711
                                -- upvalues: RRReport (upval), u2429 (upval), u921 (upval), u923 (upval), group (upval)
                                -- upvalues: u924 (upval), u922 (upval), drawList (upval), u936 (upval), u927 (upval)
                                -- upvalues: u50 (val)
                                local success, err = pcall(function() -- Line: 712; upvalues: RRReport (upval)
                                    return RRReport:InvokeServer("list")
                                end)

                                if success
                                    and type(err) == "table"
                                    and type(err.list) == "table" then
                                    u921 = err
                                    local tid = u923 and u923.tid

                                    group()

                                    u923 = u922[1]
                                    u924 = 1
                                    local v1 = u922
                                    local v2 = nil

                                    for i, j in v1, v2 do
                                        if j.tid == tid then
                                            u923 = j
                                        end
                                    end

                                    drawList()
                                    u936()

                                    if u927 then
                                        v1 = u927
                                        v2 = #u922 > 0 and "Reports  (" .. #u922 .. ")" or "Reports"
                                        v1.Text = v2
                                    end

                                    local v3 = u50
                                        or ("%d open, about %d %s."):format(#err.list, #u922, if #u922 ~= 1 then "players" else "player")

                                    if err.reached == false then
                                        v3 = v3 .. "  Storage not reached: this server's own only."
                                    end

                                    if type(err.cost) == "table" then
                                        v3 = v3
                                            .. ("  Recording costs %.2f ms a second (%d in the server)."):format((err.cost.avg or 0) * 10 * 1000, err.cost.players or 0)
                                    end

                                    u2429.Text = v3

                                    return
                                end

                                u2429.Text = "The reports could not be loaded. Press Refresh."
                            end)
                            return
                        end

                        u50 = "Studio: nobody is banned here. Live, "
                            .. u18 .. " would now be banned (" .. (tostring(a3)) .. ")."
                        dispatch = 29
                    end
                end
            end)
        end
    end

    v2.Activated:Connect(function() -- Line: 775; upvalues: act (val)
        act("dismiss")
    end)

    v3.Activated:Connect(function() -- Line: 776; upvalues: act (val)
        act("warn")
    end)

    v19.Activated:Connect(function() -- Line: 777; upvalues: u2307 (val), u2312 (val), u848 (val)
        u2307.Visible = false
        u2312.Visible = true
        u848.Visible = false
    end)

    v25.Activated:Connect(function() -- Line: 778; upvalues: u2307 (val), u2312 (val), u848 (val)
        u2307.Visible = true
        u2312.Visible = false
        u848.Visible = false
    end)

    local u994 = nil

    for i53, i54 in v20 do
        v22[i53].Activated:Connect(function()
            -- Line: 781
            -- upvalues: u923 (ref), u924 (ref), u994 (ref), i54 (val), u870 (val), u2307 (val), u2312 (val), u848 (val)
            local v1 = u923 and u923.reports[u924] or nil

            if not v1 then
                return
            end

            u994 = i54
            u870.Text = ("Ban %s: %s?"):format(tostring(v1.td or v1.tn), i54[2])
            u2307.Visible = false
            u2312.Visible = false
            u848.Visible = true
        end)
    end

    v24.Activated:Connect(function() -- Line: 789; upvalues: u2307 (val), u2312 (val), u848 (val)
        u2307.Visible = true
        u2312.Visible = false
        u848.Visible = false
    end)

    v26.Activated:Connect(function()
        -- Line: 790
        -- upvalues: u994 (ref), act (val), u2307 (val), u2312 (val), u848 (val)
        if u994 then
            act("ban", u994[1], u994[2])
        end

        u2307.Visible = true
        u2312.Visible = false
        u848.Visible = false
    end)

    local v28 = {
        Name = "ReplayBar",
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        Visible = false,
        Active = true,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -14),
        Size = UDim2.new(1, -40, 0, 56),
        BackgroundColor3 = u2031,
    }
    local u1044 = Instance.new("Frame")

    for i55, i56 in v28 do
        u1044[i55] = i56
    end

    u1044.Parent = v9
    local v29 = {CornerRadius = UDim.new(0, 8)}
    v28 = Instance.new("UICorner")

    for i57, i58 in v29 do
        v28[i57] = i58
    end

    v28.Parent = u1044
    v29 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v28 = Instance.new("UIStroke")

    for i59, i60 in v29 do
        v28[i59] = i60
    end

    v28.Parent = u1044
    v28 = {MaxSize = Vector2.new(980, 56)}
    v24 = Instance.new("UISizeConstraint")

    for i61, i62 in v28 do
        v24[i61] = i62
    end

    v24.Parent = u1044
    v28 = {BackgroundTransparency = 1, Text = "", Modal = true, Size = UDim2.fromOffset(0, 0)}
    v25 = Instance.new("TextButton")

    for i63, i64 in v28 do
        v25[i63] = i64
    end

    v25.Parent = u1044
    local u1153 = button(
        u1044,
        {
            Text = "Pause",
            Position = UDim2.fromOffset(8, 6),
            Size = UDim2.fromOffset(74, 44),
            BackgroundColor3 = u2037,
            TextColor3 = u2031,
        }
    )
    local u1167 = button(
        u1044,
        {
            Text = "Slow",
            Position = UDim2.fromOffset(88, 6),
            Size = UDim2.fromOffset(62, 44),
            BackgroundColor3 = u2031,
        }
    )
    v19 = button(
        u1044,
        {
            Text = "<",
            Position = UDim2.fromOffset(156, 6),
            Size = UDim2.fromOffset(44, 44),
            BackgroundColor3 = u2031,
        }
    )
    v3 = button(
        u1044,
        {
            Text = ">",
            Position = UDim2.fromOffset(204, 6),
            Size = UDim2.fromOffset(44, 44),
            BackgroundColor3 = u2031,
        }
    )
    v29 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v28 = Instance.new("UIStroke")

    for i65, i66 in v29 do
        v28[i65] = i66
    end

    v28.Parent = u1167
    v29 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v28 = Instance.new("UIStroke")

    for i67, i68 in v29 do
        v28[i67] = i68
    end

    v28.Parent = v19
    v29 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v28 = Instance.new("UIStroke")

    for i69, i70 in v29 do
        v28[i69] = i70
    end

    v28.Parent = v3
    v2 = button(
        u1044,
        {
            Text = "+",
            Position = UDim2.fromOffset(252, 6),
            Size = UDim2.fromOffset(44, 44),
            BackgroundColor3 = u2031,
        }
    )
    v11 = button(
        u1044,
        {
            Text = "-",
            Position = UDim2.fromOffset(300, 6),
            Size = UDim2.fromOffset(44, 44),
            BackgroundColor3 = u2031,
        }
    )
    v29 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v28 = Instance.new("UIStroke")

    for i71, i72 in v29 do
        v28[i71] = i72
    end

    v28.Parent = v2
    v29 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    v28 = Instance.new("UIStroke")

    for i73, i74 in v29 do
        v28[i73] = i74
    end

    v28.Parent = v11
    v29 = {
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Position = UDim2.fromOffset(358, 20),
        Size = UDim2.new(1, -554, 0, 16),
        BackgroundColor3 = u2034,
    }
    local u1335 = Instance.new("TextButton")

    for i75, i76 in v29 do
        u1335[i75] = i76
    end

    u1335.Parent = u1044
    local v30 = {CornerRadius = UDim.new(0, 4)}
    v29 = Instance.new("UICorner")

    for i77, i78 in v30 do
        v29[i77] = i78
    end

    v29.Parent = u1335
    v30 = {BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), BackgroundColor3 = u2037}
    local u1378 = Instance.new("Frame")

    for i79, i80 in v30 do
        u1378[i79] = i80
    end

    u1378.Parent = u1335
    local v31 = {CornerRadius = UDim.new(0, 4)}
    v30 = Instance.new("UICorner")

    for i81, i82 in v31 do
        v30[i81] = i82
    end

    v30.Parent = u1378
    v31 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local u1420 = Instance.new("Frame")

    for i83, i84 in v31 do
        u1420[i83] = i84
    end

    u1420.Parent = u1335
    local u1453 = text(
        u1044,
        {
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -96, 0, 6),
            Size = UDim2.fromOffset(92, 44),
            FontFace = u2028,
            TextXAlignment = Enum.TextXAlignment.Center,
        }
    )
    local v32 = button(
        u1044,
        {
            Text = "Close",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -8, 0, 6),
            Size = UDim2.fromOffset(80, 44),
            BackgroundColor3 = u2031,
        }
    )
    local v33 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
    local v34 = Instance.new("UIStroke")

    for i85, i86 in v33 do
        v34[i85] = i86
    end

    v34.Parent = v32
    v33 = {
        Name = "ReplayInfo",
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        TextSize = 13,
        TextWrapped = true,
        RichText = true,
        Text = "",
        Visible = false,
        Position = UDim2.fromOffset(16, 12),
        Size = UDim2.fromOffset(560, 62),
        BackgroundColor3 = u2031,
        FontFace = u2028,
        TextColor3 = u2040,
    }
    local u1507 = Instance.new("TextLabel")

    for i87, i88 in v33 do
        u1507[i87] = i88
    end

    u1507.Parent = v9
    local v35 = {CornerRadius = UDim.new(0, 6)}
    v33 = Instance.new("UICorner")

    for i89, i90 in v35 do
        v33[i89] = i90
    end

    v33.Parent = u1507
    local v36 = {
        Thickness = 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Color = u2037 or u1950,
    }
    v35 = Instance.new("UIStroke")

    for i91, i92 in v36 do
        v35[i91] = i92
    end

    v35.Parent = u1507
    v33 = {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}
    v9 = Instance.new("UIPadding")

    for i93, i94 in v33 do
        v9[i93] = i94
    end

    v9.Parent = u1507
    local u1589 = nil

    u1153.Activated:Connect(function() -- Line: 831; upvalues: u1589 (ref)
        if u1589 then
            u1589.toggle()
        end
    end)

    u1167.Activated:Connect(function() -- Line: 832; upvalues: u1589 (ref)
        if u1589 then
            u1589.slow()
        end
    end)

    v19.Activated:Connect(function() -- Line: 833; upvalues: u1589 (ref)
        if u1589 then
            u1589.turn(-1)
        end
    end)

    v3.Activated:Connect(function() -- Line: 834; upvalues: u1589 (ref)
        if u1589 then
            u1589.turn(1)
        end
    end)

    v2.Activated:Connect(function() -- Line: 835; upvalues: u1589 (ref)
        if u1589 then
            u1589.zoom(0.75)
        end
    end)

    v11.Activated:Connect(function() -- Line: 836; upvalues: u1589 (ref)
        if u1589 then
            u1589.zoom(1.3333333333333333)
        end
    end)

    UserInputService.InputChanged:Connect(function(a1) -- Line: 837; upvalues: u1589 (ref)
        if u1589 and a1.UserInputType == Enum.UserInputType.MouseWheel then
            u1589.zoom(if not (0 < a1.Position.Z) then 1.1764705882352942 else 0.85)
        end
    end)

    v32.Activated:Connect(function() -- Line: 840; upvalues: u1589 (ref)
        if u1589 then
            u1589.close()
        end
    end)

    u1335.InputBegan:Connect(function(a1) -- Line: 841; upvalues: u1589 (ref), u1335 (val)
        if u1589 then
            if a1.UserInputType == Enum.UserInputType.MouseButton1
                or a1.UserInputType == Enum.UserInputType.Touch then
                u1589.seek((math.clamp((a1.Position.X - u1335.AbsolutePosition.X) / math.max(u1335.AbsoluteSize.X, 1), 0, 1)))
            end
        end
    end)

    local function replay(a1, a2)
        -- Line: 846
        -- upvalues: u2429 (val), u1321 (upval), u2419 (val), u2046 (upval), u2040 (upval), u2037 (upval), u1420 (val)
        -- upvalues: RRReport (upval), Players (upval), u1153 (val), u1167 (val), u1044 (val), u1507 (val)
        -- upvalues: UserInputService (upval), u929 (val), u2052 (upval), u1378 (val), u1453 (val), RunService (upval)
        -- upvalues: u1589 (ref), LocalPlayer (upval)
        local Frame, a, b, ev, u581, v1, v2, v3, v4, v5, v6, v7

        if type(a2.clip) ~= "table" or type(a2.clip.a) ~= "table" then
            a = {}
        else
            a = a2.clip.a

            if not a then
                a = {}
            end
        end

        if type(a2.clip) ~= "table" or type(a2.clip.b) ~= "table" then
            b = {}
        else
            b = a2.clip.b

            if not b then
                b = {}
            end
        end

        if type(a2.clip) ~= "table" or type(a2.clip.ev) ~= "table" then
            ev = {}
        else
            ev = a2.clip.ev

            if not ev then
                ev = {}
            end
        end

        local u541 = math.floor(#a / 6)
        local u546 = math.floor(#b / 4)

        if u541 < 2 then
            u2429.Text = "That clip is empty: they were not in the world in those 20 seconds."
            return
        end

        local function A(a1) -- Line: 855; upvalues: a (val)
            local v1 = (a1 - 1) * 6
            return a[v1 + 1] / 10, Vector3.new(a[v1 + 2], a[v1 + 3], a[v1 + 4]) / 10, a[v1 + 5], a[v1 + 6]
        end

        local function B(a1) -- Line: 859; upvalues: b (val)
            local v1 = (a1 - 1) * 4
            return b[v1 + 1] / 10, Vector3.new(b[v1 + 2], b[v1 + 3], b[v1 + 4]) / 10
        end

        local u551 = a[1] / 10
        local v8 = Vector3.new(a[2], a[3], a[4]) / 10
        v8 = a[5]
        v8 = a[6]
        v8 = (u541 - 1) * 6
        local u556 = a[v8 + 1] / 10
        local v9 = Vector3.new(a[v8 + 2], a[v8 + 3], a[v8 + 4]) / 10
        v9 = a[v8 + 5]
        v9 = a[v8 + 6]
        local u561 = math.max(u556 - u551, 0.1)
        u1321 = true
        u2419.Visible = false
        local _workspace = workspace
        local u566 = Instance.new("Folder")

        for i, j in {Name = "RRReplay"} do
            u566[i] = j
        end

        u566.Parent = _workspace

        local function part(a1) -- Line: 868; upvalues: u566 (val)
            local v1 = {
                Anchored = true,
                CanCollide = false,
                CanQuery = false,
                CanTouch = false,
                CastShadow = false,
                Material = Enum.Material.Neon,
            }
            local v2 = Instance.new("Part")

            for i, j in v1 do
                v2[i] = j
            end

            v2.Parent = u566

            for k, n in a1 do
                v2[k] = n
            end

            return v2
        end

        local function ghost(a1, a2) -- Line: 873; upvalues: part (val)
            local u4 = part({Size = Vector3.new(2, 4.599999904632568, 1), Transparency = 0.35, Color = a1})
            local u8 = part({
                Size = Vector3.new(1.5, 1.5, 1.5),
                Transparency = 0.2,
                Shape = Enum.PartType.Ball,
                Color = a1,
            })

            return function(a1, a2) -- Line: 876; upvalues: u4 (val), u8 (val)
                local v1 = (CFrame.new(a1)) * CFrame.Angles(0, math.rad(a2 or 0), 0)
                u4.CFrame = v1 * CFrame.new(0, -0.7, 0)
                u8.CFrame = v1 * CFrame.new(0, 2.3, 0)
            end
        end

        local v10 = tostring(a1.td or a1.tn)
        local u576 = ghost(u2046, v10 .. " (reported)")

        if not (u546 >= 2) then
            u581 = nil
        else
            u581 = ghost(u2040, (tostring(a1.rn or "reporter")))

            if not u581 then
                u581 = nil
            end
        end

        for k = 1, u541, 2 do
            v1 = (k - 1) * 6
            v2 = a[v1 + 1] / 10
            v3 = Vector3.new(a[v1 + 2], a[v1 + 3], a[v1 + 4]) / 10
            v4 = a[v1 + 5]
            v4 = a[v1 + 6]

            part({
                Size = Vector3.new(0.3499999940395355, 0.3499999940395355, 0.3499999940395355),
                Transparency = 0.45,
                Color = u2046,
                Position = v3,
            })
        end

        for n = 1, u546, 2 do
            v4 = (n - 1) * 4
            v2 = b[v4 + 1] / 10
            v3 = Vector3.new(b[v4 + 2], b[v4 + 3], b[v4 + 4]) / 10

            part({
                Size = Vector3.new(0.30000001192092896, 0.30000001192092896, 0.30000001192092896),
                Transparency = 0.55,
                Color = u2040,
                Position = v3,
            })
        end

        v10 = nil
        local v11 = nil

        for m, i5 in ev, v10, v11 do
            v4 = math.clamp(((tonumber(i5[2]) or 0) / 10 - u551) / u561, 0, 1)
            v5 = not (i5[1] ~= "s") and u2040
                or (if i5[1] == "k" then
                    u2046 or u2037
                else
                    not (i5[1] ~= "n") and u2046 or u2037)
            v6 = u1420
            v7 = {
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(v4, 0.5),
                Size = UDim2.new(0, if i5[1] ~= "s" then 4 else 2, 1, 10),
                BackgroundColor3 = v5,
            }
            Frame = Instance.new("Frame")

            for i6, i7 in v7 do
                Frame[i6] = i7
            end

            Frame.Parent = v6
        end

        local function atA(a1) -- Line: 898; upvalues: u541 (val), a (val)
            local v1 = 1

            while v1 < u541 - 1 do
                if not (a[v1 * 6 + 1] / 10 <= a1) then
                    break
                end

                v1 = v1 + 1
            end

            local v2 = (v1 - 1) * 6
            local v3 = a[v2 + 1] / 10
            local v4 = Vector3.new(a[v2 + 2], a[v2 + 3], a[v2 + 4]) / 10
            local v5 = a[v2 + 5]
            local v6 = a[v2 + 6]
            local v7 = (v1 + 1 - 1) * 6
            local v8 = a[v7 + 1] / 10
            v2 = Vector3.new(a[v7 + 2], a[v7 + 3], a[v7 + 4]) / 10
            local v9 = a[v7 + 5]
            v9 = a[v7 + 6]
            local v10 = v3 < v8 and math.clamp((a1 - v3) / (v8 - v3), 0, 1) or 0

            if 0.35 < v8 - v3 or 40 < (v2 - v4).Magnitude then
                v10 = if not (v10 < 1) then 1 else 0
            end

            return (v4:Lerp(v2, v10)), v5, v6, v1
        end

        local function atB(a1) -- Line: 907; upvalues: u546 (val), b (val)
            local v1 = 1

            while v1 < u546 - 1 do
                if not (b[v1 * 4 + 1] / 10 <= a1) then
                    break
                end

                v1 = v1 + 1
            end

            local v2 = (v1 - 1) * 4
            local v3 = b[v2 + 1] / 10
            local v4 = Vector3.new(b[v2 + 2], b[v2 + 3], b[v2 + 4]) / 10
            local v5 = (v1 + 1 - 1) * 4
            local v6 = b[v5 + 1] / 10
            v2 = Vector3.new(b[v5 + 2], b[v5 + 3], b[v5 + 4]) / 10
            v1 = v3 < v6 and math.clamp((a1 - v3) / (v6 - v3), 0, 1) or 0

            if 0.7 < v6 - v3 then
                v1 = if not (v1 < 1) then 1 else 0
            end

            return v4:Lerp(v2, v1)
        end

        v3 = (u541 - 1) * 6
        v11 = a[v3 + 1] / 10
        local u262 = Vector3.new(a[v3 + 2], a[v3 + 3], a[v3 + 4]) / 10
        v4 = a[v3 + 5]
        v4 = a[v3 + 6]

        task.spawn(function() -- Line: 917; upvalues: RRReport (upval), u262 (val)
            pcall(function() -- Line: 918; upvalues: RRReport (upval), u262 (upval)
                RRReport:InvokeServer("stream", u262)
            end)
        end)

        local CurrentCamera = workspace.CurrentCamera
        local CameraType = CurrentCamera.CameraType
        local CameraSubject = CurrentCamera.CameraSubject
        local u275 = u551
        local u276 = u551
        local u277 = true
        local u278 = 1
        local u279 = 0.8
        local u280 = 28.5
        local u281 = 0.4228539261329407
        local u282 = 28.5
        local u283 = nil
        local u284 = {}
        local u286 = RaycastParams.new()
        u286.FilterType = Enum.RaycastFilterType.Exclude
        u286.RespectCanCollide = true
        local v12 = {u566, workspace:FindFirstChild("Cars")}

        for i8, i9 in Players:GetPlayers() do
            if i9.Character then
                table.insert(v12, i9.Character)
            end
        end

        u286.FilterDescendantsInstances = v12
        local u312 = {"in a vehicle", "knocked down or dead", "hidden"}
        u1153.Text = "Pause"
        u1167.Text = "Slow"
        local v13 = u1507
        u1044.Visible = true
        v13.Visible = true

        RunService:BindToRenderStep(
            "RRReplay",
            Enum.RenderPriority.Camera.Value + 20,
            function(a1_2)
                -- Line: 938
                -- upvalues: u277 (ref), u275 (ref), u278 (ref), u556 (val), u1153 (upval), atA (val), u576 (val)
                -- upvalues: u581 (val), atB (val), u276 (ref), ev (val), part (val), u2037 (upval), u284 (val)
                -- upvalues: CurrentCamera (val), UserInputService (upval), u283 (ref), u279 (ref), u281 (ref)
                -- upvalues: u280 (ref), u286 (val), u282 (ref), u541 (val), a (val), u1507 (upval), a1 (val)
                -- upvalues: u929 (upval), u2052 (upval), u312 (val), u1378 (upval), u551 (val), u561 (val)
                -- upvalues: u1453 (upval)
                local v1, v2, v3, v4, v5, v6

                if u277 then
                    u275 = u275 + a1_2 * u278

                    if u556 <= u275 then
                        u275 = u556
                        u277 = false
                        u1153.Text = "Again"
                    end
                end

                local v7, v8, v9, v10 = atA(u275)
                u576(v7, v8)

                if u581 then
                    u581(atB(u275), 0)
                end

                if u276 < u275 then
                    local Magnitude

                    for i, j in ev do
                        v8 = (tonumber(j[2]) or 0) / 10

                        if j[1] == "s" and u276 < v8 and v8 <= u275 then
                            v1 = Vector3.new(j[3], j[4], j[5]) / 10
                            v2 = Vector3.new(j[6], j[7], j[8]) / 10
                            Magnitude = (v2 - v1).Magnitude

                            if Magnitude > 0.5 then
                                table.insert(
                                    u284,
                                    {
                                        part({
                                            Transparency = 0.1,
                                            Size = Vector3.new(0.12, 0.12, Magnitude),
                                            Color = u2037,
                                            CFrame = CFrame.lookAt((v1 + v2) / 2, v2),
                                        }),
                                        os.clock() + 0.7,
                                    }
                                )
                            end
                        end
                    end
                end

                u276 = u275

                for k = #u284, 1, -1 do
                    v6 = os.clock()

                    if u284[k][2] < v6 then
                        u284[k][1]:Destroy()
                        table.remove(u284, k)
                    end
                end

                CurrentCamera.CameraType = Enum.CameraType.Scriptable
                local MouseLocation = UserInputService:GetMouseLocation()

                if u283 and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                    u279 = u279 - (MouseLocation.X - u283.X) * 0.008
                    u281 = math.clamp(u281 + (MouseLocation.Y - u283.Y) * 0.006, 0.08726646259971647, 1.4835298641951802)
                end

                u283 = MouseLocation
                local v11 = v7 + Vector3.new(0, 1.5, 0)
                local v12 = Vector3.new((math.sin(u279)) * math.cos(u281), math.sin(u281), (math.cos(u279)) * (math.cos(u281)))
                local v13 = workspace:Raycast(v11, v12 * u280, u286)
                v6 = v13 and math.max(3, v13.Distance - 0.8) or u280
                CurrentCamera.CFrame = CFrame.lookAt(v11 + v12 * (v6 < u282 and v6 or math.min(v6, u282 + v14 * 30)), v11)
                v6 = workspace:Raycast(v7, Vector3.new(0, -400, 0), u286)
                v13 = v6 and math.max(0, v7.Y - v6.Position.Y - 3) or nil
                local v15 = math.max(1, v10 - 2)
                v1 = math.min(u541, v10 + 3)
                v6 = (v15 - 1) * 6
                v2 = a[v6 + 1] / 10
                local v16 = Vector3.new(a[v6 + 2], a[v6 + 3], a[v6 + 4]) / 10
                local v17 = a[v6 + 5]
                v17 = a[v6 + 6]
                v15 = (v1 - 1) * 6
                v17 = a[v15 + 1] / 10
                local v18 = Vector3.new(a[v15 + 2], a[v15 + 3], a[v15 + 4]) / 10
                local v19 = a[v15 + 5]
                v19 = a[v15 + 6]
                local Magnitude_2 = (Vector3.new(v18.X - v16.X, 0, v18.Z - v16.Z)).Magnitude
                v19 = u1507
                local v20 = tostring(a1.td or a1.tn)
                local v21 = a1

                if not v21.auto then
                    v3 = u2052[v21.reason] or tostring(v21.reason)
                else
                    local v22 = u929[v21.reason] or tostring(v21.reason)
                    v3 = "Anti-cheat: " .. v22
                        or u2052[v21.reason] or tostring(v21.reason)
                end

                if not u312[v9] then
                    v5 = v13 and (math.floor(v13 + 0.5)) .. " studs" or "nothing under them"
                    v4 = "<font color=\"#AAACA0\">Off the ground</font> " .. v5
                else
                    v4 = "<font color=\"#AAACA0\">They are</font> " .. u312[v9]

                    if not v4 then
                        v5 = v13 and (math.floor(v13 + 0.5)) .. " studs" or "nothing under them"
                        v4 = "<font color=\"#AAACA0\">Off the ground</font> " .. v5
                    end
                end

                v19.Text = ("REPLAY: <font color=\"#F06054\">%s</font>, %s%s\n%s   <font color=\"#AAACA0\">Speed</font> %d studs a second"):format(v20, v3, u581 and "   <font color=\"#AAACA0\">Pale figure:</font> " .. tostring(a1.rn or "the reporter") or "", v4, (math.floor((v2 < v17 and Magnitude_2 / (v17 - v2) or 0) + 0.5)))
                u1378.Size = UDim2.fromScale(math.clamp((u275 - u551) / u561, 0, 1), 1)
                u1453.Text = ("%.1f of %.1f s"):format(u275 - u551, u561)
            end
        )

        u1589 = {
            toggle = function()
                -- Line: 1000
                -- upvalues: u277 (ref), u275 (ref), u556 (val), u276 (ref), u551 (val), u1153 (upval)
                if not u277 and u556 <= u275 then
                    u275 = u551
                    u276 = u551
                end

                u277 = not u277
                u1153.Text = if not u277 then "Play" else "Pause"
            end,
            slow = function() -- Line: 1005; upvalues: u278 (ref), u1167 (upval)
                u278 = if u278 ~= 1 then 1 else 0.25
                u1167.Text = if u278 ~= 1 then "Normal" else "Slow"
            end,
            turn = function(a1) -- Line: 1009; upvalues: u279 (ref)
                u279 = u279 + a1 * 0.7853981633974483
            end,
            zoom = function(a1) -- Line: 1010; upvalues: u280 (ref)
                u280 = math.clamp(u280 * a1, 6, 90)
            end,
            seek = function(a1) -- Line: 1011; upvalues: u275 (ref), u551 (val), u561 (val), u276 (ref)
                u275 = u551 + a1 * u561
                u276 = u275
            end,
            close = function()
                -- Line: 1015
                -- upvalues: RunService (upval), u566 (val), u1420 (upval), CurrentCamera (val), CameraType (val)
                -- upvalues: LocalPlayer (upval), CameraSubject (val), u1044 (upval), u1507 (upval), u1589 (upval)
                -- upvalues: u1321 (upval), u2419 (upval)
                RunService:UnbindFromRenderStep("RRReplay")
                u566:Destroy()
                u1420:ClearAllChildren()

                CurrentCamera.CameraType = not (CameraType ~= Enum.CameraType.Scriptable)
                    and Enum.CameraType.Custom
                    or CameraType
                local Character = LocalPlayer.Character
                    and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                CurrentCamera.CameraSubject = Character or CameraSubject
                local v1 = u1507
                u1044.Visible = false
                v1.Visible = false
                u1589 = nil
                u1321 = false
                u2419.Visible = true
            end,
        }
    end

    v1.Activated:Connect(function()
        -- Line: 1029
        -- upvalues: u923 (ref), u924 (ref), u925 (ref), u1321 (upval), u921 (ref), u2429 (val), u2055 (upval)
        -- upvalues: replay (val)
        local v1 = u923 and u923.reports[u924] or nil
        local v2 = v1 and u925[v1.id]

        if v1 and v2 and not u1321 then
            if u921 and v1.p ~= u921.place then
                local v3 = u2055[v1.p] or tostring(v1.p)
                u2429.Text = "Recorded in " .. v3 .. ": open that place to watch it."

                return
            end

            replay(v1, v2.report)
        end
    end)

    task.spawn(function()
        -- Line: 1041
        -- upvalues: PlayerGui (upval), u927 (ref), u2040 (upval), u1950 (upval), u1321 (upval), u2419 (val)
        -- upvalues: u2066 (upval), u2424 (val), RRReport (upval), u2429 (val), u921 (ref), u923 (ref), group (val)
        -- upvalues: u924 (ref), u922 (ref), drawList (val), u936 (ref)
        local RRAdmin = PlayerGui:WaitForChild("RRAdmin", 60)
        local Launcher = RRAdmin and RRAdmin:WaitForChild("Launcher", 30)

        if not Launcher then
            return
        end

        task.wait(3.5)

        local v1 = 192

        for i, j in Launcher:GetChildren() do
            if j:IsA("GuiObject") then
                v1 = math.max(v1, j.Position.Y.Offset + 48)
            end
        end

        local v2 = {
            Name = "Reports",
            BorderSizePixel = 0,
            TextSize = 14,
            Text = "Reports",
            Position = UDim2.fromOffset(0, v1),
            Size = UDim2.new(1, 0, 0, 42),
            BackgroundColor3 = Color3.fromRGB(24, 26, 24),
            Font = Enum.Font.GothamBold,
            TextColor3 = u2040,
        }
        local v3 = Instance.new("TextButton")

        for k, n in v2 do
            v3[k] = n
        end

        v3.Parent = Launcher
        u927 = v3
        v3 = u927
        local v4 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = u1950}
        v2 = Instance.new("UIStroke")
        local v5 = v4
        local v6 = nil

        for m, i5 in v5, v6 do
            v2[m] = i5
        end

        v2.Parent = v3
        u927.Activated:Connect(function()
            -- Line: 1053
            -- upvalues: u1321 (upval), u2419 (upval), u2066 (upval), u2424 (upval), RRReport (upval), u2429 (upval)
            -- upvalues: u921 (upval), u923 (upval), group (upval), u924 (upval), u922 (upval), drawList (upval)
            -- upvalues: u936 (upval), u927 (upval)
            if u1321 then
                return
            end

            local v1 = not u2419.Visible
            u2419.Visible = v1

            if u2066 then
                u2066.set("reports", v1)
            end

            if v1 then
                local CurrentCamera = workspace.CurrentCamera
                local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize
                    or Vector2.new(1280, 720)
                u2424.Scale = math.clamp(math.min((ViewportSize.Y - 20) / 540, (ViewportSize.X - 20) / 880), 0.5, 1)
                local spawn = task.spawn
                local u35 = nil

                spawn(function()
                    -- Line: 711
                    -- upvalues: RRReport (upval), u2429 (upval), u921 (upval), u923 (upval), group (upval)
                    -- upvalues: u924 (upval), u922 (upval), drawList (upval), u936 (upval), u927 (upval), u35 (val)
                    local success, err = pcall(function() -- Line: 712; upvalues: RRReport (upval)
                        return RRReport:InvokeServer("list")
                    end)

                    if success and type(err) == "table" and type(err.list) == "table" then
                        u921 = err
                        local tid = u923 and u923.tid

                        group()

                        u923 = u922[1]
                        u924 = 1
                        local v1 = u922
                        local v2 = nil

                        for i, j in v1, v2 do
                            if j.tid == tid then
                                u923 = j
                            end
                        end

                        drawList()
                        u936()

                        if u927 then
                            v1 = u927
                            v2 = #u922 > 0 and "Reports  (" .. #u922 .. ")" or "Reports"
                            v1.Text = v2
                        end

                        local v3 = u35
                            or ("%d open, about %d %s."):format(#err.list, #u922, if #u922 ~= 1 then "players" else "player")

                        if err.reached == false then
                            v3 = v3 .. "  Storage not reached: this server's own only."
                        end

                        if type(err.cost) == "table" then
                            v3 = v3
                                .. ("  Recording costs %.2f ms a second (%d in the server)."):format((err.cost.avg or 0) * 10 * 1000, err.cost.players or 0)
                        end

                        u2429.Text = v3

                        return
                    end

                    u2429.Text = "The reports could not be loaded. Press Refresh."
                end)
            end
        end)

        for i6 = 1, 4 do
            task.wait(1.5)

            v5 = false
            v6 = 0

            for i7, i8 in Launcher:GetChildren() do
                if i8:IsA("GuiObject") and i8 ~= u927 then
                    v6 = math.max(v6, i8.Position.Y.Offset + 48)

                    if (math.abs(i8.Position.Y.Offset - u927.Position.Y.Offset))
                        < 40 then
                        v5 = true
                    end
                end
            end

            if v5 then
                u927.Position = UDim2.fromOffset(0, v6)
            end
        end

        if not u2419.Visible then
            local spawn = task.spawn
            local u162 = nil

            spawn(function()
                -- Line: 711
                -- upvalues: RRReport (upval), u2429 (upval), u921 (upval), u923 (upval), group (upval), u924 (upval)
                -- upvalues: u922 (upval), drawList (upval), u936 (upval), u927 (upval), u162 (val)
                local success, err = pcall(function() -- Line: 712; upvalues: RRReport (upval)
                    return RRReport:InvokeServer("list")
                end)

                if success and type(err) == "table" and type(err.list) == "table" then
                    u921 = err
                    local tid = u923 and u923.tid

                    group()

                    u923 = u922[1]
                    u924 = 1
                    local v1 = u922
                    local v2 = nil

                    for i, j in v1, v2 do
                        if j.tid == tid then
                            u923 = j
                        end
                    end

                    drawList()
                    u936()

                    if u927 then
                        v1 = u927
                        v2 = #u922 > 0 and "Reports  (" .. #u922 .. ")" or "Reports"
                        v1.Text = v2
                    end

                    local v3 = u162
                        or ("%d open, about %d %s."):format(#err.list, #u922, if #u922 ~= 1 then "players" else "player")

                    if err.reached == false then
                        v3 = v3 .. "  Storage not reached: this server's own only."
                    end

                    if type(err.cost) == "table" then
                        v3 = v3
                            .. ("  Recording costs %.2f ms a second (%d in the server)."):format((err.cost.avg or 0) * 10 * 1000, err.cost.players or 0)
                    end

                    u2429.Text = v3

                    return
                end

                u2429.Text = "The reports could not be loaded. Press Refresh."
            end)
        end
    end)

    task.spawn(function()
        -- Line: 1070
        -- upvalues: u2419 (val), u926 (ref), RRReport (upval), u2429 (val), u921 (ref), u923 (ref), group (val)
        -- upvalues: u924 (ref), u922 (ref), drawList (val), u936 (ref), u927 (ref)
        local spawn

        while true do
            task.wait(30)

            if u2419.Visible and not u926 then
                spawn = task.spawn
                local u7 = nil

                spawn(function()
                    -- Line: 711
                    -- upvalues: RRReport (upval), u2429 (upval), u921 (upval), u923 (upval), group (upval)
                    -- upvalues: u924 (upval), u922 (upval), drawList (upval), u936 (upval), u927 (upval), u7 (val)
                    local success, err = pcall(function() -- Line: 712; upvalues: RRReport (upval)
                        return RRReport:InvokeServer("list")
                    end)

                    if success and type(err) == "table" and type(err.list) == "table" then
                        u921 = err
                        local tid = u923 and u923.tid

                        group()

                        u923 = u922[1]
                        u924 = 1
                        local v1 = u922
                        local v2 = nil

                        for i, j in v1, v2 do
                            if j.tid == tid then
                                u923 = j
                            end
                        end

                        drawList()
                        u936()

                        if u927 then
                            v1 = u927
                            v2 = #u922 > 0 and "Reports  (" .. #u922 .. ")" or "Reports"
                            v1.Text = v2
                        end

                        local v3 = u7
                            or ("%d open, about %d %s."):format(#err.list, #u922, if #u922 ~= 1 then "players" else "player")

                        if err.reached == false then
                            v3 = v3 .. "  Storage not reached: this server's own only."
                        end

                        if type(err.cost) == "table" then
                            v3 = v3
                                .. ("  Recording costs %.2f ms a second (%d in the server)."):format((err.cost.avg or 0) * 10 * 1000, err.cost.players or 0)
                        end

                        u2429.Text = v3

                        return
                    end

                    u2429.Text = "The reports could not be loaded. Press Refresh."
                end)
            end
        end
    end)
end)