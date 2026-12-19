-- Instance: Players.NebulaHub_041.PlayerScripts.ClanClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.ClanClient
-- Decompile time: 17.16 ms

local u234
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local isSands = require(ReplicatedStorage:WaitForChild("RobRushPlace")).isSands

if isSands then
    isSands = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("SandsMenus"))
end

local LocalPlayer = Players.LocalPlayer
local RobRushCharacter = ReplicatedStorage:WaitForChild("RobRushCharacter")
local Clan = RobRushCharacter:WaitForChild("Clan")
local Loot = require(RobRushCharacter:WaitForChild("Loot"))
local Roles = require(RobRushCharacter:WaitForChild("Roles"))
local Menus = require(RobRushCharacter:WaitForChild("Menus"))
local u81 = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("Finish"))
local u85 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
local u91 = Color3.fromRGB(197, 251, 49)
local u97 = Color3.fromRGB(154, 152, 148)
local u102 = Color3.fromRGB(254, 30, 57)
local u108 = Color3.fromRGB(14, 14, 14)
local u114 = Color3.fromRGB(28, 28, 28)
local u119 = Color3.new(1, 1, 1)
local u120 = {"Recruit", "Fighter", "Officer", "Leader"}

local function money(a1) -- Line: 24
    return "$"
        .. tostring((math.floor(a1))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRClan"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 35

if isSands then
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
end

ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function new(a1, a2, a3) -- Line: 33
    local v1 = Instance.new(a1)

    for i, j in a2 do
        v1[i] = j
    end

    v1.Parent = a3

    return v1
end

local function label(a1, a2, a3, a4, a5) -- Line: 39; upvalues: u85 (val), u119 (val)
    local v1 = {
        BackgroundTransparency = 1,
        RichText = true,
        FontFace = u85,
        TextSize = a2 or 16,
        TextColor3 = a3 or u119,
        Text = a1,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }

    for i, j in a4 or {} do
        v1[i] = j
    end

    local TextLabel = Instance.new("TextLabel")

    for k, n in v1 do
        TextLabel[k] = n
    end

    TextLabel.Parent = a5

    return TextLabel
end

local function button(a1, a2, a3, a4) -- Line: 45; upvalues: u91 (val), u85 (val), u108 (val), u81 (val)
    local v1 = {
        BorderSizePixel = 0,
        TextSize = 14,
        AutoButtonColor = true,
        BackgroundColor3 = u91,
        FontFace = u85,
        TextColor3 = u108,
        Text = a1,
    }

    for i, j in a2 or {} do
        v1[i] = j
    end

    local TextButton = Instance.new("TextButton")

    for k, n in v1 do
        TextButton[k] = n
    end

    TextButton.Parent = a3
    local v2 = {CornerRadius = UDim.new(0, 4)}
    v1 = Instance.new("UICorner")

    for m, i5 in v2 do
        v1[m] = i5
    end

    v1.Parent = TextButton
    u81.edge(TextButton, "control")

    if a4 then
        TextButton.Activated:Connect(a4)
    end

    return TextButton
end

local function input(a1, a2, a3) -- Line: 54; upvalues: u108 (val), u85 (val), u119 (val), u97 (val), u81 (val)
    local v1 = {
        BorderSizePixel = 0,
        TextSize = 15,
        Text = "",
        ClearTextOnFocus = false,
        BackgroundColor3 = u108,
        FontFace = u85,
        TextColor3 = u119,
        PlaceholderText = a1,
        PlaceholderColor3 = u97,
    }

    for i, j in a2 or {} do
        v1[i] = j
    end

    local TextBox = Instance.new("TextBox")

    for k, n in v1 do
        TextBox[k] = n
    end

    TextBox.Parent = a3
    local v2 = {CornerRadius = UDim.new(0, 4)}
    v1 = Instance.new("UICorner")

    for m, i5 in v2 do
        v1[m] = i5
    end

    v1.Parent = TextBox
    u81.edge(TextBox, "slot")

    return TextBox
end

local SandsMenus = isSands

if not SandsMenus then
    SandsMenus = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("SandsMenus"))
end

local function storageTouch() -- Line: 64; upvalues: UserInputService (val)
    return UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

