-- Instance: Players.NebulaHub_041.PlayerScripts.SettingsClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.SettingsClient
-- Decompile time: 43.69 ms

local v1, v2, v3, v4, v5
local v6 = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = v6.LocalPlayer
local u1437 = require(ReplicatedStorage:WaitForChild("RobRushSettings"))
local RR_Pad = require(ReplicatedStorage:WaitForChild("RR_Pad"))
local Menus = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Menus"))
local u59 = false
local u60 = nil
local u1469 = false

u1437.onChange(function() -- Line: 36; upvalues: u59 (ref), u60 (ref)
    if not u59 then
        u60 = os.clock()
    end
end)

task.spawn(function()
    -- Line: 37
    -- upvalues: LocalPlayer (val), HttpService (val), u59 (ref), u1437 (val), u1469 (ref), ReplicatedStorage (val)
    -- upvalues: u60 (ref)
    local v1 = os.clock()

    while LocalPlayer:GetAttribute("RRSettingsData") == nil do
        if not (os.clock() - v1 < 30) then
            break
        end

        task.wait(0.25)
    end

    local Attribute = LocalPlayer:GetAttribute("RRSettingsData")

    if type(Attribute) == "string" then
        local success, err = pcall(function() -- Line: 42; upvalues: HttpService (upval), Attribute (val)
            return HttpService:JSONDecode(Attribute)
        end)

        if success and type(err) == "table" then
            u59 = true
            u1437.import(err)

            u59 = false
            u1469 = true
        end
    end

    local RRSettings = ReplicatedStorage:WaitForChild("RRSettings", 30)

    if not RRSettings then
        return
    end

    while true do
        task.wait(0.4)

        if u60 and 1 < os.clock() - u60 then
            u60 = nil
            RRSettings:FireServer((HttpService:JSONEncode((u1437.export()))))
        end
    end
end)

local u70 = RunService:IsStudio()
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local u77 = {"GamepadBinding", "MicroGamepadBinding", "TouchBinding"}
local u81 = {}
local u82 = {}
local u83 = -10

local function lookActions() -- Line: 88; upvalues: u82 (val), u83 (ref), LocalPlayer (val)
    local v1 = #u82

    if not (v1 > 0) then
        v1 = os.clock() - u83

        if not (v1 < 2) then
            local InputContexts, PlayerModule, v2, v3
            u83 = os.clock()
            v1 = {game:GetService("StarterPlayer"), (LocalPlayer:FindFirstChild("PlayerScripts"))}
            local v4 = nil
            local v5 = nil

            for i, j in v1, v4, v5 do
                PlayerModule = j and j:FindFirstChild("PlayerModule")
                InputContexts = PlayerModule and PlayerModule:FindFirstChild("InputContexts")
                v3 = InputContexts and InputContexts:FindFirstChild("CameraContext")
                v2 = v3 and v3:FindFirstChild("CameraRotationAction")

                if v2 then
                    table.insert(u82, v2)
                end
            end

            return u82
        end
    end

    return u82
end

local function setScale(a1, a2) -- Line: 101; upvalues: u81 (val)
    local Vector2Scale = a1.Vector2Scale
    local v1 = u81[a1]

    if not v1 then
        u81[a1] = (Vector2.new(math.abs(Vector2Scale.X), (math.abs(Vector2Scale.Y))))
    end

    a1.Vector2Scale = Vector2.new(v1.X * a2 * (if not (Vector2Scale.X < 0) then 1 else -1), v1.Y * a2 * (if not (Vector2Scale.Y < 0) then 1 else -1))

    return v1, Vector2Scale.Y < 0
end

local u86 = 0
local u87 = 0

UserInputService.InputChanged:Connect(function(a1) -- Line: 112; upvalues: u86 (ref), u87 (ref)
    if a1.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = a1.Delta
        u86 = u86 + Delta.X
        u87 = u87 + Delta.Y
    end
end)

local function mouseIsOurs() -- Line: 119; upvalues: UserInputService (val)
    if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
        return false
    end

    local CurrentCamera = workspace.CurrentCamera
    local CameraSubject = CurrentCamera and CurrentCamera.CameraSubject
    local v1 = false

    if CurrentCamera ~= nil then
        v1 = false

        if CurrentCamera.CameraType == Enum.CameraType.Custom then
            v1 = false

            if CameraSubject ~= nil then
                v1 = CameraSubject:IsA("Humanoid") and CameraSubject.SeatPart == nil
            end
        end
    end

    return v1
end

local u94 = nil
local u95 = nil
local u100 = Vector2.new(0.008727, 0.00672)
local u101 = false

local function applySens()
    -- Line: 127
    -- upvalues: u86 (ref), u87 (ref), u1437 (val), lookActions (val), UserInputService (val), mouseIsOurs (val)
    -- upvalues: u95 (ref), u100 (ref), u101 (ref), setScale (val), u94 (ref), u77 (val), u70 (val)
    -- upvalues: UserGameSettings (val)
    local v1, v2, v3, v4
    local v5 = u86
    local v6 = u87
    u86 = 0
    u87 = 0
    local v7 = u1437.get("Sensitivity") / 0.37 * u1437.lookMul()
    local v8 = lookActions()

    if #v8 == 0 then
        if 0.003 < (math.abs(UserInputService.MouseDeltaSensitivity - v7)) then
            UserInputService.MouseDeltaSensitivity = v7
        end

        return
    end

    if UserInputService.MouseDeltaSensitivity ~= 1 then
        UserInputService.MouseDeltaSensitivity = 1
    end

    local v9 = mouseIsOurs()

    if v9 ~= u95 then
        local MouseBinding, v10, v11
        u95 = v9
        v3 = nil
        v4 = nil

        for i, j in v8, v3, v4 do
            MouseBinding = j:FindFirstChild("MouseBinding")

            if MouseBinding and MouseBinding:IsA("InputBinding") then
                v10, v11 = setScale(MouseBinding, if not v9 then 1 else 1e-06)
                u100 = v10
                u101 = v11
            end
        end
    end

    if not u94 then
        u94 = v7
        v3 = nil
        v4 = nil

        for k, n in v8, v3, v4 do
            for m, i5 in u77 do
                v1 = n:FindFirstChild(i5)

                if v1 and v1:IsA("InputBinding") then
                    setScale(v1, v7)
                end
            end
        end
    else
        v2 = math.abs(v7 - u94)

        if 0.003 * u94 < v2 then
            u94 = v7
            v3 = nil
            v4 = nil

            for i6, i7 in v8, v3, v4 do
                for i8, i9 in u77 do
                    v1 = i7:FindFirstChild(i9)

                    if v1 and v1:IsA("InputBinding") then
                        setScale(v1, v7)
                    end
                end
            end
        end
    end

    if not v9 then
        return
    end

    if u70 then
        v5 = v5 + (workspace:GetAttribute("T_mouseDX") or 0)
        v6 = v6 + (workspace:GetAttribute("T_mouseDY") or 0)
    end

    if v5 == 0 and v6 == 0 then
        return
    end

    local CurrentCamera = workspace.CurrentCamera
    v8 = UserGameSettings.MouseSensitivity * v7
    v7 = v5 * u100.X * v8
    v2 = v6 * u100.Y * v8
    v5 = v2 * (if not u101 then 1 else -1)
    local CFrame_2 = CurrentCamera.CFrame
    v6 = math.asin((math.clamp(CFrame_2.LookVector.Y, -1, 1)))
    v2 = math.clamp(v5, v6 + -1.3962634015954636, v6 + 1.3962634015954636)
    CurrentCamera.CFrame = (CFrame.new(CFrame_2.Position)) * CFrame.Angles(0, -v7, 0)
        * CFrame_2.Rotation
        * CFrame.Angles(-v2, 0, 0)
end

RunService:BindToRenderStep("RRLookSpeed", Enum.RenderPriority.Camera.Value - 2, applySens)

local SoundGroup = Instance.new("SoundGroup")
SoundGroup.Name = "RRMaster"
SoundGroup.Parent = SoundService
local SoundGroup_2 = Instance.new("SoundGroup")
SoundGroup_2.Name = "RREffects"
SoundGroup_2.Parent = SoundGroup

local function v7() -- Line: 180; upvalues: SoundGroup (val), u1437 (val), SoundGroup_2 (val)
    SoundGroup.Volume = u1437.get("MasterVolume") / 0.6
    SoundGroup_2.Volume = u1437.get("EffectsVolume")
end

local function adopt(a1) -- Line: 184; upvalues: SoundGroup (val), SoundService (val), SoundGroup_2 (val)
    if not a1:IsA("SoundGroup") then
        if a1:IsA("Sound") and a1.SoundGroup == nil then
            a1.SoundGroup = SoundGroup_2
        end

        return
    end

    if a1 ~= SoundGroup and a1.Parent == SoundService then
        a1.Parent = SoundGroup_2
    end
end

local function watch(a1) -- Line: 191; upvalues: adopt (val), SoundGroup (val), SoundService (val), SoundGroup_2 (val)
    a1.DescendantAdded:Connect(function(a1) -- Line: 192; upvalues: adopt (upval)
        if a1:IsA("Sound") or a1:IsA("SoundGroup") then
            task.defer(adopt, a1)
        end
    end)

    local v1 = 0

    for i, j in a1:GetDescendants() do
        if j:IsA("Sound") or j:IsA("SoundGroup") then
            if not j:IsA("SoundGroup") then
                if j:IsA("Sound") and j.SoundGroup == nil then
                    j.SoundGroup = SoundGroup_2
                end
            elseif j ~= SoundGroup and j.Parent == SoundService then
                j.Parent = SoundGroup_2
            end
        end

        v1 = v1 + 1

        if v1 % 20000 == 0 then
            task.wait()
        end
    end
