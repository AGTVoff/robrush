-- Instance: Players.NebulaHub_041.PlayerScripts.WardrobeClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.WardrobeClient
-- Decompile time: 10.63 ms

local UICorner_2, v1, v2
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local isSands = require(ReplicatedStorage:WaitForChild("RobRushPlace")).isSands

if isSands then
    isSands = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("SandsMenus"))
end

local LocalPlayer = Players.LocalPlayer
local v3 = ReplicatedStorage:WaitForChild("RobRushCharacter")
local Wardrobe = v3:WaitForChild("Wardrobe")
local Cosmetics = v3:WaitForChild("Cosmetics")
local RRPassStyle = require(ReplicatedStorage:WaitForChild("RRPassStyle"))
local Menus = require(v3:WaitForChild("Menus"))
local u687 = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("Finish"))
local u696 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u90 = Color3.fromRGB(197, 251, 49)

Color3.fromRGB(154, 152, 148)

local u697 = Color3.fromRGB(14, 14, 14)
local u107 = Color3.fromRGB(28, 28, 28)
local u698 = Color3.new(1, 1, 1)

local function new(a1, a2, a3) -- Line: 21
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local u699 = Instance.new("ScreenGui")

for i, j in {Name = "RRWardrobe", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 36} do
    u699[i] = j
end

u699.Parent = PlayerGui

if isSands then
    u699.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
end

local v4 = {
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
    Modal = true,
    Visible = false,
    Size = UDim2.fromScale(1, 1),
}
local u700 = Instance.new("TextButton")

for k, n in v4 do
    u700[k] = n
end

u700.Parent = u699

if isSands then
    isSands.bindBackdrop(u700, 0.4)
end

local v5 = {
    BorderSizePixel = 0,
    Active = true,
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 40, 0.5, 0),
    Size = UDim2.fromOffset(330, 560),
    BackgroundColor3 = u107,
}
local u676 = Instance.new("Frame")

for m, i5 in v5 do
    u676[m] = i5
end

u676.Parent = u700
v5 = {CornerRadius = UDim.new(0, 8)}
local UICorner = Instance.new("UICorner")

for i6, i7 in v5 do
    UICorner[i6] = i7
end

UICorner.Parent = u676
local u701 = u687.edge(u676, "panel")
local u702 = Instance.new("UIScale")

for i8, i9 in {} do
    u702[i8] = i9
end

u702.Parent = u676
local v6 = {
    BackgroundTransparency = 1,
    TextSize = 22,
    Text = "Customization",
    Size = UDim2.new(1, -32, 0, 30),
    Position = UDim2.fromOffset(16, 12),
    FontFace = u696,
    TextColor3 = u698,
    TextXAlignment = Enum.TextXAlignment.Left,
}
local TextLabel = Instance.new("TextLabel")

for i10, i11 in v6 do
    TextLabel[i10] = i11
end

TextLabel.Parent = u676
local SandsMenus = isSands

if not SandsMenus then
    SandsMenus = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("SandsMenus"))
end

local u280 = nil

local function fit()
    -- Line: 40
    -- upvalues: UserInputService (val), isSands (val), u699 (val), u700 (val), u280 (ref), SandsMenus (val), u676 (val)
    -- upvalues: u702 (val)
    local v1 = UserInputService.PreferredInput == Enum.PreferredInput.Touch

    if not isSands then
        u699.ScreenInsets = v1 and u700.Visible and Enum.ScreenInsets.CoreUISafeInsets
            or Enum.ScreenInsets.DeviceSafeInsets
    end

    if u280 then
        u280.Visible = v1 or not not isSands
    end

    if not u700.Visible then
        return
    end

    if not isSands and not v1 then
        local v2 = Vector2.new(0, 0.5)
        local v3 = UDim2.new(0, 40, 0.5, 0)
        u676.AnchorPoint = v2
        u676.Position = v3
        u676.Size = UDim2.fromOffset(330, 560)
        u702.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 760, 0.5, 1.2)

        return
    end

    SandsMenus.wardrobe(u699, u676, u702)
end

;(u699:GetPropertyChangedSignal("AbsoluteSize")):Connect(fit)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fit)
;(u700:GetPropertyChangedSignal("Visible")):Connect(fit)

local u704 = {}
local v7 = {
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    Position = UDim2.fromOffset(16, 92),
    Size = UDim2.new(1, -32, 1, -108),
    BackgroundColor3 = u697,
    CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}