local function window(a1, a2)
    -- Line: 67
    -- upvalues: ScreenGui (val), isSands (val), u114 (val), UserInputService (val), SandsMenus (val)
    local v1 = {
        BackgroundTransparency = 0.45,
        Text = "",
        AutoButtonColor = false,
        Modal = true,
        Visible = false,
        Name = a1,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
    }
    local v2 = ScreenGui
    local u16 = Instance.new("TextButton")

    for i, j in v1 do
        u16[i] = j
    end

    u16.Parent = v2

    if isSands then
        isSands.bindBackdrop(u16)
    end

    v2 = {
        BorderSizePixel = 0,
        Active = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = a2,
        BackgroundColor3 = u114,
    }
    local u49 = Instance.new("Frame")

    for k, n in v2 do
        u49[k] = n
    end

    u49.Parent = u16
    v2 = {CornerRadius = UDim.new(0, 8)}
    local UICorner = Instance.new("UICorner")

    for m, i5 in v2 do
        UICorner[m] = i5
    end

    UICorner.Parent = u49
    local u86 = Instance.new("UIScale")

    for i6, i7 in {} do
        u86[i6] = i7
    end

    u86.Parent = u49

    local function fit()
        -- Line: 74
        -- upvalues: a1 (val), UserInputService (upval), isSands (upval), ScreenGui (upval), u16 (val)
        -- upvalues: SandsMenus (upval), u49 (val), u86 (val), a2 (val)
        local v1 = false

        if a1 == "Storage" then
            v1 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
        end

        if not isSands and a1 == "Storage" then
            ScreenGui.ScreenInsets = v1 and u16.Visible and Enum.ScreenInsets.CoreUISafeInsets
                or Enum.ScreenInsets.DeviceSafeInsets
        end

        if not isSands and not v1 then
            u49.Size = a2
            u86.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 760, 0.5, 1.2)

            return
        end

        SandsMenus.clan(u16, u49, u86, a2)
    end

    fit()

    if a1 == "Storage" then
        (u16:GetPropertyChangedSignal("Visible")):Connect(fit)
        ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fit)
    end

    if not isSands and a1 ~= "Storage" then
        (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fit)
        return u16, u49
    end

    ;(u16:GetPropertyChangedSignal("AbsoluteSize")):Connect(fit)

    return u16, u49
end

local u174 = nil
local u175 = {}
local u182, u183 = window("ClanPanel", UDim2.fromOffset(640, 470))
local u188 = u81.edge(u183, "panel")
local v1 = {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, -40, 1, -40),
    Position = UDim2.fromOffset(20, 20),
}
local u206 = Instance.new(if not isSands then "Frame" else "ScrollingFrame")

for i, j in v1 do
    u206[i] = j
end

u206.Parent = u183

if isSands then
    u206.BorderSizePixel = 0
    u206.ScrollBarThickness = 3
    u206.ScrollingDirection = Enum.ScrollingDirection.Y
    u206.CanvasSize = UDim2.new()
end

local function clear() -- Line: 111; upvalues: u206 (val)
    for i, j in u206:GetChildren() do
        j:Destroy()
    end
end

local function myRank() -- Line: 112; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("RRClanRank") or 0
end

local function listFrame(a1, a2) -- Line: 114; upvalues: u108 (val), u206 (val)
    local v1 = {
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        Position = a1,
        Size = a2,
        BackgroundColor3 = u108,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }
    local v2 = Instance.new("ScrollingFrame")

    for i, j in v1 do
        v2[i] = j
    end

    v2.Parent = u206
    v1 = {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}
    local UIListLayout = Instance.new("UIListLayout")

    for k, n in v1 do
        UIListLayout[k] = n
    end

    UIListLayout.Parent = v2
    v1 = {
        PaddingLeft = UDim.new(0, 6),
        PaddingTop = UDim.new(0, 4),
        PaddingRight = UDim.new(0, 8),
    }
    local UIPadding = Instance.new("UIPadding")

    for m, i5 in v1 do
        UIPadding[m] = i5
    end

    UIPadding.Parent = v2

    return v2
end