end

task.spawn(function()
    -- Line: 202
    -- upvalues: SoundService (val), ReplicatedStorage (val), LocalPlayer (val), watch (val)
    for i, j in {SoundService, workspace, ReplicatedStorage, LocalPlayer:WaitForChild("PlayerGui")} do
        watch(j)
    end
end)

local u1485 = Color3.fromRGB(22, 24, 28)
local u1489 = Color3.fromRGB(38, 41, 47)
local u1493 = Color3.fromRGB(58, 62, 70)
local u304 = Color3.fromRGB(255, 255, 255)
local u1497 = Color3.fromRGB(150, 154, 162)
local u1501 = Color3.fromRGB(200, 245, 60)
local u1505 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u1509 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)

local function v8(a1, a2, a3) -- Line: 216
    local v1 = Instance.new(a1)

    for i, j in a3 do
        v1[i] = j
    end

    v1.Parent = a2

    return v1
end

local function v9(a1, a2) -- Line: 222
    local v1 = {CornerRadius = UDim.new(0, a2 or 6)}
    local UICorner = Instance.new("UICorner")

    for i, j in v1 do
        UICorner[i] = j
    end

    UICorner.Parent = a1
end

local function label(a1, a2, a3, a4, a5, a6) -- Line: 223; upvalues: u1509 (val), u304 (val)
    local v1 = {
        BackgroundTransparency = 1,
        Text = a2,
        TextSize = a3,
        FontFace = a4 or u1509,
        TextColor3 = a5 or u304,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1

    for k, n in a6 or {} do
        v2[k] = n
    end

    return v2
end

local function button(a1, a2, a3, a4, a5, a6) -- Line: 229; upvalues: u1505 (val), u304 (val), u1489 (val)
    local v1 = {
        TextSize = 13,
        AutoButtonColor = true,
        BorderSizePixel = 0,
        Text = a2,
        FontFace = u1505,
        TextColor3 = a6 or u304,
        BackgroundColor3 = a5 or u1489,
        Size = UDim2.fromOffset(a3, a4 or 26),
    }
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {CornerRadius = UDim.new(0, 5)}
    local UICorner = Instance.new("UICorner")

    for k, n in v1 do
        UICorner[k] = n
    end

    UICorner.Parent = v2

    return v2
end

local function pretend() -- Line: 236; upvalues: RunService (val)
    return RunService:IsStudio() and workspace:GetAttribute("T_settingsDevice") or nil
end

local function big() -- Line: 237; upvalues: UserInputService (val), RunService (val), RR_Pad (val)
    local PreferredInput = UserInputService.PreferredInput
    local Attribute = RunService:IsStudio() and workspace:GetAttribute("T_settingsDevice") or nil

    if Attribute == "pc" then
        return false
    end

    local v1 = true

    if PreferredInput ~= Enum.PreferredInput.Touch then
        v1 = true

        if PreferredInput ~= Enum.PreferredInput.Gamepad then
            v1 = RR_Pad.active()

            if not v1 then
                v1 = true

                if Attribute ~= "phone" then
                    v1 = Attribute == "pad"
                end
            end
        end
    end

    return v1
end

local v10 = LocalPlayer:WaitForChild("PlayerGui")
local v11 = {
    Name = "RRSettings",
    ResetOnSpawn = false,
    DisplayOrder = 70,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u1521 = Instance.new("ScreenGui")

for i, j in v11 do
    u1521[i] = j
end

u1521.Parent = v10
v11 = {
    Name = "Gear",
    Text = "",
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    AutoButtonColor = true,
    BackgroundColor3 = u1485,
    AnchorPoint = Vector2.new(1, 0),
}
local u1524 = Instance.new("TextButton")

for k, n in v11 do
    u1524[k] = n
end

u1524.Parent = u1521
v11 = {CornerRadius = UDim.new(0, 6)}
local v12 = Instance.new("UICorner")

for m, i5 in v11 do
    v12[m] = i5
end

v12.Parent = u1524
v12 = {
    Name = "Art",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(0.62, 0.62),
}
v11 = Instance.new("Frame")
local v13 = nil

for i6, i7 in v12, nil, v13 do
    v11[i6] = i7
end

v11.Parent = u1524

for i8 = 0, 3 do
    v13 = {
        BorderSizePixel = 0,
        BackgroundColor3 = u304,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.26, 1),
        Rotation = i8 * 45,
    }
    v1 = Instance.new("Frame")

    for i9, i10 in v13 do
        v1[i9] = i10
    end

    v1.Parent = v11
end

local v14 = {
    BorderSizePixel = 0,
    BackgroundColor3 = u304,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(0.74, 0.74),
}
v12 = Instance.new("Frame")

for i11, i12 in v14 do
    v12[i11] = i12
end

v12.Parent = v11
v14 = {CornerRadius = UDim.new(1, 0)}
local v15 = Instance.new("UICorner")

for i13, i14 in v14 do
    v15[i13] = i14
end

v15.Parent = v12
v14 = {
    BorderSizePixel = 0,
    BackgroundColor3 = u1485,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(0.3, 0.3),
}
v12 = Instance.new("Frame")

for i15, i16 in v14 do
    v12[i15] = i16
end

v12.Parent = v11
v14 = {CornerRadius = UDim.new(1, 0)}
v11 = Instance.new("UICorner")

for i17, i18 in v14 do
    v11[i17] = i18
end

v11.Parent = v12
local u1168 = label(
    u1521,
    "",
    10,
    u1505,
    u1497,
    {
        Name = "KeyHint",
        BackgroundTransparency = 0.1,
        Visible = false,
        BackgroundColor3 = u1485,
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromOffset(22, 20),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.None,
    }
)
v12 = {CornerRadius = UDim.new(0, 4)}
v14 = Instance.new("UICorner")

for i19, i20 in v12 do
    v14[i19] = i20
end

v14.Parent = u1168
local u1169 = label(
    u1521,
    "",
    12,
    u1509,
    u304,
    {
        Name = "Perf",
        TextStrokeTransparency = 0.5,
        Visible = false,
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.fromOffset(150, 16),
        TextXAlignment = Enum.TextXAlignment.Right,
    }
)
v15 = {
    Name = "Shade",
    Text = "",
    AutoButtonColor = false,
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Visible = false,
    Modal = true,
    Selectable = false,
    BackgroundColor3 = Color3.new(0, 0, 0),
    Position = UDim2.fromOffset(0, -120),
    Size = UDim2.new(1, 0, 1, 240),
}
local u1170 = Instance.new("TextButton")

for i21, i22 in v15 do
    u1170[i21] = i22
end

u1170.Parent = u1521
v13 = {
    Name = "Window",
    Text = "",
    AutoButtonColor = false,
    BorderSizePixel = 0,
    Selectable = false,
    BackgroundColor3 = u1485,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(560, 480),
}
local u1127 = Instance.new("TextButton")

for i23, i24 in v13 do
    u1127[i23] = i24
end

u1127.Parent = u1170
v13 = {CornerRadius = UDim.new(0, 8)}
v1 = Instance.new("UICorner")

for i25, i26 in v13 do
    v1[i25] = i26
end

v1.Parent = u1127
local u1171 = Instance.new("UIScale")

for i27, i28 in {} do
    u1171[i27] = i28
end

u1171.Parent = u1127
pcall(function() -- Line: 277; upvalues: u1127 (val)
    u1127.SelectionGroup = true
    u1127.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
    u1127.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
    u1127.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
    u1127.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
end)

label(
    u1127,
    "SETTINGS",
    18,
    u1505,
    u304,
    {Position = UDim2.fromOffset(18, 12), Size = UDim2.fromOffset(110, 32)}
)

local u1172 = button(u1127, "X", 36, 32, u1489)
u1172.AnchorPoint = Vector2.new(1, 0)
u1172.Position = UDim2.new(1, -12, 0, 12)
local v16 = {
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(132, 12),
    Size = UDim2.new(1, -188, 0, 32),
}
local u1173 = Instance.new("Frame")

for i29, i30 in v16 do
    u1173[i29] = i30
end

u1173.Parent = u1127
v16 = {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
}
local v17 = Instance.new("UIListLayout")

for i31, i32 in v16 do
    v17[i31] = i32
end

v17.Parent = u1173
local u1174 = label(
    u1127,
    "",
    12,
    u1509,
    u1497,
    {
        TextWrapped = true,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 18, 1, -10),
        Size = UDim2.new(1, -170, 0, 32),
        TextTruncate = Enum.TextTruncate.None,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
)
local u1175 = button(u1127, "RESET TAB", 120, 32, u1489)
u1175.AnchorPoint = Vector2.new(1, 1)
u1175.Position = UDim2.new(1, -18, 1, -10)
local u1176 = {}
local u1177 = {}
local u1178 = u1437.TABS[1]
local u1179 = {}
local u1180 = {}
local u1181 = nil
local u1182 = 0
local u1183 = false

local function v18(a1) -- Line: 305; upvalues: RR_Pad (val), u1174 (val)
    if a1 == nil then
        if RR_Pad.active() then
            a1 = "A  select      B  back      LB / RB  tab"
        end
    elseif a1 == "" and RR_Pad.active() then
        a1 = "A  select      B  back      LB / RB  tab"
    end

    u1174.Text = a1 or ""
end

local function v19() -- Line: 309; upvalues: u1180 (val)
    for i, j in u1180 do
        j()
    end
end

local function devices() -- Line: 312; upvalues: RunService (val), UserInputService (val), RR_Pad (val)
    local Attribute = RunService:IsStudio() and workspace:GetAttribute("T_settingsDevice") or nil

    if Attribute == "phone" then
        return {mouse = false, keys = false, pad = false}
    end

    if Attribute == "pad" then
        return {mouse = false, keys = false, pad = true}
    end

    if Attribute == "pc" then
        return {mouse = true, keys = true, pad = false}
    end

    local v1 = {mouse = UserInputService.MouseEnabled, keys = UserInputService.KeyboardEnabled}
    local GamepadEnabled = RR_Pad.active() or UserInputService.GamepadEnabled
    v1.pad = GamepadEnabled

    return v1
end

local function works(a1, a2) -- Line: 319
    if a1 == "mouse" then
        return a2.mouse
    end

    if a1 == "keys" then
        return a2.keys
    end

    if a1 == "aim" then
        return a2.mouse or a2.pad
    end

    return true
end

local function row(a1, a2) -- Line: 326; upvalues: u1489 (val)
    local v1 = {
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        BackgroundColor3 = u1489,
        Size = UDim2.fromOffset(512, a2),
    }
    local v2 = Instance.new("Frame")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = a1
    v1 = {CornerRadius = UDim.new(0, 5)}
    local UICorner = Instance.new("UICorner")

    for k, n in v1 do
        UICorner[k] = n
    end

    UICorner.Parent = v2

    return v2
end

local function hover(a1, a2) -- Line: 331; upvalues: u1181 (ref), RR_Pad (val), u1174 (val)
    a1.MouseEnter:Connect(function() -- Line: 332; upvalues: u1181 (upval), a2 (val), RR_Pad (upval), u1174 (upval)
        if not u1181 then
            local v1 = a2

            if v1 == nil then
                if RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end
            elseif v1 == "" and RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v1 or ""
        end
    end)
end

local u1186 = nil

UserInputService.WindowFocusReleased:Connect(function() -- Line: 336; upvalues: u1186 (ref)
    if not u1186 then
        return
    end

    u1186.page.ScrollingEnabled = true
    u1186 = nil
end)

local function sliderRow(a1, a2, a3)
    -- Line: 342
    -- upvalues: row (val), u1181 (ref), RR_Pad (val), u1174 (val), label (val), u1509 (val), u304 (val), button (val)
    -- upvalues: u1493 (val), u1501 (val), u1505 (val), u1437 (val), u1186 (ref), u1180 (val)
    local v1 = row(a1, a3)
    local tip = a2.tip

    v1.MouseEnter:Connect(function() -- Line: 332; upvalues: u1181 (upval), tip (val), RR_Pad (upval), u1174 (upval)
        if not u1181 then
            local v1 = tip

            if v1 == nil then
                if RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end
            elseif v1 == "" and RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v1 or ""
        end
    end)

    local v2 = a3 - 10
    label(
        v1,
        a2.label,
        14,
        u1509,
        u304,
        {Position = UDim2.fromOffset(12, 0), Size = UDim2.fromOffset(180, a3)}
    )

    local v3 = button(v1, "-", v2, v2, u1493)
    v3.Position = UDim2.fromOffset(204, 5)
    local v4 = 204 + v2 + 10
    local v5 = 456 - v2 - 10 - v4
    local v6 = {
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Selectable = false,
        BackgroundColor3 = u1493,
        Position = UDim2.fromOffset(v4, 0),
        Size = UDim2.fromOffset(v5, a3),
    }
    local u60 = Instance.new("TextButton")

    for i, j in v6 do
        u60[i] = j
    end

    u60.Parent = v1
    local v7 = {
        BorderSizePixel = 0,
        BackgroundColor3 = u1493,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.new(1, 0, 0, 8),
    }
    v6 = Instance.new("Frame")

    for k, n in v7 do
        v6[k] = n
    end

    v6.Parent = u60
    v7 = {CornerRadius = UDim.new(0, 4)}
    local UICorner = Instance.new("UICorner")

    for m, i5 in v7 do
        UICorner[m] = i5
    end

    UICorner.Parent = v6
    local v8 = {BorderSizePixel = 0, BackgroundColor3 = u1501, Size = UDim2.fromScale(0, 1)}
    local u134 = Instance.new("Frame")

    for i6, i7 in v8 do
        u134[i6] = i7
    end

    u134.Parent = v6
    v8 = {CornerRadius = UDim.new(0, 4)}
    local UICorner_2 = Instance.new("UICorner")

    for i8, i9 in v8 do
        UICorner_2[i8] = i9
    end

    UICorner_2.Parent = u134
    local v9 = {
        BorderSizePixel = 0,
        BackgroundColor3 = u304,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(16, 16),
    }
    local u180 = Instance.new("Frame")

    for i10, i11 in v9 do
        u180[i10] = i11
    end

    u180.Parent = v6
    v9 = {CornerRadius = UDim.new(0, 8)}
    v6 = Instance.new("UICorner")

    for i12, i13 in v9 do
        v6[i12] = i13
    end

    v6.Parent = u180
    v9 = button(v1, "+", v2, v2, u1493)
    v9.Position = UDim2.fromOffset(v4 + v5 + 10, 5)
    local u248 = label(
        v1,
        "",
        13,
        u1505,
        u304,
        {
            Position = UDim2.fromOffset(460, 0),
            Size = UDim2.fromOffset(46, a3),
            TextXAlignment = Enum.TextXAlignment.Right,
        }
    )

    v3.Activated:Connect(function() -- Line: 363; upvalues: u1437 (upval), a2 (val)
        u1437.set(a2.id, u1437.get(a2.id) - 0.05)
    end)

    v9.Activated:Connect(function() -- Line: 364; upvalues: u1437 (upval), a2 (val)
        u1437.set(a2.id, u1437.get(a2.id) + 0.05)
    end)

    u60.InputBegan:Connect(function(a1_2)
        -- Line: 365
        -- upvalues: u1186 (upval), a2 (val), u60 (val), a1 (val), u1437 (upval)
        if a1_2.UserInputType ~= Enum.UserInputType.MouseButton1
            and a1_2.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        if u1186 then
            return
        end

        u1186 = {item = a2, track = u60, page = a1, input = a1_2}
        a1.ScrollingEnabled = false
        local v1 = math.clamp((a1_2.Position.X - u60.AbsolutePosition.X) / math.max(u60.AbsoluteSize.X, 1), 0, 1)

        u1437.set(a2.id, a2.min + v1 * (a2.max - a2.min))
    end)

    table.insert(
        u1180,
        function() -- Line: 374; upvalues: u1437 (upval), a2 (val), u134 (val), u180 (val), u248 (val)
            local v1 = u1437.get(a2.id)
            local v2 = (v1 - a2.min) / (a2.max - a2.min)
            u134.Size = UDim2.fromScale(v2, 1)
            u180.Position = UDim2.fromScale(v2, 0.5)
            u248.Text = string.format("%.2f", v1)
        end
    )
end

local function toggleRow(a1, a2, a3)
    -- Line: 382
    -- upvalues: row (val), u1181 (ref), RR_Pad (val), u1174 (val), label (val), u1509 (val), u304 (val), button (val)
    -- upvalues: u1437 (val), u1180 (val), u1501 (val), u1493 (val), u1485 (val)
    local v1 = row(a1, a3)
    local tip = a2.tip

    v1.MouseEnter:Connect(function() -- Line: 332; upvalues: u1181 (upval), tip (val), RR_Pad (upval), u1174 (upval)
        if not u1181 then
            local v1 = tip

            if v1 == nil then
                if RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end
            elseif v1 == "" and RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v1 or ""
        end
    end)

    label(
        v1,
        a2.label,
        14,
        u1509,
        u304,
        {Position = UDim2.fromOffset(12, 0), Size = UDim2.fromOffset(300, a3)}
    )

    local u34 = button(v1, "", 72, a3 - 10)
    u34.AnchorPoint = Vector2.new(1, 0)
    u34.Position = UDim2.new(1, -6, 0, 5)

    u34.Activated:Connect(function() -- Line: 389; upvalues: u1437 (upval), a2 (val)
        u1437.set(a2.id, not u1437.get(a2.id))
    end)

    table.insert(
        u1180,
        function()
            -- Line: 390
            -- upvalues: u1437 (upval), a2 (val), u34 (val), u1501 (upval), u1493 (upval), u1485 (upval), u304 (upval)
            local v1
            u34.Text = if not (u1437.get(a2.id) == true) then "OFF" else "ON"
            u34.BackgroundColor3 = v1 and u1501 or u1493
            u34.TextColor3 = v1 and u1485 or u304
        end
    )
end

local function v20(a1) -- Line: 397; upvalues: UserInputService (val)
    if not a1 then
        return "-"
    end

    local StringForKeyCode = UserInputService:GetStringForKeyCode(a1)

    if StringForKeyCode == nil or StringForKeyCode == "" or StringForKeyCode == " " then
        StringForKeyCode = a1.Name
    end

    return #StringForKeyCode <= 2 and StringForKeyCode:upper() or a1.Name
end

local function padName(a1) -- Line: 403; upvalues: RR_Pad (val)
    if not a1 then
        return "-"
    end

    local v1 = RR_Pad.label(a1)

    if a1.Name:sub(1, 4) == "DPad" then
        return "D-pad " .. v1:lower()
    end

    return v1
end

local function endCapture(a1)
    -- Line: 409
    -- upvalues: u1181 (ref), GuiService (val), RR_Pad (val), u1174 (val), u1180 (val)
    u1181 = nil
    pcall(function() -- Line: 411; upvalues: GuiService (upval)
        GuiService.GuiNavigationEnabled = true
    end)

    local v1 = a1

    if v1 == nil then
        if RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end
    elseif v1 == "" and RR_Pad.active() then
        v1 = "A  select      B  back      LB / RB  tab"
    end

    u1174.Text = v1 or ""

    for i, j in u1180 do
        j()
    end
end

local function beginCapture(a1, a2)
    -- Line: 415
    -- upvalues: u1182 (ref), u1181 (ref), GuiService (val), RR_Pad (val), u1174 (val), u1180 (val)
    if os.clock() - u1182 < 0.35 then
        return
    end

    local u7 = {action = a1.id, slot = a2}
    u7.at = os.clock()
    u1181 = u7

    pcall(function() -- Line: 419; upvalues: GuiService (upval), a2 (val)
        GuiService.GuiNavigationEnabled = a2 ~= "pad"
    end)

    local v1 = if a2 ~= "pad" then
        "Press a key for " .. a1.label .. ". Backspace clears it, a click cancels."
    else
        "Press the controller button for " .. a1.label .. ". A cancels."

    if v1 == nil then
        if RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end
    elseif v1 == "" and RR_Pad.active() then
        v1 = "A  select      B  back      LB / RB  tab"
    end

    u1174.Text = v1 or ""

    for i, j in u1180 do
        j()
    end

    task.delay(
        10,
        function()
            -- Line: 426
            -- upvalues: u1181 (upval), u7 (val), GuiService (upval), RR_Pad (upval), u1174 (upval), u1180 (upval)
            if u1181 == u7 then
                u1181 = nil
                pcall(function() -- Line: 411; upvalues: GuiService (upval)
                    GuiService.GuiNavigationEnabled = true
                end)

                local v1 = ""

                if v1 == nil then
                    if RR_Pad.active() then
                        v1 = "A  select      B  back      LB / RB  tab"
                    end
                elseif v1 == "" and RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end

                u1174.Text = v1 or ""

                for i, j in u1180 do
                    j()
                end
            end
        end
    )
end

local function colX(a1, a2) -- Line: 430
    return 512 - (a2 - a1 + 1) * 102 + 6 - 6
end

local function keyRow(a1, a2, a3, a4)
    -- Line: 431
    -- upvalues: row (val), label (val), u1509 (val), u304 (val), button (val), u1493 (val), beginCapture (val)
    -- upvalues: u1180 (val), u1181 (ref), u1437 (val), RR_Pad (val), UserInputService (val), u1501 (val), u1485 (val)
    -- upvalues: u1497 (val)
    local u14 = (if not a3.keys then 0 else 2) + (if not a3.pad then 0 else 1)
    local u22 = row(a1, a4)

    label(
        u22,
        a2.padlabel and a3.pad and not a3.keys and a2.padlabel or a2.label,
        14,
        u1509,
        u304,
        {
            Position = UDim2.fromOffset(12, 0),
            Size = UDim2.fromOffset(512 - (u14 - 1 + 1) * 102 + 6 - 6 - 18, a4),
        }
    )

    local function cell(a1, a2_2)
        -- Line: 435
        -- upvalues: button (upval), u22 (val), a4 (val), u1493 (upval), u14 (val), beginCapture (upval), a2 (val)
        -- upvalues: u1180 (upval), u1181 (upval), u1437 (upval), RR_Pad (upval), UserInputService (upval)
        -- upvalues: u1501 (upval), u1485 (upval), u304 (upval)
        local u9 = button(u22, "", 96, a4 - 8, u1493)
        u9.Position = UDim2.fromOffset(512 - (u14 - a1 + 1) * 102 + 6 - 6, 4)

        u9.Activated:Connect(function() -- Line: 438; upvalues: beginCapture (upval), a2 (upval), a2_2 (val)
            beginCapture(a2, a2_2)
        end)

        table.insert(
            u1180,
            function()
                -- Line: 439
                -- upvalues: u1181 (upval), a2 (upval), a2_2 (val), u9 (val), u1437 (upval), RR_Pad (upval)
                -- upvalues: UserInputService (upval), u1501 (upval), u1493 (upval), u1485 (upval), u304 (upval)
                local v1
                local v2 = u1181

                if v2 then
                    v2 = false

                    if u1181.action == a2.id then
                        v2 = u1181.slot == a2_2
                    end
                end

                if a2_2 ~= "pad" then
                    local Name

                    if not v2 then
                        v1 = (u1437.keys(a2.id))[a2_2]

                        if v1 then
                            local StringForKeyCode = UserInputService:GetStringForKeyCode(v1)

                            if StringForKeyCode == nil or StringForKeyCode == "" or StringForKeyCode == " " then
                                StringForKeyCode = v1.Name
                            end

                            Name = #StringForKeyCode <= 2 and StringForKeyCode:upper() or v1.Name
                        else
                            Name = "-"
                        end
                    else
                        Name = "PRESS A KEY"
                    end

                    u9.Text = Name
                else
                    local v3

                    if not v2 then
                        v1 = u1437.padButton(a2.id)

                        if v1 then
                            local v4 = RR_Pad.label(v1)
                            v3 = if v1.Name:sub(1, 4) ~= "DPad" then v4 else "D-pad " .. v4:lower()
                        else
                            v3 = "-"
                        end
                    else
                        v3 = "PRESS A BUTTON"
                    end

                    u9.Text = v3
                end

                u9.TextSize = if not v2 then 13 else 10
                u9.BackgroundColor3 = v2 and u1501 or u1493
                u9.TextColor3 = v2 and u1485 or u304
            end
        )
    end

    local function fixed(a1, a2, a3)
        -- Line: 451
        -- upvalues: label (upval), u22 (val), u1509 (upval), u1497 (upval), u14 (val), a4 (val)
        label(
            u22,
            a3,
            12,
            u1509,
            u1497,
            {
                Position = UDim2.fromOffset(512 - (u14 - a1 + 1) * 102 + 6 - 6, 0),
                Size = UDim2.fromOffset(a2 * 96 + (a2 - 1) * 6, a4),
                TextXAlignment = Enum.TextXAlignment.Center,
            }
        )
    end

    if a3.keys then
        if not a2.keys then
            fixed(1, 2, a2.fixed or "-")
        else
            cell(1, 1)
            cell(2, 2)
        end
    end

    if a3.pad then
        if a2.pad then
            cell(u14, "pad")
            return
        end

        fixed(u14, 1, a2.padnote or "-")
    end
end

local v21 = nil
local v22 = nil

for i33, i34 in u1437.TABS, v21, v22 do
    v2 = button(u1173, i34:upper(), 96, 32, u1489)
    v2.LayoutOrder = i33
    u1177[i34] = v2
    v4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 6,
        Visible = false,
        Selectable = false,
        Name = i34,
        Position = UDim2.fromOffset(18, 54),
        Size = UDim2.new(1, -36, 1, -104),
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarImageColor3 = u1497,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }
    v3 = Instance.new("ScrollingFrame")

    for i35, i36 in v4 do
        v3[i35] = i36
    end

    v3.Parent = u1127
    v4 = {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}
    v5 = Instance.new("UIListLayout")

    for i37, i38 in v4 do
        v5[i37] = i38
    end

    v5.Parent = v3
    u1176[i34] = v3

    v2.Activated:Connect(function()
        -- Line: 472
        -- upvalues: u1186 (ref), u1178 (ref), i34 (val), u1181 (ref), GuiService (val), RR_Pad (val), u1174 (val)
        -- upvalues: u1180 (val)
        local v1

        if u1186 then
            u1186.page.ScrollingEnabled = true
            u1186 = nil
        end

        u1178 = i34

        if not u1181 then
            v1 = ""

            if v1 == nil then
                if RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end
            elseif v1 == "" and RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v1 or ""

            for i, j in u1180 do
                j()
            end

            return
        end

        u1181 = nil
        pcall(function() -- Line: 411; upvalues: GuiService (upval)
            GuiService.GuiNavigationEnabled = true
        end)

        v1 = ""

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""

        for k, n in u1180 do
            n()
        end
    end)
