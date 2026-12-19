-- Instance: Players.NebulaHub_041.PlayerScripts.LS_HomeClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.LS_HomeClient
-- Decompile time: 61.40 ms

if not require(game.ReplicatedStorage:WaitForChild("RobRushPlace")).isSands then
    return
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local v1 = ReplicatedStorage:WaitForChild("RobRushCharacter")
local Loot = require(v1:WaitForChild("Loot"))
local RobRushUI = require(ReplicatedStorage:WaitForChild("RobRushUI"))
local LS_HomeData = require(ReplicatedStorage:WaitForChild("LS_HomeData"))
local LS_Home = ReplicatedStorage:WaitForChild("LS_Home")
local u68 = require(v1:WaitForChild("Menus"))
local u76 = require(script:WaitForChild("HomeArt"))
local StationLayout = require(script:WaitForChild("StationLayout"))
local colors = StationLayout.colors
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LS_Home"
ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 20
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local TextButton = Instance.new("TextButton")
TextButton.Name = "MouseCapture"
TextButton.Text = ""
TextButton.BackgroundTransparency = 1
TextButton.Size = UDim2.fromOffset(0, 0)
TextButton.Parent = ScreenGui

local function money(a1) -- Line: 22; upvalues: RobRushUI (val)
    return "$" .. RobRushUI.number(a1)
end

local function dirtyCash() -- Line: 23; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("RRDirtyCash") or 0
end

local function bank() -- Line: 24; upvalues: LocalPlayer (val)
    return LocalPlayer:GetAttribute("RRCash") or 0
end

local function csv(a1) -- Line: 25
    local v1 = {}

    for i in string.gmatch(a1 or "", "[^,]+") do
        v1[i] = true
    end

    return v1
end

