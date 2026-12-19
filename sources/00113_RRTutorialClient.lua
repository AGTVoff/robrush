-- Instance: Players.NebulaHub_041.PlayerScripts.RRTutorialClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRTutorialClient
-- Decompile time: 23.79 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local LocalPlayer = Players.LocalPlayer
local u35 = LocalPlayer:WaitForChild("PlayerGui")
local RRTutorialRoute = require(script.Parent:WaitForChild("RRTutorialRoute"))
local RobRushPlace = require(ReplicatedStorage:WaitForChild("RobRushPlace"))
local MapData = if not RobRushPlace.isCity then
    nil
else
    require((script.Parent:WaitForChild("CityMapClient")):WaitForChild("MapData"))
local RobRushUI = ReplicatedStorage:WaitForChild("RobRushUI")
local v1 = Color3.fromRGB(255, 204, 62)
local v2 = Color3.fromRGB(19, 18, 18)
local v3 = Color3.fromRGB(246, 245, 240)
local v4 = Color3.fromRGB(196, 250, 48)

local function make(a1, a2, a3) -- Line: 20
    local v1 = Instance.new(a1)

    for i, j in a3 do
        v1[i] = j
    end

    v1.Parent = a2

    return v1
end

local v5 = {
    Name = "RRTutorial",
    ResetOnSpawn = false,
    DisplayOrder = 120,
    Enabled = false,
    ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
    SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}
local u98 = Instance.new("ScreenGui")

for i, j in v5 do
    u98[i] = j
end

u98.Parent = u35
local v6 = {Name = "SafeArea", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
local u119 = Instance.new("Frame")

for k, n in v6 do
    u119[k] = n
end

u119.Parent = u98
local v7 = {
    Name = "Objective",
    BackgroundTransparency = 0.06,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 6),
    BackgroundColor3 = v2,
}
local u147 = Instance.new("Frame")

for m, i5 in v7 do
    u147[m] = i5
end

u147.Parent = u119
local u164 = Instance.new("Frame")

for i6, i7 in {Name = "PortraitSlot", BackgroundTransparency = 1, ClipsDescendants = true} do
    u164[i6] = i7
end

u164.Parent = u147

local function mountPortrait(a1) -- Line: 38; upvalues: u164 (val)
    if a1.Name == "RRTutorialLenny"
        and a1:IsA("ImageLabel")
        and not u164:FindFirstChild("LennyPortrait") then
        local v1 = a1:Clone()
        v1.Name = "LennyPortrait"
        v1.BackgroundTransparency = 1
        v1.BorderSizePixel = 0
        v1.ScaleType = Enum.ScaleType.Fit
        v1.AnchorPoint = Vector2.new(0.5, 1)
        v1.Position = UDim2.fromScale(0.5, 1)
        v1.Size = UDim2.fromScale(1, 1)
        v1.Visible = true
        v1.Parent = u164
    end
end

RobRushUI.ChildAdded:Connect(mountPortrait)

local RRTutorialLenny = RobRushUI:FindFirstChild("RRTutorialLenny")

if RRTutorialLenny then
    mountPortrait(RRTutorialLenny)
end

local function label(a1, a2, a3) -- Line: 54; upvalues: u147 (val)
    local v1 = {
        TextWrapped = true,
        BackgroundTransparency = 1,
        Name = a1,
        Font = a2,
        TextColor3 = a3,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    }
    local v2 = Instance.new("TextLabel")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = u147

    return v2
end

local u200 = label("Speaker", Enum.Font.GothamBold, v4)
u200.Text = "Lenny"
local u209 = label("Instruction", Enum.Font.GothamMedium, v3)
local v8 = {
    Name = "Action",
    Text = "",
    TextSize = 13,
    TextWrapped = true,
    BorderSizePixel = 0,
    Visible = false,
    Font = Enum.Font.GothamBold,
    TextColor3 = v3,
    BackgroundColor3 = Color3.fromRGB(40, 40, 36),
    Size = UDim2.fromOffset(84, 44),
}
local u224 = Instance.new("TextButton")

for i8, i9 in v8 do
    u224[i8] = i9
end