end

local function tabsRefresh()
    -- Line: 478
    -- upvalues: u1176 (val), u1178 (ref), u1177 (val), u1501 (val), u1489 (val), u1485 (val), u304 (val)
    local v1
    local v2 = nil
    local v3 = nil

    for i, j in u1176, v2, v3 do
        v1 = i == u1178
        j.Visible = v1
        v1 = u1177[i]
        v1.BackgroundColor3 = not (i ~= u1178) and u1501 or u1489
        v1 = u1177[i]
        v1.TextColor3 = not (i ~= u1178) and u1485 or u304
    end
end

local u769 = nil

local function customize()
    -- Line: 487
    -- upvalues: u769 (ref), u1183 (ref), UserInputService (val), u1469 (ref), RR_Pad (val), u1174 (val)
    -- upvalues: ReplicatedStorage (val), u1186 (ref), u1170 (val), u1521 (val), u1437 (val)
    if not u769 and u1183 and UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        if u1469 then
            local RR_TouchEditor = require(ReplicatedStorage:WaitForChild("RR_TouchEditor"))

            if u1186 then
                u1186.page.ScrollingEnabled = true
                u1186 = nil
            end

            u1170.Visible = false
            u769 = RR_TouchEditor(
                u1521.Parent,
                u1437.getHUD(),
                function(a1)
                    -- Line: 493
                    -- upvalues: u769 (upval), u1170 (upval), u1183 (upval), u1437 (upval), RR_Pad (upval)
                    -- upvalues: u1174 (upval)
                    u769 = nil
                    u1170.Visible = u1183

                    if a1 then
                        u1437.setHUD(a1)

                        local v1 = "Mobile layout applied."

                        if v1 == nil then
                            if RR_Pad.active() then
                                v1 = "A  select      B  back      LB / RB  tab"
                            end
                        elseif v1 == "" and RR_Pad.active() then
                            v1 = "A  select      B  back      LB / RB  tab"
                        end

                        u1174.Text = v1 or ""
                    end
                end
            )

            return
        end

        local v1 = "Settings are still loading."

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""
    end