function u234()
    -- Line: 121
    -- upvalues: u206 (val), u182 (val), isSands (val), u183 (val), u174 (ref), label (val), u119 (val), u97 (val)
    -- upvalues: u91 (val), input (val), button (val), Clan (val), listFrame (val), u175 (val), u234 (ref)
    -- upvalues: LocalPlayer (val), u102 (val), u120 (val), Players (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9

    for i, j in u206:GetChildren() do
        j:Destroy()
    end

    if not u182.Visible then
        return
    end

    local v10 = isSands and u183.Size.X.Offset < 638
    local v11 = u183.Size.X.Offset - 40

    if isSands then
        u206.CanvasSize = UDim2.new()
    end

    if not u174 then
        local v12
        label(
            "CLAN",
            24,
            u119,
            {Size = UDim2.new(1, 0, 0, 30)},
            u206
        )

        label(
            "You are not in a clan",
            16,
            u97,
            {Size = UDim2.new(1, 0, 0, 22), Position = UDim2.fromOffset(0, 34)},
            u206
        )

        label(
            "Clan Creation",
            18,
            u91,
            {Size = UDim2.new(1, 0, 0, 24), Position = UDim2.fromOffset(0, 74)},
            u206
        )

        v4 = v10 and math.floor((v11 - 8) * 0.65) or 300
        local u101 = input(
            "Clan name",
            {Size = UDim2.fromOffset(v4, 34), Position = UDim2.fromOffset(0, 104)},
            u206
        )
        v6 = {Size = UDim2.fromOffset(v10 and v11 - v4 - 8 or 120, 34)}
        v6.Position = UDim2.fromOffset(v10 and v4 + 8 or 310, 104)
        local u143 = input("Clan Tag *", v6, u206)
        v7 = {
            Size = UDim2.fromOffset(160, 34),
            Position = UDim2.fromOffset(if not v10 then 440 else 0, if not v10 then 104 else 146),
        }

        button(
            "Create " .. "$" .. (tostring(25000):reverse():gsub("(%d%d%d)", "%1,"):reverse()):gsub("^,", ""),
            v7,
            u206,
            function() -- Line: 134; upvalues: Clan (upval), u101 (val), u143 (val)
                Clan:FireServer("create", u101.Text, u143.Text)
            end
        )

        label(
            "Invitations",
            18,
            u91,
            {
                Size = UDim2.new(1, 0, 0, 24),
                Position = UDim2.fromOffset(0, if not v10 then 160 else 198),
            },
            u206
        )

        v6 = listFrame(UDim2.fromOffset(0, if not v10 then 190 else 230), UDim2.new(1, 0, 1, -v5))

        if isSands and u183.Size.Y.Offset - 40 - v5 < 110 then
            v6.Size = UDim2.new(1, 0, 0, 110)
            u206.CanvasSize = UDim2.fromOffset(0, v5 + 114)
        end

        if #u175 == 0 then
            label(
                "No invitations",
                14,
                u97,
                {Size = UDim2.new(1, 0, 0, 24)},
                v6
            )
        end

        v8 = nil
        v9 = nil

        for i12, i13 in u175, v8, v9 do
            v12 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 32), LayoutOrder = i12}
            v5 = Instance.new("Frame")

            for i14, i15 in v12 do
                v5[i14] = i15
            end

            v5.Parent = v6
            label(
                ("<font color=\"#C5FB31\">%s</font> invites you to join [%s] %s"):format(i13.from, i13.tag, i13.name),
                14,
                u119,
                {Size = UDim2.new(1, -180, 1, 0)},
                v5
            )

            button(
                "Accept",
                {Size = UDim2.fromOffset(80, 26), Position = UDim2.new(1, -172, 0, 3)},
                v5,
                function() -- Line: 148; upvalues: u175 (upval), i13 (val), Clan (upval)
                    table.remove(u175, table.find(u175, i13))
                    Clan:FireServer("answer", i13.id, true)
                end
            )

            button(
                "Decline",
                {
                    Size = UDim2.fromOffset(80, 26),
                    Position = UDim2.new(1, -86, 0, 3),
                    BackgroundColor3 = u97,
                },
                v5,
                function() -- Line: 151; upvalues: u175 (upval), i13 (val), Clan (upval), u234 (upval)
                    table.remove(u175, table.find(u175, i13))
                    Clan:FireServer("answer", i13.id, false)
                    u234()
                end
            )
        end

        return
    end

    v4 = LocalPlayer:GetAttribute("RRClanRank") or 0
    label(
        ("<font color=\"#C5FB31\">[%s]</font> %s"):format(u174.tag, u174.name),
        24,
        u119,
        {Size = UDim2.new(1, if not isSands then -140 else -173, 0, 30)},
        u206
    )

    button(
        "Leave Clan",
        {
            Size = UDim2.fromOffset(if not isSands then 120 else 108, 28),
            Position = UDim2.new(1, if not isSands then -120 else -155, 0, 0),
            BackgroundColor3 = u102,
            TextColor3 = u119,
        },
        u206,
        function() -- Line: 159; upvalues: Clan (upval)
            Clan:FireServer("leave")
        end
    )

    local balance = u174.balance
    v7 = {}
    local fromOffset_6 = UDim2.fromOffset
    v9 = v10 and v11 or 300
    v7.Size = fromOffset_6(v9, 24)
    v7.Position = UDim2.fromOffset(0, 38)

    label("Clan Balance: <font color=\"#C5FB31\">" .. ("$" .. (tostring((math.floor(balance))):reverse():gsub("(%d%d%d)", "%1,"):reverse()):gsub("^,", "")) .. "</font>", 16, u119, v7, u206)

    local u534 = input(
        "Amount",
        {
            Size = UDim2.fromOffset(110, 28),
            Position = UDim2.fromOffset(if not v10 then 310 else 0, if not v10 then 36 else 69),
        },
        u206
    )
    button(
        "Deposit",
        {
            Size = UDim2.fromOffset(86, 28),
            Position = UDim2.fromOffset(if not v10 then 426 else 116, if not v10 then 36 else 69),
        },
        u206,
        function() -- Line: 164; upvalues: Clan (upval), u534 (val)
            Clan:FireServer("deposit", (tonumber(u534.Text)))
        end
    )

    if v4 >= 3 then
        button(
            "Withdraw",
            {
                Size = UDim2.fromOffset(86, 28),
                Position = UDim2.fromOffset(if not v10 then 516 else 206, if not v10 then 36 else 69),
                BackgroundColor3 = u97,
            },
            u206,
            function() -- Line: 166; upvalues: Clan (upval), u534 (val)
                Clan:FireServer("withdraw", (tonumber(u534.Text)))
            end
        )
    end

    label(
        "Players:",
        15,
        u97,
        {
            Size = UDim2.fromOffset(200, 20),
            Position = UDim2.fromOffset(0, if not v10 then 74 else 107),
        },
        u206
    )

    local v13 = listFrame(UDim2.fromOffset(0, if not v10 then 96 else 131), v10 and UDim2.new(1, -5, 0, 120) or UDim2.new(0.62, -6, 1, -96))
    v5 = nil
    v6 = nil

    for k, n in u174.members, v5, v6 do
        v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 28), LayoutOrder = k}
        v9 = Instance.new("Frame")

        for m, i5 in v1 do
            v9[m] = i5
        end

        v9.Parent = v13
        label(
            ("<font color=\"%s\">●</font> %s  <font color=\"#9A9894\">%s</font>"):format(if not n.online then "#555555" else "#C5FB31", n.name, u120[n.rank] or ""),
            14,
            u119,
            {Size = UDim2.new(1, -150, 1, 0)},
            v9
        )

        if n.id ~= LocalPlayer.UserId and n.rank < v4 and v4 >= 3 then
            if n.rank < 3 and n.rank + 1 < v4 then
                button(
                    "▲",
                    {
                        Size = UDim2.fromOffset(26, 22),
                        Position = UDim2.new(1, -146, 0, 3),
                    },
                    v9,
                    function() -- Line: 177; upvalues: Clan (upval), n (val)
                        Clan:FireServer("rank", n.id, n.rank + 1)
                    end
                )
            end

            if 1 < n.rank then
                button(
                    "▼",
                    {
                        Size = UDim2.fromOffset(26, 22),
                        Position = UDim2.new(1, -116, 0, 3),
                        BackgroundColor3 = u97,
                    },
                    v9,
                    function() -- Line: 180; upvalues: Clan (upval), n (val)
                        Clan:FireServer("rank", n.id, n.rank - 1)
                    end
                )
            end

            button(
                "Kick",
                {
                    Size = UDim2.fromOffset(44, 22),
                    Position = UDim2.new(1, -86, 0, 3),
                    BackgroundColor3 = u102,
                    TextColor3 = u119,
                },
                v9,
                function() -- Line: 182; upvalues: Clan (upval), n (val)
                    Clan:FireServer("kick", n.id)
                end
            )

            if v4 == 4 then
                button(
                    "Ⓔ",
                    {
                        Size = UDim2.fromOffset(34, 22),
                        Position = UDim2.new(1, -38, 0, 3),
                        BackgroundColor3 = u119,
                    },
                    v9,
                    function() -- Line: 184; upvalues: Clan (upval), n (val)
                        Clan:FireServer("leader", n.id)
                    end
                )
            end
        end
    end

    v8 = {Size = UDim2.fromOffset(200, 20)}
    v9 = v10 and UDim2.fromOffset(0, 263) or UDim2.new(0.62, 6, 0, 74)
    v8.Position = v9

    label("Invite Player", 15, u97, v8, u206)

    v5 = v10 and UDim2.new(1, -5, 0, 86) or UDim2.new(0.38, -6, 0.45, -50)
    v13 = listFrame(v10 and UDim2.fromOffset(0, 287) or UDim2.new(0.62, 6, 0, 96), v5)
    local v14 = false

    for i6, i7 in Players:GetPlayers() do
        if i7 ~= LocalPlayer and not i7:GetAttribute("RRClan") then
            v14 = true
            v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26)}
            v1 = Instance.new("Frame")

            for i8, i9 in v2 do
                v1[i8] = i9
            end

            v1.Parent = v13
            label(
                i7.DisplayName,
                14,
                u119,
                {Size = UDim2.new(1, -70, 1, 0)},
                v1
            )

            if v4 >= 3 then
                button(
                    "Invite",
                    {
                        Size = UDim2.fromOffset(60, 22),
                        Position = UDim2.new(1, -62, 0, 2),
                    },
                    v1,
                    function() -- Line: 198; upvalues: Clan (upval), i7 (val)
                        Clan:FireServer("invite", i7)
                    end
                )
            end
        end
    end

    if not v14 then
        label(
            "Nobody to invite",
            13,
            u97,
            {Size = UDim2.new(1, 0, 0, 22)},
            v13
        )
    end

    v6 = v10 and UDim2.new(1, -5, 0, 110) or UDim2.new(0.38, -6, 0.55, -56)
    v14 = listFrame(v10 and UDim2.fromOffset(0, 382) or UDim2.new(0.62, 6, 0.45, 56), v6)

    if v10 then
        u206.CanvasSize = UDim2.fromOffset(0, 496)
    end

    for i10, i11 in u174.log or {} do
        v3 = {
            TextWrapped = true,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            TextTruncate = Enum.TextTruncate.None,
            LayoutOrder = i10,
        }
        label(i11, 12, u97, v3, v14)
    end