u224.Parent = u147
v8 = {Thickness = 1, Color = v4, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
local u243 = Instance.new("UIStroke")

for i10, i11 in v8 do
    u243[i10] = i11
end

u243.Parent = u224
local u290 = nil
local u332 = nil
local u341 = nil
local u348 = nil

if MapData and not script.Parent.CityMapClient:FindFirstChild("Minimap") then
    local v9 = {
        Name = "DriveMap",
        Visible = false,
        ClipsDescendants = true,
        BorderSizePixel = 0,
        BackgroundColor3 = MapData.water,
        Size = UDim2.fromOffset(126, 88),
    }
    local v10 = Instance.new("Frame")

    for i12, i13 in v9 do
        v10[i12] = i13
    end

    v10.Parent = u119
    u290 = v10
    v10 = u290
    v4 = Instance.new("UIStroke")

    for i14, i15 in {Thickness = 2, Color = v2} do
        v4[i14] = i15
    end

    v4.Parent = v10
    v9 = u290
    local v11 = {
        Name = "Survey",
        BackgroundTransparency = 1,
        Image = MapData.image,
        ScaleType = Enum.ScaleType.Stretch,
    }
    v10 = Instance.new("ImageLabel")

    for i16, i17 in v11 do
        v10[i16] = i17
    end

    v10.Parent = v9
    u332 = v10

    local function icon(a1, a2, a3) -- Line: 75; upvalues: MapData (val), u290 (ref)
        local v1 = MapData.icons[a2]
        local v2 = u290
        local v3 = {
            BackgroundTransparency = 1,
            Name = a1,
            Image = MapData.atlas,
            ImageRectOffset = Vector2.new(v1[1], v1[2]),
            ImageRectSize = Vector2.new(v1[3], v1[4]),
            Size = UDim2.fromOffset(a3, a3),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ScaleType = Enum.ScaleType.Fit,
        }
        local v4 = Instance.new("ImageLabel")

        for i, j in v3 do
            v4[i] = j
        end

        v4.Parent = v2

        return v4
    end

    u341 = icon("Destination", "waypoint", 20)
    u341.ImageColor3 = v1
    u348 = icon("Player", "player", 17)
    u348.Position = UDim2.fromScale(0.5, 0.5)
end

local u359 = {
    retrieve = "See the yellow arrows? Follow them to the key box. Let’s get your car.",
    seat = "There’s your ride. Hop in on the driver’s side.",
    exit_sands = "Drive straight to the marked exit to enter Looty Bay.",
    city_seat = "Welcome to Looty Bay. That’s your car. Get in and let’s go rob a jewelry store.",
    store = "I marked the shop. Follow the road arrows around to the back.",
    leave_store_car = "Park here by the orange box and hop out.",
    mask = "Time to crim up. Hold G until your mask is on.",
    switch = "Use the orange alarm box to turn off the store alarm.",
    backdoor = "Alarm’s off. The front door is for customers. Follow the arrows to the back door.",
    stockdoor = "You’re in. Follow the arrows to the stockroom and open the door.",
    backloot = "Follow the arrows to the crate and take what’s inside.",
    shopdoor = "Now the shop itself. Follow the arrows to the door into the store.",
    equip = "Pick a filled slot on your hotbar to equip that item.",
    cashier = "Go to the cashier and point your gun at them. Don’t shoot.",
    display = "Follow the arrows to the marked glass case.",
    collect = "Take everything from the marked case.",
    inventory = "This is your inventory. It shows the items you’ve collected.",
    return_car = "Get back in your car. Let’s sell your items at the Money Exchanger.",
    fence = "I marked the Money Exchanger on your map. Follow the arrows.",
    leave_fence_car = "Park here and get out.",
    trade = "Walk up to the Money Exchanger and open Trade.",
    cash = "See that pile on the counter? That’s your cut. Pick it up.",
    escape_car = "Cash in hand? Good. Get back in your car and we’ll head home.",
    exit_city = "Follow the arrows home to Looty Sands. Out in a public game, you can lose the cash you carry.",
    enter_home = "There’s your place. Follow the arrows and let yourself in.",
    deposit = "Take your cash to the Money Cleaning Desk inside your home.",
    complete = "Your cash is on the desk. That’s your first run done!",
    joining_tutorial = "Give me a second to get your place ready. This first run’s just for you.",
    travel_retry = "Hang on, we’re trying that trip again.",
    preview_retry = "Studio’s trying to open the next place again. Give it a moment.",
    preview_handoff_error = "Studio lost our test session. Press Stop, then Play in the city place to start again.",
    joining_public = "First run’s in the bag. Let’s get you into public Looty Sands.",
    public_welcome = "Here we are. You’re in a public server now. Where you head next is up to you.",
}
local u393 = {
    retrieve = "%s to get your car out.",
    seat = "%s to take the driver’s seat.",
    city_seat = "There’s your ride. %s to get in.",
    leave_store_car = "This is our stop. %s to get out.",
    switch = "%s to disable the store alarm.",
    backdoor = "%s to break the back door open and go inside.",
    stockdoor = "%s to open the stockroom door.",
    backloot = "%s to take what’s in the crate. Keep going until it’s empty.",
    shopdoor = "%s to open the door into the store.",
    display = "%s to break the glass.",
    collect = "%s again until the case is empty.",
    return_car = "%s to get in. Let’s head to the Money Exchanger.",
    leave_fence_car = "%s to get out at the Money Exchanger.",
    trade = "%s to trade your items.",
    cash = "%s to take your cash off the counter.",
    escape_car = "%s to get in. Let’s take this cash home.",
    enter_home = "%s to open your front door.",
    deposit = "%s to open your Money Cleaning Desk.",
}
local u394 = {
    retrieve = "Retrieve",
    seat = "Get In",
    city_seat = "Get In",
    leave_store_car = "Get Out",
    switch = "Break",
    display = "Break",
    collect = "Steal",
    return_car = "Get In",
    leave_fence_car = "Get Out",
    trade = "Trade",
    cash = "Take Cash",
    escape_car = "Get In",
    enter_home = "Open",
    deposit = "Open",
    backdoor = "Break",
    stockdoor = "Open",
    backloot = "Steal",
    shopdoor = "Open",
}
local u395 = {backdoor = true, stockdoor = true, shopdoor = true}
local u396 = {}
local u397 = nil
local u398 = nil
local u399 = nil
local u400 = nil
local u401 = nil
local u402 = nil
local u403 = nil

local function kind() -- Line: 153; upvalues: UserInputService (val)
    local PreferredInput = UserInputService.PreferredInput

    if PreferredInput == Enum.PreferredInput.Touch then
        return "touch"
    end

    if PreferredInput == Enum.PreferredInput.Gamepad then
        return "pad"
    end

    return "keys"
end

local function promptPosition(a1) -- Line: 159
    local Parent = a1.Parent

    if Parent and Parent:IsA("Attachment") then
        return Parent.WorldPosition
    end

    if Parent and Parent:IsA("BasePart") then
        return Parent.Position
    end

    if Parent and Parent:IsA("Model") then
        return Parent:GetPivot().Position
    end

    return nil
end

local function bestPrompt()
    -- Line: 166
    -- upvalues: u394 (val), u397 (ref), ProximityPromptService (val), LocalPlayer (val), u396 (val)
    -- upvalues: promptPosition (val), u395 (val), u398 (ref)
    local Attribute, Character, Magnitude, v1, v2, v3, v4, v5, v6, v7, v8
    local dispatch = 0

    while true do
        if dispatch < 5 then
            if dispatch < 2 then
                if dispatch < 1 then
                    v1 = u394[u397]
                    dispatch = if not v1 then 3 else 1
                else
                    dispatch = if not ProximityPromptService.Enabled then 3 else 2
                end
            elseif dispatch < 3 then
                dispatch = if not LocalPlayer:GetAttribute("RRMenuOpen") then 4 else 3
            elseif dispatch < 4 then
                return nil
            else
                Character = LocalPlayer.Character
                dispatch = if not Character then 6 else 5
            end
        elseif dispatch < 7 then
            if dispatch < 6 then
                Character = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                dispatch = 6
            else
                dispatch = if Character then 8 else 7
            end
        elseif dispatch < 8 then
            return nil
        else
            if not (dispatch < 53) then
                return v3
            end

            v3 = nil
            v4 = (1 / 0)
            v5 = u396
            v6 = nil
            v7 = nil
            local dispatchExit = nil

            for j in v5, v6, v7 do
                local dispatch2 = 9

                while true do
                    if dispatch2 < 30 then
                        if dispatch2 < 19 then
                            if dispatch2 < 14 then
                                if dispatch2 < 11 then
                                    if dispatch2 < 10 then
                                        v8 = promptPosition(j)

                                        if not v8 then
                                            break
                                        else
                                            dispatch2 = 10
                                        end
                                    elseif not j.Enabled then
                                        break
                                    else
                                        dispatch2 = 11
                                    end
                                elseif dispatch2 < 12 then
                                    v2 = j.ActionText:lower()
                                    dispatch2 = if not u395[u397] then 18 else 12
                                elseif dispatch2 < 13 then
                                    dispatch2 = if j.Name == "RRDoorBreak" then 15 else 13
                                elseif j.Name ~= "RRDoorUse" then
                                    break
                                else
                                    dispatch2 = 14
                                end
                            elseif dispatch2 < 16 then
                                if dispatch2 < 15 then
                                    if v2 ~= "open" then
                                        break
                                    else
                                        dispatch2 = 15
                                    end
                                elseif not u398 then
                                    break
                                else
                                    dispatch2 = 16
                                end
                            elseif not (dispatch2 < 17) then
                                dispatch2 = if dispatch2 < 18 then
                                    29
                                else
                                    if u397 ~= "backloot" then 26 else 19
                            elseif 9 < (u398 - v8).Magnitude then
                                break
                            else
                                dispatch2 = 17
                            end
                        elseif dispatch2 < 24 then
                            if dispatch2 < 21 then
                                if not (dispatch2 < 20) then
                                    dispatch2 = if v2 == "steal" then 23 else 21
                                elseif j.Name ~= "RRLootPrompt" then
                                    break
                                else
                                    dispatch2 = 20
                                end
                            elseif dispatch2 < 22 then
                                dispatch2 = if v2 == "break" then 23 else 22
                            elseif dispatch2 < 23 then
                                if v2 ~= "search" then
                                    break
                                else
                                    dispatch2 = 23
                                end
                            elseif not u398 then
                                break
                            else
                                dispatch2 = 24
                            end
                        elseif dispatch2 < 27 then
                            if not (dispatch2 < 25) then
                                dispatch2 = if dispatch2 < 26 then
                                    29
                                else
                                    if v2 == v1:lower() then 29 else 27
                            elseif 2.5 < (u398 - v8).Magnitude then
                                break
                            else
                                dispatch2 = 25
                            end
                        elseif dispatch2 < 28 then
                            if u397 ~= "collect" then
                                break
                            else
                                dispatch2 = 28
                            end
                        elseif not (dispatch2 < 29) then
                            dispatch2 = if u397 ~= "switch" then 31 else 30
                        elseif v2 ~= "search" then
                            break
                        else
                            dispatch2 = 29
                        end
                    elseif dispatch2 < 41 then
                        if dispatch2 < 35 then
                            if dispatch2 < 32 then
                                if not (dispatch2 < 31) then
                                    dispatch2 = if u397 ~= "display" then 34 else 32
                                elseif j.Name ~= "RRAlarmDisable" then
                                    break
                                else
                                    dispatch2 = 31
                                end
                            elseif dispatch2 < 33 then
                                if j.Name ~= "RRLootPrompt" then
                                    break
                                else
                                    dispatch2 = 33
                                end
                            elseif not (dispatch2 < 34) then
                                dispatch2 = if u397 ~= "collect" then 36 else 35
                            elseif j.ObjectText:lower() ~= "glass" then
                                break
                            else
                                dispatch2 = 34
                            end
                        elseif dispatch2 < 38 then
                            if not (dispatch2 < 36) then
                                dispatch2 = if dispatch2 < 37 then
                                    if u397 == "display" then 38 else 37
                                else
                                    if u397 ~= "collect" then 40 else 38
                            elseif j.Name ~= "RRLootPrompt" then
                                break
                            else
                                dispatch2 = 36
                            end
                        elseif dispatch2 < 39 then
                            Attribute = LocalPlayer:GetAttribute("RRTutorialDisplay")

                            if typeof(Attribute) ~= "Vector3" then
                                break
                            else
                                dispatch2 = 39
                            end
                        elseif not (dispatch2 < 40) then
                            dispatch2 = if u397 ~= "deposit" then 42 else 41
                        elseif 1 < (v8 - Attribute).Magnitude then
                            break
                        else
                            dispatch2 = 40
                        end
                    elseif dispatch2 < 46 then
                        if dispatch2 < 43 then
                            if not (dispatch2 < 42) then
                                dispatch2 = if u397 ~= "enter_home" then 44 else 43
                            elseif j.Name ~= "LSDesk" then
                                break
                            else
                                dispatch2 = 42
                            end
                        elseif dispatch2 < 44 then
                            if j.Name ~= "LSDoor" then
                                break
                            else
                                dispatch2 = 44
                            end
                        elseif dispatch2 < 45 then
                            dispatch2 = if v1 ~= "Get In" then 46 else 45
                        elseif j.Parent.Name ~= "PromptAttachment" then
                            break
                        else
                            dispatch2 = 46
                        end
                    elseif dispatch2 < 49 then
                        if dispatch2 < 47 then
                            dispatch2 = if not u398 then 49 else 47
                        elseif dispatch2 < 48 then
                            dispatch2 = if not (40 < (u398 - v8).Magnitude) then 49 else 48
                        elseif v1 ~= "Get Out" then
                            break
                        else
                            dispatch2 = 49
                        end
                    elseif dispatch2 < 50 then
                        Magnitude = (Character.Position - v8).Magnitude

                        if not (Magnitude <= j.MaxActivationDistance + 2) then
                            break
                        else
                            dispatch2 = 50
                        end
                    else
                        if not (dispatch2 < 51) then
                            v3 = j
                            v4 = Magnitude
                            break
                        end

                        if not (Magnitude < v4) then
                            break
                        else
                            dispatch2 = 51
                        end
                    end
                end

                if dispatchExit then
                    break
                end
            end

            dispatch = 53
        end
    end
end

local function layout()
    -- Line: 200
    -- upvalues: u119 (val), u35 (val), u224 (val), u200 (val), u209 (val), u243 (val), TextService (val), u147 (val)
    -- upvalues: u164 (val), u98 (val), u290 (ref)
    local AbsoluteSize = u119.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local v1, v2
        local v3 = true

        if not (AbsoluteSize.X < 620) then
            v3 = AbsoluteSize.Y < 430
        end

        local u23 = math.clamp(AbsoluteSize.X / 1280, 0.75, (math.max(1, AbsoluteSize.Y / 720)))

        local function px(a1) -- Line: 207; upvalues: u23 (val)
            return (math.round(a1 * u23))
        end

        local v4 = math.max(1, (math.min(math.round(860 * u23), AbsoluteSize.X - 2 * (math.round(10 * u23)))))
        local v5 = AbsoluteSize.X * 0.5
        local Y_2 = math.round(6 * u23)
        local Attribute = u35:GetAttribute("RRCityMinimapBottomRight")

        if typeof(Attribute) == "Vector2" then
            v1 = Attribute - u119.AbsolutePosition
                + Vector2.one * math.round(8 * u23)

            if Y_2 < v1.Y then
                v2 = v5 - v4 * 0.5

                if v2 < v1.X then
                    v2 = AbsoluteSize.X - math.round(10 * u23) - v1.X

                    if not (math.round(410 * u23) <= v2) then
                        Y_2 = v1.Y
                    else
                        v4 = math.min(v4, v2)
                        v5 = v1.X + v4 * 0.5
                    end
                end
            end
        end

        local v6 = math.round(8 * u23)
        v1 = math.round(12 * u23)
        v2 = math.min(math.round(104 * u23), math.floor(v4 * 0.19), (math.max(56, (math.floor(AbsoluteSize.Y * 0.28)))))
        local v7 = v6 + v2 + v1
        local v8 = math.round(16 * u23)
        local Visible = u224.Visible and v4 < 410
        local v9 = math.max(44, (math.round(46 * u23)))
        local v10 = if not u224.Visible then
            0
        else
            math.min(math.round(124 * u23), (math.floor(v4 * 0.28)))
        local v11 = if not u224.Visible then 0 else if Visible then 0 else v10 + v1
        v1 = math.max(1, v4 - v7 - v8 - v11)
        u200.TextSize = math.round(19 * u23)
        u209.TextSize = math.round(24 * u23)
        u224.TextSize = math.round(18 * u23)
        u243.Thickness = math.max(1, (math.round(1 * u23)))
        local v12 = u200.TextSize + math.round(4 * u23)
        local v13 = (math.ceil((TextService:GetTextSize(u209.Text, u209.TextSize, u209.Font, (Vector2.new(v1 - math.min(3, v1 - 1), 2048)))).Y))
            + math.round(4 * u23)
        local v14 = math.round(2 * u23)
        local v15 = v12 + v14 + v13
        local v16 = math.max(v2, v15, v11 > 0 and v9 or 0)
        local v17 = 2 * v6 + v16
        v11 = v17 + (Visible and v6 + v9 or 0)
        v17 = v6 + math.floor((v16 - v15) / 2)
        u147.Position = UDim2.fromOffset(math.round(v5), Y_2)
        u147.Size = UDim2.fromOffset(v4, v11)
        u164.Position = UDim2.fromOffset(v6, v6 + math.floor((v16 - v2) / 2))
        u164.Size = UDim2.fromOffset(v2, v2)
        u200.Position = UDim2.fromOffset(v7, v17)
        u200.Size = UDim2.fromOffset(v1, v12)
        u209.Position = UDim2.fromOffset(v7, v17 + v12 + v14)
        u209.Size = UDim2.fromOffset(v1, v13)
        u224.Size = UDim2.fromOffset(v10, v9)
        local v18 = if not Visible then
            UDim2.fromOffset(v4 - v8 - v10, v6 + math.floor((v16 - v9) / 2))
        else
            UDim2.fromOffset(v7, v11 - v6 - v9)
        u224.Position = v18
        v17 = Y_2 + v11 + v6

        u98:SetAttribute("OccupiedHeight", u98.Enabled and v17 or 0)

        if u290 then
            u290.Size = UDim2.fromOffset(if not v3 then 145 else 97, if not v3 then 103 else 70)
            u290.Position = UDim2.fromOffset(9, v17 + 4)
        end
    end
end

local function bagGui() -- Line: 264; upvalues: u35 (val)
    return u35:FindFirstChild("RRInventory")
end

local function onMask(a1) -- Line: 267
    local RRTutorialMaskInput = script.Parent:FindFirstChild("RRTutorialMaskInput")

    if RRTutorialMaskInput then
        RRTutorialMaskInput:Fire(a1)
    end
end

u224.InputBegan:Connect(function(a1)
    -- Line: 276
    -- upvalues: u402 (ref), u397 (ref), u403 (ref), u400 (ref), bestPrompt (val), u401 (ref)
    if a1.UserInputType ~= Enum.UserInputType.Touch
        and a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
    end

    if u402 then
        return
    end

    if u397 ~= "mask" then
        if u400 and u400 == bestPrompt() then
            u401 = u400
            u402 = a1

            u401:InputHoldBegin()
        end

        return
    end

    u403 = true
    u402 = a1
    local RRTutorialMaskInput = script.Parent:FindFirstChild("RRTutorialMaskInput")

    if not RRTutorialMaskInput then
        return
    end

    RRTutorialMaskInput:Fire(true)
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 288; upvalues: u402 (ref), u401 (ref), u403 (ref)
    if u402 == a1
        or u402
            and a1.UserInputType == Enum.UserInputType.MouseButton1
                and u402.UserInputType == a1.UserInputType then
        if u401 and u401.Parent then
            u401:InputHoldEnd()
        end

        if u403 then
            local RRTutorialMaskInput = script.Parent:FindFirstChild("RRTutorialMaskInput")

            if RRTutorialMaskInput then
                RRTutorialMaskInput:Fire(false)
            end
        end

        u401 = nil
        u403 = false
        u402 = nil
    end
end)

UserInputService.WindowFocusReleased:Connect(function() -- Line: 271; upvalues: u401 (ref), u403 (ref), u402 (ref)
    if u401 and u401.Parent then
        u401:InputHoldEnd()
    end

    if u403 then
        local RRTutorialMaskInput = script.Parent:FindFirstChild("RRTutorialMaskInput")

        if RRTutorialMaskInput then
            RRTutorialMaskInput:Fire(false)
        end
    end

    u401 = nil
    u403 = false
    u402 = nil
end)

u224.Activated:Connect(function() -- Line: 292; upvalues: u397 (ref), u35 (val)
    if u397 ~= "inventory" then
        return
    end

    local RRInventory = u35:FindFirstChild("RRInventory")
    local RRTutorialDismiss = RRInventory and RRInventory:FindFirstChild("RRTutorialDismiss")

    if RRTutorialDismiss then
        RRTutorialDismiss:Fire()
    end
end)

local u494 = nil
local u495 = nil
local u496 = nil

local function fitDesk()
    -- Line: 300
    -- upvalues: RobRushPlace (val), u35 (val), u98 (val), u397 (ref), u494 (ref), u495 (ref), u496 (ref)
    local isSands = RobRushPlace.isSands and u35:FindFirstChild("LS_Home")
    local MoneyDesk = isSands and isSands:FindFirstChild("MoneyDesk")
    local Enabled = u98.Enabled

    if Enabled then
        Enabled = MoneyDesk

        if Enabled then
            Enabled = MoneyDesk.Visible

            if Enabled then
                Enabled = true

                if u397 ~= "deposit" then
                    Enabled = true

                    if u397 ~= "complete" then
                        Enabled = u397 == "joining_public"
                    end
                end
            end
        end
    end

    if u494 then
        if not Enabled or u494 ~= MoneyDesk then
            if u494.Parent then
                local v1 = u494
                local v2 = u496
                u494.Position = u495
                v1.Size = v2
            end

            u494 = nil
        end
    end

    if Enabled then
        if not u494 then
            local Position = MoneyDesk.Position
            local Size = MoneyDesk.Size
            u494 = MoneyDesk
            u495 = Position
            u496 = Size
        end

        local v3 = u98:GetAttribute("OccupiedHeight") or 0
        MoneyDesk.Position = UDim2.fromOffset(0, v3)
        MoneyDesk.Size = UDim2.new(1, 0, 1, -v3)
    end
end

local function render()
    -- Line: 315
    -- upvalues: u359 (val), u397 (ref), LocalPlayer (val), u98 (val), fitDesk (val), UserInputService (val), u35 (val)
    -- upvalues: u400 (ref), u393 (val), u209 (val), u224 (val), layout (val)
    local ActionText, Attribute, Attribute_2, GamepadKeyCode, KeyboardMouseExternalInventoryDialog, LS_Home,
        MoneyDesk, PreferredInput, RRInventory, StringForKeyCode, TouchInventory, Visible, v1, v2, v3, v4, v5, v6, v7,
        v8, v9
    local dispatch = 0

    while true do
        if dispatch < 58 then
            if dispatch < 29 then
                if dispatch < 14 then
                    if dispatch < 7 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                v1 = u359[u397]
                                v2 = false
                                dispatch = if v1 == nil then 2 else 1
                            elseif dispatch < 2 then
                                v2 = not LocalPlayer:GetAttribute("RRCityMapOpen")
                                dispatch = 2
                            else
                                u98.Enabled = v2
                                dispatch = if v2 then 4 else 3
                            end
                        elseif dispatch < 5 then
                            if dispatch < 4 then
                                u98:SetAttribute("OccupiedHeight", 0)
                                fitDesk()

                                return
                            else
                                PreferredInput = UserInputService.PreferredInput
                                dispatch = if PreferredInput ~= Enum.PreferredInput.Touch then 6 else 5
                            end
                        elseif dispatch < 6 then
                            v2 = "touch"
                            dispatch = 9
                        else
                            dispatch = if PreferredInput ~= Enum.PreferredInput.Gamepad then 8 else 7
                        end
                    elseif dispatch < 10 then
                        if dispatch < 8 then
                            v2 = "pad"
                            dispatch = 9
                        elseif dispatch < 9 then
                            v2 = "keys"
                            dispatch = 9
                        else
                            RRInventory = u35:FindFirstChild("RRInventory")
                            dispatch = if u397 ~= "collect" then 13 else 10
                        end
                    elseif dispatch < 12 then
                        dispatch = if dispatch < 11 then
                            if not RRInventory then 13 else 11
                        else
                            if not RRInventory.Enabled then 13 else 12
                    else
                        KeyboardMouseExternalInventoryDialog = if dispatch < 13 then
                            RRInventory:FindFirstChild("KeyboardMouseExternalInventoryDialog", true)
                        else
                            nil
                        dispatch = 14
                    end
                elseif dispatch < 21 then
                    if dispatch < 17 then
                        if dispatch < 15 then
                            v5 = nil
                            dispatch = if u397 ~= "store" then 18 else 15
                        elseif dispatch < 16 then
                            Attribute = LocalPlayer:GetAttribute("RRTutorialShopName")
                            dispatch = if typeof(Attribute) ~= "string" then 101 else 16
                        else
                            dispatch = if Attribute == "" then 101 else 17
                        end
                    elseif dispatch < 19 then
                        if dispatch < 18 then
                            v1 = "I marked "
                                .. Attribute .. " on your map. Follow the road arrows around to the back."
                            dispatch = 101
                        else
                            dispatch = if u397 ~= "equip" then 26 else 19
                        end
                    elseif dispatch < 20 then
                        Attribute_2 = LocalPlayer:GetAttribute("RRTutorialEquipSlot")
                        dispatch = if v2 ~= "touch" then 21 else 20
                    else
                        v1 = "Tap a filled item slot on your hotbar to equip it."
                        dispatch = 101
                    end
                elseif dispatch < 25 then
                    if not (dispatch < 23) then
                        dispatch = if dispatch < 24 then
                            if Attribute_2 == 1 then 25 else 24
                        else
                            if Attribute_2 ~= 2 then 101 else 25
                    elseif dispatch < 22 then
                        dispatch = if v2 ~= "pad" then 23 else 22
                    else
                        v1 = "Press RB to draw your weapon."
                        dispatch = 101
                    end
                elseif dispatch < 27 then
                    if dispatch < 26 then
                        v1 = "Press " .. Attribute_2 .. " to equip the item in that hotbar slot."
                        dispatch = 101
                    else
                        dispatch = if u397 ~= "mask" then 31 else 27
                    end
                elseif dispatch < 28 then
                    dispatch = if v2 ~= "touch" then 29 else 28
                else
                    v5 = "Hold to mask"
                    v1 = "Time to crim up. Hold the button until your mask is on."
                    dispatch = 101
                end
            elseif dispatch < 43 then
                if dispatch < 36 then
                    if dispatch < 32 then
                        if dispatch < 30 then
                            dispatch = if v2 ~= "pad" then 101 else 30
                        elseif dispatch < 31 then
                            v1 = "Time to crim up. Hold Y until your mask is on."
                            dispatch = 101
                        else
                            dispatch = if not KeyboardMouseExternalInventoryDialog then 39 else 32
                        end
                    elseif dispatch < 34 then
                        dispatch = if dispatch < 33 then
                            if not KeyboardMouseExternalInventoryDialog:IsA("GuiObject") then 39 else 33
                        else
                            if not KeyboardMouseExternalInventoryDialog.Visible then 39 else 34
                    elseif dispatch < 35 then
                        dispatch = if v2 ~= "touch" then 36 else 35
                    else
                        v1 = "Hold Take all to move the items into your bag."
                        dispatch = 101
                    end
                elseif dispatch < 39 then
                    if dispatch < 37 then
                        dispatch = if v2 ~= "keys" then 38 else 37
                    else
                        v1 = if dispatch < 38 then
                            "Hold E to take the items from the open container."
                        else
                            "Move an item from the open container into your bag."
                        dispatch = 101
                    end
                elseif dispatch < 41 then
                    if dispatch < 40 then
                        dispatch = if u397 ~= "inventory" then 42 else 40
                    else
                        v5 = "Continue"
                        dispatch = if v2 ~= "pad" then 101 else 41
                    end
                elseif dispatch < 42 then
                    v1 = v1 .. " Press B to continue."
                    dispatch = 101
                else
                    dispatch = if u397 ~= "trade" then 66 else 43
                end
            elseif dispatch < 50 then
                if dispatch < 46 then
                    dispatch = if dispatch < 44 then
                        if not RRInventory then 66 else 44
                    else
                        if dispatch < 45 then
                            if not RRInventory.Enabled then 66 else 45
                        else
                            if not RRInventory:GetAttribute("FenceOpen") then 66 else 46
                elseif not (dispatch < 48) then
                    dispatch = if dispatch < 49 then
                        if not TouchInventory then 51 else 49
                    else
                        if not TouchInventory.Visible then 51 else 50
                elseif dispatch < 47 then
                    dispatch = if (RRInventory:GetAttribute("OfferedCount") or 0) ~= 0 then 60 else 47
                else
                    TouchInventory = RRInventory:FindFirstChild("TouchInventory")
                    dispatch = if v2 ~= "touch" then 51 else 48
                end
            elseif dispatch < 54 then
                if dispatch < 52 then
                    if dispatch < 51 then
                        v8 = "Your offer is on the left."
                        dispatch = 54
                    else
                        dispatch = if not RRInventory:GetAttribute("TradeStacked") then 53 else 52
                    end
                else
                    v8 = if dispatch < 53 then
                        "Your bag’s below. Your offer goes above."
                    else
                        "Your bag’s on the right. Your offer goes on the left."
                    dispatch = 54
                end
            elseif dispatch < 56 then
                if dispatch < 55 then
                    dispatch = if v2 ~= "touch" then 56 else 55
                else
                    v7 = "Tap an item to offer it."
                    dispatch = 59
                end
            elseif dispatch < 57 then
                dispatch = if v2 ~= "pad" then 58 else 57
            else
                v7 = "Select an item with A."
                dispatch = 59
            end
        elseif dispatch < 87 then
            if dispatch < 72 then
                if dispatch < 65 then
                    if dispatch < 61 then
                        if dispatch < 59 then
                            v7 = "Point at an item and press G."
                            dispatch = 59
                        elseif dispatch < 60 then
                            v1 = v8 .. " " .. v7
                            dispatch = 101
                        else
                            dispatch = if v2 ~= "touch" then 62 else 61
                        end
                    elseif dispatch < 63 then
                        if dispatch < 62 then
                            v7 = "Hold Complete Deal"
                            dispatch = 65
                        else
                            dispatch = if v2 ~= "pad" then 64 else 63
                        end
                    else
                        v7 = if dispatch < 64 then "Hold X" else "Hold E"
                        dispatch = 65
                    end
                elseif dispatch < 68 then
                    if dispatch < 66 then
                        v1 = v7 .. " to sell your offer. Everything else stays in your bag."
                        dispatch = 101
                    else
                        dispatch = if dispatch < 67 then
                            if u397 ~= "deposit" then 74 else 67
                        else
                            if not LocalPlayer:GetAttribute("RRMenuOpen") then 74 else 68
                    end
                elseif not (dispatch < 70) then
                    dispatch = if dispatch < 71 then
                        if not MoneyDesk then 101 else 71
                    else
                        if not MoneyDesk:IsA("GuiObject") then 101 else 72
                elseif dispatch < 69 then
                    LS_Home = u35:FindFirstChild("LS_Home")
                    MoneyDesk = LS_Home
                    dispatch = if not MoneyDesk then 70 else 69
                else
                    MoneyDesk = LS_Home:FindFirstChild("MoneyDesk", true)
                    dispatch = 70
                end
            elseif dispatch < 79 then
                if dispatch < 75 then
                    if dispatch < 73 then
                        dispatch = if not MoneyDesk.Visible then 101 else 73
                    elseif dispatch < 74 then
                        v1 = "Choose ‘Cash to clean · Deposit’ to put your bag cash on the desk."
                        dispatch = 101
                    else
                        dispatch = if not u400 then 101 else 75
                    end
                elseif dispatch < 77 then
                    if dispatch < 76 then
                        dispatch = if not u393[u397] then 101 else 76
                    else
                        ActionText = u400.ActionText
                        dispatch = if 0 < u400.HoldDuration then 78 else 77
                    end
                else
                    v7 = not (dispatch < 78)
                    dispatch = 79
                end
            elseif dispatch < 83 then
                if dispatch < 81 then
                    if dispatch < 80 then
                        dispatch = if v2 ~= "touch" then 83 else 80
                    else
                        v5 = ActionText
                        dispatch = if not v7 then 82 else 81
                    end
                else
                    v8 = if dispatch < 82 then "Hold the button" else "Tap the button"
                    dispatch = 94
                end
            elseif dispatch < 85 then
                if dispatch < 84 then
                    dispatch = if v2 ~= "pad" then 85 else 84
                else
                    GamepadKeyCode = u400.GamepadKeyCode
                    dispatch = 86
                end
            elseif dispatch < 86 then
                GamepadKeyCode = u400.KeyboardKeyCode
                dispatch = 86
            else
                StringForKeyCode = UserInputService:GetStringForKeyCode(GamepadKeyCode)
                dispatch = if StringForKeyCode ~= "" then 88 else 87
            end
        elseif dispatch < 102 then
            if dispatch < 94 then
                if dispatch < 90 then
                    if dispatch < 88 then
                        StringForKeyCode = GamepadKeyCode.Name
                        dispatch = 88
                    elseif dispatch < 89 then
                        dispatch = if v2 ~= "pad" then 90 else 89
                    else
                        StringForKeyCode = StringForKeyCode:gsub("^Button", "")
                        dispatch = 90
                    end
                elseif dispatch < 92 then
                    if dispatch < 91 then
                        dispatch = if not v7 then 92 else 91
                    else
                        v3 = "Hold "
                        dispatch = 93
                    end
                elseif dispatch < 93 then
                    v3 = "Press "
                    dispatch = 93
                else
                    v8 = v3 .. StringForKeyCode
                    dispatch = 94
                end
            elseif dispatch < 98 then
                if dispatch < 96 then
                    if dispatch < 95 then
                        v7 = u393[u397]
                        dispatch = if u397 ~= "backdoor" then 97 else 95
                    else
                        dispatch = if u400.Name ~= "RRDoorUse" then 97 else 96
                    end
                elseif dispatch < 97 then
                    v7 = "%s to open the back door and go inside."
                    dispatch = 100
                else
                    dispatch = if u397 ~= "backloot" then 100 else 98
                end
            elseif dispatch < 100 then
                if dispatch < 99 then
                    dispatch = if ActionText:lower() ~= "break" then 100 else 99
                else
                    v7 = "%s to break the box open."
                    dispatch = 100
                end
            elseif dispatch < 101 then
                v1 = string.format(v7, v8)
                dispatch = 101
            else
                v4 = true
                dispatch = if u209.Text ~= v1 then 109 else 102
            end
        elseif dispatch < 109 then
            if dispatch < 105 then
                if dispatch < 103 then
                    v4 = true
                    Visible = u224.Visible
                    dispatch = if v5 ~= nil then 104 else 103
                else
                    v7 = not (dispatch < 104)
                    dispatch = 105
                end
            elseif dispatch < 107 then
                dispatch = if dispatch < 106 then
                    if Visible ~= v7 then 109 else 106
                else
                    if u224.Text ~= (v5 or "") then 108 else 107
            else
                v4 = not (dispatch < 108)
                dispatch = 109
            end
        elseif dispatch < 113 then
            if dispatch < 111 then
                if dispatch < 110 then
                    u209.Text = v1
                    v6 = u224
                    v7 = u224
                    dispatch = if v5 ~= nil then 111 else 110
                else
                    v9 = false
                    dispatch = 112
                end
            elseif dispatch < 112 then
                v9 = true
                dispatch = 112
            else
                v6.Text = v5 or ""
                v7.Visible = v9
                dispatch = if v4 then 115 else 113
            end
        elseif dispatch < 115 then
            dispatch = if dispatch < 114 then
                if not u98:GetAttribute("OccupiedHeight") then 115 else 114
            else
                if u98:GetAttribute("OccupiedHeight") ~= 0 then 116 else 115
        else
            if not (dispatch < 116) then
                fitDesk()
                return
            end

            layout()

            dispatch = 116
        end
    end
end

local function updateMini()
    -- Line: 396
    -- upvalues: u290 (ref), LocalPlayer (val), u98 (val), u399 (ref), u398 (ref), MapData (val), u332 (ref), u341 (ref)
    -- upvalues: u348 (ref)
    if not u290 then
        return
    end

    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local v1 = u290
    local Enabled = u98.Enabled

    if Enabled then
        Enabled = false

        if u399 == "drive" then
            Enabled = false

            if u398 ~= nil then
                Enabled = false

                if Character ~= nil then
                    Enabled = not LocalPlayer:GetAttribute("RRMenuOpen")
                end
            end
        end
    end

    v1.Visible = Enabled

    if not u290.Visible then
        return
    end

    local AbsoluteSize = u290.AbsoluteSize
    local Position = Character.Position
    local v2 = AbsoluteSize.X / 650
    local v3 = AbsoluteSize.X * 0.5 - (Position.X - MapData.xMin) * v2
    local v4 = AbsoluteSize.Y * 0.5 - (Position.Z - MapData.zMin) * v2
    u332.Size = UDim2.fromOffset((MapData.xMax - MapData.xMin) * v2, (MapData.zMax - MapData.zMin) * v2)
    u332.Position = UDim2.fromOffset(v3, v4)
    local v5 = (u398.X - Position.X) * v2
    local v6 = (u398.Z - Position.Z) * v2
    v4 = math.max(1, (math.abs(v5)) / math.max(1, AbsoluteSize.X * 0.5 - 12), (math.abs(v6)) / (math.max(1, AbsoluteSize.Y * 0.5 - 12)))
    u341.Position = UDim2.fromOffset(AbsoluteSize.X * 0.5 + v5 / v4, AbsoluteSize.Y * 0.5 + v6 / v4)
    local LookVector = Character.CFrame.LookVector
    u348.Rotation = math.deg((math.atan2(LookVector.X, -LookVector.Z)))
end

local u509 = nil
local u510 = nil
local u511 = nil

local function updateWorld()
    -- Line: 415
    -- upvalues: u397 (ref), u398 (ref), u399 (ref), LocalPlayer (val), u359 (val), u401 (ref), u403 (ref), u402 (ref)
    -- upvalues: RRTutorialRoute (val), MapData (val), u511 (ref), u509 (ref), u510 (ref), u400 (ref), bestPrompt (val)
    -- upvalues: render (val), updateMini (val)
    local v1 = u397
    local v2 = u398
    local v3 = u399
    u397 = LocalPlayer:GetAttribute("RRTutorialStep")
    local Attribute = LocalPlayer:GetAttribute("RRTutorialTarget")
    u398 = if not u359[u397] then nil else if typeof(Attribute) ~= "Vector3" then nil else Attribute
    u399 = LocalPlayer:GetAttribute("RRTutorialMode")

    if v1 ~= u397 then
        if u401 and u401.Parent then
            u401:InputHoldEnd()
        end

        if u403 then
            local RRTutorialMaskInput = script.Parent:FindFirstChild("RRTutorialMaskInput")

            if RRTutorialMaskInput then
                RRTutorialMaskInput:Fire(false)
            end
        end

        u401 = nil
        u403 = false
        u402 = nil
    end

    if v2 ~= u398 or v3 ~= u399 then
        if not u398 then
            RRTutorialRoute.clear()
        elseif u399 == "walk" then
            RRTutorialRoute.setTarget(u398, u399)
        elseif u399 ~= "drive" then
            RRTutorialRoute.clear()
        else
            RRTutorialRoute.setTarget(u398, u399)
        end
    end

    if MapData then
        v3 = if not u398 then
            nil
        else
            if u399 ~= "drive" then nil else Vector2.new(u398.X, u398.Z)

        if not v3 then
            if u511 and not v3 then
                if (LocalPlayer:GetAttribute("RRCityWaypoint")) == u511 then
                    LocalPlayer:SetAttribute("RRCityWaypointHeight", u510)
                    LocalPlayer:SetAttribute("RRCityWaypoint", u509)
                end

                u511 = nil
                u509 = nil
                u510 = nil
            end
        elseif v3 ~= u511 then
            if not u511 then
                local Attribute_2 = LocalPlayer:GetAttribute("RRCityWaypoint")
                local Attribute_3 = LocalPlayer:GetAttribute("RRCityWaypointHeight")
                u509 = Attribute_2
                u510 = Attribute_3
            end

            LocalPlayer:SetAttribute("RRCityWaypointHeight", u398.Y)
            LocalPlayer:SetAttribute("RRCityWaypoint", v3)

            u511 = v3
        elseif u511 and not v3 then
            if (LocalPlayer:GetAttribute("RRCityWaypoint")) == u511 then
                LocalPlayer:SetAttribute("RRCityWaypointHeight", u510)
                LocalPlayer:SetAttribute("RRCityWaypoint", u509)
            end

            u511 = nil
            u509 = nil
            u510 = nil
        end
    end

    u400 = bestPrompt()
    render()
    updateMini()
end

ProximityPromptService.PromptShown:Connect(function(a1) -- Line: 444; upvalues: u396 (val)
    u396[a1] = true
end)

ProximityPromptService.PromptHidden:Connect(function(a1)
    -- Line: 445
    -- upvalues: u396 (val), u401 (ref), u403 (ref), u402 (ref)
    u396[a1] = nil

    if a1 == u401 then
        if u401 and u401.Parent then
            u401:InputHoldEnd()
        end

        if u403 then
            local RRTutorialMaskInput = script.Parent:FindFirstChild("RRTutorialMaskInput")

            if RRTutorialMaskInput then
                RRTutorialMaskInput:Fire(false)
            end
        end

        u401 = nil
        u403 = false
        u402 = nil
    end
end)

for i18, i19 in {"RRTutorialStep", "RRTutorialTarget", "RRTutorialMode"} do
    (LocalPlayer:GetAttributeChangedSignal(i19)):Connect(function() -- Line: 450; upvalues: updateWorld (val)
        task.defer(updateWorld)
    end)
end

;(u35:GetAttributeChangedSignal("RRCityMinimapBottomRight")):Connect(layout)
;(u119:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(render)
;(LocalPlayer:GetAttributeChangedSignal("RRCityMapOpen")):Connect(render)

local u579 = 0
RunService.Heartbeat:Connect(function(a1)
    -- Line: 457
    -- upvalues: u359 (val), u397 (ref), u579 (ref), u400 (ref), bestPrompt (val), render (val), updateMini (val)
    if not u359[u397] then
        return
    end

    u579 = u579 + a1

    if u579 < 0.15 then
        return
    end

    u579 = 0
    u400 = bestPrompt()

    render()
    updateMini()
end)

updateWorld()