end

local u781 = nil

local function build()
    -- Line: 503
    -- upvalues: devices (val), UserInputService (val), RunService (val), RR_Pad (val), u781 (ref), u1186 (ref)
    -- upvalues: u1180 (val), u1179 (val), u1437 (val), u1176 (val), sliderRow (val), toggleRow (val), row (val)
    -- upvalues: label (val), u1505 (val), u304 (val), button (val), u1501 (val), u1485 (val), customize (val)
    -- upvalues: u1497 (val), keyRow (val), u1177 (val), u1178 (ref), tabsRefresh (val), u1173 (val), u1172 (val)
    -- upvalues: u1175 (val)
    local cap, dev, v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = devices()
    local TouchEnabled = UserInputService.TouchEnabled
        and UserInputService.PreferredInput == Enum.PreferredInput.Touch

    if not TouchEnabled then
        local PreferredInput = UserInputService.PreferredInput
        local Attribute = RunService:IsStudio() and workspace:GetAttribute("T_settingsDevice") or nil

        if Attribute ~= "pc" then
            v8 = true

            if PreferredInput ~= Enum.PreferredInput.Touch then
                v8 = true

                if PreferredInput ~= Enum.PreferredInput.Gamepad then
                    v8 = RR_Pad.active()

                    if not v8 then
                        v8 = true

                        if Attribute ~= "phone" then
                            v8 = Attribute == "pad"
                        end
                    end
                end
            end
        else
            v8 = false
        end

        v7 = if not v8 then 36 else 44
    else
        v7 = 54
    end

    v8 = (tostring(v10.mouse))
        .. (tostring(v10.keys)) .. (tostring(v10.pad)) .. v7 .. tostring(TouchEnabled)

    if v8 == u781 then
        return
    end

    if u1186 then
        u1186.page.ScrollingEnabled = true
        u1186 = nil
    end

    u781 = v8
    table.clear(u1180)
    table.clear(u1179)

    local v11 = nil
    local v12 = nil

    for i, j in u1437.TABS, v11, v12 do
        local u548 = u1176[j]
        local CanvasPosition = u548.CanvasPosition

        for k, n in u548:GetChildren() do
            if n:IsA("GuiObject") then
                n:Destroy()
            end
        end

        v1 = 0
        v3 = nil
        v4 = nil

        for m, i5 in u1437.ITEMS, v3, v4 do
            if i5.tab == j then
                dev = i5.dev

                if if dev ~= "mouse" then
                    if dev ~= "keys" then
                        if dev ~= "aim" then true else v10.mouse or v10.pad
                    else
                        v10.keys
                else
                    v10.mouse then
                    v1 = v1 + 1

                    if i5.kind ~= "slider" then
                        toggleRow(u548, i5, v7)
                    else
                        sliderRow(u548, i5, v7)
                    end
                end
            end
        end

        if j == "Controls" and TouchEnabled then
            v1 = v1 + 1
            v2 = row(u548, 60)
            v2.LayoutOrder = -1

            label(
                v2,
                "Touch controls",
                15,
                u1505,
                u304,
                {Position = UDim2.fromOffset(12, 0), Size = UDim2.fromOffset(220, 60)}
            )

            v3 = button(v2, "CUSTOMIZE HUD", 176, 52, u1501, u1485)
            v3.Name = "CustomizeHUD"
            v3.Position = UDim2.new(1, -181, 0, 4)

            v3.Activated:Connect(customize)
        end

        if j == "Controls" then
            if v10.keys then
                local u289 = (if not v10.keys then 0 else 2) + (if not v10.pad then 0 else 1)
                v4 = {BackgroundTransparency = 1, Size = UDim2.fromOffset(512, 26)}
                local u298 = Instance.new("Frame")

                for i6, i7 in v4 do
                    u298[i6] = i7
                end

                u298.Parent = u548
                label(
                    u298,
                    if not v10.keys then "BUTTONS" else "KEY BINDINGS",
                    12,
                    u1505,
                    u1497,
                    {
                        Position = UDim2.fromOffset(12, 4),
                        Size = UDim2.fromOffset(160, 22),
                    }
                )

                function cap(a1, a2)
                    -- Line: 538
                    -- upvalues: label (upval), u298 (val), u1505 (upval), u1497 (upval), u289 (val)
                    label(
                        u298,
                        a2,
                        11,
                        u1505,
                        u1497,
                        {
                            Position = UDim2.fromOffset(512 - (u289 - a1 + 1) * 102 + 6 - 6, 4),
                            Size = UDim2.fromOffset(96, 22),
                            TextXAlignment = Enum.TextXAlignment.Center,
                        }
                    )
                end

                if v10.keys then
                    cap(1, "KEY")
                    cap(2, "SECOND KEY")
                end

                if v10.pad then
                    cap(u289, "CONTROLLER")
                end

                v5 = nil
                v6 = nil

                for i8, i9 in u1437.ACTIONS, v5, v6 do
                    if not v10.keys then
                        if v10.pad and i9.pad then
                            v1 = v1 + 1
                            keyRow(u548, i9, v10, v7 - 4)
                        end
                    elseif i9.keys or i9.fixed or v10.pad and i9.pad then
                        v1 = v1 + 1
                        keyRow(u548, i9, v10, v7 - 4)
                    end
                end
            elseif v10.pad then
                local u289 = (if not v10.keys then 0 else 2) + (if not v10.pad then 0 else 1)
                v4 = {BackgroundTransparency = 1, Size = UDim2.fromOffset(512, 26)}
                local u298 = Instance.new("Frame")

                for i10, i11 in v4 do
                    u298[i10] = i11
                end

                u298.Parent = u548
                label(
                    u298,
                    if not v10.keys then "BUTTONS" else "KEY BINDINGS",
                    12,
                    u1505,
                    u1497,
                    {
                        Position = UDim2.fromOffset(12, 4),
                        Size = UDim2.fromOffset(160, 22),
                    }
                )

                function cap(a1, a2)
                    -- Line: 538
                    -- upvalues: label (upval), u298 (val), u1505 (upval), u1497 (upval), u289 (val)
                    label(
                        u298,
                        a2,
                        11,
                        u1505,
                        u1497,
                        {
                            Position = UDim2.fromOffset(512 - (u289 - a1 + 1) * 102 + 6 - 6, 4),
                            Size = UDim2.fromOffset(96, 22),
                            TextXAlignment = Enum.TextXAlignment.Center,
                        }
                    )
                end

                if v10.keys then
                    cap(1, "KEY")
                    cap(2, "SECOND KEY")
                end

                if v10.pad then
                    cap(u289, "CONTROLLER")
                end

                v5 = nil
                v6 = nil

                for i12, i13 in u1437.ACTIONS, v5, v6 do
                    if not v10.keys then
                        if v10.pad and i13.pad then
                            v1 = v1 + 1
                            keyRow(u548, i13, v10, v7 - 4)
                        end
                    elseif i13.keys or i13.fixed or v10.pad and i13.pad then
                        v1 = v1 + 1
                        keyRow(u548, i13, v10, v7 - 4)
                    end
                end
            end
        end

        v2 = u1177[j]
        v2.Visible = v1 > 0

        if v1 > 0 then
            table.insert(u1179, j)
        end

        task.defer(function() -- Line: 552; upvalues: u548 (val), CanvasPosition (val)
            u548.CanvasPosition = CanvasPosition
        end)
    end

    if not table.find(u1179, u1178) then
        u1178 = u1179[1] or u1437.TABS[1]
    end

    table.insert(u1180, tabsRefresh)

    u1173.Position = UDim2.fromOffset(132, if not TouchEnabled then 12 else 5)
    u1173.Size = UDim2.new(1, -188, 0, if not TouchEnabled then 32 else 44)

    for i14, i15 in u1177 do
        i15.Size = UDim2.fromOffset(96, v10)
    end

    u1172.Size = UDim2.fromOffset(if not TouchEnabled then v7 else 44, v10)
    u1172.Position = UDim2.new(1, -12, 0, v9)
    u1175.Size = UDim2.fromOffset(120, v10)
    u1175.Position = UDim2.new(1, -18, 1, if not TouchEnabled then -10 else -3)

    for i16, i17 in u1180 do
        i17()
    end