local u705 = Instance.new("ScrollingFrame")

for i12, i13 in v7 do
    u705[i12] = i13
end

u705.Parent = u676
v7 = {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}
local UIListLayout = Instance.new("UIListLayout")

for i14, i15 in v7 do
    UIListLayout[i14] = i15
end

UIListLayout.Parent = u705
v7 = {
    PaddingLeft = UDim.new(0, 6),
    PaddingTop = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 8),
}
local UIPadding = Instance.new("UIPadding")

for i16, i17 in v7 do
    UIPadding[i16] = i17
end

UIPadding.Parent = u705
local u399 = "body"

local function row(a1, a2, a3, a4)
    -- Line: 64
    -- upvalues: UserInputService (val), u90 (val), u107 (val), u696 (val), u697 (val), u698 (val), u705 (val)
    -- upvalues: u687 (val)
    local v1 = {
        BorderSizePixel = 0,
        TextSize = 14,
        Size = UDim2.new(1, 0, 0, if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then 30 else 39),
    }
    v1.BackgroundColor3 = a3 and u90 or u107
    v1.FontFace = u696
    v1.TextColor3 = a3 and u697 or u698
    v1.Text = "  " .. a1
    v1.TextXAlignment = Enum.TextXAlignment.Left
    v1.LayoutOrder = a2
    local v2 = Instance.new("TextButton")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = u705
    v1 = {CornerRadius = UDim.new(0, 4)}
    local UICorner = Instance.new("UICorner")

    for k, n in v1 do
        UICorner[k] = n
    end

    UICorner.Parent = v2
    u687.edge(v2, if not a3 then "slot" else "focus")
    v2.Activated:Connect(a4)
end

local function fitTabs() -- Line: 71; upvalues: RRPassStyle (val), LocalPlayer (val), u704 (val), u399 (ref)
    local v1 = RRPassStyle.first(LocalPlayer) ~= nil
    u704.title.Visible = v1

    if not v1 and u399 == "title" then
        u399 = "body"
    end

    local v2 = if not v1 then 145 else 94

    for i, j in {"body", "mask", "title"} do
        v1 = u704[j]
        v1.Size = UDim2.fromOffset(v2, v1.Size.Y.Offset)
        v1.Position = UDim2.fromOffset(16 + (i - 1) * (v2 + 8), v1.Position.Y.Offset)
    end
end