end

local function setPanel(a1)
    -- Line: 209
    -- upvalues: u182 (val), Menus (val), u81 (val), u188 (val), Clan (val), u234 (ref)
    u182.Visible = a1
    Menus.set("clan", a1)

    if a1 then
        u81.reveal(u188)
        Clan:FireServer("info")
    end

    u234()
end

if isSands then
    isSands.close(
        u183,
        function() -- Line: 219; upvalues: u182 (val), Menus (val), u234 (ref)
            u182.Visible = false
            Menus.set("clan", false)
            u234()
        end,
        u183:FindFirstChildOfClass("UIScale")
    )

    ;(u183:GetPropertyChangedSignal("Size")):Connect(function() -- Line: 220; upvalues: u182 (val), u234 (ref)
        if u182.Visible then
            u234()
        end
    end)
end

u182.Activated:Connect(function() -- Line: 222; upvalues: u182 (val), Menus (val), u234 (ref)
    u182.Visible = false
    Menus.set("clan", false)
    u234()
end)

local u303, u304 = window("Storage", UDim2.fromOffset(660, 440))
local u310 = u81.edge(u304, "panel")
local u311 = nil
local UIScale = u304:FindFirstChildOfClass("UIScale")

local function storageRowHeight() -- Line: 229; upvalues: UserInputService (val), UIScale (val)
    return UserInputService.PreferredInput == Enum.PreferredInput.Touch
        and math.ceil(44 / (math.max(0.1, UIScale.Scale)))
        or 28