end

local RR_TouchMenu = require(ReplicatedStorage:WaitForChild("RR_TouchMenu"))

local function layoutHud()
    -- Line: 571
    -- upvalues: LocalPlayer (val), u1183 (ref), UserInputService (val), RunService (val), RR_Pad (val), u1521 (val)
    -- upvalues: RR_TouchMenu (val), u1524 (val), u1169 (val), u1437 (val), u1168 (val), u1127 (val), u1171 (val)
    local Enabled, v1, v2
    local v3 = not (LocalPlayer:GetAttribute("RRMenuOpen") ~= true) and not u1183
        or LocalPlayer:GetAttribute("RRCityMapOpen") == true
    local PreferredInput = UserInputService.PreferredInput
    local Attribute = RunService:IsStudio() and workspace:GetAttribute("T_settingsDevice") or nil

    if Attribute ~= "pc" then
        v1 = true

        if PreferredInput ~= Enum.PreferredInput.Touch then
            v1 = true

            if PreferredInput ~= Enum.PreferredInput.Gamepad then
                v1 = RR_Pad.active()

                if not v1 then
                    v1 = true

                    if Attribute ~= "phone" then
                        v1 = Attribute == "pad"
                    end
                end
            end
        end
    else
        v1 = false
    end

    local v4 = if not v1 then 34 else 44
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
    local v5 = nil
    local v6 = {{"RRReport", "ReportButton"}, {"RRParty", "PartyButton"}}
    local v7 = nil
    local v8 = nil

    for i, j in v6, v7, v8 do
        v2 = PlayerGui and PlayerGui:FindFirstChild(j[1])
        Enabled = v2 and v2.Enabled and v2:FindFirstChild(j[2])

        if Enabled and Enabled.Visible then
            v5 = Enabled
            break
        end
    end

    v1 = v5
        and v5.AbsolutePosition.Y + v5.AbsoluteSize.Y - u1521.AbsolutePosition.Y
            + 6
        or 6
    v5 = RR_TouchMenu and RR_TouchMenu.place("Settings", u1524, nil, nil, u1169)

    if not v5 then
        u1524.Size = UDim2.fromOffset(v4, v4)
        u1524.Position = UDim2.new(1, -10, 0, v1)
        u1524.Visible = not v3 and not u1183
    end

    v3 = ""

    if RR_Pad.active() then
        v3 = "LS + RS"
    elseif UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
        local Name, StringForKeyCode
        local Settings = u1437.keys("Settings")

        if Settings[1] then
            v8 = Settings[1] or Settings[2]

            if v8 then
                StringForKeyCode = UserInputService:GetStringForKeyCode(v8)

                if StringForKeyCode == nil or StringForKeyCode == "" or StringForKeyCode == " " then
                    StringForKeyCode = v8.Name
                end

                Name = #StringForKeyCode <= 2 and StringForKeyCode:upper() or v8.Name
            else
                Name = "-"
            end

            if not Name then
                Name = ""
            end
        elseif not Settings[2] then
            Name = ""
        else
            v8 = Settings[1] or Settings[2]

            if v8 then
                StringForKeyCode = UserInputService:GetStringForKeyCode(v8)

                if StringForKeyCode == nil or StringForKeyCode == "" or StringForKeyCode == " " then
                    StringForKeyCode = v8.Name
                end

                Name = #StringForKeyCode <= 2 and StringForKeyCode:upper() or v8.Name
            else
                Name = "-"
            end

            if not Name then
                Name = ""
            end
        end

        v3 = Name
    end

    u1168.Text = v3
    u1168.Size = UDim2.fromOffset(math.max(22, #v3 * 7 + 10), 20)
    u1168.Position = UDim2.new(1, -10 - v4 - 6, 0, v1 + (v4 - 20) / 2)
    u1168.Visible = not v5 and u1524.Visible and v3 ~= ""

    if not v5 then
        u1169.Position = UDim2.new(1, -10, 0, v1 + v4 + 6)
    end

    local AbsoluteSize = u1521.AbsoluteSize

    if AbsoluteSize.X < 100 or AbsoluteSize.Y < 100 then
        AbsoluteSize = Vector2.new(1280, 660)
    end

    v1 = math.clamp(AbsoluteSize.Y - 12, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 300 else 232, 480)
    u1127.Size = UDim2.fromOffset(560, v1)
    u1171.Scale = math.min(1, (AbsoluteSize.X - 16) / 560, (AbsoluteSize.Y - 12) / v1)
end

local function setOpen(a1)
    -- Line: 610
    -- upvalues: u1183 (ref), RR_TouchMenu (val), LocalPlayer (val), u769 (ref), u1181 (ref), GuiService (val)
    -- upvalues: RR_Pad (val), u1174 (val), u1180 (val), u1186 (ref), build (val), u1170 (val), Menus (val)
    -- upvalues: layoutHud (val), u1177 (val), u1178 (ref), u1521 (val)
    local v1

    if a1 == u1183 then
        return
    end

    if a1 then
        RR_TouchMenu.close()
    end

    if not a1 then
        u1183 = a1

        if not a1 and u769 then
            u769()
        end

        if u1181 then
            u1181 = nil
            pcall(function() -- Line: 411; upvalues: GuiService (upval)
                GuiService.GuiNavigationEnabled = true
            end)

            v1 = ""

            if v1 == nil then
                if RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end
            elseif v1 == "" and RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v1 or ""

            for m, i5 in u1180 do
                i5()
            end
        end

        if u1186 then
            u1186.page.ScrollingEnabled = true
            u1186 = nil
        end

        if a1 then
            build()
        end

        u1170.Visible = a1
        v1 = ""

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""
        Menus.set("settings", a1)

        for i6, i7 in u1180 do
            i7()
        end

        layoutHud()

        if a1 and RR_Pad.active() then
            GuiService.SelectedObject = u1177[u1178]
            return
        end

        if not a1
            and GuiService.SelectedObject
            and GuiService.SelectedObject:IsDescendantOf(u1521) then
            GuiService.SelectedObject = nil
        end

        return
    end

    if LocalPlayer:GetAttribute("RRMenuOpen") ~= true and LocalPlayer:GetAttribute("RRCityMapOpen") ~= true then
        u1183 = a1

        if not a1 and u769 then
            u769()
        end

        if u1181 then
            u1181 = nil
            pcall(function() -- Line: 411; upvalues: GuiService (upval)
                GuiService.GuiNavigationEnabled = true
            end)

            v1 = ""

            if v1 == nil then
                if RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end
            elseif v1 == "" and RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v1 or ""

            for i, j in u1180 do
                j()
            end
        end

        if u1186 then
            u1186.page.ScrollingEnabled = true
            u1186 = nil
        end

        if a1 then
            build()
        end

        u1170.Visible = a1
        v1 = ""

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""
        Menus.set("settings", a1)

        for k, n in u1180 do
            n()
        end

        layoutHud()

        if a1 and RR_Pad.active() then
            GuiService.SelectedObject = u1177[u1178]
            return
        end

        if not a1
            and GuiService.SelectedObject
            and GuiService.SelectedObject:IsDescendantOf(u1521) then
            GuiService.SelectedObject = nil
        end
    end
end

local function stepTab(a1)
    -- Line: 628
    -- upvalues: u1179 (val), u1178 (ref), u1186 (ref), RR_Pad (val), u1174 (val), u1180 (val), GuiService (val)
    -- upvalues: u1177 (val)
    local v1 = table.find(u1179, u1178)

    if v1 then
        local v2 = #u1179

        if not (v2 < 2) then
            if u1186 then
                u1186.page.ScrollingEnabled = true
                u1186 = nil
            end

            u1178 = u1179[(v1 - 1 + a1) % #u1179 + 1]
            v2 = ""

            if v2 == nil then
                if RR_Pad.active() then
                    v2 = "A  select      B  back      LB / RB  tab"
                end
            elseif v2 == "" and RR_Pad.active() then
                v2 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v2 or ""

            for i, j in u1180 do
                j()
            end

            if RR_Pad.active() then
                GuiService.SelectedObject = u1177[u1178]
            end
        end
    end
end

u1524.Activated:Connect(function() -- Line: 637; upvalues: setOpen (val)
    setOpen(true)
end)

u1172.Activated:Connect(function()
    -- Line: 638
    -- upvalues: u1183 (ref), u769 (ref), u1181 (ref), GuiService (val), RR_Pad (val), u1174 (val), u1180 (val)
    -- upvalues: u1186 (ref), u1170 (val), Menus (val), layoutHud (val), u1521 (val)
    local v1

    if u1183 == false then
        return
    end

    u1183 = false

    if u769 then
        u769()
    end

    if u1181 then
        u1181 = nil
        pcall(function() -- Line: 411; upvalues: GuiService (upval)
            GuiService.GuiNavigationEnabled = true
        end)

        v1 = ""

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""

        for i, j in u1180 do
            j()
        end
    end

    if u1186 then
        u1186.page.ScrollingEnabled = true
        u1186 = nil
    end

    u1170.Visible = false
    v1 = ""

    if v1 == nil then
        if RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end
    elseif v1 == "" and RR_Pad.active() then
        v1 = "A  select      B  back      LB / RB  tab"
    end

    u1174.Text = v1 or ""
    Menus.set("settings", false)

    for k, n in u1180 do
        n()
    end

    layoutHud()

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u1521) then
        GuiService.SelectedObject = nil
    end
end)

u1170.Activated:Connect(function()
    -- Line: 639
    -- upvalues: u1183 (ref), u769 (ref), u1181 (ref), GuiService (val), RR_Pad (val), u1174 (val), u1180 (val)
    -- upvalues: u1186 (ref), u1170 (val), Menus (val), layoutHud (val), u1521 (val)
    local v1

    if u1183 == false then
        return
    end

    u1183 = false

    if u769 then
        u769()
    end

    if u1181 then
        u1181 = nil
        pcall(function() -- Line: 411; upvalues: GuiService (upval)
            GuiService.GuiNavigationEnabled = true
        end)

        v1 = ""

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""

        for i, j in u1180 do
            j()
        end
    end

    if u1186 then
        u1186.page.ScrollingEnabled = true
        u1186 = nil
    end

    u1170.Visible = false
    v1 = ""

    if v1 == nil then
        if RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end
    elseif v1 == "" and RR_Pad.active() then
        v1 = "A  select      B  back      LB / RB  tab"
    end

    u1174.Text = v1 or ""
    Menus.set("settings", false)

    for k, n in u1180 do
        n()
    end

    layoutHud()

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u1521) then
        GuiService.SelectedObject = nil
    end
end)

if RR_Pad.Settings then
    RR_Pad.Settings.Event:Connect(function() -- Line: 640; upvalues: setOpen (val), u1183 (ref)
        setOpen(not u1183)
    end)
end

u1175.Activated:Connect(function()
    -- Line: 641
    -- upvalues: u1186 (ref), u1181 (ref), GuiService (val), RR_Pad (val), u1174 (val), u1180 (val), u1437 (val)
    -- upvalues: u1178 (ref)
    local v1

    if u1186 then
        u1186.page.ScrollingEnabled = true
        u1186 = nil
    end

    if u1181 then
        u1181 = nil
        pcall(function() -- Line: 411; upvalues: GuiService (upval)
            GuiService.GuiNavigationEnabled = true
        end)

        v1 = ""

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""

        for i, j in u1180 do
            j()
        end
    end

    u1437.resetTab(u1178)

    v1 = u1178 .. " back to the defaults."

    if v1 == nil then
        if RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end
    elseif v1 == "" and RR_Pad.active() then
        v1 = "A  select      B  back      LB / RB  tab"
    end

    u1174.Text = v1 or ""

    for k, n in u1180 do
        n()
    end
end)

local v23 = u1175.MouseEnter
local u853 = "Puts this tab back to Rob Rush's defaults."

v23:Connect(function() -- Line: 332; upvalues: u1181 (ref), u853 (val), RR_Pad (val), u1174 (val)
    if not u1181 then
        local v1 = u853

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 650
    -- upvalues: u1437 (val), u1181 (ref), u1182 (ref), GuiService (val), RR_Pad (val), u1174 (val), u1180 (val)
    -- upvalues: UserInputService (val), u1183 (ref), u769 (ref), u1186 (ref), u1170 (val), Menus (val), layoutHud (val)
    -- upvalues: u1521 (val), stepTab (val), setOpen (val)
    local v1, v2, v3, v4
    local KeyCode = a1.KeyCode
    local v5 = u1437.isButton(KeyCode)

    if not u1181 then
        if UserInputService:GetFocusedTextBox() then
            return
        end

        if u1183 then
            local v6

            if KeyCode ~= Enum.KeyCode.Escape and KeyCode ~= Enum.KeyCode.ButtonB then
                if KeyCode == Enum.KeyCode.ButtonL1 then
                    stepTab(-1)
                    return
                end

                if KeyCode == Enum.KeyCode.ButtonR1 then
                    stepTab(1)
                    return
                end

                if not a2 and not v5 then
                    if a1.UserInputType == Enum.UserInputType.Keyboard
                        and (u1437.remap(a1, "Settings")) == u1437.defaultCode("Settings") then
                        setOpen(not u1183)
                    end

                    return
                end

                return
            end

            if u1183 == false then
                return
            end

            u1183 = false

            if u769 then
                u769()
            end

            if u1181 then
                u1181 = nil
                pcall(function() -- Line: 411; upvalues: GuiService (upval)
                    GuiService.GuiNavigationEnabled = true
                end)

                v6 = ""

                if v6 == nil then
                    if RR_Pad.active() then
                        v6 = "A  select      B  back      LB / RB  tab"
                    end
                elseif v6 == "" and RR_Pad.active() then
                    v6 = "A  select      B  back      LB / RB  tab"
                end

                u1174.Text = v6 or ""

                for i, j in u1180 do
                    j()
                end
            end

            if u1186 then
                u1186.page.ScrollingEnabled = true
                u1186 = nil
            end

            u1170.Visible = false
            v6 = ""

            if v6 == nil then
                if RR_Pad.active() then
                    v6 = "A  select      B  back      LB / RB  tab"
                end
            elseif v6 == "" and RR_Pad.active() then
                v6 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v6 or ""
            Menus.set("settings", false)

            for k, n in u1180 do
                n()
            end

            layoutHud()

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u1521) then
                GuiService.SelectedObject = nil
            end

            return
        end

        if not a2 and not v5 then
            if a1.UserInputType == Enum.UserInputType.Keyboard
                and (u1437.remap(a1, "Settings")) == u1437.defaultCode("Settings") then
                setOpen(not u1183)
            end

            return
        end

        return
    end

    local action = u1181.action
    local slot = u1181.slot
    local v7 = os.clock() - u1181.at < 0.2

    if v5 then
        if v7 and KeyCode == Enum.KeyCode.ButtonA then
            return
        end

        if slot ~= "pad" then
            if KeyCode == Enum.KeyCode.ButtonA then
                u1182 = os.clock()
                u1181 = nil

                pcall(function() -- Line: 411; upvalues: GuiService (upval)
                    GuiService.GuiNavigationEnabled = true
                end)

                v2 = ""

                if v2 == nil then
                    if RR_Pad.active() then
                        v2 = "A  select      B  back      LB / RB  tab"
                    end
                elseif v2 == "" and RR_Pad.active() then
                    v2 = "A  select      B  back      LB / RB  tab"
                end

                u1174.Text = v2 or ""

                for i18, i19 in u1180 do
                    i19()
                end
            elseif KeyCode == Enum.KeyCode.ButtonB then
                u1182 = os.clock()
                u1181 = nil

                pcall(function() -- Line: 411; upvalues: GuiService (upval)
                    GuiService.GuiNavigationEnabled = true
                end)

                v2 = ""

                if v2 == nil then
                    if RR_Pad.active() then
                        v2 = "A  select      B  back      LB / RB  tab"
                    end
                elseif v2 == "" and RR_Pad.active() then
                    v2 = "A  select      B  back      LB / RB  tab"
                end

                u1174.Text = v2 or ""

                for i20, i21 in u1180 do
                    i21()
                end
            end

            return
        end

        v2, v3 = u1437.padBind(action, KeyCode)

        if not v3 then
            u1182 = os.clock()

            if not v2 then
                v4 = ""
            else
                if KeyCode then
                    v3 = RR_Pad.label(KeyCode)
                    v1 = if KeyCode.Name:sub(1, 4) ~= "DPad" then v3 else "D-pad " .. v3:lower()
                else
                    v1 = "-"
                end

                v4 = v1 .. ": swapped with " .. v2 .. "." or ""
            end

            u1181 = nil
            pcall(function() -- Line: 411; upvalues: GuiService (upval)
                GuiService.GuiNavigationEnabled = true
            end)

            v1 = v4

            if v1 == nil then
                if RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end
            elseif v1 == "" and RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v1 or ""

            for i14, i15 in u1180 do
                i15()
            end

            return
        end

        if KeyCode ~= Enum.KeyCode.ButtonA and KeyCode ~= Enum.KeyCode.ButtonStart then
            if KeyCode then
                local v8 = RR_Pad.label(KeyCode)
                v1 = if KeyCode.Name:sub(1, 4) ~= "DPad" then v8 else "D-pad " .. v8:lower()
            else
                v1 = "-"
            end

            v4 = v1 .. " is not free here (the bag, the map, the car's own buttons). Press another, or A to cancel."

            if v4 == nil then
                if RR_Pad.active() then
                    v4 = "A  select      B  back      LB / RB  tab"
                end
            elseif v4 == "" and RR_Pad.active() then
                v4 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v4 or ""

            return
        end

        u1182 = os.clock()
        u1181 = nil

        pcall(function() -- Line: 411; upvalues: GuiService (upval)
            GuiService.GuiNavigationEnabled = true
        end)

        v4 = ""

        if v4 == nil then
            if RR_Pad.active() then
                v4 = "A  select      B  back      LB / RB  tab"
            end
        elseif v4 == "" and RR_Pad.active() then
            v4 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v4 or ""

        for i16, i17 in u1180 do
            i17()
        end

        return
    end

    if a1.UserInputType ~= Enum.UserInputType.Keyboard then
        if a1.UserInputType == Enum.UserInputType.MouseButton1 then
            if not v7 then
                u1181 = nil
                pcall(function() -- Line: 411; upvalues: GuiService (upval)
                    GuiService.GuiNavigationEnabled = true
                end)

                v2 = ""

                if v2 == nil then
                    if RR_Pad.active() then
                        v2 = "A  select      B  back      LB / RB  tab"
                    end
                elseif v2 == "" and RR_Pad.active() then
                    v2 = "A  select      B  back      LB / RB  tab"
                end

                u1174.Text = v2 or ""

                for m, i5 in u1180 do
                    i5()
                end
            end
        elseif a1.UserInputType == Enum.UserInputType.Touch and not v7 then
            u1181 = nil
            pcall(function() -- Line: 411; upvalues: GuiService (upval)
                GuiService.GuiNavigationEnabled = true
            end)

            v2 = ""

            if v2 == nil then
                if RR_Pad.active() then
                    v2 = "A  select      B  back      LB / RB  tab"
                end
            elseif v2 == "" and RR_Pad.active() then
                v2 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v2 or ""

            for i6, i7 in u1180 do
                i7()
            end
        end

        return
    end

    if KeyCode ~= Enum.KeyCode.Unknown and not v7 then
        if KeyCode ~= Enum.KeyCode.Escape and slot ~= "pad" then
            if KeyCode ~= Enum.KeyCode.Backspace and KeyCode ~= Enum.KeyCode.Delete then
                v2, v3 = u1437.bind(action, slot, KeyCode)

                if v3 then
                    local Name

                    if KeyCode then
                        local StringForKeyCode = UserInputService:GetStringForKeyCode(KeyCode)

                        if StringForKeyCode == nil or StringForKeyCode == "" or StringForKeyCode == " " then
                            StringForKeyCode = KeyCode.Name
                        end

                        Name = #StringForKeyCode <= 2 and StringForKeyCode:upper() or KeyCode.Name
                    else
                        Name = "-"
                    end

                    v4 = Name .. " belongs to the game (moving, using, the car, the menus). Press another key."

                    if v4 == nil then
                        if RR_Pad.active() then
                            v4 = "A  select      B  back      LB / RB  tab"
                        end
                    elseif v4 == "" and RR_Pad.active() then
                        v4 = "A  select      B  back      LB / RB  tab"
                    end

                    u1174.Text = v4 or ""

                    return
                end

                if not v2 then
                    v4 = ""
                else
                    local Name_3

                    if KeyCode then
                        local Name_2 = UserInputService:GetStringForKeyCode(KeyCode)

                        if Name_2 == nil or Name_2 == "" or Name_2 == " " then
                            Name_2 = KeyCode.Name
                        end

                        Name_3 = #Name_2 <= 2 and Name_2:upper() or KeyCode.Name
                    else
                        Name_3 = "-"
                    end

                    v4 = Name_3 .. " was taken from " .. v2 .. "." or ""
                end

                u1181 = nil
                pcall(function() -- Line: 411; upvalues: GuiService (upval)
                    GuiService.GuiNavigationEnabled = true
                end)

                v1 = v4

                if v1 == nil then
                    if RR_Pad.active() then
                        v1 = "A  select      B  back      LB / RB  tab"
                    end
                elseif v1 == "" and RR_Pad.active() then
                    v1 = "A  select      B  back      LB / RB  tab"
                end

                u1174.Text = v1 or ""

                for i8, i9 in u1180 do
                    i9()
                end

                return
            end

            u1437.bind(action, slot, nil)

            u1181 = nil
            pcall(function() -- Line: 411; upvalues: GuiService (upval)
                GuiService.GuiNavigationEnabled = true
            end)

            v2 = "Cleared."

            if v2 == nil then
                if RR_Pad.active() then
                    v2 = "A  select      B  back      LB / RB  tab"
                end
            elseif v2 == "" and RR_Pad.active() then
                v2 = "A  select      B  back      LB / RB  tab"
            end

            u1174.Text = v2 or ""

            for i10, i11 in u1180 do
                i11()
            end

            return
        end

        u1181 = nil
        pcall(function() -- Line: 411; upvalues: GuiService (upval)
            GuiService.GuiNavigationEnabled = true
        end)

        v2 = ""

        if v2 == nil then
            if RR_Pad.active() then
                v2 = "A  select      B  back      LB / RB  tab"
            end
        elseif v2 == "" and RR_Pad.active() then
            v2 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v2 or ""

        for i12, i13 in u1180 do
            i13()
        end
    end
end)