local function render()
    -- Line: 82
    -- upvalues: fitTabs (val), u705 (val), u704 (val), u399 (ref), u90 (val), u697 (val), u698 (val), LocalPlayer (val)
    -- upvalues: RRPassStyle (val), row (val), Wardrobe (val), Cosmetics (val)
    local v1, v2
    fitTabs()

    for i, j in u705:GetChildren() do
        if j:IsA("TextButton") then
            j:Destroy()
        end
    end

    local v3 = nil
    local v4 = nil

    for k, n in u704, v3, v4 do
        v1 = not (k ~= u399) and u90 or u697
        n.BackgroundColor3 = v1
        v1 = not (k ~= u399) and u697 or u698
        n.TextColor3 = v1
    end

    if u399 == "title" then
        local label, v5
        local Attribute = LocalPlayer:GetAttribute("RRPassTitle")
        v3 = RRPassStyle.title(LocalPlayer)

        row(
            not Attribute and v3 and "Auto · " .. RRPassStyle.titles[v3].label or "Auto",
            0,
            Attribute == nil,
            function() -- Line: 90; upvalues: Wardrobe (upval)
                Wardrobe:FireServer("title", "Auto")
            end
        )

        row(
            "No title",
            1,
            Attribute == "None",
            function() -- Line: 91; upvalues: Wardrobe (upval)
                Wardrobe:FireServer("title", "None")
            end
        )

        local v6 = nil
        v1 = nil

        for i6, i7 in RRPassStyle.order, v6, v1 do
            if RRPassStyle.owned(LocalPlayer, i7) then
                label = RRPassStyle.titles[i7].label
                v5 = Attribute == i7

                row(
                    label,
                    i6 + 1,
                    v5,
                    function() -- Line: 94; upvalues: Wardrobe (upval), i7 (val)
                        Wardrobe:FireServer("title", i7)
                    end
                )
            end
        end

        return
    end

    local Attribute_2 = LocalPlayer:GetAttribute(if u399 ~= "body" then "RRMaskSkin" else "RRBody")

    if u399 == "body" then
        row(
            "Default",
            0,
            Attribute_2 == nil,
            function() -- Line: 101; upvalues: Wardrobe (upval)
                Wardrobe:FireServer("body", nil)
            end
        )
    end

    if u399 ~= "body" then
        if u399 == "mask" then
            if RRPassStyle.owned(LocalPlayer, "RRSyndicate") then
                if RRPassStyle.syndicate(LocalPlayer) then
                    Attribute_2 = "Syndicate"
                end

                row(
                    "Syndicate",
                    -1,
                    Attribute_2 == "Syndicate",
                    function() -- Line: 108; upvalues: Wardrobe (upval)
                        Wardrobe:FireServer("mask", "Syndicate")
                    end
                )
            elseif Attribute_2 == "Syndicate" then
                Attribute_2 = nil
            end
        end
    elseif RRPassStyle.owned(LocalPlayer, "RRCommander") then
        local u136 = RRPassStyle.commander(LocalPlayer)
        row(
            "Commander uniform · " .. (if not u136 then "Off" else "On"),
            -1,
            u136,
            function() -- Line: 104; upvalues: Wardrobe (upval), u136 (val)
                Wardrobe:FireServer("uniform", not u136)
            end
        )
    elseif u399 == "mask" then
        if RRPassStyle.owned(LocalPlayer, "RRSyndicate") then
            if RRPassStyle.syndicate(LocalPlayer) then
                Attribute_2 = "Syndicate"
            end

            row(
                "Syndicate",
                -1,
                Attribute_2 == "Syndicate",
                function() -- Line: 108; upvalues: Wardrobe (upval)
                    Wardrobe:FireServer("mask", "Syndicate")
                end
            )
        elseif Attribute_2 == "Syndicate" then
            Attribute_2 = nil
        end
    end

    for m, i5 in Cosmetics:GetChildren() do
        if (i5:GetAttribute("Kind")) == u399 then
            v2 = true

            if Attribute_2 ~= i5.Name then
                v2 = false

                if u399 == "mask" then
                    v2 = false

                    if Attribute_2 == nil then
                        v2 = i5.Name == "Mask"
                    end
                end
            end

            row(
                i5:GetAttribute("DisplayName") or i5.Name,
                i5:GetAttribute("Order") or 99,
                v2,
                function() -- Line: 116; upvalues: Wardrobe (upval), u399 (upval), i5 (val)
                    Wardrobe:FireServer(u399, i5.Name)
                end
            )
        end
    end
end

local v8 = {{"body", "Clothes"}, {"mask", "Masks"}, {"title", "Titles"}}
local v9 = nil
local v10 = nil

for i18, i19 in v8, v9, v10 do
    v2 = {
        BorderSizePixel = 0,
        TextSize = 15,
        Size = UDim2.fromOffset(145, 30),
        Position = UDim2.fromOffset(16 + (i18 - 1) * 153, 52),
        BackgroundColor3 = u697,
        FontFace = u696,
        TextColor3 = u698,
        Text = i19[2],
    }
    v1 = Instance.new("TextButton")

    for i20, i21 in v2 do
        v1[i20] = i21
    end

    v1.Parent = u676
    v2 = {CornerRadius = UDim.new(0, 4)}
    UICorner_2 = Instance.new("UICorner")

    for i22, i23 in v2 do
        UICorner_2[i22] = i23
    end

    UICorner_2.Parent = v1
    u687.edge(v1, "control")

    v1.Activated:Connect(function() -- Line: 125; upvalues: u399 (ref), i19 (val), u705 (val), render (val)
        if u399 ~= i19[1] then
            u705.CanvasPosition = Vector2.zero
        end

        u399 = i19[1]
        render()
    end)

    u704[i19[1]] = v1
end

local function fitRows() -- Line: 132; upvalues: UserInputService (val), u704 (val), u705 (val)
    local fromOffset, v1, v2
    local v3 = if not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
        30
    else
        39
    local v4 = nil
    local v5 = nil

    for i, j in u704, v4, v5 do
        j.Size = UDim2.fromOffset(j.Size.X.Offset, v3)
        fromOffset = UDim2.fromOffset
        v2 = if not v1 then 52 else 49
        j.Position = fromOffset(j.Position.X.Offset, v2)
    end

    for k, n in u705:GetChildren() do
        if n:IsA("TextButton") then
            n.Size = UDim2.new(1, 0, 0, v3)
        end
    end
end

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fitRows)
fitRows()
fitTabs()