end

local function cellList(a1, a2)
    -- Line: 232
    -- upvalues: label (val), u91 (val), u304 (val), u108 (val), UserInputService (val), UIScale (val), isSands (val)
    local u16 = label(
        a1,
        18,
        u91,
        {Size = UDim2.fromOffset(300, 24), Position = UDim2.fromOffset(a2, 16)},
        u304
    )
    local v1 = {
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        Position = UDim2.fromOffset(a2, 46),
        Size = UDim2.fromOffset(310, 374),
        BackgroundColor3 = u108,
        CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }
    local v2 = u304
    local u34 = Instance.new("ScrollingFrame")

    for i, j in v1 do
        u34[i] = j
    end

    u34.Parent = v2
    v1 = {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}
    local UIListLayout = Instance.new("UIListLayout")

    for k, n in v1 do
        UIListLayout[k] = n
    end

    UIListLayout.Parent = u34
    v1 = {
        PaddingLeft = UDim.new(0, 6),
        PaddingTop = UDim.new(0, 4),
        PaddingRight = UDim.new(0, 8),
    }
    local UIPadding = Instance.new("UIPadding")

    for m, i5 in v1 do
        UIPadding[m] = i5
    end

    UIPadding.Parent = u34
    local u99 = a2 > 16

    local function fitCells()
        -- Line: 240
        -- upvalues: u34 (val), UserInputService (upval), UIScale (upval), isSands (upval), u16 (val), a2 (val)
        -- upvalues: u304 (upval), u99 (val)
        local new, v1, v2, v3

        for i, j in u34:GetChildren() do
            if j:IsA("TextButton") then
                new = UDim2.new
                v3 = UserInputService.PreferredInput == Enum.PreferredInput.Touch
                    and math.ceil(44 / (math.max(0.1, UIScale.Scale)))
                    or 28
                j.Size = new(1, 0, 0, v3)
            end
        end

        if not isSands and not (UserInputService.PreferredInput == Enum.PreferredInput.Touch) then
            v1 = UDim2.fromOffset(a2, 16)
            v2 = UDim2.fromOffset(300, 24)
            u16.Position = v1
            u16.Size = v2
            v1 = UDim2.fromOffset(a2, 46)
            v2 = UDim2.fromOffset(310, 374)
            u34.Position = v1
            u34.Size = v2

            return
        end

        local Offset = u304.Size.X.Offset
        local Offset_2 = u304.Size.Y.Offset

        if Offset < 500 then
            v1 = math.floor((Offset_2 - 28) / 2)
            v2 = u99 and v1 + 21 or 16
            u16.Position = UDim2.fromOffset(16, v2)
            u16.Size = UDim2.new(1, -82, 0, 24)
            u34.Position = UDim2.fromOffset(16, v2 + 30)
            u34.Size = UDim2.new(1, -32, 0, v1 - 38)

            return
        end

        v1 = math.floor((Offset - 48) / 2)
        v2 = u99 and v1 + 32 or 16
        u16.Position = UDim2.fromOffset(v2, 16)
        u16.Size = UDim2.fromOffset(v1 - 49, 24)
        u34.Position = UDim2.fromOffset(v2, 54)
        u34.Size = UDim2.fromOffset(v1, Offset_2 - 70)
    end

    ;(u304:GetPropertyChangedSignal("Size")):Connect(fitCells)
    ;(UIScale:GetPropertyChangedSignal("Scale")):Connect(fitCells)
    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fitCells)
    fitCells()

    return u34