local function tierOf() -- Line: 30; upvalues: LocalPlayer (val), LS_HomeData (val)
    return (math.clamp(LocalPlayer:GetAttribute("LSTier") or 1, 1, #LS_HomeData.TIERS))
end

local u113 = {}
local u114 = {}
local u115 = nil
local u116 = nil
local u117 = nil

local function notice(a1)
    -- Line: 34
    -- upvalues: u117 (ref), u115 (ref), u113 (val), StationLayout (val), ScreenGui (val), colors (val)
    if u117 then
        u117:Destroy()
    end

    if u115 and u113[u115] and u113[u115].message then
        u113[u115].message(a1)
        return
    end

    local u32 = StationLayout.label(ScreenGui, "HomeNotice", tostring(a1), 15, colors.active)
    u32.AnchorPoint = Vector2.new(0.5, 1)
    u32.Position = UDim2.new(0.5, 0, 1, -8)
    u32.Size = UDim2.new(0.9, 0, 0, 42)
    u32.BackgroundColor3 = colors.panel
    u32.BackgroundTransparency = 0.02
    u32.TextWrapped = true
    u32.TextXAlignment = Enum.TextXAlignment.Center
    u32.ZIndex = 250
    local UISizeConstraint = Instance.new("UISizeConstraint")
    UISizeConstraint.MaxSize = Vector2.new(640, 42)
    UISizeConstraint.Parent = u32
    u117 = u32

    task.delay(
        3.5,
        function() -- Line: 45; upvalues: u117 (upval), u32 (val)
            if u117 == u32 then
                u117 = nil
                u32:Destroy()
            end
        end
    )
end

local function close()
    -- Line: 47
    -- upvalues: u115 (ref), u113 (val), u117 (ref), u116 (ref), TextButton (val), u68 (val)
    if u115 then
        u113[u115].root.Visible = false
    end

    if u117 then
        u117:Destroy()

        u117 = nil
    end

    u115 = nil
    u116 = nil
    TextButton.Modal = false

    u68.set("home", false)
end

local function open(a1, a2)
    -- Line: 52
    -- upvalues: u115 (ref), u113 (val), u117 (ref), u116 (ref), TextButton (val), u68 (val), u114 (val), u76 (val)
    if u115 then
        u113[u115].root.Visible = false
    end

    if u117 then
        u117:Destroy()

        u117 = nil
    end

    u115 = nil
    u116 = nil
    TextButton.Modal = false

    u68.set("home", false)

    if not u113[a1] then
        u114[a1]()
    end

    local v1 = u113[a1]
    u115 = a1
    u116 = a2
    v1.root.Visible = true
    TextButton.Modal = true

    u68.set("home", true)

    if v1.fit then
        v1:fit()
    end

    if v1.accent then
        u76.reveal(v1.accent)
    end

    v1.refresh()
end

UserInputService.InputBegan:Connect(function(a1)
    -- Line: 62
    -- upvalues: u115 (ref), u113 (val), u117 (ref), u116 (ref), TextButton (val), u68 (val)
    if u115 then
        if a1.KeyCode == Enum.KeyCode.Escape
            or a1.KeyCode == Enum.KeyCode.ButtonB then
            if u115 then
                u113[u115].root.Visible = false
            end

            if u117 then
                u117:Destroy()

                u117 = nil
            end

            u115 = nil
            u116 = nil
            TextButton.Modal = false

            u68.set("home", false)
        end
    end
end)

RunService.Heartbeat:Connect(function()
    -- Line: 65
    -- upvalues: u116 (ref), LocalPlayer (val), u115 (ref), u113 (val), u117 (ref), TextButton (val), u68 (val)
    if not u116 then
        return
    end

    local Character = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

    if not Character
        or not u116.Parent
        or 16 < (Character.Position - u116.Position).Magnitude then
        if u115 then
            u113[u115].root.Visible = false
        end

        if u117 then
            u117:Destroy()

            u117 = nil
        end

        u115 = nil
        u116 = nil
        TextButton.Modal = false

        u68.set("home", false)
    end
end)

local function watch(a1, a2, a3) -- Line: 70; upvalues: LocalPlayer (val), u115 (ref)
    for i, j in a2 do
        (LocalPlayer:GetAttributeChangedSignal(j)):Connect(function()
            -- Line: 72
            -- upvalues: u115 (upval), a1 (val), a3 (val)
            if u115 == a1 then
                a3()
            end
        end)
    end
end

function u114.laptop()
    -- Line: 78
    -- upvalues: u113 (val), ScreenGui (val), LS_HomeData (val), Loot (val), RobRushUI (val), u76 (val), LS_Home (val)
    -- upvalues: close (val)
    u113.laptop = require(script:WaitForChild("MarketUI")).new(ScreenGui, LS_HomeData, Loot, RobRushUI, u76, LS_Home, close)
end

function u114.desk()
    -- Line: 82
    -- upvalues: StationLayout (val), ScreenGui (val), close (val), LS_Home (val), u76 (val), colors (val)
    -- upvalues: RobRushUI (val), HttpService (val), LocalPlayer (val), LS_HomeData (val), Loot (val), u113 (val)
    -- upvalues: watch (val), u115 (ref)
    local u9 = StationLayout.new(ScreenGui, "MoneyDesk", "Money Cleaning Desk", "counter", 490, 488, close)
    local u10 = "laundry"
    local u11 = nil
    local u17 = u9:tab(
        "Storage",
        "Storage",
        function() -- Line: 86; upvalues: u10 (ref), u11 (ref)
            u10 = "withdraw"
            u11()
        end
    )
    local u23 = u9:tab(
        "Cleaning",
        "Cleaning",
        function() -- Line: 87; upvalues: u10 (ref), u11 (ref)
            u10 = "laundry"
            u11()
        end
    )
    local u30 = StationLayout.button(
        u9.body,
        "Deposit",
        "",
        function() -- Line: 88; upvalues: LS_Home (upval)
            LS_Home:FireServer("desk_load")
        end
    )
    local u35 = u76.icon(u30, "cash")
    local u44 = StationLayout.label(u30, "Caption", "Cash to clean", 14, colors.muted)
    local u53 = StationLayout.label(u30, "Amount", "", 25, colors.text)
    local u65 = StationLayout.label(u30, "Capacity", "", 13, colors.muted, RobRushUI.fonts.A)
    local u72 = StationLayout.button(u9.body, "StartStop", "", nil)

    StationLayout.select(u72, true)

    local u84 = StationLayout.frame(u9.body, "CleanedCash", colors.cell)
    local u93 = StationLayout.label(u84, "Caption", "Ready to transfer", 14, colors.muted)
    local u102 = StationLayout.label(u84, "Amount", "", 28, colors.gold)
    local u109 = StationLayout.button(
        u9.body,
        "Transfer",
        "Transfer to my account",
        function() -- Line: 97; upvalues: LS_Home (upval)
            LS_Home:FireServer("desk_transfer")
        end
    )
    local u116 = StationLayout.frame(u9.body, "WithdrawAmount", colors.cell)
    local u125 = StationLayout.label(u116, "Caption", "Amount to withdraw", 14, colors.muted)
    local u132 = StationLayout.button(u116, "Minus", "−", nil)
    local u139 = StationLayout.button(u116, "Plus", "+", nil)
    local TextBox = Instance.new("TextBox")
    TextBox.Name = "Amount"
    TextBox.ClearTextOnFocus = true
    TextBox.Text = ""
    TextBox.PlaceholderText = "0"
    TextBox.BackgroundColor3 = colors.panel
    TextBox.TextColor3 = colors.text
    TextBox.FontFace = RobRushUI.fonts.B
    TextBox.TextSize = 19
    TextBox.BorderSizePixel = 0
    TextBox.Parent = u116
    local u156 = 0
    local u163 = StationLayout.button(u9.body, "Withdraw", "Take cash", nil)

    StationLayout.select(u163, true)

    local u180 = StationLayout.label(u9.body, "InventoryLimit", "", 14, colors.muted, RobRushUI.fonts.A)
    local u189 = StationLayout.label(u9.footer, "Bank", "", 15, colors.text)
    u9.footerHeight = 42

    local function desk() -- Line: 110; upvalues: HttpService (upval), LocalPlayer (upval), LS_HomeData (upval)
        local success, err = pcall(HttpService.JSONDecode, HttpService, (LocalPlayer:GetAttribute("LSDesk")) or "")
        local v1 = success and not (type(err) ~= "table") and err or {}
        local modBonus = LS_HomeData.modBonus
        local Attribute_2 = LocalPlayer:GetAttribute("LSMods")
        local TIERS = LS_HomeData.TIERS
        local v2 = #LS_HomeData.TIERS
        local v3 = modBonus(Attribute_2, TIERS[(math.clamp(LocalPlayer:GetAttribute("LSTier") or 1, 1, v2))].slots)
        v3 = LS_HomeData.DESK_RATE * (1 + v3) * (LocalPlayer:GetAttribute("RRWashMul") or 1)
        local v4 = tonumber(v1.d) or 0
        local v5 = tonumber(v1.c) or 0
        local v6 = v1.on == true
        local v7 = tonumber(v1.t) or os.time()

        if v6 and v4 > 0 then
            v1 = math.clamp(math.floor(((os.time()) - v7) * v3), 0, v4)
            v4 = v4 - v1
            v5 = v5 + v1
        end

        return v4, v5, v6 and v4 > 0, v3
    end

    local function setAmount(a1) -- Line: 122; upvalues: u156 (ref), desk (val), TextBox (val), RobRushUI (upval)
        u156 = math.clamp(math.floor(a1), 0, (desk()))
        TextBox.Text = ""
        TextBox.PlaceholderText = RobRushUI.number(u156)
    end

    u132.Activated:Connect(function() -- Line: 126; upvalues: u156 (ref), desk (val), TextBox (val), RobRushUI (upval)
        u156 = math.clamp(math.floor(u156 - 1000), 0, (desk()))
        TextBox.Text = ""
        TextBox.PlaceholderText = RobRushUI.number(u156)
    end)

    u139.Activated:Connect(function() -- Line: 127; upvalues: u156 (ref), desk (val), TextBox (val), RobRushUI (upval)
        u156 = math.clamp(math.floor(u156 + 1000), 0, (desk()))
        TextBox.Text = ""
        TextBox.PlaceholderText = RobRushUI.number(u156)
    end)

    TextBox.FocusLost:Connect(function()
        -- Line: 128
        -- upvalues: TextBox (val), u156 (ref), desk (val), RobRushUI (upval)
        local v1 = tonumber((TextBox.Text:gsub("[^%d]", "")))

        if v1 then
            u156 = math.clamp(math.floor(v1), 0, (desk()))
            TextBox.Text = ""
            TextBox.PlaceholderText = RobRushUI.number(u156)
        end
    end)

    u163.Activated:Connect(function() -- Line: 132; upvalues: TextBox (val), u156 (ref), LS_Home (upval)
        local v1 = tonumber((TextBox.Text:gsub("[^%d]", ""))) or u156

        if v1 > 0 then
            LS_Home:FireServer("desk_take", v1)
        end
    end)

    u72.Activated:Connect(function() -- Line: 136; upvalues: desk (val), LS_Home (upval)
        local v1
        _, _, v1 = desk()

        LS_Home:FireServer("desk_start", not v1)
    end)

    function u9.onLayout(a1, a2)
        -- Line: 137
        -- upvalues: StationLayout (upval), u30 (val), u35 (val), u44 (val), u53 (val), u65 (val), u72 (val), u84 (val)
        -- upvalues: u93 (val), u102 (val), u109 (val), u116 (val), u125 (val), u132 (val), u139 (val), TextBox (val)
        -- upvalues: u163 (val), u180 (val), u189 (val), u9 (val)
        StationLayout.box(u30, 0, 0, a1, 96)
        StationLayout.box(u35, 12, 23, 46, 46)
        StationLayout.box(u44, 72, 9, a1 - 84, 20)
        StationLayout.box(u53, 72, 32, a1 - 84, 32)
        StationLayout.box(u65, 72, 68, a1 - 84, 18)
        StationLayout.box(u72, 0, 106, a1, 46)
        StationLayout.box(u84, 0, 166, a1, 82)
        StationLayout.box(u93, 12, 8, a1 - 24, 20)
        StationLayout.box(u102, 12, 33, a1 - 24, 36)
        StationLayout.box(u109, 0, 258, a1, 46)
        StationLayout.box(u116, 0, 106, a1, 100)
        StationLayout.box(u125, 12, 8, a1 - 24, 22)
        StationLayout.box(u132, 12, 39, 46, 46)
        StationLayout.box(u139, a1 - 58, 39, 46, 46)
        StationLayout.box(TextBox, 66, 39, a1 - 132, 46)
        StationLayout.box(u163, 0, 216, a1, 46)
        StationLayout.box(u180, 2, 268, a1 - 4, 30)
        StationLayout.box(u189, 16, 0, a2 - 32, 42)

        u9.body.CanvasSize = UDim2.fromOffset(0, 310)
    end

    function u11()
        -- Line: 147
        -- upvalues: desk (val), u10 (ref), StationLayout (upval), u17 (val), u23 (val), u72 (val), u84 (val)
        -- upvalues: u109 (val), u116 (val), u163 (val), u180 (val), u44 (val), LocalPlayer (upval), u53 (val)
        -- upvalues: RobRushUI (upval), u65 (val), LS_HomeData (upval), u102 (val), u189 (val), Loot (upval)
        local v1, v2, v3, v4 = desk()
        local v5 = u10 == "laundry"

        StationLayout.select(u17, not v5)
        StationLayout.select(u23, v5)

        for i, j in {u72, u84, u109} do
            j.Visible = v5
        end

        for k, n in {u116, u163, u180} do
            n.Visible = not v5
        end

        u44.Text = if not (0 < (LocalPlayer:GetAttribute("RRDirtyCash") or 0)) then
            "Cash to clean"
        else
            "Cash to clean · Deposit"
        u53.Text = "$" .. RobRushUI.number(v1)
        local TIERS = LS_HomeData.TIERS
        local v6 = #LS_HomeData.TIERS
        local desk_2 = TIERS[(math.clamp(LocalPlayer:GetAttribute("LSTier") or 1, 1, v6))].desk
        u65.Text = "Capacity  " .. "$" .. RobRushUI.number(desk_2)
        u102.Text = "$" .. RobRushUI.number(v2)
        local v7 = LocalPlayer:GetAttribute("RRCash") or 0
        u189.Text = "Bank account   " .. "$" .. RobRushUI.number(v7)
        u72.Text = "Start cleaning"

        if v3 then
            v5 = math.ceil(v1 / v4)
            u72.Text = string.format("Stop cleaning   %02d:%02d:%02d", v5 // 3600, v5 // 60 % 60, v5 % 60)
        end

        v7 = Loot.CASH_STACK * 4
        u180.Text = "Inventory limit   " .. "$" .. RobRushUI.number(v7)
    end

    u9.refresh = u11
    u113.desk = u9

    watch(
        "desk",
        {"LSDesk", "RRWashMul", "LSMods", "LSTier", "RRCash", "RRDirtyCash"},
        u11
    )

    task.spawn(function() -- Line: 165; upvalues: ScreenGui (upval), u115 (upval), u11 (ref)
        while ScreenGui.Parent do
            task.wait(1)

            if u115 == "desk" then
                u11()
            end
        end
    end)
end

function u114.builder()
    -- Line: 167
    -- upvalues: StationLayout (val), ScreenGui (val), close (val), colors (val), RobRushUI (val), LocalPlayer (val)
    -- upvalues: notice (val), u76 (val), LS_HomeData (val), LS_Home (val), u113 (val), watch (val)
    local u9 = StationLayout.new(ScreenGui, "LandPlot", "Land Plot", "plan", 640, 706, close)
    local u21 = StationLayout.label(u9.footer, "Details", "", 14, colors.muted, RobRushUI.fonts.A)
    u21.RichText = true
    u21.TextWrapped = true
    u21.Text = "Plot owner   " .. LocalPlayer.DisplayName
    u9.footerHeight = 70
    u9.shortFooterHeight = 52
    local u30 = 0

    function u9.message(a1) -- Line: 174; upvalues: u21 (val), u30 (ref)
        u21.Text = tostring(a1)
        u30 = os.clock() + 3
    end

    local u32 = 0
    local u33 = nil
    local u34 = nil

    function u9.shortfall(a1) -- Line: 178; upvalues: u33 (ref), u9 (val), RobRushUI (upval)
        u33 = nil
        u9.message("<font color=\"#FFB29D\">Not enough money. You need " .. ("$" .. RobRushUI.number(a1)) .. " more.</font>")
    end

    local function confirm(a1, a2, a3, a4)
        -- Line: 182
        -- upvalues: LocalPlayer (upval), u9 (val), u33 (ref), u34 (ref), u32 (ref), notice (upval)
        local v1 = a2
            - ((LocalPlayer:GetAttribute("RRDirtyCash") or 0) + (LocalPlayer:GetAttribute("RRCash") or 0))

        if v1 > 0 then
            u9.shortfall(v1)
            return
        end

        if u33 == a1 and u34 == a2 and os.clock() - u32 < 3 then
            u33 = nil
            a4()

            return
        end

        local v2 = os.clock()
        u33 = a1
        u34 = a2
        u32 = v2

        notice(a3 .. "? Select again")
    end

    ;(u9.root:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 194; upvalues: u9 (val), u33 (ref)
        if not u9.root.Visible then
            u33 = nil
        end
    end)

    local u46 = {
        ImageCarsNodes = "garage",
        ImageFurnitureNodes = "crate",
        ImageDefenceNodes = "fence",
        ImageDocumentsNodes = "plan",
        ImageGadjetsNodes = "workshop",
        Icon_MoneyAdd = "counter",
    }
    local u47 = {}

    local function draw(a1)
        -- Line: 199
        -- upvalues: u9 (val), u47 (ref), StationLayout (upval), colors (upval), u21 (val), u46 (val), u76 (upval)
        -- upvalues: RobRushUI (upval), u30 (ref)
        local inspect, muted, v1, v2, v3, v4, v5, v6

        if a1 < 1 then
            return
        end

        u9.body:ClearAllChildren()

        local v7 = math.clamp(math.floor((a1 + 8) / 141), 1, 4)
        local v8 = (a1 - (v7 - 1) * 8) / v7
        local v9 = 0
        local v10 = nil
        local v11 = nil

        for i, j in u47, v10, v11 do
            if j.title then
                v6 = StationLayout.label(u9.body, "Section", j.title, 16, colors.text)
                StationLayout.box(v6, 0, v9, a1, 29)

                v9 = v9 + 34
            end

            v1 = nil
            v2 = nil

            for k, n in j, v1, v2 do
                if type(k) == "number" then
                    v3 = StationLayout.button(
                        u9.body,
                        "Structure",
                        "",
                        function() -- Line: 212; upvalues: n (val), u21 (upval)
                            if n.tip then
                                u21.Text = n.tip
                            end

                            if n.click then
                                n.click()
                            end
                        end
                    )
                    v4 = k - 1

                    StationLayout.box(v3, v4 % v7 * (v8 + 8), v9 + math.floor(v4 / v7) * 122, v8, 114)

                    muted = if n.state ~= "locked" then colors.text else colors.muted
                    v5 = nil

                    if n.art or u46[n.icon] then
                        v5 = u76.icon(v3, n.art or u46[n.icon])
                    elseif n.icon and RobRushUI.atlas.sprites[n.icon] then
                        v5 = RobRushUI.image(
                            n.icon,
                            {ScaleType = Enum.ScaleType.Fit},
                            v3,
                            0
                        )
                    end

                    if v5 then
                        StationLayout.box(v5, 8, 4, v8 - 16, 45)

                        v5.ImageTransparency = if n.state ~= "locked" then
                            if n.state ~= "empty" then 0 else 0.28
                        else
                            0.53
                    end

                    v5 = StationLayout.label(v3, "Name", n.label or "", 15, muted)
                    v5.TextWrapped = true

                    StationLayout.box(v5, 8, 50, v8 - 16, 36)

                    v5 = StationLayout.label(v3, "State", n.sub or "", 13, if n.state ~= "next" then colors.muted else colors.active)
                    StationLayout.box(v5, 8, 89, v8 - 16, 20)

                    function inspect() -- Line: 231; upvalues: u30 (upval), u21 (upval), n (val)
                        local v1 = os.clock()

                        if u30 < v1 then
                            v1 = u21
                            local tip = n.tip or n.label
                            v1.Text = tip
                        end
                    end

                    v3.MouseEnter:Connect(inspect)
                    v3.SelectionGained:Connect(inspect)
                end
            end

            v9 = v9 + (math.ceil(#j / v7) * 122 + 5)
        end

        u9.body.CanvasSize = UDim2.fromOffset(0, v9)
    end

    function u9.onLayout(a1, a2, a3) -- Line: 238; upvalues: StationLayout (upval), u21 (val), u9 (val), draw (val)
        StationLayout.box(u21, 12, 2, a2 - 24, a3 - 4)

        if a1 ~= u9.lastWidth then
            u9.lastWidth = a1
            draw(a1)
        end
    end

    local function refresh()
        -- Line: 242
        -- upvalues: u47 (ref), LocalPlayer (upval), LS_HomeData (upval), RobRushUI (upval), confirm (val)
        -- upvalues: LS_Home (upval), notice (upval), draw (val), u9 (val)
        local Attribute_2, Attribute_3, CONTAINERS, STRUCTURE_ORDER, TIERS_2, WALL_ORDER, desc, desc_2, desc_3,
            desc_4, desc_5, desc_6, desc_7, desk, name, name3, name_2, name_3, name_4, name_5, name_6, name_7, name_8,
            planLocked, plan_3, plan_4, price, price_2, price_3, price_4, price_5, price_6, price_7, price_8, price_9,
            row, slots, slots_2, storeAll, title, u1, u1268, unlockTip, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11,
            v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25
        local dispatch = 0

        while true do
            if dispatch < 68 then
                if dispatch < 6 then
                    if dispatch < 3 then
                        u47 = {}
                        u1 = nil

                        function title(a1) -- Line: 245; upvalues: u1 (ref)
                            u1 = a1
                        end

                        function row(a1) -- Line: 246; upvalues: u1 (ref), u47 (upval)
                            a1.title = u1
                            u1 = nil

                            table.insert(u47, a1)
                        end

                        u1 = "Basic Structures"
                        v23 = #LS_HomeData.TIERS
                        v20 = math.clamp(LocalPlayer:GetAttribute("LSTier") or 1, 1, v23)
                        v22 = {}
                        local dispatchExit = nil

                        for i12 in string.gmatch((LocalPlayer:GetAttribute("LSPlans")) or "", "[^,]+") do
                            local dispatch2 = 1

                            while true do
                                v22[i12] = true
                                break
                            end

                            if dispatchExit then
                                break
                            end
                        end

                        dispatch = 3
                    else
                        Attribute_2 = LocalPlayer:GetAttribute("LSUnlocks")
                        u1268 = {}
                        local dispatchExit2 = nil

                        for i13 in string.gmatch(Attribute_2 or "", "[^,]+") do
                            local dispatch3 = 4

                            while true do
                                u1268[i13] = true
                                break
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 6
                    end
                elseif dispatch < 52 then
                    function planLocked(a1) -- Line: 255; upvalues: LS_HomeData (upval), u1268 (val)
                        local v1, v2 = LS_HomeData.find("home:" .. a1)
                        local v3 = false

                        if v1 ~= nil then
                            v3 = not v2 and not u1268["home:" .. a1]
                        end

                        return v3
                    end

                    function unlockTip(a1, a2) -- Line: 259; upvalues: LS_HomeData (upval), RobRushUI (upval)
                        local v1 = LS_HomeData.unlockCost("home:" .. a1)
                        return "\nUnlock it in Shipments on your laptop first ("
                            .. ("$" .. RobRushUI.number(v1))
                                .. "), then build it here for " .. ("$" .. RobRushUI.number(a2)) .. "."
                    end

                    v24 = {}
                    TIERS_2 = LS_HomeData.TIERS
                    v1 = nil
                    v2 = nil
                    local dispatchExit3 = nil

                    for i14, i15 in TIERS_2, v1, v2 do
                        local plan, plan_2
                        local dispatch4 = 7

                        while true do
                            if dispatch4 < 29 then
                                if dispatch4 < 18 then
                                    if dispatch4 < 12 then
                                        if dispatch4 < 9 then
                                            if dispatch4 < 8 then
                                                plan = i15.plan
                                                dispatch4 = if not plan then 9 else 8
                                            else
                                                plan = LS_HomeData.HOME_ITEMS[i15.plan]
                                                dispatch4 = 9
                                            end
                                        elseif dispatch4 < 10 then
                                            v6 = {icon = "ImageDefenceNodes"}
                                            dispatch4 = if i14 ~= 1 then 11 else 10
                                        else
                                            v7 = if dispatch4 < 11 then "trailer" else "plan"
                                            dispatch4 = 12
                                        end
                                    elseif dispatch4 < 15 then
                                        if dispatch4 < 13 then
                                            v6.art = v7
                                            v6.label = i15.name
                                            storeAll = i15.storeAll
                                            dispatch4 = if storeAll then 14 else 13
                                        elseif dispatch4 < 14 then
                                            storeAll = i15.store
                                            dispatch4 = 14
                                        else
                                            desk = i15.desk
                                            v11 = "$" .. RobRushUI.number(desk)
                                            slots_2 = i15.slots
                                            dispatch4 = if i15.slots ~= 1 then 16 else 15
                                        end
                                    elseif dispatch4 < 16 then
                                        v14 = " module slot"
                                        dispatch4 = 17
                                    elseif dispatch4 < 17 then
                                        v14 = " module slots"
                                        dispatch4 = 17
                                    else
                                        v7 = "Storage "
                                            .. storeAll
                                                .. " cells, cleaning desk up to "
                                                    .. v11 .. ", " .. slots_2 .. v14
                                        dispatch4 = if not (i14 <= v20) then 22 else 18
                                    end
                                elseif dispatch4 < 23 then
                                    if dispatch4 < 20 then
                                        if dispatch4 < 19 then
                                            v6.state = "built"
                                            dispatch4 = if i14 ~= v20 then 20 else 19
                                        else
                                            v8 = "YOUR HOME"
                                            dispatch4 = 21
                                        end
                                    elseif dispatch4 < 21 then
                                        v8 = "BUILT"
                                        dispatch4 = 21
                                    elseif dispatch4 < 22 then
                                        v6.sub = v8
                                        v6.tip = "<font color=\"#C5FB31\">"
                                            .. i15.name .. "</font>\n" .. i15.desc .. "\n" .. v7
                                        dispatch4 = 50
                                    else
                                        dispatch4 = if i14 ~= v20 + 1 then 33 else 23
                                    end
                                elseif dispatch4 < 26 then
                                    if dispatch4 < 24 then
                                        dispatch4 = if not i15.plan then 33 else 24
                                    elseif dispatch4 < 25 then
                                        dispatch4 = if v22[i15.plan] then 33 else 25
                                    else
                                        plan_3 = i15.plan
                                        v10, v11 = LS_HomeData.find("home:" .. plan_3)
                                        v8 = false
                                        dispatch4 = if v10 == nil then 28 else 26
                                    end
                                elseif dispatch4 < 27 then
                                    v8 = not v11
                                    dispatch4 = if not v8 then 28 else 27
                                elseif dispatch4 < 28 then
                                    v8 = not u1268["home:" .. plan_3]
                                    dispatch4 = 28
                                else
                                    dispatch4 = if not v8 then 33 else 29
                                end
                            elseif dispatch4 < 40 then
                                if dispatch4 < 34 then
                                    if dispatch4 < 31 then
                                        if dispatch4 < 30 then
                                            v6.state = "locked"
                                            v6.sub = "UNLOCK FIRST"
                                            v9 = "<font color=\"#9A9894\">"
                                            name_7 = i15.name
                                            v11 = "</font>\n"
                                            desc_6 = i15.desc
                                            v13 = "\n"
                                            v14 = v7
                                            plan_4 = i15.plan
                                            dispatch4 = if not plan then 31 else 30
                                        else
                                            price_7 = plan.price
                                            dispatch4 = if price_7 then 32 else 31
                                        end
                                    elseif dispatch4 < 32 then
                                        price_7 = 0
                                        dispatch4 = 32
                                    elseif dispatch4 < 33 then
                                        v19 = LS_HomeData.unlockCost("home:" .. plan_4)
                                        v6.tip = v9
                                            .. name_7
                                                .. v11
                                                    .. desc_6
                                                        .. v13
                                                            .. v14
                                                                .. "\nUnlock it in Shipments on your laptop first ("
                                                                    .. ("$" .. RobRushUI.number(v19))
                                                                        .. "), then build it here for "
                                                                            .. ("$"
                                                                                .. RobRushUI.number(price_7))
                                                                                .. "."
                                        dispatch4 = 50
                                    else
                                        dispatch4 = if i14 ~= v20 + 1 then 49 else 34
                                    end
                                elseif dispatch4 < 37 then
                                    if dispatch4 < 35 then
                                        plan_2 = i15.plan
                                        dispatch4 = if not plan_2 then 36 else 35
                                    elseif dispatch4 < 36 then
                                        plan_2 = v22[i15.plan]
                                        dispatch4 = 36
                                    else
                                        v6.state = "next"
                                        dispatch4 = if not plan_2 then 38 else 37
                                    end
                                elseif dispatch4 < 38 then
                                    v9 = "PLAN READY"
                                    dispatch4 = 42
                                elseif dispatch4 < 39 then
                                    dispatch4 = if not plan then 40 else 39
                                else
                                    price_8 = plan.price
                                    dispatch4 = if price_8 then 41 else 40
                                end
                            elseif dispatch4 < 45 then
                                if dispatch4 < 42 then
                                    if dispatch4 < 41 then
                                        price_8 = 0
                                        dispatch4 = 41
                                    else
                                        v9 = "$" .. RobRushUI.number(price_8)
                                        dispatch4 = 42
                                    end
                                elseif dispatch4 < 43 then
                                    v6.sub = v9
                                    v10 = "<font color=\"#C5FB31\">"
                                    name_8 = i15.name
                                    v12 = "</font>\n"
                                    desc_7 = i15.desc
                                    v14 = "\n"
                                    v15 = v7
                                    v16 = "\n"
                                    dispatch4 = if not plan_2 then 44 else 43
                                elseif dispatch4 < 44 then
                                    v17 = "You have the House Plan: click to build."
                                    dispatch4 = 48
                                else
                                    v18 = "Click to buy the House Plan and build: "
                                    dispatch4 = if not plan then 46 else 45
                                end
                            elseif dispatch4 < 48 then
                                if dispatch4 < 46 then
                                    price_9 = plan.price
                                    dispatch4 = if price_9 then 47 else 46
                                elseif dispatch4 < 47 then
                                    price_9 = 0
                                    dispatch4 = 47
                                else
                                    v17 = v18 .. "$" .. RobRushUI.number(price_9)
                                    dispatch4 = 48
                                end
                            else
                                if dispatch4 < 49 then
                                    v6.tip = v10
                                        .. name_8 .. v12 .. desc_7 .. v14 .. v15 .. v16 .. v17
                                    v6.click = ((function(plan_2, plan)
                                        -- upvalues: confirm (upval), i15 (val), RobRushUI (upval), LS_Home (upval)
                                        return function()
                                            -- Line: 277
                                            -- upvalues: confirm (upval), plan_2 (val), plan (val), i15 (val)
                                            -- upvalues: RobRushUI (upval), LS_Home (upval)
                                            local v1
                                            local v2 = confirm
                                            local price = if not plan_2 then plan.price else 0
                                            local name = i15.name

                                            if not plan_2 then
                                                local price_2 = plan and plan.price or 0
                                                v1 = " for " .. "$" .. RobRushUI.number(price_2)
                                            else
                                                v1 = " with your plan"
                                            end

                                            v2(
                                                "home",
                                                price,
                                                "Build the " .. name .. v1,
                                                function() -- Line: 278; upvalues: LS_Home (upval)
                                                    LS_Home:FireServer("build_home")
                                                end
                                            )
                                        end
                                    end)(plan_2, plan))
                                else
                                    if not (dispatch4 < 50) then
                                        table.insert(v24, v6)
                                        break
                                    end

                                    v6.state = "locked"
                                    v6.sub = "LOCKED"
                                    v6.tip = "<font color=\"#9A9894\">"
                                        .. i15.name
                                            .. "</font>\n"
                                                .. i15.desc
                                                    .. "\n"
                                                        .. v7
                                                            .. "\nBuild the "
                                                                .. LS_HomeData.TIERS[i14 - 1].name
                                                                    .. " first."
                                end

                                dispatch4 = 50
                            end
                        end

                        if dispatchExit3 then
                            break
                        end
                    end

                    dispatch = 52
                else
                    v24.title = u1
                    u1 = nil

                    table.insert(u47, v24)

                    u1 = "Cleaning speed boost"
                    slots = LS_HomeData.TIERS[v20].slots
                    v25 = LS_HomeData.modList(LocalPlayer:GetAttribute("LSMods"))
                    v1 = {}
                    local dispatchExit4 = nil

                    for i16 = 1, 6 do
                        local dispatch5 = 53

                        while true do
                            if dispatch5 < 60 then
                                if dispatch5 < 56 then
                                    if dispatch5 < 54 then
                                        v5 = v25[i16]
                                        dispatch5 = if not v5 then 64 else 54
                                    elseif dispatch5 < 55 then
                                        v6 = LS_HomeData.HOME_ITEMS[v5]
                                        v9 = {icon = "Icon_MoneyAdd", state = "built"}
                                        dispatch5 = if not v6 then 56 else 55
                                    else
                                        name = v6.name
                                        dispatch5 = if name then 57 else 56
                                    end
                                elseif dispatch5 < 58 then
                                    if dispatch5 < 57 then
                                        name = v5
                                        dispatch5 = 57
                                    else
                                        v9.label = name
                                        v9.sub = "+"
                                            .. (math.floor((LS_HomeData.MODULES[v5] or 0) * 100))
                                                .. "%"
                                        v11 = "<font color=\"#C5FB31\">"
                                        dispatch5 = if not v6 then 59 else 58
                                    end
                                elseif dispatch5 < 59 then
                                    name_2 = v6.name
                                    dispatch5 = if name_2 then 60 else 59
                                else
                                    name_2 = v5
                                    dispatch5 = 60
                                end
                            elseif not (dispatch5 < 63) then
                                if not (dispatch5 < 65) then
                                    if not (dispatch5 < 66) then
                                        table.insert(
                                            v1,
                                            {
                                                icon = "Icon_MoneyAdd",
                                                label = "Slot",
                                                sub = "BIGGER HOME",
                                                state = "locked",
                                                tip = "More slots come with a bigger home.",
                                            }
                                        )
                                        break
                                    end

                                    table.insert(
                                        v1,
                                        {
                                            icon = "Icon_MoneyAdd",
                                            label = "Empty slot",
                                            state = "empty",
                                            tip = "A free module slot. Buy Banknote Counters at the Black Market laptop.",
                                            click = function() -- Line: 300; upvalues: notice (upval)
                                                notice("Buy Banknote Counters at the Black Market laptop")
                                            end,
                                        }
                                    )
                                    break
                                end

                                if dispatch5 < 64 then
                                    v9.tip = v11 .. name_2 .. v13 .. desc
                                    table.insert(v1, v9)
                                    break
                                else
                                    dispatch5 = if not (i16 <= slots) then 66 else 65
                                end
                            elseif dispatch5 < 61 then
                                v13 = "</font>\n"
                                dispatch5 = if not v6 then 62 else 61
                            elseif dispatch5 < 62 then
                                desc = v6.desc
                                dispatch5 = if desc then 63 else 62
                            else
                                desc = ""
                                dispatch5 = 63
                            end
                        end

                        if dispatchExit4 then
                            break
                        end
                    end

                    if not dispatchExit4 then end

                    dispatch = 68
                end
            elseif dispatch < 85 then
                if dispatch < 78 then
                    v1.title = u1
                    u1 = nil

                    table.insert(u47, v1)

                    u1 = "Containers"
                    v1 = {}
                    CONTAINERS = LS_HomeData.CONTAINERS
                    v3 = nil
                    v4 = nil
                    local dispatchExit5 = nil

                    for i17, i18 in CONTAINERS, v3, v4 do
                        local dispatch6 = 69

                        while true do
                            if not (dispatch6 < 73) then
                                if not (dispatch6 < 75) then
                                    if not (dispatch6 < 76) then
                                        table.insert(
                                            v1,
                                            {
                                                icon = "ImageFurnitureNodes",
                                                sub = "LOCKED",
                                                state = "locked",
                                                label = name3,
                                                tip = i18.tip
                                                    .. " Comes with the "
                                                        .. LS_HomeData.TIERS[v25].name .. ".",
                                            }
                                        )
                                        break
                                    end

                                    table.insert(
                                        v1,
                                        {
                                            icon = "ImageFurnitureNodes",
                                            state = "built",
                                            label = name3,
                                            sub = (LS_HomeData.cellsOf(i18, v20)) .. " CELLS",
                                            tip = i18.tip,
                                        }
                                    )
                                    break
                                end

                                if dispatch6 < 74 then
                                    name3 = i18.name
                                    dispatch6 = 74
                                else
                                    dispatch6 = if not (v25 <= v20) then 76 else 75
                                end
                            elseif dispatch6 < 71 then
                                if dispatch6 < 70 then
                                    v25 = i18.tier or 1
                                    dispatch6 = if not (v20 >= 3) then 71 else 70
                                else
                                    name3 = i18.name3
                                    dispatch6 = if name3 then 74 else 71
                                end
                            elseif dispatch6 < 72 then
                                dispatch6 = if not (v20 >= 2) then 73 else 72
                            else
                                name3 = i18.name2
                                dispatch6 = if name3 then 74 else 73
                            end
                        end

                        if dispatchExit5 then
                            break
                        end
                    end

                    dispatch = 78
                else
                    v1.title = u1
                    u1 = nil

                    table.insert(u47, v1)

                    u1 = "Additional Structures"
                    v1 = string.split(LocalPlayer:GetAttribute("LSStructs") or "|", "|")
                    v2 = {}
                    local dispatchExit6 = nil

                    for i19 = 1, 2 do
                        local u262
                        local dispatch7 = 79

                        while true do
                            if not (dispatch7 < 81) then
                                if not (dispatch7 < 82) then
                                    if not (dispatch7 < 83) then
                                        table.insert(
                                            v2,
                                            {
                                                icon = "ImageDefenceNodes",
                                                label = "Empty slot",
                                                state = "empty",
                                                tip = "A free structure slot. Pick a Structure Plan below to build it here.",
                                                sub = "SLOT " .. i19,
                                            }
                                        )
                                        break
                                    end

                                    table.insert(
                                        v2,
                                        {
                                            state = "built",
                                            icon = u262.icon,
                                            label = u262.name,
                                            sub = "SLOT " .. i19,
                                            tip = "<font color=\"#C5FB31\">"
                                                .. u262.name
                                                    .. "</font>\n"
                                                        .. u262.desc
                                                            .. "\nClick twice to take it down (what is stored in it is kept).",
                                            click = (function(u262) -- upvalues: confirm (upval), i19 (val), LS_Home (upval)
                                                return function()
                                                    -- Line: 329
                                                    -- upvalues: confirm (upval), i19 (val), u262 (val), LS_Home (upval)
                                                    confirm(
                                                        "rm" .. i19,
                                                        0,
                                                        "Take down the " .. u262.name,
                                                        function()
                                                            -- Line: 329
                                                            -- upvalues: LS_Home (upval), i19 (upval)
                                                            LS_Home:FireServer("remove_struct", i19)
                                                        end
                                                    )
                                                end
                                            end)(u262),
                                        }
                                    )
                                    break
                                end

                                dispatch7 = if not u262 then 83 else 82
                            elseif dispatch7 < 80 then
                                v6 = v1[i19]
                                u262 = v6
                                dispatch7 = if not u262 then 81 else 80
                            else
                                u262 = LS_HomeData.STRUCTURES[v6]
                                dispatch7 = 81
                            end
                        end

                        if dispatchExit6 then
                            break
                        end
                    end

                    if not dispatchExit6 then end

                    dispatch = 85
                end
            elseif dispatch < 111 then
                v2.title = u1
                u1 = nil

                table.insert(u47, v2)

                v2 = {}
                STRUCTURE_ORDER = LS_HomeData.STRUCTURE_ORDER
                v4 = nil
                v5 = nil
                local dispatchExit7 = nil

                for i20, i21 in STRUCTURE_ORDER, v4, v5 do
                    local u598, u602
                    local dispatch8 = 86

                    while true do
                        if dispatch8 < 98 then
                            if dispatch8 < 92 then
                                if dispatch8 < 89 then
                                    if dispatch8 < 87 then
                                        u598 = LS_HomeData.STRUCTURES[i21]
                                        u602 = v22["plan_" .. i21]
                                        v10 = {icon = u598.icon, label = u598.name}
                                        dispatch8 = if v1[1] == i21 then 88 else 87
                                    elseif dispatch8 < 88 then
                                        dispatch8 = if v1[2] ~= i21 then 89 else 88
                                    else
                                        v10.state = "built"
                                        v10.sub = "BUILT"
                                        v10.tip = "<font color=\"#C5FB31\">"
                                            .. u598.name
                                                .. "</font>\n" .. u598.desc .. "\nStanding on your plot."
                                        dispatch8 = 109
                                    end
                                elseif dispatch8 < 90 then
                                    dispatch8 = if not (v20 < (u598.level or 0)) then 91 else 90
                                elseif dispatch8 < 91 then
                                    v10.state = "locked"
                                    v10.sub = "LOCKED"
                                    v10.tip = "<font color=\"#9A9894\">"
                                        .. u598.name
                                            .. "</font>\n"
                                                .. u598.desc
                                                    .. "\nComes with the "
                                                        .. LS_HomeData.TIERS[u598.level].name
                                                            .. "."
                                    dispatch8 = 109
                                else
                                    dispatch8 = if not v1[1] then 96 else 92
                                end
                            elseif dispatch8 < 95 then
                                dispatch8 = if dispatch8 < 93 then
                                    if v1[1] == "" then 96 else 93
                                else
                                    if dispatch8 < 94 then
                                        if not v1[2] then 96 else 94
                                    else
                                        if v1[2] == "" then 96 else 95
                            elseif dispatch8 < 96 then
                                v10.state = "locked"
                                v10.sub = "SLOTS FULL"
                                v10.tip = "Both structure slots are full. Take down a structure to free a slot."
                                dispatch8 = 109
                            elseif dispatch8 < 97 then
                                dispatch8 = if u602 then 102 else 97
                            else
                                v12 = "plan_" .. i21
                                v13, v14 = LS_HomeData.find("home:" .. v12)
                                v11 = false
                                dispatch8 = if v13 == nil then 100 else 98
                            end
                        elseif dispatch8 < 104 then
                            if dispatch8 < 101 then
                                if dispatch8 < 99 then
                                    v11 = not v14
                                    dispatch8 = if not v11 then 100 else 99
                                elseif dispatch8 < 100 then
                                    v11 = not u1268["home:" .. v12]
                                    dispatch8 = 100
                                else
                                    dispatch8 = if not v11 then 102 else 101
                                end
                            elseif dispatch8 < 102 then
                                v10.state = "locked"
                                v10.sub = "UNLOCK FIRST"
                                name_5 = u598.name
                                desc_4 = u598.desc
                                v17 = "plan_" .. i21
                                price_4 = u598.price
                                v21 = LS_HomeData.unlockCost("home:" .. v17)
                                v10.tip = "<font color=\"#9A9894\">"
                                    .. name_5
                                        .. "</font>\n"
                                            .. desc_4
                                                .. "\nUnlock it in Shipments on your laptop first ("
                                                    .. ("$" .. RobRushUI.number(v21))
                                                        .. "), then build it here for "
                                                            .. ("$" .. RobRushUI.number(price_4)) .. "."
                                dispatch8 = 109
                            elseif dispatch8 < 103 then
                                v10.state = "next"
                                dispatch8 = if not u602 then 104 else 103
                            else
                                v11 = "PLAN READY"
                                dispatch8 = 105
                            end
                        elseif dispatch8 < 107 then
                            if dispatch8 < 105 then
                                price_5 = u598.price
                                v11 = "$" .. RobRushUI.number(price_5)
                                dispatch8 = 105
                            elseif dispatch8 < 106 then
                                v10.sub = v11
                                name_6 = u598.name
                                desc_5 = u598.desc
                                dispatch8 = if not u602 then 107 else 106
                            else
                                v17 = "You have the plan: click to build it in a free slot."
                                dispatch8 = 108
                            end
                        elseif dispatch8 < 108 then
                            price_6 = u598.price
                            v17 = "Click to build it in a free slot: "
                                .. "$" .. RobRushUI.number(price_6)
                            dispatch8 = 108
                        else
                            if not (dispatch8 < 109) then
                                table.insert(v2, v10)
                                break
                            end

                            v10.tip = "<font color=\"#C5FB31\">Structure Plan ["
                                .. name_6 .. "]</font>\n" .. desc_5 .. "\n" .. v17
                            v10.click = ((function(u602, u598)
                                -- upvalues: confirm (upval), i21 (val), RobRushUI (upval), LS_Home (upval)
                                return function()
                                    -- Line: 356
                                    -- upvalues: confirm (upval), i21 (val), u602 (val), u598 (val), RobRushUI (upval)
                                    -- upvalues: LS_Home (upval)
                                    local v1
                                    local v2 = confirm
                                    local price = if not u602 then u598.price else 0
                                    local name = u598.name

                                    if not u602 then
                                        local price_2 = u598.price
                                        v1 = " for " .. "$" .. RobRushUI.number(price_2)
                                    else
                                        v1 = " with your plan"
                                    end

                                    local v3 = "Build the " .. name .. v1
                                    v2(
                                        "b" .. i21,
                                        price,
                                        v3,
                                        function() -- Line: 357; upvalues: LS_Home (upval), i21 (upval)
                                            LS_Home:FireServer("build_struct", i21)
                                        end
                                    )
                                end
                            end)(u602, u598))
                            dispatch8 = 109
                        end
                    end

                    if dispatchExit7 then
                        break
                    end
                end

                dispatch = 111
            else
                if not (dispatch < 134) then
                    v1.title = u1
                    u1 = nil

                    table.insert(u47, v1)
                    draw(u9.contentWidth)

                    return
                end

                v2.title = u1
                u1 = nil

                table.insert(u47, v2)

                u1 = "Compound Wall"
                Attribute_3 = LocalPlayer:GetAttribute("LSWall")
                v1 = {}
                WALL_ORDER = LS_HomeData.WALL_ORDER
                v4 = nil
                v5 = nil
                local dispatchExit8 = nil

                for i22, i23 in WALL_ORDER, v4, v5 do
                    local u362, u367
                    local dispatch9 = 112

                    while true do
                        if dispatch9 < 122 then
                            if dispatch9 < 117 then
                                if dispatch9 < 114 then
                                    if dispatch9 < 113 then
                                        u362 = LS_HomeData.WALLS[i23]
                                        u367 = v22["plan_" .. i23]
                                        v9 = {icon = "ImageDefenceNodes", label = u362.name}
                                        dispatch9 = if Attribute_3 ~= i23 then 114 else 113
                                    else
                                        v9.state = "built"
                                        v9.sub = "BUILT"
                                        v9.tip = "<font color=\"#C5FB31\">"
                                            .. u362.name .. "</font>\n" .. u362.desc
                                        dispatch9 = 132
                                    end
                                elseif dispatch9 < 115 then
                                    dispatch9 = if not (v20 < (u362.level or 0)) then 116 else 115
                                elseif dispatch9 < 116 then
                                    v9.state = "locked"
                                    v9.sub = "LOCKED"
                                    v9.tip = "<font color=\"#9A9894\">"
                                        .. u362.name
                                            .. "</font>\n"
                                                .. u362.desc
                                                    .. "\nComes with the "
                                                        .. LS_HomeData.TIERS[u362.level].name
                                                            .. "."
                                    dispatch9 = 132
                                else
                                    dispatch9 = if u367 then 122 else 117
                                end
                            elseif dispatch9 < 119 then
                                if dispatch9 < 118 then
                                    v11 = "plan_" .. i23
                                    v12, v13 = LS_HomeData.find("home:" .. v11)
                                    v10 = false
                                    dispatch9 = if v12 == nil then 120 else 118
                                else
                                    v10 = not v13
                                    dispatch9 = if not v10 then 120 else 119
                                end
                            elseif dispatch9 < 120 then
                                v10 = not u1268["home:" .. v11]
                                dispatch9 = 120
                            elseif dispatch9 < 121 then
                                dispatch9 = if not v10 then 122 else 121
                            else
                                v9.state = "locked"
                                v9.sub = "UNLOCK FIRST"
                                name_3 = u362.name
                                desc_2 = u362.desc
                                v16 = "plan_" .. i23
                                price = u362.price
                                v19 = LS_HomeData.unlockCost("home:" .. v16)
                                v9.tip = "<font color=\"#9A9894\">"
                                    .. name_3
                                        .. "</font>\n"
                                            .. desc_2
                                                .. "\nUnlock it in Shipments on your laptop first ("
                                                    .. ("$" .. RobRushUI.number(v19))
                                                        .. "), then build it here for "
                                                            .. ("$" .. RobRushUI.number(price)) .. "."
                                dispatch9 = 132
                            end
                        elseif dispatch9 < 127 then
                            if dispatch9 < 124 then
                                if dispatch9 < 123 then
                                    v9.state = "next"
                                    dispatch9 = if not u367 then 124 else 123
                                else
                                    v10 = "PLAN READY"
                                    dispatch9 = 125
                                end
                            elseif dispatch9 < 125 then
                                price_2 = u362.price
                                v10 = "$" .. RobRushUI.number(price_2)
                                dispatch9 = 125
                            elseif dispatch9 < 126 then
                                v9.sub = v10
                                v11 = "<font color=\"#C5FB31\">"
                                name_4 = u362.name
                                v13 = "</font>\n"
                                desc_3 = u362.desc
                                v15 = "\n"
                                dispatch9 = if not u367 then 127 else 126
                            else
                                v16 = "You have it: click to build."
                                dispatch9 = 128
                            end
                        elseif dispatch9 < 130 then
                            if dispatch9 < 128 then
                                price_3 = u362.price
                                v16 = "Click to build: " .. "$" .. RobRushUI.number(price_3)
                                dispatch9 = 128
                            elseif dispatch9 < 129 then
                                dispatch9 = if not Attribute_3 then 130 else 129
                            else
                                v17 = " It replaces your "
                                    .. LS_HomeData.WALLS[Attribute_3].name .. "."
                                dispatch9 = if v17 then 131 else 130
                            end
                        elseif dispatch9 < 131 then
                            v17 = ""
                            dispatch9 = 131
                        else
                            if not (dispatch9 < 132) then
                                table.insert(v1, v9)
                                break
                            end

                            v9.tip = v11 .. name_4 .. v13 .. desc_3 .. v15 .. v16 .. v17
                            v9.click = ((function(u367, u362)
                                -- upvalues: confirm (upval), i23 (val), RobRushUI (upval), LS_Home (upval)
                                return function()
                                    -- Line: 382
                                    -- upvalues: confirm (upval), i23 (val), u367 (val), u362 (val), RobRushUI (upval)
                                    -- upvalues: LS_Home (upval)
                                    local v1
                                    local v2 = confirm
                                    local price = if not u367 then u362.price else 0
                                    local name = u362.name

                                    if not u367 then
                                        local price_2 = u362.price
                                        v1 = " for " .. "$" .. RobRushUI.number(price_2)
                                    else
                                        v1 = ""
                                    end

                                    local v3 = "Build the " .. name .. v1
                                    v2(
                                        "w" .. i23,
                                        price,
                                        v3,
                                        function() -- Line: 383; upvalues: LS_Home (upval), i23 (upval)
                                            LS_Home:FireServer("build_wall", i23)
                                        end
                                    )
                                end
                            end)(u367, u362))
                            dispatch9 = 132
                        end
                    end

                    if dispatchExit8 then
                        break
                    end
                end

                dispatch = 134
            end
        end
    end

    u9.refresh = refresh
    u113.builder = u9

    watch(
        "builder",
        {"LSTier", "LSMods", "LSPlans", "LSStructs", "LSWall", "RRCash", "RRDirtyCash"},
        refresh
    )
end

function u114.collections()
    -- Line: 394
    -- upvalues: StationLayout (val), ScreenGui (val), close (val), LS_HomeData (val), colors (val), RobRushUI (val)
    -- upvalues: LocalPlayer (val), Loot (val), notice (val), LS_Home (val), u113 (val), watch (val)
    local footer_3, gold, label_2, v1, v2
    local u123 = StationLayout.new(ScreenGui, "Collections", "Collection Table", "jewels", 670, 720, close)
    local u125 = 0
    local u127 = nil
    local u129 = {}
    local u131 = nil
    local u120 = {}

    for i = 0, 3 do
        v1 = "Tier" .. i
        v2 = LS_HomeData.COLL_TIERS[i]
        u129[i] = (u123:tab(
            v1,
            v2,
            function() -- Line: 401; upvalues: u125 (ref), i (val), u127 (ref), u123 (val), u131 (ref)
                u125 = i
                u127 = nil
                u123.body.CanvasPosition = Vector2.zero

                u131()
            end
        ))
    end

    local v3 = {"Items worth", "Bonus", "Payout"}
    local v4 = nil
    local v5 = nil

    for j, k in v3, v4, v5 do
        v1 = StationLayout.label(u123.footer, "Caption" .. j, k, 12, colors.muted, RobRushUI.fonts.A)
        label_2 = StationLayout.label
        footer_3 = u123.footer
        gold = if j ~= 3 then colors.text else colors.gold
        v2 = label_2(footer_3, "Value" .. j, "", 16, gold)
        u120[j] = {v1, v2}
    end

    local function unlocked(a1) -- Line: 410; upvalues: LocalPlayer (upval), LS_HomeData (upval)
        local v1 = true

        if a1 ~= 0 then
            local v2 = {}

            for i in string.gmatch((LocalPlayer:GetAttribute("LSCollMods")) or "", "[^,]+") do
                v2[i] = true
            end

            v1 = v2[LS_HomeData.COLL_MODULES[a1]] == true
        end

        return v1
    end

    local function bagNow() -- Line: 411; upvalues: Loot (upval), LocalPlayer (upval)
        local v1
        local v2 = {}
        local v3, v4, v5 = Loot.decode(LocalPlayer:GetAttribute("RRInv"))

        for i = 1, v4 do
            v1 = v3[i]

            if v1 then
                v2[v1] = (v2[v1] or 0) + (v5[i] or 1)
            end
        end

        return v2
    end

    local function complete(a1, a2) -- Line: 417
        for i, j in a1.items do
            if (a2[j] or 0) < 1 then
                return false
            end
        end

        return true
    end

    local function worth(a1) -- Line: 421; upvalues: Loot (upval)
        local v1 = 0

        for i, j in a1.items do
            v1 = v1 + Loot.sellPrice(j)
        end

        return v1
    end

    local u65 = StationLayout.button(
        u123.footer,
        "Pack",
        "",
        function()
            -- Line: 426
            -- upvalues: u127 (ref), LocalPlayer (upval), LS_HomeData (upval), notice (upval), bagNow (val)
            -- upvalues: LS_Home (upval)
            local v1 = u127

            if not v1 then
                return
            end

            local tier = v1.tier
            local v2 = true

            if tier ~= 0 then
                local v3 = {}

                for i in string.gmatch((LocalPlayer:GetAttribute("LSCollMods")) or "", "[^,]+") do
                    v3[i] = true
                end

                v2 = v3[LS_HomeData.COLL_MODULES[tier]] == true
            end

            if not v2 then
                v2 = LS_HomeData.HOME_ITEMS[LS_HomeData.COLL_MODULES[v1.tier]]
                notice("Buy the " .. (v2 and v2.name or "Collection") .. " module at the Black Market laptop")

                return
            end

            local v4 = bagNow()

            for j, k in v1.items do
                if (v4[k] or 0) < 1 then
                    if true then
                        notice("The collection is not complete")
                        return
                    end

                    LS_Home:FireServer("coll_pack", v1.id)

                    return
                end
            end

            if false then
                notice("The collection is not complete")
                return
            end

            LS_Home:FireServer("coll_pack", v1.id)
        end
    )
    u123.footerHeight = 104
    u123.shortFooterHeight = 94

    local function draw(a1)
        -- Line: 436
        -- upvalues: u123 (val), bagNow (val), u125 (ref), LocalPlayer (upval), LS_HomeData (upval), u129 (val)
        -- upvalues: StationLayout (upval), colors (upval), u127 (ref), u131 (ref), RobRushUI (upval), Loot (upval)
        -- upvalues: u120 (val), u65 (val)
        local COLLECTIONS, UIStroke, active, active_2, active_3, body, header, items, items_2, items_3, items_4,
            items_5, label, label_2, label_3, label_4, label_5, name, name_2, name_3, select, select_2, sheet, text,
            v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23,
            v24, v25, v26
        local dispatch = 0

        while true do
            if dispatch < 92 then
                if dispatch < 28 then
                    if dispatch < 6 then
                        if dispatch < 2 then
                            if not (dispatch < 1) then
                                return
                            end

                            dispatch = if not (a1 < 1) then 2 else 1
                        elseif dispatch < 3 then
                            u123.body:ClearAllChildren()

                            v1 = bagNow()
                            v19 = u125
                            v10 = true
                            dispatch = if v19 == 0 then 9 else 3
                        else
                            v22 = {}
                            local dispatchExit = nil

                            for i36 in string.gmatch((LocalPlayer:GetAttribute("LSCollMods")) or "", "[^,]+") do
                                local dispatch2 = 4

                                while true do
                                    v22[i36] = true
                                    break
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            dispatch = 6
                        end
                    elseif dispatch < 8 then
                        if dispatch < 7 then
                            dispatch = if v22[LS_HomeData.COLL_MODULES[v19]] == true then 8 else 7
                        else
                            v10 = false
                            dispatch = 9
                        end
                    elseif dispatch < 9 then
                        v10 = true
                        dispatch = 9
                    elseif dispatch < 24 then
                        v19 = u129
                        v21 = nil
                        v22 = nil
                        local dispatchExit2 = nil

                        for i37, i38 in v19, v21, v22 do
                            local dispatch3 = 10

                            while true do
                                if dispatch3 < 15 then
                                    if dispatch3 < 12 then
                                        if dispatch3 < 11 then
                                            select_2 = StationLayout.select
                                            dispatch3 = if i37 == u125 then 12 else 11
                                        else
                                            v2 = false
                                            dispatch3 = 13
                                        end
                                    elseif dispatch3 < 13 then
                                        v2 = true
                                        dispatch3 = 13
                                    elseif dispatch3 < 14 then
                                        select_2(i38, v2)

                                        if i37 == u125 then
                                            break
                                        else
                                            dispatch3 = 14
                                        end
                                    else
                                        v25 = true
                                        dispatch3 = if i37 == 0 then 21 else 15
                                    end
                                elseif dispatch3 < 20 then
                                    if dispatch3 < 18 then
                                        v2 = {}
                                        local dispatchExit3 = nil

                                        for i39 in string.gmatch((LocalPlayer:GetAttribute("LSCollMods")) or "", "[^,]+") do
                                            local dispatch4 = 16

                                            while true do
                                                v2[i39] = true
                                                break
                                            end

                                            if dispatchExit3 then
                                                break
                                            end
                                        end

                                        dispatch3 = 18
                                    elseif dispatch3 < 19 then
                                        dispatch3 = if v2[LS_HomeData.COLL_MODULES[i37]] == true then
                                            20
                                        else
                                            19
                                    else
                                        v25 = false
                                        dispatch3 = 21
                                    end
                                elseif dispatch3 < 21 then
                                    v25 = true
                                    dispatch3 = 21
                                else
                                    if not (dispatch3 < 22) then
                                        i38.TextColor3 = colors.muted
                                        break
                                    end

                                    if v25 then
                                        break
                                    else
                                        dispatch3 = 22
                                    end
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 24
                    else
                        v19 = {}
                        COLLECTIONS = LS_HomeData.COLLECTIONS
                        v22 = nil
                        v23 = nil
                        local dispatchExit4 = nil

                        for i40, i41 in COLLECTIONS, v22, v23 do
                            local dispatch5 = 25

                            while true do
                                if not (dispatch5 < 26) then
                                    table.insert(v19, i41)
                                    break
                                end

                                if i41.tier ~= u125 then
                                    break
                                else
                                    dispatch5 = 26
                                end
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        dispatch = 28
                    end
                elseif dispatch < 41 then
                    if dispatch < 30 then
                        dispatch = if dispatch < 29 then
                            if not u127 then 30 else 29
                        else
                            if u127.tier == u125 then 39 else 30
                    elseif dispatch < 39 then
                        u127 = v19[1]
                        v21 = v19
                        v22 = nil
                        v23 = nil
                        local dispatchExit5 = nil

                        for i42, i43 in v21, v22, v23 do
                            local dispatch6 = 31

                            while true do
                                if not (dispatch6 < 36) then
                                    if not (dispatch6 < 37) then
                                        u127 = i43
                                        dispatchExit5 = 39
                                        break
                                    end

                                    if not v26 then
                                        break
                                    else
                                        dispatch6 = 37
                                    end
                                elseif dispatch6 < 35 then
                                    items = i43.items
                                    v3 = nil
                                    v4 = nil
                                    local dispatchExit6 = nil

                                    for i44, i45 in items, v3, v4 do
                                        local dispatch7 = 32

                                        while true do
                                            if not (dispatch7 < 33) then
                                                v26 = false
                                                dispatchExit6 = 36
                                                break
                                            end

                                            if not ((v1[i45] or 0) < 1) then
                                                break
                                            else
                                                dispatch7 = 33
                                            end
                                        end

                                        if dispatchExit6 then
                                            break
                                        end
                                    end

                                    dispatch6 = if dispatchExit6 == 36 then 36 else 35
                                else
                                    v26 = true
                                    dispatch6 = 36
                                end
                            end

                            if dispatchExit5 then
                                break
                            end
                        end

                        if not dispatchExit5 then end

                        dispatch = 39
                    elseif dispatch < 40 then
                        v21 = 0
                        dispatch = if v10 then 44 else 40
                    else
                        v22 = LS_HomeData.HOME_ITEMS[LS_HomeData.COLL_MODULES[u125]]
                        label = StationLayout.label
                        body = u123.body
                        v25 = "UnlockHint"
                        v2 = "Unlock with the "
                        dispatch = if not v22 then 42 else 41
                    end
                elseif dispatch < 43 then
                    if dispatch < 42 then
                        name = v22.name
                        dispatch = if name then 43 else 42
                    else
                        name = "Collection"
                        dispatch = 43
                    end
                elseif dispatch < 44 then
                    v23 = label(body, v25, v2 .. name .. " module from the laptop.", 14, colors.muted)
                    v23.TextWrapped = true

                    StationLayout.box(v23, 0, 0, a1, 42)

                    v21 = v21 + 49
                    dispatch = 44
                elseif dispatch < 91 then
                    v22 = v19
                    v23 = nil
                    v24 = nil
                    local dispatchExit7 = nil

                    for i46, i47 in v22, v23, v24 do
                        local dispatch8 = 45

                        while true do
                            if dispatch8 < 56 then
                                if dispatch8 < 52 then
                                    if dispatch8 < 50 then
                                        if dispatch8 < 49 then
                                            v2 = StationLayout.button(
                                                u123.body,
                                                i47.id,
                                                "",
                                                function()
                                                    -- Line: 455
                                                    -- upvalues: u127 (upval), i47 (val), u131 (upval)
                                                    u127 = i47
                                                    u131()
                                                end
                                            )
                                            items_4 = i47.items
                                            v6 = nil
                                            v7 = nil
                                            local dispatchExit8 = nil

                                            for i48, i49 in items_4, v6, v7 do
                                                local dispatch9 = 46

                                                while true do
                                                    if not (dispatch9 < 47) then
                                                        v4 = false
                                                        dispatchExit8 = 50
                                                        break
                                                    end

                                                    if not ((v1[i49] or 0) < 1) then
                                                        break
                                                    else
                                                        dispatch9 = 47
                                                    end
                                                end

                                                if dispatchExit8 then
                                                    break
                                                end
                                            end

                                            dispatch8 = if dispatchExit8 == 50 then 50 else 49
                                        else
                                            v4 = true
                                            dispatch8 = 50
                                        end
                                    elseif dispatch8 < 51 then
                                        v3 = v4 and v10
                                        dispatch8 = if u127 ~= i47 then 52 else 51
                                    else
                                        header = colors.header
                                        dispatch8 = 53
                                    end
                                elseif dispatch8 < 54 then
                                    if dispatch8 < 53 then
                                        header = colors.cell
                                        dispatch8 = 53
                                    else
                                        v2.BackgroundColor3 = header
                                        UIStroke = v2:FindFirstChildOfClass("UIStroke")
                                        dispatch8 = if u127 ~= i47 then 56 else 54
                                    end
                                elseif dispatch8 < 55 then
                                    dispatch8 = if not UIStroke then 56 else 55
                                else
                                    UIStroke.Color = colors.active
                                    UIStroke.Transparency = 0.12
                                    dispatch8 = 56
                                end
                            elseif dispatch8 < 60 then
                                if dispatch8 < 58 then
                                    if dispatch8 < 57 then
                                        label_2 = StationLayout.label
                                        name_2 = i47.name
                                        dispatch8 = if not v10 then 58 else 57
                                    else
                                        text = colors.text
                                        dispatch8 = 59
                                    end
                                elseif dispatch8 < 59 then
                                    text = colors.muted
                                    dispatch8 = 59
                                else
                                    v4 = label_2(v2, "Name", name_2, 16, text, RobRushUI.fonts.Bi)
                                    label_3 = StationLayout.label
                                    v9 = LS_HomeData.collectionValue(i47)
                                    v8 = "$" .. RobRushUI.number(v9)
                                    dispatch8 = if not v3 then 61 else 60
                                end
                            elseif not (dispatch8 < 62) then
                                if not (dispatch8 < 89) then
                                    v21 = v21 + (v6 + 8)
                                    break
                                end

                                v5 = label_3(v2, "Price", v8, 15, active)
                                v5.TextXAlignment = Enum.TextXAlignment.Right
                                v3 = math.min(110, (math.floor(a1 * 0.35)))

                                StationLayout.box(v4, 8, 4, a1 - v3 - 22, 28)
                                StationLayout.box(v5, a1 - v3 - 8, 4, v3, 28)

                                v5 = #i47.items
                                v4 = math.min(v5, (math.max(1, (math.floor((a1 - 12) / 81)))))
                                v3 = (a1 - 16 - (v4 - 1) * 5) / v4
                                v6 = math.ceil(v5 / v4) * 92 + 39 + 4

                                StationLayout.box(v2, 0, v21, a1, v6)

                                items_5 = i47.items
                                v8 = nil
                                v9 = nil
                                local dispatchExit9 = nil

                                for i50, i51 in items_5, v8, v9 do
                                    local dispatch10 = 63

                                    while true do
                                        if dispatch10 < 75 then
                                            if dispatch10 < 69 then
                                                if dispatch10 < 66 then
                                                    if dispatch10 < 64 then
                                                        v5 = i50 - 1
                                                        v11 = Loot.ITEMS[i51]
                                                        dispatch10 = if 0 < (v1[i51] or 0) then 65 else 64
                                                    else
                                                        v12 = not (dispatch10 < 65)
                                                        dispatch10 = 66
                                                    end
                                                elseif dispatch10 < 67 then
                                                    v13 = StationLayout.frame(v2, "Need_" .. i51, colors.panel)
                                                    StationLayout.box(v13, 8 + v5 % v4 * (v3 + 5), math.floor(v5 / v4) * 92 + 35, v3, 88)

                                                    dispatch10 = if not v11 then 74 else 67
                                                elseif dispatch10 < 68 then
                                                    dispatch10 = if not v11.rect then 74 else 68
                                                else
                                                    v5 = Instance.new("ImageLabel")
                                                    v5.Name = "Merchandise"
                                                    v5.BackgroundTransparency = 1
                                                    sheet = v11.sheet
                                                    dispatch10 = if sheet then 70 else 69
                                                end
                                            elseif dispatch10 < 72 then
                                                if dispatch10 < 70 then
                                                    sheet = Loot.ICONS
                                                    dispatch10 = 70
                                                elseif dispatch10 < 71 then
                                                    v5.Image = sheet
                                                    v5.ImageRectOffset = Vector2.new(v11.rect[1], v11.rect[2])
                                                    v5.ImageRectSize = Vector2.new(v11.rect[3], v11.rect[4])
                                                    v5.ScaleType = Enum.ScaleType.Fit
                                                    dispatch10 = if not v12 then 72 else 71
                                                else
                                                    v14 = 0
                                                    dispatch10 = 73
                                                end
                                            elseif dispatch10 < 73 then
                                                v14 = 0.23
                                                dispatch10 = 73
                                            elseif dispatch10 < 74 then
                                                v5.ImageTransparency = v14
                                                v5.Parent = v13

                                                StationLayout.box(v5, 4, 2, v3 - 8, 32)

                                                dispatch10 = 74
                                            else
                                                label_4 = StationLayout.label
                                                v15 = v13
                                                v16 = "Name"
                                                dispatch10 = if not v11 then 76 else 75
                                            end
                                        elseif dispatch10 < 81 then
                                            if dispatch10 < 78 then
                                                if dispatch10 < 76 then
                                                    name_3 = v11.name
                                                    dispatch10 = if name_3 then 77 else 76
                                                elseif dispatch10 < 77 then
                                                    name_3 = i51
                                                    dispatch10 = 77
                                                else
                                                    dispatch10 = if not v12 then 79 else 78
                                                end
                                            elseif dispatch10 < 79 then
                                                active_2 = colors.active
                                                dispatch10 = 80
                                            elseif dispatch10 < 80 then
                                                active_2 = colors.muted
                                                dispatch10 = 80
                                            else
                                                v14 = label_4(v15, v16, name_3, 12, active_2, RobRushUI.fonts.A)
                                                v14.TextXAlignment = Enum.TextXAlignment.Center
                                                v14.TextWrapped = true

                                                StationLayout.box(v14, 4, 36, v3 - 8, 30)

                                                label_5 = StationLayout.label
                                                dispatch10 = if not v12 then 82 else 81
                                            end
                                        elseif dispatch10 < 84 then
                                            if dispatch10 < 82 then
                                                v18 = "In bag"
                                                dispatch10 = 83
                                            elseif dispatch10 < 83 then
                                                v18 = "Missing"
                                                dispatch10 = 83
                                            else
                                                v20 = Loot.sellPrice(i51)
                                                v17 = v18 .. " · " .. "$" .. RobRushUI.number(v20)
                                                dispatch10 = if not v12 then 85 else 84
                                            end
                                        elseif not (dispatch10 < 86) then
                                            if not (dispatch10 < 87) then
                                                v14 = StationLayout.frame(v13, "InBag", colors.active)
                                                StationLayout.box(v14, 0, 86, v3, 2)
                                                break
                                            end

                                            v14 = label_5(v13, "ItemValue", v17, 11, active_3, RobRushUI.fonts.A)
                                            v14.TextXAlignment = Enum.TextXAlignment.Center

                                            StationLayout.box(v14, 2, 68, v3 - 4, 16)

                                            if not v12 then
                                                break
                                            else
                                                dispatch10 = 87
                                            end
                                        else
                                            active_3 = if dispatch10 < 85 then
                                                colors.active
                                            else
                                                colors.muted
                                            dispatch10 = 86
                                        end
                                    end

                                    if dispatchExit9 then
                                        break
                                    end
                                end

                                dispatch8 = 89
                            else
                                active = if dispatch8 < 61 then colors.active else colors.muted
                                dispatch8 = 62
                            end
                        end

                        if dispatchExit7 then
                            break
                        end
                    end

                    dispatch = 91
                else
                    u123.body.CanvasSize = UDim2.fromOffset(0, v21)
                    dispatch = if not u127 then 96 else 92
                end
            elseif dispatch < 109 then
                if dispatch < 99 then
                    if dispatch < 96 then
                        if dispatch < 95 then
                            v21 = 0
                            items_2 = u127.items
                            v24 = nil
                            v25 = nil
                            local dispatchExit10 = nil

                            for i52, i53 in items_2, v24, v25 do
                                local dispatch11 = 93

                                while true do
                                    v21 = v21 + Loot.sellPrice(i53)
                                    break
                                end

                                if dispatchExit10 then
                                    break
                                end
                            end

                            dispatch = 95
                        else
                            dispatch = 97
                        end
                    elseif dispatch < 97 then
                        v21 = 0
                        dispatch = 97
                    elseif dispatch < 98 then
                        dispatch = if not u127 then 99 else 98
                    else
                        v19 = LS_HomeData.collectionValue(u127)
                        dispatch = 100
                    end
                elseif dispatch < 103 then
                    if dispatch < 100 then
                        v19 = 0
                        dispatch = 100
                    else
                        v22 = {}
                        v23 = "$" .. RobRushUI.number(v21)
                        v25 = v19 - v21
                        v24 = "$" .. RobRushUI.number(v25)
                        v22[1] = v23
                        v22[2] = v24
                        v22[3] = "$" .. RobRushUI.number(v19)
                        v23 = u120
                        v24 = nil
                        v25 = nil
                        local dispatchExit11 = nil

                        for i54, i55 in v23, v24, v25 do
                            local dispatch12 = 101

                            while true do
                                i55[2].Text = v22[i54]
                                break
                            end

                            if dispatchExit11 then
                                break
                            end
                        end

                        dispatch = 103
                    end
                elseif dispatch < 104 then
                    v22 = u127
                    dispatch = if not v22 then 110 else 104
                elseif dispatch < 105 then
                    v22 = v10
                    dispatch = if not v22 then 110 else 105
                else
                    items_3 = u127.items
                    v25 = nil
                    v26 = nil
                    local dispatchExit12 = nil

                    for i56, i57 in items_3, v25, v26 do
                        local dispatch13 = 106

                        while true do
                            if not (dispatch13 < 107) then
                                v22 = false
                                dispatchExit12 = 110
                                break
                            end

                            if not ((v1[i57] or 0) < 1) then
                                break
                            else
                                dispatch13 = 107
                            end
                        end

                        if dispatchExit12 then
                            break
                        end
                    end

                    dispatch = if dispatchExit12 == 110 then 110 else 109
                end
            elseif dispatch < 114 then
                if dispatch < 111 then
                    if dispatch < 110 then
                        v22 = true
                        dispatch = 110
                    else
                        v23 = u65
                        dispatch = if v10 then 112 else 111
                    end
                elseif dispatch < 112 then
                    v24 = "Collection locked"
                    dispatch = 115
                elseif dispatch < 113 then
                    dispatch = if not v22 then 114 else 113
                else
                    v24 = "Pack collection"
                    dispatch = 115
                end
            elseif dispatch < 116 then
                if dispatch < 115 then
                    v24 = "Collection not complete"
                    dispatch = 115
                else
                    v23.Text = v24
                    select = StationLayout.select
                    v24 = u65
                    dispatch = if v22 == true then 117 else 116
                end
            else
                if dispatch < 117 then
                    v25 = false
                else
                    if not (dispatch < 118) then
                        select(v24, v25)
                        return
                    end

                    v25 = true
                end

                dispatch = 118
            end
        end
    end

    function u123.onLayout(a1, a2, a3)
        -- Line: 498
        -- upvalues: u120 (val), StationLayout (upval), u65 (val), u123 (val), draw (val)
        local v1
        local v2 = (a2 - 24) / 3

        for i, j in u120 do
            v1 = 12 + (i - 1) * v2
            StationLayout.box(j[1], v1, 3, v2 - 5, 16)
            StationLayout.box(j[2], v1, 20, v2 - 5, 22)
        end

        StationLayout.box(u65, 12, a3 - 49, a2 - 24, 44)

        if u123.lastWidth ~= a1 then
            u123.lastWidth = a1
            draw(a1)
        end
    end

    function u131() -- Line: 507; upvalues: draw (val), u123 (val)
        draw(u123.contentWidth)
    end

    u123.refresh = u131
    u113.collections = u123

    watch(
        "collections",
        {"RRInv", "LSCollMods"},
        u131
    )
end

local LS_Homes = workspace:WaitForChild("LS_Homes")
local u141 = {}

for i, j in LS_Homes:GetDescendants() do
    if j:IsA("ProximityPrompt") and string.sub(j.Name, 1, 2) == "LS" then
        u141[j] = true
    end
end

LS_Homes.DescendantAdded:Connect(function(a1) -- Line: 519; upvalues: u141 (val)
    if a1:IsA("ProximityPrompt") and string.sub(a1.Name, 1, 2) == "LS" then
        u141[a1] = true
    end
end)

LS_Homes.DescendantRemoving:Connect(function(a1) -- Line: 524; upvalues: u141 (val)
    u141[a1] = nil
end)

local function where(a1) -- Line: 525
    local Parent = a1.Parent

    if Parent and Parent:IsA("BasePart") then
        return Parent.Position
    end

    if Parent and Parent:IsA("Attachment") then
        return Parent.WorldPosition
    end

    return nil
end

local u169 = 0

RunService.Heartbeat:Connect(function(a1) -- Line: 532; upvalues: u169 (ref), LocalPlayer (val), u141 (val)
    u169 = u169 + a1

    if u169 < 0.08 then
        return
    end

    u169 = 0
    local Character = LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local CurrentCamera = workspace.CurrentCamera

    if HumanoidRootPart and CurrentCamera then
        local Parent, Parent_2, v1, v2
        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i in u141, v4, v5 do
            Parent = i.Parent

            if Parent then
                Parent_2 = i.Parent
                Parent = if not Parent_2 then
                    if not Parent_2 then
                        nil
                    else
                        if not Parent_2:IsA("Attachment") then nil else Parent_2.WorldPosition
                else
                    if not Parent_2:IsA("BasePart") then
                        if not Parent_2 then
                            nil
                        else
                            if not Parent_2:IsA("Attachment") then nil else Parent_2.WorldPosition
                    else
                        Parent_2.Position
            end

            if Parent
                and 0 < i.MaxActivationDistance
                and (Parent - HumanoidRootPart.Position).Magnitude <= i.MaxActivationDistance + 1 then
                v3[i] = Parent
            end
        end

        local v6 = nil
        v4 = nil
        v5 = 0
        local v7 = nil
        local v8 = nil

        for j, k in v3, v7, v8 do
            v5 = v5 + 1
            v1 = math.acos((math.clamp(CurrentCamera.CFrame.LookVector:Dot((k - CurrentCamera.CFrame.Position).Unit), -1, 1)))

            if not v4 or v1 < v4 then
                v6 = j
                v4 = v1
            end
        end

        v7 = nil
        v8 = nil

        for n in u141, v7, v8 do
            v2 = true

            if not (v5 <= 1) then
                v2 = true

                if v3[n] ~= nil then
                    v2 = n == v6
                end
            end

            if n.Enabled ~= v2 then
                n.Enabled = v2
            end
        end
    end
end)

LS_Home.OnClientEvent:Connect(function(a1, a2, a3)
    -- Line: 559
    -- upvalues: u113 (val), u114 (val), open (val), u115 (ref), notice (val)
    if a1 == "marketResult" and u113.laptop then
        u113.laptop.result(a2, a3)
        return
    end

    if a1 == "open" and u114[a2] then
        open(a2, a3)
        return
    end

    if a1 == "plotShortfall" and u115 == "builder" and type(a2) == "number" then
        u113.builder.shortfall(a2)
        return
    end

    if a1 == "notice" then
        notice(a2)
        return
    end

    if a1 == "packed" and u115 == "collections" then
        u113.collections.refresh()
    end
end)