UserInputService.InputChanged:Connect(function(a1) -- Line: 704; upvalues: u1186 (ref), u1437 (val)
    local item, track

    if not u1186 then
        return
    end

    local input = u1186.input

    if input.UserInputType ~= Enum.UserInputType.Touch then
        if input.UserInputType == Enum.UserInputType.MouseButton1
            and a1.UserInputType == Enum.UserInputType.MouseMovement then
            item = u1186.item
            track = u1186.track

            u1437.set(item.id, item.min + (math.clamp((a1.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)) * (item.max - item.min))
        end
    elseif a1 == input
        or input.UserInputType == Enum.UserInputType.MouseButton1
            and a1.UserInputType == Enum.UserInputType.MouseMovement then
        item = u1186.item
        track = u1186.track

        u1437.set(item.id, item.min + (math.clamp((a1.Position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)) * (item.max - item.min))
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 714; upvalues: u1186 (ref)
    if not u1186 then
        return
    end

    local input = u1186.input

    if a1 == input then
        if not u1186 then
            return
        end

        u1186.page.ScrollingEnabled = true
        u1186 = nil

        return
    end

    if input.UserInputType == Enum.UserInputType.MouseButton1
        and a1.UserInputType == Enum.UserInputType.MouseButton1 then
        if not u1186 then
            return
        end

        u1186.page.ScrollingEnabled = true
        u1186 = nil
    end
end)

u1437.onChange(function()
    -- Line: 722
    -- upvalues: applySens (val), SoundGroup (val), u1437 (val), SoundGroup_2 (val), u1169 (val), u1183 (ref)
    -- upvalues: u1180 (val), layoutHud (val)
    applySens()

    SoundGroup.Volume = u1437.get("MasterVolume") / 0.6
    SoundGroup_2.Volume = u1437.get("EffectsVolume")
    local ShowFps = u1437.get("ShowFps") or u1437.get("ShowPing")
    u1169.Visible = ShowFps

    if u1183 then
        for i, j in u1180 do
            j()
        end
    end

    layoutHud()
end)

function v23()
    -- Line: 730
    -- upvalues: u1183 (ref), u1181 (ref), build (val), RR_Pad (val), u1174 (val), layoutHud (val)
    if u1183 and not u1181 then
        build()

        local v1 = ""

        if v1 == nil then
            if RR_Pad.active() then
                v1 = "A  select      B  back      LB / RB  tab"
            end
        elseif v1 == "" and RR_Pad.active() then
            v1 = "A  select      B  back      LB / RB  tab"
        end

        u1174.Text = v1 or ""
    end

    layoutHud()
end

applySens()

SoundGroup.Volume = u1437.get("MasterVolume") / 0.6
SoundGroup_2.Volume = u1437.get("EffectsVolume")

build()
layoutHud()

if RR_TouchMenu then
    (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
        -- Line: 743
        -- upvalues: layoutHud (val)
        task.defer(layoutHud)
    end)
end

;(LocalPlayer:GetAttributeChangedSignal("RRMenuOpen")):Connect(layoutHud)
;(LocalPlayer:GetAttributeChangedSignal("RRCityMapOpen")):Connect(layoutHud)
;(workspace:GetAttributeChangedSignal("RRStoreActive")):Connect(layoutHud)
;(u1521:GetPropertyChangedSignal("AbsoluteSize")):Connect(layoutHud)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v23)
UserInputService.GamepadConnected:Connect(v23)
UserInputService.GamepadDisconnected:Connect(v23)

if RunService:IsStudio() then
    (workspace:GetAttributeChangedSignal("RRPadTest")):Connect(v23)
    ;(workspace:GetAttributeChangedSignal("T_settingsDevice")):Connect(v23)
end

task.spawn(function() -- Line: 756; upvalues: layoutHud (val)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(layoutHud)
    end

    while true do
        task.wait(1)
        layoutHud()
    end
end)

local u1002 = 0
local u1004 = os.clock()

RunService.RenderStepped:Connect(function()
    -- Line: 767
    -- upvalues: u1002 (ref), u1004 (ref), u1169 (val), u1437 (val), LocalPlayer (val)
    u1002 = u1002 + 1
    local v1 = os.clock()

    if v1 - u1004 < 0.5 then
        return
    end

    local v2 = u1002 / (v1 - u1004)
    u1002 = 0
    u1004 = v1

    if not u1169.Visible then
        return
    end

    v1 = {}

    if u1437.get("ShowFps") then
        table.insert(v1, (string.format("%d FPS", (math.floor(v2 + 0.5)))))
    end

    if u1437.get("ShowPing") then
        local success, err = pcall(function() -- Line: 777; upvalues: LocalPlayer (upval)
            return LocalPlayer:GetNetworkPing()
        end)

        if success then
            table.insert(v1, (string.format("%d ms", (math.floor(err * 2000 + 0.5)))))
        end
    end

    u1169.Text = table.concat(v1, "   ")
end)