end

local u329 = cellList("Inventory", 16)
local u333 = cellList("Storage", 334)

local function fill(a1, a2, a3)
    -- Line: 274
    -- upvalues: Loot (val), button (val), UserInputService (val), UIScale (val), u114 (val), u119 (val), Clan (val)
    local v1, v2, v3, v4, v5, v6

    for i, j in a1:GetChildren() do
        if j:IsA("TextButton") then
            j:Destroy()
        end
    end

    v4, _, v6 = Loot.decode(a2)
    local v7 = nil
    local v8 = nil

    for k, n in v4, v7, v8 do
        v5 = Loot.ITEMS[n]

        if v5 and v5.name then
            v1 = v6[k]
            v1 = button(
                v5.name .. (v5.stack and v1 and v1 > 1 and "  x" .. v1 or ""),
                {
                    Size = UDim2.new(1, 0, 0, UserInputService.PreferredInput == Enum.PreferredInput.Touch and math.ceil(44 / (math.max(0.1, UIScale.Scale))) or 28),
                    BackgroundColor3 = u114,
                    TextColor3 = u119,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    LayoutOrder = k,
                },
                a1,
                function() -- Line: 283; upvalues: Clan (upval), a3 (val), k (val)
                    Clan:FireServer(a3, k)
                end
            )
            v3 = {PaddingLeft = UDim.new(0, 8)}
            v2 = Instance.new("UIPadding")

            for m, i5 in v3 do
                v2[m] = i5
            end

            v2.Parent = v1
        end
    end
end

local function refreshStorage()
    -- Line: 288
    -- upvalues: u303 (val), fill (val), u329 (val), LocalPlayer (val), u333 (val)
    if not u303.Visible then
        return
    end

    fill(u329, LocalPlayer:GetAttribute("RRInv"), "store")
    fill(u333, LocalPlayer:GetAttribute("RRStore"), "retrieve")
end

local function setStorage(a1, a2)
    -- Line: 293
    -- upvalues: u303 (val), Menus (val), u81 (val), u310 (val), u311 (ref), fill (val), u329 (val), LocalPlayer (val)
    -- upvalues: u333 (val)
    u303.Visible = a1
    Menus.set("clanStorage", a1)

    if a1 then
        u81.reveal(u310)
    end

    u311 = a1 and a2 or nil

    if not u303.Visible then
        return
    end

    fill(u329, LocalPlayer:GetAttribute("RRInv"), "store")
    fill(u333, LocalPlayer:GetAttribute("RRStore"), "retrieve")
end