local function setOpen(a1)
    -- Line: 146
    -- upvalues: u700 (val), Menus (val), u687 (val), u701 (val), fit (val), render (val)
    u700.Visible = a1
    Menus.set("wardrobe", a1)

    if a1 then
        u687.reveal(u701)
        fit()
        render()
    end
end

u280 = (SandsMenus.close(
    u676,
    function() -- Line: 155; upvalues: u700 (val), Menus (val)
        u700.Visible = false
        Menus.set("wardrobe", false)
    end,
    u702
))

fit()

u700.Activated:Connect(function() -- Line: 157; upvalues: u700 (val), Menus (val)
    u700.Visible = false
    Menus.set("wardrobe", false)
end)

Wardrobe.OnClientEvent:Connect(function(a1)
    -- Line: 158
    -- upvalues: u700 (val), Menus (val), u687 (val), u701 (val), fit (val), render (val)
    if a1 == "open" then
        u700.Visible = true
        Menus.set("wardrobe", true)
        u687.reveal(u701)
        fit()
        render()
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 159
    -- upvalues: u700 (val), isSands (val), Menus (val), u687 (val), u701 (val), fit (val), render (val), setOpen (val)
    if a2 then
        return
    end

    if a1.KeyCode ~= Enum.KeyCode.O then
        if a1.KeyCode ~= Enum.KeyCode.Tab
            and a1.KeyCode ~= Enum.KeyCode.ButtonB then
            return
        end

        if u700.Visible then
            if isSands then
                task.defer(setOpen, false)
                return
            end

            u700.Visible = false
            Menus.set("wardrobe", false)
        end

        return
    end

    if not u700.Visible and isSands and Menus.isOpen() then
        return
    end

    local v1 = not u700.Visible
    u700.Visible = v1

    Menus.set("wardrobe", v1)

    if not v1 then
        return
    end

    u687.reveal(u701)
    fit()
    render()
end)

for i24, i25 in {
    "RRBody",
    "RRMaskSkin",
    "RRPassTitle",
    "RRCommanderUniform",
    "RRFirstScore",
    "RRCommander",
    "RRSyndicate",
    "RRVip",
    "RRRole",
} do
    (LocalPlayer:GetAttributeChangedSignal(i25)):Connect(function() -- Line: 167; upvalues: u700 (val), render (val)
        if u700.Visible then
            render()
        end
    end)
end

v10 = {
    BackgroundTransparency = 1,
    TextSize = 20,
    TextStrokeTransparency = 0.5,
    Text = "",
    TextTransparency = 1,
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.fromOffset(24, 96),
    Size = UDim2.fromOffset(360, 26),
    FontFace = u696,
    TextColor3 = u698,
    TextXAlignment = Enum.TextXAlignment.Left,
}
local u524 = Instance.new("TextLabel")

for i26, i27 in v10 do
    u524[i26] = i27
end

u524.Parent = u699
local u541 = Instance.new("UIScale")

for i28, i29 in {} do
    u541[i28] = i29
end

u541.Parent = u524
local u554 = nil
local u555 = 0

RunService.Heartbeat:Connect(function(a1)
    -- Line: 175
    -- upvalues: u555 (ref), LocalPlayer (val), CollectionService (val), u524 (val), u700 (val), u554 (ref), u541 (val)
    u555 = u555 + a1

    if u555 < 0.5 then
        return
    end

    u555 = 0
    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local v1 = nil
    local v2 = nil

    if Character then
        local Magnitude

        for i, j in CollectionService:GetTagged("RRLocation") do
            if j:IsA("BasePart") then
                Magnitude = (j.Position - Character.Position).Magnitude

                if Magnitude <= (j:GetAttribute("Radius") or 150) then
                    if not v2 or Magnitude < v2 then
                        v1 = j
                        v2 = Magnitude
                    end
                end
            end
        end
    end

    local Attribute = if not v1 then nil else v1:GetAttribute("LocationName") or v1.Name or nil
    u524.Visible = not u700.Visible

    if Attribute ~= u554 then
        u554 = Attribute
        u541.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1080, 0.5, 1)

        if Attribute then
            u524.Text = Attribute
        end

        ;(game:GetService("TweenService")):Create(
            u524,
            TweenInfo.new(0.4),
            {
                TextTransparency = if not Attribute then 1 else 0,
                TextStrokeTransparency = if not Attribute then 1 else 0.5,
            }
        ):Play()
    end
end)