local u354 = SandsMenus.close(
    u304,
    function()
        -- Line: 300
        -- upvalues: u303 (val), Menus (val), u311 (ref), fill (val), u329 (val), LocalPlayer (val), u333 (val)
        u303.Visible = false
        Menus.set("clanStorage", false)

        u311 = nil

        if not u303.Visible then
            return
        end

        fill(u329, LocalPlayer:GetAttribute("RRInv"), "store")
        fill(u333, LocalPlayer:GetAttribute("RRStore"), "retrieve")
    end,
    UIScale
)

;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
    -- Line: 301
    -- upvalues: u354 (val), UserInputService (val), isSands (val)
    u354.Visible = UserInputService.PreferredInput == Enum.PreferredInput.Touch
        or not not isSands
end)

u354.Visible = UserInputService.PreferredInput == Enum.PreferredInput.Touch
    or not not isSands
u303.Activated:Connect(function()
    -- Line: 306
    -- upvalues: u303 (val), Menus (val), u311 (ref), fill (val), u329 (val), LocalPlayer (val), u333 (val)
    u303.Visible = false
    Menus.set("clanStorage", false)

    u311 = nil

    if not u303.Visible then
        return
    end

    fill(u329, LocalPlayer:GetAttribute("RRInv"), "store")
    fill(u333, LocalPlayer:GetAttribute("RRStore"), "retrieve")
end)

;(LocalPlayer:GetAttributeChangedSignal("RRInv")):Connect(refreshStorage)
;(LocalPlayer:GetAttributeChangedSignal("RRStore")):Connect(refreshStorage)

Clan.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
    -- Line: 311
    -- upvalues: u174 (ref), u234 (ref), u175 (val), Roles (val), u303 (val), Menus (val), u81 (val), u310 (val)
    -- upvalues: u311 (ref), fill (val), u329 (val), LocalPlayer (val), u333 (val)
    if a1 == "clan" then
        u174 = a2
        u234()

        return
    end

    if a1 == "invite" then
        table.insert(
            u175,
            {id = a2, name = a3, tag = a4, from = a5}
        )

        Roles.tip(("<font color=\"#C5FB31\">%s</font> invites you to join clan [%s] %s (L)"):format(tostring(a5), tostring(a4), (tostring(a3))))
        u234()

        return
    end

    if a1 == "notice" and type(a2) == "string" then
        Roles.tip(a2)
        return
    end

    if a1 == "storage" then
        u303.Visible = true
        Menus.set("clanStorage", true)
        u81.reveal(u310)

        u311 = a2 or nil

        if not u303.Visible then
            return
        end

        fill(u329, LocalPlayer:GetAttribute("RRInv"), "store")
        fill(u333, LocalPlayer:GetAttribute("RRStore"), "retrieve")
    end
end)

UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 325
    -- upvalues: u182 (val), isSands (val), Menus (val), u81 (val), u188 (val), Clan (val), u234 (ref), setPanel (val)
    -- upvalues: u303 (val), setStorage (val), u311 (ref), fill (val), u329 (val), LocalPlayer (val), u333 (val)
    if a2 then
        return
    end

    local v1 = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).remap(a1, "Clan")

    if v1 == Enum.KeyCode.L then
        if not u182.Visible and isSands and Menus.isOpen() then
            return
        end

        v1 = not u182.Visible
        u182.Visible = v1

        Menus.set("clan", v1)

        if v1 then
            u81.reveal(u188)
            Clan:FireServer("info")
        end

        u234()

        return
    end

    if a1.KeyCode ~= Enum.KeyCode.Escape
        and a1.KeyCode ~= Enum.KeyCode.Tab
        and a1.KeyCode ~= Enum.KeyCode.ButtonB then
        return
    end

    if u182.Visible then
        if not isSands then
            u182.Visible = false
            Menus.set("clan", false)
            u234()
        else
            task.defer(setPanel, false)
        end
    end

    if u303.Visible then
        if isSands then
            task.defer(setStorage, false)
            return
        end

        u303.Visible = false
        Menus.set("clanStorage", false)

        u311 = nil

        if not u303.Visible then
            return
        end

        fill(u329, LocalPlayer:GetAttribute("RRInv"), "store")
        fill(u333, LocalPlayer:GetAttribute("RRStore"), "retrieve")
    end
end)

for k, n in {"RRClan", "RRClanRank"} do
    (LocalPlayer:GetAttributeChangedSignal(n)):Connect(function()
        -- Line: 338
        -- upvalues: LocalPlayer (val), u174 (ref), u234 (ref)
        if not LocalPlayer:GetAttribute("RRClan") then
            u174 = nil
        end

        u234()
    end)
end

local v2 = {
    BackgroundTransparency = 1,
    Visible = false,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 86),
    Size = UDim2.fromOffset(520, 64),
}
local u484 = Instance.new("Frame")

for m, i5 in v2 do
    u484[m] = i5
end

u484.Parent = ScreenGui
local u501 = Instance.new("UIScale")

for i6, i7 in {} do
    u501[i6] = i7
end

u501.Parent = u484
local u529 = label(
    "",
    20,
    u119,
    {
        TextStrokeTransparency = 0.5,
        Size = UDim2.new(1, 0, 0, 24),
        TextXAlignment = Enum.TextXAlignment.Center,
    },
    u484
)
local u548 = label(
    "",
    15,
    u97,
    {
        TextStrokeTransparency = 0.5,
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.fromOffset(0, 24),
        TextXAlignment = Enum.TextXAlignment.Center,
    },
    u484
)
local u567 = label(
    "",
    15,
    u102,
    {
        TextStrokeTransparency = 0.5,
        Size = UDim2.new(1, 0, 0, 20),
        Position = UDim2.fromOffset(0, 44),
        TextXAlignment = Enum.TextXAlignment.Center,
    },
    u484
)
local u568 = 0

RunService.Heartbeat:Connect(function(a1)
    -- Line: 347
    -- upvalues: u568 (ref), LocalPlayer (val), CollectionService (val), u484 (val), u182 (val), u303 (val), u501 (val)
    -- upvalues: u529 (val), u548 (val), u567 (val), u311 (ref), Menus (val), fill (val), u329 (val), u333 (val)
    local Attribute_5, Attribute_6, RRPropTax, v1, v2
    u568 = u568 + a1

    if u568 < 0.25 then
        return
    end

    u568 = 0
    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local Attribute = LocalPlayer:GetAttribute("RRClan")
    local v3 = nil

    for i, j in CollectionService:GetTagged("RRProperty") do
        Attribute_5 = j:GetAttribute("RROwnerClan")
        Attribute_6 = j:GetAttribute("RRConflictEnd")
        v1 = j:FindFirstChild("RRPropCapture")
        RRPropTax = j:FindFirstChild("RRPropTax")

        if v1 then
            v2 = false

            if Attribute ~= nil then
                v2 = false

                if Attribute_5 ~= Attribute then
                    v2 = not Attribute_6
                end
            end

            v1.Enabled = v2
            v1.ActionText = if not Attribute_5 then "Capture" else "Challenge"
        end

        if RRPropTax then
            v2 = false

            if Attribute ~= nil then
                v2 = Attribute_5 == Attribute
            end

            RRPropTax.Enabled = v2
        end

        if Character
            and (Character.Position - j.Position).Magnitude <= (j:GetAttribute("Radius") or 60) then
            v3 = j
        end
    end

    local v4 = false

    if v3 ~= nil then
        v4 = not u182.Visible and not u303.Visible
    end

    u484.Visible = v4

    if v3 then
        u501.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1080, 0.5, 1)
        local Attribute_2 = v3:GetAttribute("PropertyName") or v3.Name
        u529.Text = Attribute_2
        local v5 = v3:GetAttribute("RROwnerTag")
        local v6 = u548
        v4 = v5
            and "Controlled by clan: <font color=\"#C5FB31\">["
                .. v5 .. "] " .. (v3:GetAttribute("RROwnerName") or "") .. "</font>"
            or "Not controlled by a clan"
        v6.Text = v4
        v5 = v3:GetAttribute("RRConflictEnd")

        if not v5 then
            u567.Text = ""
        else
            v6 = math.max(0, (math.floor(v5 - (workspace:GetServerTimeNow()))))
            local v7 = v3:GetAttribute("RRScoreA") or 0
            local v8 = v3:GetAttribute("RRScoreD") or 0
            v1 = v6 // 60
            local v9 = v6 % 60
            u567.Text = ("Battle in progress   [%s] %d : %d   %d:%02d"):format(v3:GetAttribute("RRConflictTag") or "?", v7, v8, v1, v9)
        end
    end

    if u311 then
        if u311.Parent
            and Character
            and not (16 < (Character.Position - u311.Position).Magnitude) then
            return
        end

        u303.Visible = false
        Menus.set("clanStorage", false)

        u311 = nil

        if not u303.Visible then
            return
        end

        fill(u329, LocalPlayer:GetAttribute("RRInv"), "store")
        fill(u333, LocalPlayer:GetAttribute("RRStore"), "retrieve")
    end
end)