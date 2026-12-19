-- Instance: Players.NebulaHub_041.PlayerScripts.InventoryClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.InventoryClient
-- Decompile time: 127.42 ms

local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
local v12 = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v13 = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local isSands = require(ReplicatedStorage:WaitForChild("RobRushPlace")).isSands

if isSands then
    isSands = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("SandsMenus"))
end

local LocalPlayer = v12.LocalPlayer
v12 = UserInputService.TouchEnabled

if v12 then
    if game.PlaceId == 134478737307892 then
        v12 = ReplicatedStorage:WaitForChild("LS_TouchInput")
    else
        v12 = false

        if game.PlaceId == 0 then
            v12 = game:GetService("RunService"):IsStudio()

            if v12 then
                v12 = false

                if workspace:GetAttribute("LSTouchRehearsal") == true then
                    v12 = ReplicatedStorage:WaitForChild("LS_TouchInput")
                end
            end
        end
    end
end

local u3009 = v12

if u3009 then
    u3009 = require(v12)
end

function v12() -- Line: 21; upvalues: u3009 (val)
    return u3009 and u3009.active()
end

local v14 = ReplicatedStorage:WaitForChild("RobRushCharacter")
local Menus = require(v14:WaitForChild("Menus"))
local Loot = require(v14:WaitForChild("Loot"))
local Roles = require(v14:WaitForChild("Roles"))
local RobRushUI = require(ReplicatedStorage:WaitForChild("RobRushUI"))
local Hud = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Hud"))
local Inventory = v14:WaitForChild("Inventory")
local White = RobRushUI.palette.White
local COLUMNS = Loot.COLUMNS

local function v15(a1) -- Line: 36; upvalues: RobRushUI (val)
    return (RobRushUI.number(a1)) .. "$"
end

local function itemIcon(a1, a2, a3, a4) -- Line: 41; upvalues: Loot (val), RobRushUI (val), White (val)
    local v1, v2
    local v3 = Loot.ITEMS[a2]

    Vector2.new(64, 64)

    if not v3.rect then
        v1 = RobRushUI.image(
            v3.fallback or "Equip_QuickSlot",
            {ImageTransparency = 0.25},
            nil
        )
        local TextLabel = Instance.new("TextLabel")
        TextLabel.BackgroundTransparency = 1
        TextLabel.AnchorPoint = Vector2.new(0.5, 1)
        TextLabel.Position = UDim2.new(0.5, 0, 1, 14)
        TextLabel.Size = UDim2.fromOffset(200, 12)
        TextLabel.FontFace = RobRushUI.fonts.A
        TextLabel.TextSize = 11
        TextLabel.TextColor3 = White
        TextLabel.Text = v3.name
        TextLabel.Parent = v1
        v2 = Vector2.new(96, 44)
    else
        v1 = Instance.new("ImageLabel")
        v1.BackgroundTransparency = 1
        local sheet = v3.sheet or Loot.ICONS
        v1.Image = sheet
        v1.ImageRectOffset = Vector2.new(v3.rect[1], v3.rect[2])
        v1.ImageRectSize = Vector2.new(v3.rect[3], v3.rect[4])
        v2 = (Vector2.new(v3.rect[3], v3.rect[4])) / (v3.ppu or 2)
    end

    v1.Name = "ItemIcon"
    v1.ScaleType = Enum.ScaleType.Fit
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Position = UDim2.fromScale(0.5, if not v3.rect then 0.42 else 0.5)

    if not a3 then
        local v4 = math.min(1, (a4 or 70) / (math.max(v2.X, v2.Y)))
        v1.Size = UDim2.fromOffset(v2.X * v4, v2.Y * v4)
    else
        v1.Size = UDim2.fromScale(if not v3.rect then 0.7 else 1, if not v3.rect then 0.7 else 1)
    end

    v1.Parent = a1

    return v1
end

local UseItem = (ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("UseItem")
local Frame = Instance.new("Frame")
Frame.Name = "ResourceNotifications"
Frame.BackgroundTransparency = 1
Frame.Size = UDim2.fromOffset(0, 0)
Frame.Position = UDim2.new(0.5, 0, 0.5, 96)
Frame.ZIndex = 4
Frame.Parent = Hud.root
local u3059 = {}

local function addRow(a1, a2, a3, a4) -- Line: 93; upvalues: RobRushUI (val), Frame (val), Loot (val), u3059 (val)
    local v1 = RobRushUI.build("ResourceNotification", Frame)
    v1:state(if a2 ~= "cash_1" then "resource" else "cash")
    v1:state(if not a4 then "plus" else "minus")
    v1:state("Item")
    v1:text("TextName", a1)

    local v2 = v1:gui(1536)
    v2.Size = UDim2.fromOffset(RobRushUI.textWidth(a1, 16) + 74, 32)
    v2 = a3 and Loot.RARITY_COLORS[a3]

    if v2 then
        v1:color("Rarity", v2, 1)
    end

    v2 = v1:node(1541)
    v1:show(v2, a2 ~= nil)
    v1:show("CopSalaryIcon", false)

    if a2 then
        local v3 = Loot.ITEMS[a2]
        local gui = v2.gui
        local rect = v3.rect or {0, 0, 0, 0}
        gui.Image = if not v3.rect then "" else v3.sheet or Loot.ICONS or ""
        gui.ImageRectOffset = Vector2.new(rect[1], rect[2])
        gui.ImageRectSize = Vector2.new(rect[3], rect[4])
        gui.ScaleType = Enum.ScaleType.Fit
        gui.ImageColor3 = Color3.new(1, 1, 1)
    end

    v2 = {ui = v1, t0 = os.clock(), y = #u3059 * 34}
    v1.root.Position = UDim2.new(0.5, -24, 0.5, v2.y)

    v1:alpha(v1.top, 0)
    table.insert(u3059, v2)

    while true do
        if not (#u3059 > 6) then
            break
        end

        table.remove(u3059, 1).ui:destroy()
    end
end

local u159 = RobRushUI.build("Currencies", Hud.root)
u159.root.ZIndex = 4

for i, j in {
    "KeyboardMouseTermImprisonment",
    "KeyboardMouseBattlePassCurrencyContainer",
    "KeyboardMouseHardValue",
    "KeyboardMouseClanCashCurrency",
    "KeyboardMousePoliceCurrency",
} do
    u159:show(j, false)
end

local u182 = u159:find("KeyboardMouseDirtyCash")
local u186 = u159:find("KeyboardMouseCleanCashContainer")
local u192 = u159:find("CleanCashCount", u182)
local u197 = u159:find("CleanCashCount", u186)

local function refreshCash()
    -- Line: 133
    -- upvalues: LocalPlayer (val), u159 (val), RobRushUI (val), u186 (val), u197 (val), u182 (val), u192 (val)
    local v1 = LocalPlayer:GetAttribute("RRDirtyCash") or 0
    local v2 = LocalPlayer:GetAttribute("RRCash") or 0
    local u12 = 504.3

    local function pill(a1, a2, a3, a4, a5) -- Line: 137; upvalues: u159 (upval), RobRushUI (upval), u12 (ref)
        u159:show(a1, a5)

        if not a5 then
            return
        end

        local v1 = RobRushUI.textWidth(a3, 18) + 20
        u159:rect(
            a1,
            {0, 1, 0, 1, u12, 0, v1, 37.1, 1, 1}
        )

        u159:rect(
            a2,
            {0, 1, 0, 1, v1 - 8, -18.5, v1 - 20, 21.1, 1, 0.5}
        )

        u159:text(a2, a4)

        u12 = u12 - (v1 + 12)
    end

    pill(u186, u197, (RobRushUI.number(v2)) .. "$", (RobRushUI.number(v2)) .. "<color=#FFCB3E>$</color>", true)

    local v3 = (RobRushUI.number(v1)) .. "$"
    local v4 = v1 > 0

    pill(u182, u192, (RobRushUI.number(v1)) .. "$", v3, v4)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRInventory"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 8
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Enabled = false

if isSands then
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
end

ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

if isSands then
    isSands.bindBackdrop(ScreenGui, 0.4)
end

local Frame_2 = Instance.new("Frame")
Frame_2.Name = "Canvas"
Frame_2.BackgroundTransparency = 1
Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
Frame_2.Position = UDim2.fromScale(0.5, 0.5)
Frame_2.Parent = ScreenGui
local UIScale = Instance.new("UIScale")
UIScale.Parent = Frame_2
local u240 = nil
local u3109 = nil
local u3119 = nil

local function fit() -- Line: 172; upvalues: u240 (ref), UIScale (val), Frame_2 (val)
    if u240 then
        u240()
        return
    end

    local ViewportSize = workspace.CurrentCamera.ViewportSize
    local v1 = math.max(0.5, ViewportSize.Y / 1080)
    UIScale.Scale = v1
    Frame_2.Size = UDim2.fromOffset(ViewportSize.X / v1, ViewportSize.Y / v1)
end

if not u240 then
    local v16 = workspace.CurrentCamera.ViewportSize
    local v17 = math.max(0.5, v16.Y / 1080)
    UIScale.Scale = v17
    Frame_2.Size = UDim2.fromOffset(v16.X / v17, v16.Y / v17)
else
    u240()
end

;(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(fit)

local u3129 = RobRushUI.build("InventoryDialog", Frame_2)
local u3139 = RobRushUI.build("BuyerDialog", Frame_2)
u3139.root.Visible = false

u3129:rect(
    "MainContainer",
    {0, 1, 0, 1, 18, 0, 456, 54, 0, 1}
)

u3129:rect(
    "AdditionalContainer",
    {0, 1, 0, 1, 492, 0, 274, 54, 0, 1}
)

u3129:show("TakeOnly", false)
u3129:show("ScrollBar", false)
u3129:alpha("Frame", 0)

local u330 = {"weapon_0", "weapon_1", "vest", "backpack", "belt", "pocket_0", "pocket_1", "pocket_2", "pocket_3"}
local u340 = {
    weapon_0 = 200,
    weapon_1 = 200,
    vest = 96,
    backpack = 96,
    belt = 70,
    pocket_0 = 52,
    pocket_1 = 52,
    pocket_2 = 52,
    pocket_3 = 52,
}
local u341 = {}
local u342 = {}
local u1061 = nil
local u3159 = -1

local function v18() -- Line: 201; upvalues: u1061 (ref), u3159 (ref)
    local v1 = true

    if u1061 == nil then
        v1 = os.clock() - u3159 < 0.3
    end

    return v1
end

local RR_Pad = require((game:GetService("ReplicatedStorage")):WaitForChild("RR_Pad"))
local u3174 = {}
local u3184 = 0
local u3194 = 0

local function itemActions(a1, a2, a3)
    -- Line: 211
    -- upvalues: u3174 (val), RR_Pad (val), ScreenGui (val), LocalPlayer (val), u3184 (ref), u3009 (val), u1061 (ref)
    -- upvalues: u3159 (ref)
    a1.MouseButton2Click:Connect(a2)

    u3174[a1] = a2
    a1.Destroying:Connect(function() -- Line: 214; upvalues: u3174 (upval), a1 (val)
        u3174[a1] = nil
    end)

    a1.Activated:Connect(function(a1)
        -- Line: 215
        -- upvalues: RR_Pad (upval), ScreenGui (upval), LocalPlayer (upval), u3184 (upval), a2 (val)
        if a1 and a1.KeyCode == Enum.KeyCode.ButtonA and RR_Pad.active() then
            if ScreenGui:GetAttribute("FenceOpen") and LocalPlayer:GetAttribute("RRTutorialSolo") then
                return
            end

            if os.clock() - u3184 < 0.3 then
                return
            end

            u3184 = os.clock()
            a2()
        end
    end)

    if u3009 then
        a1.Activated:Connect(function(a1)
            -- Line: 223
            -- upvalues: u3009 (upval), u1061 (upval), u3159 (upval), a3 (val), a2 (val)
            if a1 and a1.UserInputType == Enum.UserInputType.Touch then
                local v1 = u3009 and u3009.active()

                if v1 then
                    v1 = true

                    if u1061 == nil then
                        v1 = os.clock() - u3159 < 0.3
                    end

                    if not v1 then
                        if not a3 or a3() then
                            a2()
                        end
                    end
                end
            end
        end)
    end
end

local u3214 = nil
local u3224 = nil

local function touchHold(a1, a2) -- Line: 231; upvalues: u3214 (ref), u3224 (ref)
    if a1.UserInputType == Enum.UserInputType.Touch and not u3214 and not u3224 then
        u3224 = {
            input = a1,
            spec = a2,
            at = Vector2.new(a1.Position.X, a1.Position.Y),
            t0 = os.clock(),
        }
    end
end

local u372 = nil
local u373 = nil
local u374 = nil
local u3244 = nil

for k, n in u330 do
    v10 = u3129:find(n)
    u342[n] = v10

    if v10 then
        u3129:show(u3129:find("KeyboardMouseInventoryItemLocked", v10), false)
        u3129:show(u3129:find("IconLock", v10), false)
        u3129:alpha(u3129:find("BgRare", v10), 0)
    end
end

local function v19(a1) -- Line: 246; upvalues: Loot (val), LocalPlayer (val)
    local v1, v2
    local v3 = tonumber((a1:match("^pocket_(%d)$")))

    if not v3 then
        return (LocalPlayer:GetAttribute("RREq_" .. a1)), nil, nil
    end

    v1, _, v2 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))

    return v1[v3 + 1], v2[v3 + 1], v3 + 1
end

local function onScreen(a1) -- Line: 256
    local Parent = a1

    while Parent do
        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        if Parent:IsA("LayerCollector") then
            return Parent.Enabled
        end

        Parent = Parent.Parent
    end

    return false
end

local function visibleDrop(a1, a2) -- Line: 266; upvalues: u3009 (val)
    if not (u3009 and u3009.active()) then
        return true
    end

    local v1 = a1:FindFirstAncestorWhichIsA("ScrollingFrame")

    if not v1 then
        return true
    end

    local v2 = a2 - v1.AbsolutePosition
    local AbsoluteWindowSize = v1.AbsoluteWindowSize
    local v3 = false

    if 0 <= v2.X then
        v3 = false

        if v2.X < AbsoluteWindowSize.X then
            v3 = false

            if 0 <= v2.Y then
                v3 = v2.Y < AbsoluteWindowSize.Y
            end
        end
    end

    return v3
end

local function equipAt()
    -- Line: 274
    -- upvalues: u1061 (ref), UserInputService (val), u330 (val), u342 (val), onScreen (val), visibleDrop (val)
    local AbsolutePosition, AbsoluteSize, gui, v1
    local v2 = u1061
        or (UserInputService:GetMouseLocation()) - game:GetService("GuiService"):GetGuiInset()
    local v3 = nil
    local v4 = nil

    for i, j in u330, v3, v4 do
        v1 = u342[j]
        gui = v1 and v1.gui

        if gui and onScreen(gui) and visibleDrop(gui, v2) then
            AbsolutePosition = gui.AbsolutePosition
            AbsoluteSize = gui.AbsoluteSize

            if AbsolutePosition.X <= v2.X
                and v2.X <= AbsolutePosition.X + AbsoluteSize.X
                and AbsolutePosition.Y <= v2.Y
                and v2.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
                return j
            end
        end
    end

    return nil
end

for m, i5 in u330 do
    local u3661 = u342[i5]

    if u3661 then
        v11 = u3129:button(u3661)
        v11.MouseEnter:Connect(function()
            -- Line: 290
            -- upvalues: i5 (val), Loot (val), LocalPlayer (val), u3214 (ref), u372 (ref), u3661 (val)
            local v1
            local v2 = tonumber((i5:match("^pocket_(%d)$")))

            if not v2 then
                v1 = LocalPlayer:GetAttribute("RREq_" .. i5)
            else
                local v3, v4
                v3, _, v4 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))
                v1 = v3[v2 + 1]
                local v5 = v4[v2 + 1]
                v5 = v2 + 1
            end

            if v1 and not u3214 then
                u372(v1, u3661.gui)
            end
        end)

        v11.MouseLeave:Connect(function() -- Line: 294; upvalues: u3244 (ref), u3661 (val), u373 (ref)
            if u3244 == u3661.gui then
                u373()
            end
        end)

        v11.MouseButton1Down:Connect(function()
            -- Line: 295
            -- upvalues: u3009 (val), UserInputService (val), i5 (val), Loot (val), LocalPlayer (val), u3214 (ref)
            local v1 = u3009 and u3009.active()

            if not v1 and (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Touch then
                local v2
                local v3 = tonumber((i5:match("^pocket_(%d)$")))

                if not v3 then
                    v1 = LocalPlayer:GetAttribute("RREq_" .. i5)
                    v2 = nil
                else
                    local v4, v5
                    v4, _, v5 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))
                    v1 = v4[v3 + 1]
                    local v6 = v5[v3 + 1]
                    v2 = v3 + 1
                end

                if v1 then
                    u3214 = {
                        kind = if not v2 then "equip" else "pocket",
                        slot = v2 or i5,
                        id = v1,
                        at = (UserInputService:GetMouseLocation()) - game:GetService("GuiService"):GetGuiInset(),
                    }
                end
            end
        end)

        v11.InputBegan:Connect(function(a1)
            -- Line: 300
            -- upvalues: i5 (val), Loot (val), LocalPlayer (val), touchHold (val)
            local v1, v2
            local v3 = tonumber((i5:match("^pocket_(%d)$")))

            if not v3 then
                v1 = LocalPlayer:GetAttribute("RREq_" .. i5)
                v2 = nil
            else
                local v4, v5
                v4, _, v5 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))
                v1 = v4[v3 + 1]
                local v6 = v5[v3 + 1]
                v2 = v3 + 1
            end

            if v1 then
                touchHold(
                    a1,
                    {kind = if not v2 then "equip" else "pocket", slot = v2 or i5, id = v1}
                )
            end
        end)

        itemActions(
            v11,
            function()
                -- Line: 304
                -- upvalues: i5 (val), Loot (val), LocalPlayer (val), u374 (ref), UseItem (val), Inventory (val)
                local u31, v1
                local v2 = i5
                local v3 = tonumber((v2:match("^pocket_(%d)$")))

                if not v3 then
                    v1 = LocalPlayer:GetAttribute("RREq_" .. v2)
                    u31 = nil
                else
                    local v4, v5
                    v4, _, v5 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))
                    v1 = v4[v3 + 1]
                    local v6 = v5[v3 + 1]
                    u31 = v3 + 1
                end

                if not v1 then
                    return
                end

                if not u31 then
                    u374({
                        {
                            "Unequip",
                            function() -- Line: 310; upvalues: Inventory (upval), i5 (upval)
                                Inventory:FireServer("unequip", i5)
                            end,
                        },
                    })
                    return
                end

                u374({
                    {
                        "Use",
                        function() -- Line: 308; upvalues: UseItem (upval), u31 (val)
                            UseItem:Fire("pocket", u31)
                        end,
                    },
                    {
                        "Unequip",
                        function() -- Line: 308; upvalues: Inventory (upval), u31 (val)
                            Inventory:FireServer("unpocket", u31)
                        end,
                    },
                })
            end
        )
    end
end

local function u3149()
    -- Line: 316
    -- upvalues: Loot (val), LocalPlayer (val), u330 (val), u342 (val), u3129 (val), u341 (val), itemIcon (val)
    -- upvalues: u340 (val), RobRushUI (val), White (val)
    local Attribute_3, Frame, TextLabel, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local v11 = Loot.pockets(LocalPlayer)
    local v12 = nil
    local v13 = nil

    for i, j in u330, v12, v13 do
        v8 = u342[j]

        if v8 and u3129:find("Icon", (u3129:find("KeyboardMouseInventoryItemIcon", v8))) then
            if u341[j] then
                u341[j]:Destroy()

                u341[j] = nil
            end

            v2 = tonumber((j:match("^pocket_(%d)$")))

            if not v2 then
                v9 = LocalPlayer:GetAttribute("RREq_" .. j)
                v10 = nil
                v1 = nil
            else
                v3, _, v5 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))
                v9 = v3[v2 + 1]
                v10 = v5[v2 + 1]
                v1 = v2 + 1
            end

            v2 = v9 and Loot.ITEMS[v9]
            v3 = false

            if v1 ~= nil then
                v3 = v11 < v1
            end

            v6 = u3129:find("IconEmpty", v8)
            v7 = false

            if v2 == nil then
                v7 = not v3
            end

            u3129:show(v6, v7)
            u3129:show(u3129:find("IconLock", v8), v3)

            v3 = v2 and Loot.RARITY_COLORS[v2.rarity]
            v7 = if not v3 then 0 else 1

            u3129:alpha(u3129:find("BgRare", v8), v7)

            if v3 then
                u3129:color(u3129:find("BgRare", v8), v3, 1)
            end

            if v2 then
                Frame = Instance.new("Frame")
                Frame.Name = "Equipped"
                Frame.BackgroundTransparency = 1
                Frame.Size = UDim2.fromScale(1, 1)
                Frame.ZIndex = 5
                Frame.Parent = v8.gui

                itemIcon(Frame, v9, false, u340[j])

                v1 = v2.kind == "weapon"
                    and tostring((LocalPlayer:GetAttribute("RRMag_" .. (if j ~= "weapon_0" then 1 else 0))) or 0)
                    or j == "vest"
                        and tostring((math.floor((LocalPlayer:GetAttribute("RRArmor")) or 0)))
                        or v10 and tostring(v10) or nil
                v4 = if j ~= "weapon_0" then
                    if j ~= "weapon_1" then if j ~= "vest" then nil else "RRWear_v" else "RRWear_1"
                else
                    "RRWear_0"
                Attribute_3 = v4 and LocalPlayer:GetAttribute(v4) or 0

                if not v1 then
                    if v1 and Attribute_3 > 0 then
                        v1 = v1 .. "   worn " .. Attribute_3 .. "/3"
                    end
                elseif Attribute_3 >= 3 then
                    v1 = "BROKEN"
                elseif v1 and Attribute_3 > 0 then
                    v1 = v1 .. "   worn " .. Attribute_3 .. "/3"
                end

                if v1 then
                    TextLabel = Instance.new("TextLabel")
                    TextLabel.BackgroundTransparency = 1
                    TextLabel.AnchorPoint = Vector2.new(1, 1)
                    TextLabel.Position = UDim2.new(1, -6, 1, -4)
                    TextLabel.Size = UDim2.fromOffset(80, 16)
                    TextLabel.FontFace = RobRushUI.fonts.A
                    TextLabel.TextSize = 14
                    TextLabel.TextColor3 = White
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Right
                    TextLabel.Text = v1
                    TextLabel.Parent = Frame
                end

                u341[j] = Frame
            end
        end
    end
end

u3139:state("BuyerBonus")
u3139:show("TakeOnly", false)
u3139:show(1388, false)
u3139:show("ScrollBar", false)

u3139:rect(
    "Content",
    {0, 1, 0, 1, 0, 0, 456, 532, 0, 1}
)

u3139:fill("Load", 0)
u3139:text(1439, "+0%")
u3139:text(1447, "+0%")

local v20 = u3139:find("ButtonConfirm")
local u3294 = u3139:find("FakeBg", v20)
local u3304 = u3139:find("Progress", v20)
local u3314 = RobRushUI.build("ExternalInventoryDialog", Frame_2)
local Finish = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("Finish"))
local u3334 = Finish.edge(u3129:gui(1021), "panel")
local u3344 = Finish.edge(u3139:gui(1380), "panel")
local u3354 = Finish.edge(u3314:gui(1302), "panel")
u3314.root.Visible = false
u3314.root.AnchorPoint = Vector2.new(0.5, 0.5)
u3314.root.Position = UDim2.fromScale(0.5, 0.5)
u3314.root.Size = UDim2.fromScale(1, 1)

u3314:show(1319, false)

u3314:rect(
    "MainContainer",
    {0, 1, 0, 1, 16, 0, 456, 54, 0, 1}
)

u3314:show("TimerText", false)
u3314:show("TakeOnly", false)
u3314:show("ScrollBar", false)
u3314:show("OwnerLabel", false)
u3314:alpha("Frame", 0)

local u3364 = u3314:find("BtHintGroup")
local u3374 = u3314:find("Progress", u3364)
local v21 = u3314:find("IconCntHint", u3364)

u3314:state("letter_hold", v21)
u3314:text(u3314:find("Letter", v21), "e")

local u3384 = 0
local ScrollingFrame = Instance.new("ScrollingFrame")
local v22 = u3314:gui("InventoryItems").Parent
ScrollingFrame.Name = "LSExtScroll"
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.Size = UDim2.fromScale(1, 1)
ScrollingFrame.CanvasSize = UDim2.new()
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.ScrollBarImageColor3 = RobRushUI.palette.Main
ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
ScrollingFrame.ElasticBehavior = Enum.ElasticBehavior.Never
ScrollingFrame.Parent = v22.Parent
v22.Parent = ScrollingFrame
local u3404 = false
local u3413 = nil
local u3419 = nil

local function v23() -- Line: 425; upvalues: LocalPlayer (val)
    local v1 = true

    if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
        v1 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
    end

    return v1
end

local SandsMenus = isSands

if not SandsMenus then
    SandsMenus = require((ReplicatedStorage:WaitForChild("RobRushUI")):WaitForChild("SandsMenus"))
end

local u650 = {}
local v24 = u3129:gui(1020)
local v25 = u3129:gui(1297)
local v26 = u3314:gui(1301)
u650[1] = v24
u650[2] = v25
u650[3] = v26
u650[4] = u3139:gui(1380)
local u670 = {}

for i6, i7 in u650 do
    table.insert(
        u670,
        {i7.AnchorPoint, i7.Position}
    )
end

local u681 = false

function u240()
    -- Line: 433
    -- upvalues: u3109 (ref), LocalPlayer (val), isSands (val), u3009 (val), u681 (ref), ScreenGui (val), Frame_2 (val)
    -- upvalues: u650 (val), u670 (val), UIScale (val), SandsMenus (val), u3419 (ref), u3413 (ref)
    local v1, v2

    if u3109 then
        task.defer(function() -- Line: 434; upvalues: u3109 (upval)
            u3109:refresh()
        end)
    end

    local v3 = true

    if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
        v3 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
    end

    if not isSands and not v3 and (not u3009 or not u3009.active()) then
        if u681 then
            u681 = false
            ScreenGui.IgnoreGuiInset = true
            Frame_2.Position = UDim2.fromScale(0.5, 0.5)

            for i, j in u650 do
                v1 = u670[i][1]
                v2 = u670[i][2]
                j.AnchorPoint = v1
                j.Position = v2
            end
        end

        local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
            or ScreenGui.AbsoluteSize
        local v4 = math.max(0.5, ViewportSize.Y / 1080)
        UIScale.Scale = v4
        Frame_2.Size = UDim2.fromOffset(ViewportSize.X / v4, ViewportSize.Y / v4)

        return
    end

    u681 = not isSands
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
    local RRTutorial = v3 and LocalPlayer.PlayerGui:FindFirstChild("RRTutorial")
    local inventory = SandsMenus.inventory
    local v5 = u650[1]
    v1 = u650[2]
    v2 = u650[3]
    local v6 = u650[4]
    local v7 = true

    if u3419 == nil then
        v7 = u3413 ~= nil
    end

    v5 = (inventory(ScreenGui, Frame_2, UIScale, v5, v1, v2, v6, v7, RRTutorial and RRTutorial:GetAttribute("OccupiedHeight")))
        == true
    ScreenGui:SetAttribute("TradeStacked", v5)
end

;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(fit)

if u3009 then
    (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(fit)
end

;(LocalPlayer:GetAttributeChangedSignal("RRTutorialStep")):Connect(fit)

for i8, i9 in LocalPlayer.PlayerGui:GetChildren() do
    if i9.Name == "RRTutorial" then
        (i9:GetAttributeChangedSignal("OccupiedHeight")):Connect(function()
            -- Line: 463
            -- upvalues: ScreenGui (val), u240 (ref), UIScale (val), Frame_2 (val)
            if ScreenGui.Enabled then
                if u240 then
                    u240()
                    return
                end

                local ViewportSize = workspace.CurrentCamera.ViewportSize
                local v1 = math.max(0.5, ViewportSize.Y / 1080)
                UIScale.Scale = v1
                Frame_2.Size = UDim2.fromOffset(ViewportSize.X / v1, ViewportSize.Y / v1)
            end
        end)
    end
end

LocalPlayer.PlayerGui.ChildAdded:Connect(function(a1)
    -- Line: 461
    -- upvalues: ScreenGui (val), u240 (ref), UIScale (val), Frame_2 (val)
    if a1.Name ~= "RRTutorial" then
        return
    end

    ;(a1:GetAttributeChangedSignal("OccupiedHeight")):Connect(function()
        -- Line: 463
        -- upvalues: ScreenGui (upval), u240 (upval), UIScale (upval), Frame_2 (upval)
        if ScreenGui.Enabled then
            if u240 then
                u240()
                return
            end

            local ViewportSize = workspace.CurrentCamera.ViewportSize
            local v1 = math.max(0.5, ViewportSize.Y / 1080)
            UIScale.Scale = v1
            Frame_2.Size = UDim2.fromOffset(ViewportSize.X / v1, ViewportSize.Y / v1)
        end
    end)
end)

local u989 = nil
local u3444 = false
local u3453 = nil
local u753 = nil

local function quickSend(a1)
    -- Line: 474
    -- upvalues: u3453 (ref), UserInputService (val), u3413 (ref), u3419 (ref), u753 (ref), Inventory (val)
    if not a1 then
        return
    end

    local v1 = a1.kind .. a1.slot

    if u3453
        and u3453.key == v1
        and u3453.id == a1.id
        and u3453.count == a1.count then
        return
    end

    local MouseLocation = UserInputService:GetMouseLocation()

    if not u3413 then
        if u3419 and not u3419.trader and u3419.node then
            u3453 = {
                key = v1,
                kind = a1.kind,
                id = a1.id,
                count = a1.count,
                at = MouseLocation,
            }

            if a1.kind == "ext" then
                Inventory:FireServer("take", u3419.node, a1.slot)
                return
            end

            if a1.id ~= "cash_1" or u3419.state == "storage_box" then
                Inventory:FireServer("put", u3419.node, a1.slot)
            end

            return
        end

        return
    end

    if u3419 and u3419.node then
        if u3419 and not u3419.trader and u3419.node then
            u3453 = {
                key = v1,
                kind = a1.kind,
                id = a1.id,
                count = a1.count,
                at = MouseLocation,
            }

            if a1.kind == "ext" then
                Inventory:FireServer("take", u3419.node, a1.slot)
                return
            end

            if a1.id ~= "cash_1" or u3419.state == "storage_box" then
                Inventory:FireServer("put", u3419.node, a1.slot)
            end

            return
        end

        return
    end

    if not u753 then
        return
    end

    if a1.kind ~= "bag" and a1.kind ~= "sale" then
        return
    end

    if a1.kind == "sale"
        and u3453
        and u3453.kind == "sale"
        and (MouseLocation - u3453.at).Magnitude < 10 then
        return
    end

    u3453 = {
        key = v1,
        kind = a1.kind,
        id = a1.id,
        count = a1.count,
        at = MouseLocation,
    }
    u753(a1)
end

function quickOver(a1, a2, a3, a4) -- Line: 497; upvalues: u989 (ref), u3444 (ref), quickSend (val)
    u989 = {kind = a1, slot = a2, id = a3, count = a4}

    if u3444 then
        quickSend(u989)
    end
end

local FastMoveHint = ScreenGui:FindFirstChild("FastMoveHint", true)

if FastMoveHint then
    local u871 = FastMoveHint:Clone()
    u871.Name = "TransferHoldHint"

    for i10, i11 in u871:GetDescendants() do
        if not i11:IsA("TextLabel") then
            if i11.Name == "Hint" or i11.Name == "IconCntHint" then
                i11.Size = UDim2.new(0, 26, i11.Size.Y.Scale, i11.Size.Y.Offset)
            end
        elseif i11.Name == "Letter" then
            i11.Text = "G"
            i11.Size = UDim2.fromOffset(16, i11.Size.Y.Offset)
        elseif i11.Name == "Key" then
            i11.Text = "G"
        elseif i11.Name == "Text (TMP)" then
            i11.Text = "HOVER TRANSFER"
            i11.Position = i11.Position - UDim2.fromOffset(13, 0)
        end
    end

    u871.Position = FastMoveHint.Position + UDim2.fromOffset(192, 0)
    u871.Visible = false
    u871.Parent = FastMoveHint.Parent
    local u884 = {}

    for i12, i13 in FastMoveHint:GetDescendants() do
        if i13:IsA("TextLabel") then
            if i13.Name == "Letter" or i13.Name == "Key" then
                u884[i13] = i13.Text
            end
        end
    end

    local function fitHint()
        -- Line: 527
        -- upvalues: RR_Pad (val), u884 (val), u871 (val), FastMoveHint (val), UserInputService (val), u3419 (ref)
        local v1 = RR_Pad.active()
        local v2 = nil
        local v3 = nil

        for i, j in u884, v2, v3 do
            i.Text = if not v1 then j else "→"
        end

        local Visible = FastMoveHint.Visible
            and UserInputService.KeyboardEnabled and not v1 and not (u3419 and u3419.trader)
        u871.Visible = Visible
    end

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
        -- Line: 532
        -- upvalues: fitHint (val)
        task.defer(fitHint)
    end)

    ;(FastMoveHint:GetPropertyChangedSignal("Visible")):Connect(function() -- Line: 533; upvalues: fitHint (val)
        task.defer(fitHint)
    end)

    ;(ScreenGui:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 534; upvalues: fitHint (val)
        task.defer(fitHint)
    end)

    local v27 = RR_Pad.active()
    local v28 = nil
    local v29 = nil

    for i14, i15 in u884, v28, v29 do
        i14.Text = if not v27 then i15 else "→"
    end

    local v30 = FastMoveHint.Visible

    if v30 then
        v30 = UserInputService.KeyboardEnabled

        if v30 then
            v30 = not v27

            if v30 then
                v28 = u3419 and u3419.trader
                v30 = not v28
            end
        end
    end

    u871.Visible = v30
end

local u943 = nil
local u944 = {}

local function closeSplit() -- Line: 541; upvalues: u944 (val), u943 (ref)
    for i, j in u944 do
        j:Disconnect()
    end

    table.clear(u944)

    if u943 then
        u943:Destroy()
    end

    u943 = nil
end

local function openSplit(a1, a2, a3, a4)
    -- Line: 547
    -- upvalues: u944 (val), u943 (ref), Loot (val), LocalPlayer (val), ScreenGui (val), UserInputService (val)
    -- upvalues: closeSplit (val), Inventory (val)
    for i, j in u944 do
        j:Disconnect()
    end

    table.clear(u944)

    if u943 then
        u943:Destroy()
    end

    u943 = nil
    local u26 = (a3 or 1) - 1
    local v1 = Loot.ITEMS[a2]

    if not (u26 < 1) and v1 then
        local u36 = math.max(1, a3 // 2)
        local u40 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
        local v2 = Color3.fromRGB(22, 24, 28)
        local u52 = Color3.fromRGB(46, 49, 44)
        local v3 = Color3.fromRGB(104, 111, 96)
        local v4 = Color3.fromRGB(197, 247, 53)
        local u69 = Color3.fromRGB(249, 247, 235)
        local v5 = Color3.fromRGB(170, 172, 160)

        local function new(a1, a2, a3) -- Line: 556
            local v1 = Instance.new(a1)

            for i, j in a3 do
                v1[i] = j
            end

            v1.Parent = a2

            return v1
        end

        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
        local v6 = {
            Name = "RRSplit",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = ScreenGui.DisplayOrder + 2,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        }
        local v7 = Instance.new("ScreenGui")

        for k, n in v6 do
            v7[k] = n
        end

        v7.Parent = PlayerGui
        u943 = v7
        v6 = {
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            Modal = true,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(0, 0, 0),
        }
        local v8 = Instance.new("TextButton")

        for m, i5 in v6 do
            v8[m] = i5
        end

        v8.Parent = v7
        local v9 = {
            BorderSizePixel = 0,
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(380, 200),
            BackgroundColor3 = v2,
        }
        local u145 = Instance.new("Frame")

        for i6, i7 in v9 do
            u145[i6] = i7
        end

        u145.Parent = v7
        v9 = {CornerRadius = UDim.new(0, 8)}
        v7 = Instance.new("UICorner")

        for i8, i9 in v9 do
            v7[i8] = i9
        end

        v7.Parent = u145
        local UIStroke = Instance.new("UIStroke")

        for i10, i11 in {Thickness = 1, Color = v4} do
            UIStroke[i10] = i11
        end

        UIStroke.Parent = u145
        local ViewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
            or Vector2.new(1280, 720)
        local v10 = {Scale = math.clamp(ViewportSize.Y / 480, 0.7, 1.5)}
        local UIScale = Instance.new("UIScale")

        for i12, i13 in v10 do
            UIScale[i12] = i13
        end

        UIScale.Parent = u145

        local function label(a1) -- Line: 573; upvalues: u145 (val), u40 (val), u69 (val)
            local v1 = Instance.new("TextLabel")

            for i, j in {
                BackgroundTransparency = 1,
                TextSize = 14,
                Text = "",
                FontFace = u40,
                TextColor3 = u69,
            } do
                v1[i] = j
            end

            v1.Parent = u145

            for k, n in a1 do
                v1[k] = n
            end

            return v1
        end

        local function button(a1) -- Line: 578; upvalues: u145 (val), u52 (val), u40 (val), u69 (val)
            local v1 = Instance.new("TextButton")

            for i, j in {
                BorderSizePixel = 0,
                TextSize = 14,
                Text = "",
                BackgroundColor3 = u52,
                FontFace = u40,
                TextColor3 = u69,
            } do
                v1[i] = j
            end

            v1.Parent = u145

            for k, n in a1 do
                v1[k] = n
            end

            local v2 = {CornerRadius = UDim.new(0, 6)}
            local UICorner = Instance.new("UICorner")

            for m, i5 in v2 do
                UICorner[m] = i5
            end

            UICorner.Parent = v1

            return v1
        end

        local v11 = {
            TextSize = 18,
            Text = "SPLIT",
            Position = UDim2.fromOffset(18, 12),
            Size = UDim2.fromOffset(344, 22),
            TextColor3 = v4,
            TextXAlignment = Enum.TextXAlignment.Left,
        }
        local v12 = Instance.new("TextLabel")

        for i14, i15 in {
            BackgroundTransparency = 1,
            TextSize = 14,
            Text = "",
            FontFace = u40,
            TextColor3 = u69,
        } do
            v12[i14] = i15
        end

        v12.Parent = u145

        for i16, i17 in v11 do
            v12[i16] = i17
        end

        v11 = {
            TextSize = 12,
            Position = UDim2.fromOffset(18, 36),
            Size = UDim2.fromOffset(344, 18),
            TextColor3 = v5,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = tostring(v1.name or a2),
        }
        v12 = Instance.new("TextLabel")

        for i18, i19 in {
            BackgroundTransparency = 1,
            TextSize = 14,
            Text = "",
            FontFace = u40,
            TextColor3 = u69,
        } do
            v12[i18] = i19
        end

        v12.Parent = u145

        for i20, i21 in v11 do
            v12[i20] = i21
        end

        v11 = {
            TextSize = 22,
            Position = UDim2.fromOffset(18, 58),
            Size = UDim2.fromOffset(344, 28),
        }
        local u335 = Instance.new("TextLabel")

        for i22, i23 in {
            BackgroundTransparency = 1,
            TextSize = 14,
            Text = "",
            FontFace = u40,
            TextColor3 = u69,
        } do
            u335[i22] = i23
        end

        u335.Parent = u145

        for i24, i25 in v11 do
            u335[i24] = i25
        end

        v9 = button({
            TextSize = 22,
            Text = "-",
            Position = UDim2.fromOffset(18, 92),
            Size = UDim2.fromOffset(40, 40),
        })
        v1 = button({
            TextSize = 22,
            Text = "+",
            Position = UDim2.fromOffset(322, 92),
            Size = UDim2.fromOffset(40, 40),
        })
        v12 = {
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            Position = UDim2.fromOffset(70, 104),
            Size = UDim2.fromOffset(240, 16),
            BackgroundColor3 = u52,
        }
        local u397 = Instance.new("TextButton")

        for i26, i27 in v12 do
            u397[i26] = i27
        end

        u397.Parent = u145
        v12 = {CornerRadius = UDim.new(0, 5)}
        local UICorner = Instance.new("UICorner")

        for i28, i29 in v12 do
            UICorner[i28] = i29
        end

        UICorner.Parent = u397
        local v13 = {BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), BackgroundColor3 = v4}
        local u439 = Instance.new("Frame")

        for i30, i31 in v13 do
            u439[i30] = i31
        end

        u439.Parent = u397
        v13 = {CornerRadius = UDim.new(0, 5)}
        local UICorner_2 = Instance.new("UICorner")

        for i32, i33 in v13 do
            UICorner_2[i32] = i33
        end

        UICorner_2.Parent = u439
        local v14 = {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromOffset(12, 28),
            BackgroundColor3 = u69,
        }
        local u489 = Instance.new("Frame")

        for i34, i35 in v14 do
            u489[i34] = i35
        end

        u489.Parent = u397
        v14 = {CornerRadius = UDim.new(0, 4)}
        local UICorner_3 = Instance.new("UICorner")

        for i36, i37 in v14 do
            UICorner_3[i36] = i37
        end

        UICorner_3.Parent = u489
        local v15 = {
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            ZIndex = 3,
            Position = UDim2.fromOffset(64, 90),
            Size = UDim2.fromOffset(252, 44),
        }
        v14 = Instance.new("TextButton")

        for i38, i39 in v15 do
            v14[i38] = i39
        end

        v14.Parent = u145
        v15 = button({
            Text = "Cancel",
            Position = UDim2.fromOffset(18, 146),
            Size = UDim2.fromOffset(150, 40),
            BackgroundColor3 = v2,
        })
        local v16 = {Thickness = 1, Color = v3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
        local UIStroke_2 = Instance.new("UIStroke")

        for i40, i41 in v16 do
            UIStroke_2[i40] = i41
        end

        UIStroke_2.Parent = v15
        v3 = button({
            Text = "Split",
            Position = UDim2.fromOffset(212, 146),
            Size = UDim2.fromOffset(150, 40),
            BackgroundColor3 = v4,
            TextColor3 = v2,
        })

        local function show()
            -- Line: 604
            -- upvalues: u335 (val), u36 (ref), a3 (val), u26 (val), u439 (val), u489 (val)
            u335.Text = ("%d  of  %d"):format(u36, a3)
            local v1 = u26 > 1 and (u36 - 1) / (u26 - 1) or 1
            u439.Size = UDim2.fromScale(v1, 1)
            u489.Position = UDim2.fromScale(v1, 0.5)
        end

        local function set(a1) -- Line: 610; upvalues: u36 (ref), u26 (val), show (val)
            u36 = math.clamp(math.floor(a1 + 0.5), 1, u26)
            show()
        end

        local u601 = nil

        local function at(a1) -- Line: 615; upvalues: u26 (val), u397 (val), u36 (ref), show (val)
            u36 = math.clamp(math.floor(1 + (u26 - 1) * (math.clamp((a1 - u397.AbsolutePosition.X) / math.max(u397.AbsoluteSize.X, 1), 0, 1)) + 0.5), 1, u26)
            show()
        end

        table.insert(
            u944,
            (v14.InputBegan:Connect(function(a1)
                -- Line: 616
                -- upvalues: u601 (ref), u26 (val), u397 (val), u36 (ref), show (val)
                if a1.UserInputType == Enum.UserInputType.MouseButton1
                    or a1.UserInputType == Enum.UserInputType.Touch then
                    u601 = a1
                    local X = a1.Position.X
                    u36 = math.clamp(math.floor(1 + (u26 - 1) * (math.clamp((X - u397.AbsolutePosition.X) / math.max(u397.AbsoluteSize.X, 1), 0, 1)) + 0.5), 1, u26)

                    show()
                end
            end))
        )

        table.insert(
            u944,
            (UserInputService.InputChanged:Connect(function(a1)
                -- Line: 622
                -- upvalues: u601 (ref), u26 (val), u397 (val), u36 (ref), show (val)
                if u601 then
                    if a1 == u601
                        or u601.UserInputType == Enum.UserInputType.MouseButton1
                            and a1.UserInputType == Enum.UserInputType.MouseMovement then
                        local X = a1.Position.X
                        u36 = math.clamp(math.floor(1 + (u26 - 1) * (math.clamp((X - u397.AbsolutePosition.X) / math.max(u397.AbsoluteSize.X, 1), 0, 1)) + 0.5), 1, u26)

                        show()
                    end
                end
            end))
        )

        table.insert(
            u944,
            (UserInputService.InputEnded:Connect(function(a1) -- Line: 627; upvalues: u601 (ref)
                if u601 then
                    if a1 == u601 or a1.UserInputType == Enum.UserInputType.MouseButton1 then
                        u601 = nil
                    end
                end
            end))
        )

        v9.Activated:Connect(function() -- Line: 630; upvalues: u36 (ref), u26 (val), show (val)
            u36 = math.clamp(math.floor(u36 - 1 + 0.5), 1, u26)
            show()
        end)

        v1.Activated:Connect(function() -- Line: 631; upvalues: u36 (ref), u26 (val), show (val)
            u36 = math.clamp(math.floor(u36 + 1 + 0.5), 1, u26)
            show()
        end)

        v15.Activated:Connect(closeSplit)
        v8.Activated:Connect(closeSplit)

        v3.Activated:Connect(function()
            -- Line: 634
            -- upvalues: u36 (ref), u944 (upval), u943 (upval), Inventory (upval), a1 (val), a4 (val)
            for i, j in u944 do
                j:Disconnect()
            end

            table.clear(u944)

            if u943 then
                u943:Destroy()
            end

            u943 = nil
            Inventory:FireServer(
                "split",
                a1,
                {u36, a4}
            )
        end)

        table.insert(
            u944,
            ((ScreenGui:GetPropertyChangedSignal("Enabled")):Connect(function()
                -- Line: 639
                -- upvalues: ScreenGui (upval), u944 (upval), u943 (upval)
                if not ScreenGui.Enabled then
                    for i, j in u944 do
                        j:Disconnect()
                    end

                    table.clear(u944)

                    if u943 then
                        u943:Destroy()
                    end

                    u943 = nil
                end
            end))
        )

        show()

        if string.find(UserInputService:GetLastInputType().Name, "Gamepad") then
            game:GetService("GuiService").SelectedObject = v3
        end
    end
end

function quickOut(a1, a2) -- Line: 645; upvalues: u989 (ref)
    if u989 and u989.kind == a1 and u989.slot == a2 then
        u989 = nil
    end
end

local u2803 = {}
local u2806 = {}
local u2809 = {}
local u2812 = {}
local u2815 = {}
local u2818 = {}
local u2821 = nil

local function makeCell(a1, a2, a3, a4)
    -- Line: 653
    -- upvalues: RobRushUI (val), COLUMNS (val), Loot (val), White (val), itemIcon (val)
    local v1 = RobRushUI.build("InventoryCellsItem", a1)
    local v2 = (a3 - 1) % COLUMNS
    local v3 = (a3 - 1) // COLUMNS

    v1:rect(
        v1.top,
        {0, 1, 0, 1, v2 * 76, -v3 * 76, 74, 74, 0, 1}
    )

    v1:show("KeyboardMouseNotificationNew", false)
    v1:show("KeyboardMouseInventoryItemLocked", false)

    v3 = Loot.RARITY_COLORS[Loot.ITEMS[a2].rarity]
    v1:color("BgRare", v3 or White, if not v3 then 0 else 1)
    itemIcon(v1:gui(1557), a2, false)

    v3 = Loot.ITEMS[a2]
    v2 = not a4
        and not (v3.kind ~= "fill") and v3.max and v3.points .. "/" .. v3.max
        or nil

    if a4 or v2 then
        v3 = RobRushUI.build("InventoryItemCount", v1.root)
        v3.root.ZIndex = 20
        local v4 = v2 or RobRushUI.number(a4)

        v3:text(v3.top, v4)

        v3.root.TextScaled = false
        v3.root.TextWrapped = false
        v3.root.TextSize = if not (66 < (RobRushUI.textWidth(v4, 16))) then 16 else 14
    end

    return v1
end

local function drawGrid(a1, a2, a3) -- Line: 678; upvalues: RobRushUI (val), COLUMNS (val)
    local image, v1

    for i, j in a2 do
        j:Destroy()
    end

    table.clear(a2)
    a1:alpha("InventoryGrid", 0)

    local v2 = a1:gui("InventoryCellsBg")

    for k = 1, a3 do
        image = RobRushUI.image
        v1 = {
            Name = "Cell",
            ImageTransparency = 0.5,
            Position = UDim2.fromOffset((k - 1) % COLUMNS * 76, (k - 1) // COLUMNS * 76),
            Size = UDim2.fromOffset(76, 76),
            ImageColor3 = RobRushUI.palette.Black,
        }
        a2[k] = (image("Bg_Inventory_Pc", v1, v2))
    end
end

local function clearCells(a1) -- Line: 691
    for i, j in a1 do
        j:destroy()
    end

    table.clear(a1)
end

local TextService = game:GetService("TextService")
local GuiService = game:GetService("GuiService")

local function v31() -- Line: 702; upvalues: u1061 (ref), UserInputService (val), GuiService (val)
    return u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
end

local function v32(a1, a2, a3, a4) -- Line: 703; upvalues: TextService (val)
    local success, err = pcall(function()
        -- Line: 704
        -- upvalues: a1 (val), a2 (val), a3 (val), a4 (val), TextService (upval)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = a1
        GetTextBoundsParams.Size = a2
        GetTextBoundsParams.Font = a3
        GetTextBoundsParams.Width = a4

        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end)
    return success and err
        or Vector2.new(math.min(a4, #a1 * a2 * 0.55), a2 * 1.2)
end

local u1079 = RobRushUI.build("ItemTooltip", Frame_2)
u1079.root.Visible = false
u1079.root.ZIndex = 60
u1079.root.AnchorPoint = Vector2.zero
u1079.root.Size = UDim2.fromOffset(0, 0)
local u1094 = u1079:find("DescriptionContainer")
local u1100 = u1079:find("Header", u1094)
local u1106 = u1079:find("Description", u1094)
local u1111 = u1079:find("CharacteristicsContainer", u1094)
local v33 = {
    Board = true,
    Bg = true,
    Header = true,
    Description = true,
    CharacteristicsContainer = true,
}

for i16, i17 in u1094.kids do
    v1 = u1079:node(i17)

    if not v33[v1.def.n] then
        u1079:show(v1, false)
    end
end

local u1129 = u1079:find("ItemName", u1100)
local u1130 = {}

for i18, i19 in u1111.kids do
    v2 = u1079:node(i19)

    if v2.def.n:sub(1, 23) == "CharacteristicContainer" then
        table.insert(
            u1130,
            {nd = v2, label = u1079:find("Label", v2), amount = u1079:find("Amount", v2)}
        )
    elseif v2.def.n ~= "Bg" then
        u1079:show(v2, false)
    end
end

local Config = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Config"))

local function statRows(a1, a2, a3)
    -- Line: 737
    -- upvalues: Config (val), LocalPlayer (val), RobRushUI (val), Loot (val), u3419 (ref)
    local v1 = {}

    if a2.type then
        table.insert(
            v1,
            {"Type", a2.type}
        )
    end

    local v2 = false

    if a2.kind == "weapon" then
        v2 = Config[a1]
    end

    if v2 then
        local v3 = 1 < (v2.pellets or 1) and v2.pellets .. "x" or ""
        table.insert(
            v1,
            {
                "Body/Head Damage",
                v3
                    .. v2.damage
                        .. "/" .. v3 .. math.floor(v2.damage * v2.headshot + 0.5),
            }
        )

        table.insert(
            v1,
            {"Fire Rate", (tostring(v2.rpm))}
        )

        table.insert(
            v1,
            {"Magazine Size", (tostring(v2.mag))}
        )
    elseif a2.kind == "vest" then
        table.insert(
            v1,
            {"Armor", (tostring(a2.armor))}
        )

        table.insert(
            v1,
            {"Resistance", (math.floor(a2.resist * 100 + 0.5)) .. "%"}
        )
    elseif a2.kind == "backpack" then
        table.insert(
            v1,
            {"Inventory Slots", (tostring(a2.slots))}
        )
    elseif a2.kind == "belt" then
        table.insert(
            v1,
            {"Pocket Count", (tostring(a2.pockets))}
        )
    elseif a2.kind == "medicine" then
        table.insert(
            v1,
            {"Healing Amount", "+" .. a2.heal}
        )
    elseif a2.kind == "plate" then
        table.insert(
            v1,
            {"Armor Recovery", "+" .. a2.restore}
        )
    elseif a2.kind == "carpart" then
        table.insert(
            v1,
            {"Modification", "Mk" .. a2.tier}
        )
    end

    if a1 == "cash_1" then
        table.insert(
            v1,
            {
                "Dirty cash",
                (RobRushUI.number(LocalPlayer:GetAttribute("RRDirtyCash") or 0)) .. "$",
            }
        )
        return v1
    end

    if not a3 then
        table.insert(
            v1,
            {
                "Price ~",
                ((RobRushUI.number((Loot.sellPrice(a1)))) .. "$")
                    .. (not (a2.kind ~= "ammo") and a2.lot and " / " .. a2.lot or ""),
            }
        )
        return v1
    end

    local v4 = {}
    local shopPrice = Loot.shopPrice
    local v5 = (RobRushUI.number(shopPrice(a1, u3419 and u3419.shop) or a2.price or 0))
        .. "$"
    local v6 = a2.lot and " / " .. a2.lot or ""
    v4[1] = "Price"
    v4[2] = v5 .. v6

    table.insert(v1, v4)

    return v1
end

function u373() -- Line: 764; upvalues: u3244 (ref), u1079 (val)
    u3244 = nil
    u1079.root.Visible = false
end

function u372(a1, a2, a3)
    -- Line: 765
    -- upvalues: u3009 (val), Loot (val), u3244 (ref), White (val), RobRushUI (val), TextService (val), u1129 (val)
    -- upvalues: u1079 (val), u1100 (val), u1106 (val), statRows (val), u1130 (val), u1111 (val), u1094 (val)
    -- upvalues: UIScale (val), Frame_2 (val)
    if u3009 and u3009.active() then
        return
    end

    local v1 = Loot.ITEMS[a1]

    if not v1 then
        return
    end

    u3244 = a2
    local v2 = Loot.RARITY_COLORS[v1.rarity] or White
    local u21 = string.upper(v1.name)
    local Bi = RobRushUI.fonts.Bi
    local u26 = 40
    local u27 = 4000
    local success, err = pcall(function()
        -- Line: 704
        -- upvalues: u21 (val), u26 (val), Bi (val), u27 (val), TextService (upval)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = u21
        GetTextBoundsParams.Size = u26
        GetTextBoundsParams.Font = Bi
        GetTextBoundsParams.Width = u27

        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end)
    local u56 = math.clamp(math.floor(14960 / (math.max(1, (success and err or Vector2.new(math.min(4000, #u21 * 40 * 0.55), 48)).X))), 22, 40)
    local u57 = 374
    local success_2, err_2 = pcall(function()
        -- Line: 704
        -- upvalues: u21 (val), u56 (val), Bi (val), u57 (val), TextService (upval)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = u21
        GetTextBoundsParams.Size = u56
        GetTextBoundsParams.Font = Bi
        GetTextBoundsParams.Width = u57

        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end)
    local v3 = success_2 and err_2
        or Vector2.new(math.min(374, #u21 * u56 * 0.55), u56 * 1.2)
    local gui = u1129.gui
    gui.TextScaled = false
    gui.TextSize = u56
    gui.TextWrapped = true

    u1079:text(u1129, v1.name)

    local v4 = 18 + v3.Y + 15
    u1079:rect(
        u1100,
        {0, 1, 0, 1, 24, 0, 374, v4, 0, 1}
    )

    u1079:rect(
        u1129,
        {0, 1, 0, 1, 0, -18, 374, v3.Y, 0, 1}
    )

    u1079:rect(
        "ImageRare",
        {0, 1, 1, 1, -24, 0, 48, 4, 0, 1}
    )

    u1079:color("ImageRare", v2, 1)
    u1079:color("DecorRare", v2, 0.2)

    local u166 = v1.desc or ""
    local A = RobRushUI.fonts.A
    local u170 = 16
    local u171 = 374
    local success_3, err_3 = pcall(function()
        -- Line: 704
        -- upvalues: u166 (val), u170 (val), A (val), u171 (val), TextService (upval)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = u166
        GetTextBoundsParams.Size = u170
        GetTextBoundsParams.Font = A
        GetTextBoundsParams.Width = u171

        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
    end)
    v3 = success_3 and err_3 or Vector2.new(math.min(374, #u166 * 16 * 0.55), 19.2)
    local v5 = v4 + 12

    u1079:text(u1106, v1.desc or "")

    u1079:rect(
        u1106,
        {0, 1, 0, 1, 24, -v5, 374, v3.Y, 0, 1}
    )

    v5 = v5 + (v3.Y + 12)
    v3 = statRows(a1, v1, a3)
    v4 = math.min(#v3, #u1130)
    local v6 = v4 * 18.8 + 16 + (v4 - 1) * 6

    u1079:rect(
        u1111,
        {0, 1, 0, 1, 24, -v5, 374, v6, 0, 1}
    )

    local v7 = nil
    local v8 = nil
    local v9 = a2

    for i, j in u1130, v7, v8 do
        u1079:show(j.nd, i <= v4)

        if i <= v4 then
            u1079:rect(
                j.nd,
                {0, 1, 0, 1, 12, -(8 + (i - 1) * 24.8), 350, 18.8, 0, 1}
            )

            u1079:rect(
                j.label,
                {0, 1, 0, 1, 0, 0, 186, 18.8, 0, 1}
            )

            u1079:rect(
                j.amount,
                {1, 1, 1, 1, 0, 0, 160, 18.8, 1, 1}
            )

            u1079:text(j.label, v3[i][1])
            u1079:text(j.amount, v3[i][2])
        end
    end

    v3 = v5 + v6 + 20
    u1079:rect(
        u1094,
        {0, 1, 0, 1, 0, 0, 422, v3, 0, 1}
    )

    local Scale = UIScale.Scale
    v5 = (v9.AbsolutePosition - Frame_2.AbsolutePosition) / Scale
    v6 = v9.AbsoluteSize.X / Scale
    v2 = v5.X - 16 - 422

    if v2 < 8 then
        v2 = v5.X + v6 + 16
    end

    v6 = Frame_2.AbsoluteSize.Y / Scale - v3 - 8
    u1079.root.Position = UDim2.fromOffset(v2, (math.clamp(v5.Y, 8, (math.max(8, v6)))))
    u1079.root.Visible = true
end

local u2578 = RobRushUI.build("ItemTooltip", Frame_2)
u2578.root.Visible = false
u2578.root.ZIndex = 70
u2578.root.AnchorPoint = Vector2.zero
u2578.root.Size = UDim2.fromOffset(0, 0)

u2578:show("DescriptionContainer", false)

local u2832 = u2578:find("KeyboardMouseContextualMenu")
u2578:show(u2832, true)

local u2618 = {}
local u2601 = {}
local u2603 = nil
local u2605 = nil

local function v34() -- Line: 835; upvalues: u2578 (val), u2603 (ref), u2605 (ref), RR_Pad (val)
    u2578.root.Visible = false

    if u2603 then
        u2603:Destroy()

        u2603 = nil
        local v1 = u2605
        u2605 = nil

        if v1 and v1.Parent and RR_Pad.active() then
            game:GetService("GuiService").SelectedObject = v1
        end
    end
end

local function showTouchMenu(a1, a2)
    -- Line: 844
    -- upvalues: RR_Pad (val), u2578 (val), u2603 (ref), u2605 (ref), u373 (ref), ScreenGui (val), u3194 (ref)
    -- upvalues: White (val), RobRushUI (val), u3009 (val), u1061 (ref), u3159 (ref), u3184 (ref), u3174 (val)
    local SelectedObject = RR_Pad.active() and game:GetService("GuiService").SelectedObject or nil
    u2578.root.Visible = false

    if u2603 then
        u2603:Destroy()

        u2603 = nil
        local v1 = u2605
        u2605 = nil

        if v1 and v1.Parent and RR_Pad.active() then
            game:GetService("GuiService").SelectedObject = v1
        end
    end

    u373()

    u2603 = Instance.new("TextButton")
    u2603.Name = "TouchItemActions"
    u2603.Text = ""
    u2603.AutoButtonColor = false
    u2603.Size = UDim2.fromScale(1, 1)
    u2603.BackgroundColor3 = Color3.new(0, 0, 0)
    u2603.BackgroundTransparency = 0.42
    u2603.ZIndex = 1800
    u2603.Parent = ScreenGui
    local u62 = os.clock()
    local u63 = false
    u3194 = u62

    u2603.Activated:Connect(function()
        -- Line: 859
        -- upvalues: RR_Pad (upval), u62 (val), u2578 (upval), u2603 (upval), u2605 (upval)
        if RR_Pad.active() and os.clock() - u62 < 0.2 then
            return
        end

        u2578.root.Visible = false

        if u2603 then
            u2603:Destroy()

            u2603 = nil
            local v1 = u2605
            u2605 = nil

            if v1 and v1.Parent and RR_Pad.active() then
                game:GetService("GuiService").SelectedObject = v1
            end
        end
    end)

    local Frame = Instance.new("Frame")
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    local u85 = if not a2 then 0 else 80
    Frame.Size = UDim2.fromOffset(math.min(if not a2 then 300 else 324, ScreenGui.AbsoluteSize.X - 12), u85 + 16 + math.ceil((#a1 + 1) / 2) * 49)
    Frame.BackgroundColor3 = Color3.fromRGB(31, 34, 31)
    Frame.ZIndex = 1801
    Frame.Parent = u2603
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = Frame

    if a2 then
        local function line(a1, a2, a3, a4, a5, a6, a7) -- Line: 875; upvalues: Frame (val)
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Name = a1
            TextLabel.Text = a2
            TextLabel.Position = a3
            TextLabel.Size = a4
            TextLabel.BackgroundTransparency = 1
            TextLabel.ZIndex = 1802
            TextLabel.Font = Enum.Font.GothamBold
            TextLabel.TextColor3 = a6
            TextLabel.TextXAlignment = a7
            TextLabel.TextSize = a5
            TextLabel.TextScaled = true
            local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
            UITextSizeConstraint.MaxTextSize = a5
            UITextSizeConstraint.Parent = TextLabel
            TextLabel.Parent = Frame
        end

        line("ItemName", a2.name, UDim2.fromOffset(14, 6), UDim2.new(1, -28, 0, 44), 19, White, Enum.TextXAlignment.Left)
        line("Quantity", "Qty  " .. RobRushUI.number(a2.count), UDim2.fromOffset(14, 51), UDim2.new(0.36, -14, 0, 26), 16, Color3.fromRGB(207, 213, 207), Enum.TextXAlignment.Left)

        local price = a2.price
        line("Total", "Total  " .. (RobRushUI.number(price)) .. "$", UDim2.new(0.36, 0, 0, 51), UDim2.new(0.64, -14, 0, 26), 18, RobRushUI.palette.Main, Enum.TextXAlignment.Right)
    end

    local function choice(a1, a2_2, a3)
        -- Line: 892
        -- upvalues: White (upval), u85 (val), a2 (val), RobRushUI (upval), Frame (val), u3009 (upval), u1061 (upval)
        -- upvalues: u3159 (upval), u62 (val), RR_Pad (upval), u63 (ref), u3184 (upval), u2578 (upval), u2603 (upval)
        -- upvalues: u2605 (upval), u3174 (upval)
        local TextButton = Instance.new("TextButton")
        TextButton.Text = a2_2
        TextButton.Name = a2_2
        TextButton.Font = Enum.Font.GothamBold
        TextButton.TextSize = 15
        TextButton.BackgroundColor3 = Color3.fromRGB(48, 54, 48)
        TextButton.TextColor3 = White
        TextButton.Size = UDim2.new(0.5, -12, 0, 44)
        TextButton.Position = UDim2.new((a1 - 1) % 2 * 0.5, 8, 0, u85 + 8 + math.floor((a1 - 1) / 2) * 49)

        if a2 then
            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0, 6)
            UICorner.Parent = TextButton

            if a3 then
                local Main = RobRushUI.palette.Main
                local v1 = Color3.fromRGB(28, 31, 28)
                TextButton.BackgroundColor3 = Main
                TextButton.TextColor3 = v1
            end
        end

        TextButton.ZIndex = 1802
        TextButton.Parent = Frame

        local function pick()
            -- Line: 908
            -- upvalues: a2 (upval), a3 (val), u3009 (upval), u1061 (upval), u3159 (upval), u62 (upval), RR_Pad (upval)
            -- upvalues: u63 (upval), u3184 (upval), u2578 (upval), u2603 (upval), u2605 (upval)
            local v1

            if a2 and a3 then
                v1 = u3009 and u3009.active()

                if v1 then
                    v1 = true

                    if u1061 == nil then
                        v1 = os.clock() - u3159 < 0.3
                    end

                    if not v1 then
                        v1 = os.clock() - u62

                        if not (v1 < 0.25) then
                            if RR_Pad.active() and os.clock() - u62 < 0.2 then
                                return
                            end

                            if u63 then
                                return
                            end

                            u63 = true
                            u3184 = os.clock()
                            u2578.root.Visible = false

                            if u2603 then
                                u2603:Destroy()

                                u2603 = nil
                                v1 = u2605
                                u2605 = nil

                                if v1 and v1.Parent and RR_Pad.active() then
                                    game:GetService("GuiService").SelectedObject = v1
                                end
                            end

                            if a3 then
                                a3()
                            end

                            return
                        end
                    end
                end

                return
            end

            if RR_Pad.active() and os.clock() - u62 < 0.2 then
                return
            end

            if u63 then
                return
            end

            u63 = true
            u3184 = os.clock()
            u2578.root.Visible = false

            if u2603 then
                u2603:Destroy()

                u2603 = nil
                v1 = u2605
                u2605 = nil

                if v1 and v1.Parent and RR_Pad.active() then
                    game:GetService("GuiService").SelectedObject = v1
                end
            end

            if a3 then
                a3()
            end
        end

        u3174[TextButton] = pick

        TextButton.Destroying:Connect(function() -- Line: 918; upvalues: u3174 (upval), TextButton (val)
            u3174[TextButton] = nil
        end)

        TextButton.Activated:Connect(pick)
    end

    for i, j in a1 do
        choice(i, j[1], j[2])
    end

    choice(#a1 + 1, "Cancel", nil)

    u2603.Selectable = false

    if RR_Pad.active() then
        pcall(function() -- Line: 925; upvalues: Frame (val)
            Frame.SelectionGroup = true
            Frame.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
            Frame.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
            Frame.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
            Frame.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
        end)

        u2605 = SelectedObject
        local TextButton = Frame:FindFirstChildWhichIsA("TextButton")

        if TextButton then
            game:GetService("GuiService").SelectedObject = TextButton
        end
    end
end

local v35 = nil
local v36 = nil

for i20, i21 in u2832.kids, v35, v36 do
    v3 = u2578:node(i21)
    v4 = v3.def.n

    if v4:sub(1, 6) ~= "Button" then
        u2571 = nil
    else
        local u2571 = #u2618 + 1

        if not u2571 then
            u2571 = nil
        end
    end

    if u2571 then
        local u2581 = u2578:find("Bg", v3)
        v6 = u2578:button(v3)

        v6.MouseEnter:Connect(function() -- Line: 946; upvalues: u2578 (val), u2581 (val), RobRushUI (val)
            u2578:color(u2581, RobRushUI.palette.Panel or Color3.fromRGB(58, 58, 55), 1)
        end)

        v6.MouseLeave:Connect(function() -- Line: 947; upvalues: u2578 (val), u2581 (val)
            u2578:color(u2581, Color3.fromRGB(38, 37, 37), 1)
        end)

        v6.Activated:Connect(function()
            -- Line: 948
            -- upvalues: u2601 (val), u2571 (val), u2578 (val), u2603 (ref), u2605 (ref), RR_Pad (val)
            local v1 = u2601[u2571]
            u2578.root.Visible = false

            if u2603 then
                u2603:Destroy()

                u2603 = nil
                local v2 = u2605
                u2605 = nil

                if v2 and v2.Parent and RR_Pad.active() then
                    game:GetService("GuiService").SelectedObject = v2
                end
            end

            if v1 then
                v1()
            end
        end)

        u2618[u2571] = {nd = v3, label = u2578:find("Text (TMP)", v3), bg = u2581}
    elseif v4 ~= "Board" and v4 ~= "BG" then
        u2578:show(v3, false)
    end
end

function u374(a1)
    -- Line: 960
    -- upvalues: u3009 (val), RR_Pad (val), showTouchMenu (val), u2618 (val), u373 (ref), u2578 (val), u2601 (val)
    -- upvalues: u2832 (val), UIScale (val), u1061 (ref), UserInputService (val), GuiService (val), Frame_2 (val)
    local v1 = u3009 and u3009.active()

    if not v1 and not RR_Pad.active() then
        v1 = math.min(#a1, #u2618)

        if v1 == 0 then
            return
        end

        u373()

        local v2 = nil
        local v3 = nil

        for i, j in u2618, v2, v3 do
            u2578:show(j.nd, i <= v1)

            if i <= v1 then
                u2578:text(j.label, v4[i][1])

                u2601[i] = v4[i][2]
                u2578:color(j.bg, Color3.fromRGB(38, 37, 37), 1)

                u2578:rect(
                    j.nd,
                    {0, 1, 0, 1, 170, -(35 + (i - 1) * 60), 320, 50, 0.5, 0.5}
                )
            end
        end

        local v5 = v1 * 50 + 20 + (v1 - 1) * 10
        u2578:rect(
            u2832,
            {0, 1, 0, 1, 0, 0, 340, v5, 0, 1}
        )

        local Scale = UIScale.Scale
        v2 = ((u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset())
            - Frame_2.AbsolutePosition)
            / Scale
        v3 = Frame_2.AbsoluteSize.X / Scale - 306 - 8
        local v6 = Frame_2.AbsoluteSize.Y / Scale - v5 * 0.9 - 8
        u2578.root.Position = UDim2.fromOffset(math.min(v2.X + 6, v3), (math.min(v2.Y + 6, v6)))
        u2578.root.Visible = true

        return
    end

    showTouchMenu(a1)
end

local function padToPocket(a1, a2) -- Line: 985; upvalues: Loot (val), LocalPlayer (val), Inventory (val), u374 (ref)
    local v1, v2
    v1, _, v2 = Loot.decode(LocalPlayer:GetAttribute("RRPockets"))
    local v3 = Loot.pockets(LocalPlayer)
    local v4 = Loot.ITEMS[a2]
    local v5 = nil

    for i = 1, v3 do
        if v1[i] == a2 and v4 and v4.stack and (v2[i] or 1) < v4.stack then
            v5 = i
            break
        end
    end

    if not v5 then
        for j = 1, v3 do
            if not v1[j] then
                v5 = j
                break
            end
        end
    end

    if v5 then
        Inventory:FireServer("pocket", a1, v5)
        return
    end

    v5 = {}

    for k = 1, v3 do
        table.insert(
            v5,
            {
                "Slot " .. k,
                function() -- Line: 1001; upvalues: Inventory (upval), a1 (val), k (val)
                    Inventory:FireServer("pocket", a1, k)
                end,
            }
        )
    end

    u374(v5)
end

local function padShown(a1) -- Line: 1007; upvalues: ScreenGui (val)
    local Parent

    while a1 do
        if a1 == ScreenGui then
            break
        end

        if a1:IsA("GuiObject") and not a1.Visible then
            return false
        end

        Parent = a1.Parent
    end

    return a1 == ScreenGui
end

local function padItem() -- Line: 1014; upvalues: u3174 (val), u2603 (ref), padShown (val)
    local SelectedObject = game:GetService("GuiService").SelectedObject

    if SelectedObject and u3174[SelectedObject] then
        return SelectedObject
    end

    local success, err = pcall(function() -- Line: 1017
        local GamepadService = game:GetService("GamepadService")
        return GamepadService.GamepadCursorEnabled and GamepadService:GetGamepadCursorPosition() or nil
    end)

    if success and typeof(err) == "Vector2" then
        local AbsolutePosition, AbsoluteSize
        local v1 = err - game:GetService("GuiService"):GetGuiInset()
        local v2 = nil
        local v3 = nil
        local v4 = nil

        for i in u3174, v3, v4 do
            AbsolutePosition = i.AbsolutePosition
            AbsoluteSize = i.AbsoluteSize

            if u2603 and not i:IsDescendantOf(u2603) then
                continue
            end

            if AbsolutePosition.X <= v1.X
                and v1.X <= AbsolutePosition.X + AbsoluteSize.X
                and AbsolutePosition.Y <= v1.Y
                and v1.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                and padShown(i) then
                if v2 then
                    return nil
                end

                v2 = i
            end
        end

        return v2
    end

    return nil
end

local u1249 = nil
local u1250 = 0

UserInputService.InputBegan:Connect(function(a1)
    -- Line: 1035
    -- upvalues: u1250 (ref), u1249 (ref), ScreenGui (val), RR_Pad (val), padItem (val)
    if a1.KeyCode ~= Enum.KeyCode.ButtonA then
        return
    end

    u1250 = os.clock()
    u1249 = ScreenGui.Enabled and RR_Pad.active() and padItem() or nil
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 1040
    -- upvalues: u1249 (ref), ScreenGui (val), RR_Pad (val), padShown (val), padItem (val), u3184 (ref), u1250 (ref)
    -- upvalues: u2603 (ref), u3194 (ref), LocalPlayer (val), u3174 (val)
    if a1.KeyCode ~= Enum.KeyCode.ButtonA then
        return
    end

    local v1 = u1249
    u1249 = nil

    if v1
        and ScreenGui.Enabled
        and RR_Pad.active()
        and padShown(v1)
        and padItem() == v1 then
        local v2 = u3184

        if u1250 - 0.05 <= v2 then
            return
        end

        if u2603 and v1:IsDescendantOf(u2603) then
            if u1250 < u3194 + 0.05 then
                return
            end

            v2 = u3174[v1]

            if v2 then
                v2()
            end

            return
        end

        if u2603 then
            return
        end

        if ScreenGui:GetAttribute("FenceOpen") and LocalPlayer:GetAttribute("RRTutorialSolo") then
            return
        end

        u3184 = os.clock()
        v2 = u3174[v1]

        if v2 then
            v2()
        end
    end
end)

local TextLabel = Instance.new("TextLabel")
TextLabel.Name = "PadLegend"
TextLabel.AnchorPoint = Vector2.new(0, 0.5)
TextLabel.Position = UDim2.new(0, 16, 0.5, 0)
TextLabel.Size = UDim2.fromOffset(300, 24)
TextLabel.BackgroundTransparency = 1
TextLabel.Font = Enum.Font.GothamMedium
TextLabel.TextSize = 16
TextLabel.TextColor3 = Color3.fromRGB(237, 233, 228)
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.Text = "A   ITEM ACTIONS"
TextLabel.ZIndex = 20
TextLabel.Visible = false
v4, v5 = pcall(function() -- Line: 1071; upvalues: u3129 (val)
    return u3129:gui("KeyboardMouseInventoryFooter")
end)

if not v4 or typeof(v5) ~= "Instance" then
    TextLabel.AnchorPoint = Vector2.new(0.5, 1)
    TextLabel.Position = UDim2.new(0.5, 0, 1, -14)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    TextLabel.TextStrokeTransparency = 0.4
    TextLabel.Parent = ScreenGui
else
    TextLabel.Parent = v5
end

function v4() -- Line: 1082; upvalues: TextLabel (val), ScreenGui (val), RR_Pad (val)
    local Enabled = ScreenGui.Enabled and RR_Pad.active()
    TextLabel.Visible = Enabled
end

;(ScreenGui:GetPropertyChangedSignal("Enabled")):Connect(v4)
;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v4)

local function overMenu()
    -- Line: 1085
    -- upvalues: u2578 (val), u2832 (val), u1061 (ref), UserInputService (val), GuiService (val)
    if not u2578.root.Visible then
        return false
    end

    local gui = u2832.gui
    local v1 = u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()
    local AbsolutePosition = gui.AbsolutePosition
    local AbsoluteSize = gui.AbsoluteSize
    local v2 = false

    if AbsolutePosition.X <= v1.X then
        v2 = false

        if v1.X <= AbsolutePosition.X + AbsoluteSize.X then
            v2 = false

            if AbsolutePosition.Y <= v1.Y then
                v2 = v1.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v2
end

local u1347 = {}

local function gridCell(a1, a2)
    -- Line: 1095
    -- upvalues: onScreen (val), visibleDrop (val), u1061 (ref), UserInputService (val), GuiService (val), UIScale (val)
    -- upvalues: COLUMNS (val)
    local v1 = a1:gui("InventoryItems")

    if onScreen(v1) then
        local v2 = visibleDrop
        local v3 = u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()

        if v2(v1, v3) then
            local Parent = v1.Parent
            local Scale = UIScale.Scale

            if Parent
                and Parent:IsA("GuiObject")
                and 0 < Parent.Size.X.Offset
                and 0 < Parent.AbsoluteSize.X then
                Scale = Parent.AbsoluteSize.X / Parent.Size.X.Offset
            end

            v2 = ((u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset())
                - v1.AbsolutePosition)
                / Scale
            v3 = math.floor(v2.X / 76)
            local v4 = math.floor(v2.Y / 76)

            if not (v3 < 0) and not (COLUMNS <= v3) and not (v4 < 0) then
                local v5 = v4 * COLUMNS + v3 + 1
                return v5 <= a2 and v5 or nil, v3, v4
            end

            return nil
        end
    end

    return nil
end

local function setShadow(a1, a2, a3) -- Line: 1111; upvalues: White (val)
    local v1 = a1:find("DragShadow")

    if not v1 then
        return
    end

    a1:show(v1, a2 ~= nil)

    if a2 then
        a1:rect(
            v1,
            {0, 1, 0, 1, a2 * 76, -a3 * 76, 74, 74, 0, 1}
        )

        a1:color(v1, White, 0.14)
    end
end

local function endDrag() -- Line: 1120; upvalues: u3214 (ref), u3129 (val), u3139 (val), u1061 (ref), u3109 (ref)
    if not u3214 then
        return
    end

    if u3214.ghost then
        u3214.ghost:Destroy()
    end

    local v1 = u3129:find("DragShadow")

    if v1 then
        u3129:show(v1, false)
    end

    v1 = u3139:find("DragShadow")

    if v1 then
        u3139:show(v1, false)
    end

    if u3214.touch then
        u1061 = nil

        if u3109 and u3109.lock then
            u3109:lock(false)
        end
    end

    u3214 = nil
end

local function startGhost()
    -- Line: 1131
    -- upvalues: Frame_2 (val), u3214 (ref), ScreenGui (val), itemIcon (val), u373 (ref)
    local Frame = Instance.new("Frame")
    Frame.Name = "DragItem"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.fromOffset(74, 74)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.ZIndex = 80
    local Visible = Frame_2.Visible

    if not Visible then
        local cell = u3214.cell
            and u3214.cell.root and u3214.cell.root.AbsoluteSize
        local X = cell and 4 < cell.X and cell.X or 64
        Frame.Size = UDim2.fromOffset(X, X)
        Frame.ZIndex = 1700
        Frame.Parent = ScreenGui
    else
        Frame.Parent = Frame_2
    end

    itemIcon(Frame, u3214.id, not Visible, 70)

    u3214.ghost = Frame

    if u3214.cell then
        u3214.cell:alpha(u3214.cell.top, 0.35)
    end

    u373()
end

local u1384 = nil
local u1385 = nil

local function v37(a1, a2) -- Line: 1156; upvalues: u3413 (ref), u1347 (val), COLUMNS (val), u989 (ref), u1384 (ref)
    if u3413 and a2 ~= "cash_1" and not table.find(u1347, a1) then
        local v1 = #u1347

        if not (7 * COLUMNS <= v1) then
            table.insert(u1347, a1)

            u989 = nil
            u1384()
        end
    end
end

local function padFocusFirst()
    -- Line: 1162
    -- upvalues: UserInputService (val), u3413 (ref), LocalPlayer (val), ScreenGui (val), Loot (val), u2809 (val)
    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and u3413 then
        local v1 = true

        if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
            v1 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
        end

        if v1 then
            task.defer(function()
                -- Line: 1164
                -- upvalues: u3413 (upval), LocalPlayer (upval), ScreenGui (upval), Loot (upval), u2809 (upval)
                if u3413 then
                    local v1 = true

                    if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
                        v1 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
                    end

                    if v1 then
                        local GuiButton, v2
                        local GuiService = game:GetService("GuiService")
                        local SelectedObject = GuiService.SelectedObject

                        if SelectedObject and SelectedObject:IsDescendantOf(ScreenGui) then
                            return
                        end

                        for i = 1, LocalPlayer:GetAttribute("RRSlots") or Loot.SLOTS do
                            v2 = u2809[i]
                            GuiButton = v2 and v2.root:FindFirstChildWhichIsA("GuiButton", true)

                            if GuiButton and GuiButton.Selectable then
                                GuiService.SelectedObject = GuiButton
                                return
                            end
                        end
                    end
                end
            end)
        end
    end
end

local function refreshBag()
    -- Line: 1176
    -- upvalues: u2809 (val), Loot (val), LocalPlayer (val), COLUMNS (val), u3129 (val), u2815 (val), drawGrid (val)
    -- upvalues: u1347 (val), makeCell (val), u3413 (ref), u3009 (val), u1061 (ref), u3159 (ref), endDrag (val)
    -- upvalues: u989 (ref), u1384 (ref), u3214 (ref), u372 (ref), u3244 (ref), u373 (ref), UserInputService (val)
    -- upvalues: GuiService (val), touchHold (val), itemActions (val), u3419 (ref), RR_Pad (val), quickSend (val)
    -- upvalues: u1385 (ref), UseItem (val), ReplicatedStorage (val), Inventory (val), padToPocket (val)
    -- upvalues: openSplit (val), u374 (ref), RobRushUI (val)
    local Attribute, u181, v1, v2
    local v3 = u2809

    for i, j in v3 do
        j:destroy()
    end

    table.clear(v3)

    v3, _, u181 = Loot.decode(LocalPlayer:GetAttribute("RRInv"))
    local SLOTS = LocalPlayer:GetAttribute("RRSlots") or Loot.SLOTS

    u3129:rect(
        "Content",
        {
            0,
            1,
            0,
            1,
            0,
            0,
            456,
            math.max(682, (math.ceil(SLOTS / COLUMNS)) * 76),
            0,
            1,
        }
    )

    if #u2815 ~= SLOTS then
        drawGrid(u3129, u2815, SLOTS)
    end

    local v4 = u3129:gui("InventoryItems")
    local v5 = 0
    local v6 = 0

    for k = 1, SLOTS do
        local u79 = v3[k]
        local u83 = u79

        if u83 then
            u83 = Loot.ITEMS[u79]
        end

        if u83 then
            v6 = v6 + 1

            if u79 ~= "cash_1" then
                v5 = v5 + Loot.worth(u79, u181[k])
            end

            if not table.find(u1347, k) then
                v2 = u79
                Attribute = if u79 ~= "cash_1" then
                    u83.stack and u181[k] or nil
                else
                    LocalPlayer:GetAttribute("RRDirtyCash") or 0
                local u133 = makeCell(v4, v2, k, Attribute)
                u2809[k] = u133
                v1 = u133:button(u133.top)

                if u3413 then
                    v2 = true

                    if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
                        v2 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
                    end

                    if v2 then
                        if u79 ~= "cash_1" then
                            v1.Selectable = true
                            v1.Activated:Connect(function(a1)
                                -- Line: 1197
                                -- upvalues: u3009 (upval), u1061 (upval), u3159 (upval), LocalPlayer (upval)
                                -- upvalues: endDrag (upval), k (val), u79 (val), u3413 (upval), u1347 (upval)
                                -- upvalues: COLUMNS (upval), u989 (upval), u1384 (upval)
                                if a1 then
                                    local v1
                                    local v2 = u3009 and u3009.active()

                                    if v2 and a1.UserInputType == Enum.UserInputType.Touch then
                                        v2 = true

                                        if u1061 == nil then
                                            v2 = os.clock() - u3159 < 0.3
                                        end

                                        if not v2 then
                                            endDrag()

                                            if u3413
                                                and u79 ~= "cash_1"
                                                and not table.find(u1347, k) then
                                                v1 = #u1347

                                                if 7 * COLUMNS <= v1 then
                                                    return
                                                end

                                                table.insert(u1347, k)

                                                u989 = nil
                                                u1384()
                                            end

                                            return
                                        end
                                    end

                                    v2 = true

                                    if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
                                        v2 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
                                    end

                                    if v2 and a1.KeyCode == Enum.KeyCode.ButtonA then
                                        endDrag()

                                        if u3413 and u79 ~= "cash_1" and not table.find(u1347, k) then
                                            v1 = #u1347

                                            if 7 * COLUMNS <= v1 then
                                                return
                                            end

                                            table.insert(u1347, k)

                                            u989 = nil
                                            u1384()
                                        end
                                    end
                                end
                            end)
                        end
                    elseif u3009 and u79 ~= "cash_1" then
                        v1.Selectable = true
                        v1.Activated:Connect(function(a1)
                            -- Line: 1197
                            -- upvalues: u3009 (upval), u1061 (upval), u3159 (upval), LocalPlayer (upval)
                            -- upvalues: endDrag (upval), k (val), u79 (val), u3413 (upval), u1347 (upval)
                            -- upvalues: COLUMNS (upval), u989 (upval), u1384 (upval)
                            if a1 then
                                local v1
                                local v2 = u3009 and u3009.active()

                                if v2 and a1.UserInputType == Enum.UserInputType.Touch then
                                    v2 = true

                                    if u1061 == nil then
                                        v2 = os.clock() - u3159 < 0.3
                                    end

                                    if not v2 then
                                        endDrag()

                                        if u3413 and u79 ~= "cash_1" and not table.find(u1347, k) then
                                            v1 = #u1347

                                            if 7 * COLUMNS <= v1 then
                                                return
                                            end

                                            table.insert(u1347, k)

                                            u989 = nil
                                            u1384()
                                        end

                                        return
                                    end
                                end

                                v2 = true

                                if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
                                    v2 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
                                end

                                if v2 and a1.KeyCode == Enum.KeyCode.ButtonA then
                                    endDrag()

                                    if u3413 and u79 ~= "cash_1" and not table.find(u1347, k) then
                                        v1 = #u1347

                                        if 7 * COLUMNS <= v1 then
                                            return
                                        end

                                        table.insert(u1347, k)

                                        u989 = nil
                                        u1384()
                                    end
                                end
                            end
                        end)
                    end
                end

                v1.MouseEnter:Connect(function()
                    -- Line: 1204
                    -- upvalues: u3214 (upval), u372 (upval), u79 (val), u133 (val), k (val), u181 (val)
                    if not u3214 then
                        u372(u79, u133.root)
                    end

                    quickOver("bag", k, u79, u181[k])
                end)

                v1.MouseLeave:Connect(function()
                    -- Line: 1208
                    -- upvalues: u3244 (upval), u133 (val), u373 (upval), k (val)
                    if u3244 == u133.root then
                        u373()
                    end

                    quickOut("bag", k)
                end)

                v1.SelectionGained:Connect(function() -- Line: 1213; upvalues: k (val), u79 (val), u181 (val)
                    quickOver("bag", k, u79, u181[k])
                end)

                v1.SelectionLost:Connect(function() -- Line: 1214; upvalues: k (val)
                    quickOut("bag", k)
                end)

                v1.MouseButton1Down:Connect(function()
                    -- Line: 1215
                    -- upvalues: u3009 (upval), UserInputService (upval), u3214 (upval), k (val), u79 (val)
                    -- upvalues: u1061 (upval), GuiService (upval), u133 (val)
                    if not (u3009 and u3009.active())
                        and (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Touch then
                        u3214 = {
                            kind = "bag",
                            slot = k,
                            id = u79,
                            at = u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset(),
                            cell = u133,
                        }
                    end
                end)

                v1.InputBegan:Connect(function(a1)
                    -- Line: 1219
                    -- upvalues: touchHold (upval), k (val), u79 (val), u133 (val)
                    touchHold(
                        a1,
                        {kind = "bag", slot = k, id = u79, cell = u133}
                    )
                end)

                itemActions(
                    v1,
                    function()
                        -- Line: 1220
                        -- upvalues: u3413 (upval), u79 (val), u1347 (upval), k (val), COLUMNS (upval), u1384 (upval)
                        -- upvalues: u3419 (upval), u3009 (upval), RR_Pad (upval), quickSend (upval), u83 (val)
                        -- upvalues: u1385 (upval), UseItem (upval), ReplicatedStorage (upval), LocalPlayer (upval)
                        -- upvalues: Inventory (upval), padToPocket (upval), u181 (val), openSplit (upval), u374 (upval)
                        local v1 = {}

                        if u3413 and u79 ~= "cash_1" then
                            table.insert(
                                v1,
                                {
                                    "Sell",
                                    function()
                                        -- Line: 1223
                                        -- upvalues: u1347 (upval), k (upval), COLUMNS (upval), u1384 (upval)
                                        if not table.find(u1347, k) and #u1347 < 7 * COLUMNS then
                                            table.insert(u1347, k)
                                        end

                                        u1384()
                                    end,
                                }
                            )
                        end

                        if u3419 and u3419.trader then
                            v1 = {}
                        end

                        local v2 = u3009 and u3009.active()

                        if v2 then
                            if u3419 and not u3419.trader and u3419.node then
                                if u79 ~= "cash_1" or u3419.state == "storage_box" then
                                    table.insert(
                                        v1,
                                        {
                                            "Store",
                                            function()
                                                -- Line: 1230
                                                -- upvalues: quickSend (upval), k (upval), u79 (upval)
                                                quickSend({kind = "bag", slot = k, id = u79})
                                            end,
                                        }
                                    )
                                end
                            end
                        elseif RR_Pad.active() and u3419 and not u3419.trader and u3419.node then
                            if u79 ~= "cash_1" or u3419.state == "storage_box" then
                                table.insert(
                                    v1,
                                    {
                                        "Store",
                                        function() -- Line: 1230; upvalues: quickSend (upval), k (upval), u79 (upval)
                                            quickSend({kind = "bag", slot = k, id = u79})
                                        end,
                                    }
                                )
                            end
                        end

                        if u83.pocket and u83.kind ~= "grenade" then
                            table.insert(
                                v1,
                                {
                                    "Use",
                                    function() -- Line: 1232; upvalues: u1385 (upval), UseItem (upval), k (upval)
                                        u1385(false)
                                        UseItem:Fire("bag", k)
                                    end,
                                }
                            )
                        end

                        if u83.kind == "key" then
                            if not u3419 or not u3419.trader then
                                table.insert(
                                    v1,
                                    {
                                        "Show on Map",
                                        function() -- Line: 1234; upvalues: u1385 (upval)
                                            u1385(false)

                                            task.delay(
                                                0.2,
                                                function() -- Line: 1236
                                                    local CityMapClient = script.Parent:FindFirstChild("CityMapClient")
                                                        and script.Parent.CityMapClient:FindFirstChild("RRShowOnMap")

                                                    if CityMapClient then
                                                        CityMapClient:Fire()
                                                    end
                                                end
                                            )
                                        end,
                                    }
                                )
                            end
                        end

                        if u83.kind == "carpart" then
                            if not u3419 or not u3419.trader then
                                table.insert(
                                    v1,
                                    {
                                        "Install",
                                        function()
                                            -- Line: 1242
                                            -- upvalues: u1385 (upval), ReplicatedStorage (upval), k (upval)
                                            u1385(false)
                                            ;((ReplicatedStorage:WaitForChild("RobRushCars")):WaitForChild("CarExtra")):FireServer("install", k)
                                        end,
                                    }
                                )
                            end
                        end

                        if u83.slot then
                            v2 = LocalPlayer:GetAttribute("RREq_weapon_0")
                            local Attribute = LocalPlayer:GetAttribute("RREq_weapon_1")

                            if not RR_Pad.active()
                                or u83.kind ~= "weapon"
                                or v2 == nil
                                or v2 == ""
                                or Attribute == nil
                                or Attribute == "" then
                                table.insert(
                                    v1,
                                    {
                                        "Equip",
                                        function() -- Line: 1250; upvalues: Inventory (upval), k (upval)
                                            Inventory:FireServer("equip", k)
                                        end,
                                    }
                                )
                            else
                                table.insert(
                                    v1,
                                    {
                                        "Equip Slot 1",
                                        function() -- Line: 1247; upvalues: Inventory (upval), k (upval)
                                            Inventory:FireServer("equip", k, "weapon_0")
                                        end,
                                    }
                                )

                                table.insert(
                                    v1,
                                    {
                                        "Equip Slot 2",
                                        function() -- Line: 1248; upvalues: Inventory (upval), k (upval)
                                            Inventory:FireServer("equip", k, "weapon_1")
                                        end,
                                    }
                                )
                            end
                        end

                        if RR_Pad.active() and u83.pocket then
                            table.insert(
                                v1,
                                {
                                    "Quick Slot",
                                    function() -- Line: 1254; upvalues: padToPocket (upval), k (upval), u79 (upval)
                                        padToPocket(k, u79)
                                    end,
                                }
                            )
                        end

                        if u83.stack and 1 < (u181[k] or 1) then
                            table.insert(
                                v1,
                                {
                                    "Split",
                                    function()
                                        -- Line: 1256
                                        -- upvalues: openSplit (upval), k (upval), u79 (upval), u181 (upval)
                                        openSplit(k, u79, u181[k] or 1)
                                    end,
                                }
                            )
                        end

                        if u79 ~= "cash_1" then
                            table.insert(
                                v1,
                                {
                                    "Drop",
                                    function() -- Line: 1257; upvalues: Inventory (upval), k (upval)
                                        Inventory:FireServer("drop", k)
                                    end,
                                }
                            )
                        end

                        u374(v1)
                    end,
                    function() -- Line: 1259; upvalues: u3413 (upval)
                        return not u3413
                    end
                )
            end
        end
    end

    u3129:text("TotalCostText", v5 > 0 and (RobRushUI.number(v5)) .. "$" or "")

    return v3, v6, SLOTS, u181
end

local isCity = require(ReplicatedStorage:WaitForChild("RobRushPlace")).isCity
local RRWipeCore = require(ReplicatedStorage:WaitForChild("RRWipeCore"))
local RRShopCore = require(ReplicatedStorage:WaitForChild("RRShopCore"))
local u1472 = 0

u3139:rect(
    1439,
    {1, 0.5, 1, 0.5, -24.5, 6, 80, 20, 1, 0.5}
)

u3139:rect(
    1447,
    {1, 0.5, 1, 0.5, 85, 0, 80, 18, 1, 0.5}
)

local function u1503(a1)
    -- Line: 1276
    -- upvalues: u1472 (ref), isCity (val), LocalPlayer (val), RRWipeCore (val), RRShopCore (val), u3139 (val)
    -- upvalues: RobRushUI (val)
    u1472 = a1
    local Attribute = isCity and LocalPlayer:GetAttribute("RRSellBonus") or 0
    local v1 = a1 + math.floor(a1 * Attribute + 0.5)
    local pay = RRWipeCore.BY.pay
    local v2 = math.clamp(math.floor((tonumber((LocalPlayer:GetAttribute("RRSkillPts")))) or 0), 0, RRWipeCore.RATES.MAX_POINTS)
    local v3 = if not RRWipeCore.off() then
        math.clamp(math.floor((tonumber((LocalPlayer:GetAttribute(pay.attr)))) or 0), 0, (math.min(v2, RRWipeCore.RATES.MAX_PER_SKILL)))
    else
        0
    v2 = LocalPlayer:GetAttribute("RRVip") == true
    local v4 = pay.per * v3
    local v5 = v2 and tonumber((RRShopCore.vipNow()).sell) or 0
    local v6 = v4 + v5
    v3 = v1

    if v6 > 0 then
        local v7 = math.floor(v1 * (1 + v6) + 0.5)

        if not (v7 <= v1 * (if not v2 then 1.25 else 1.3) + 1) then
            v6 = 0
        else
            v3 = v7
        end
    end

    v6 = "+"
        .. (((string.format("%.2f", ((1 + Attribute) * (1 + v6) - 1) * 100)):gsub("0+$", "")):gsub("%.$", ""))
            .. "%"
    u3139:text("DirtyCashLabel", (RobRushUI.number(a1)) .. "$")
    u3139:text(1439, v6)
    u3139:text(1447, v6)
    u3139:text("DirtyBonusCashLabel", (RobRushUI.number(v3 - a1)) .. "$")
    u3139:text("DirtySumCashLabel", (RobRushUI.number(v3)) .. "$")
end

local function v38() -- Line: 1299; upvalues: u3404 (ref), u3413 (ref), u1503 (ref), u1472 (ref), u3109 (ref)
    if u3404 and u3413 then
        u1503(u1472)

        if u3109 then
            u3109:refresh()
        end
    end
end

for i22, i23 in {"RRSellBonus", "RRVip", "RRSkillPts", RRWipeCore.BY.pay.attr} do
    (LocalPlayer:GetAttributeChangedSignal(i23)):Connect(v38)
end

for i24, i25 in {"RRWipeOff", "RRShopMode"} do
    (workspace:GetAttributeChangedSignal(i25)):Connect(v38)
end

local function refreshSale(a1, a2)
    -- Line: 1311
    -- upvalues: u2812 (val), u3139 (val), u1347 (val), Loot (val), makeCell (val), LocalPlayer (val), u3009 (val)
    -- upvalues: u1061 (ref), u3159 (ref), endDrag (val), u989 (ref), u1384 (ref), u3214 (ref), u372 (ref), u3244 (ref)
    -- upvalues: u373 (ref), UserInputService (val), GuiService (val), touchHold (val), u374 (ref), RR_Pad (val)
    -- upvalues: u1503 (ref), ScreenGui (val), padFocusFirst (val)
    local v1, v2, v3, v4
    local v5 = u2812

    for i, j in v5 do
        j:destroy()
    end

    table.clear(v5)

    v5 = u3139:gui("InventoryItems")
    local v6 = 0
    local v7 = a1

    for k = #u1347, 1, -1 do
        v4 = v7[u1347[k]]

        if not v4 or v4 == "cash_1" or not Loot.ITEMS[v4] then
            table.remove(u1347, k)
        end
    end

    local v8 = nil
    local v9 = nil

    for n, m in u1347, v8, v9 do
        local u78 = v7[m]
        v6 = v6 + Loot.worth(u78, a2[m])
        v3 = Loot.ITEMS[u78].stack and a2[m] or nil
        local u106 = makeCell(v5, u78, n, v3)
        u2812[n] = u106
        v1 = u106:button(u106.top)
        v2 = true

        if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
            v2 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
        end

        if v2 or u3009 then
            v1.Selectable = true
            v1.Activated:Connect(function(a1)
                -- Line: 1327
                -- upvalues: u3009 (upval), u1061 (upval), u3159 (upval), LocalPlayer (upval), endDrag (upval)
                -- upvalues: u1347 (upval), m (val), u989 (upval), u1384 (upval)
                if a1 then
                    local v1 = u3009 and u3009.active()

                    if not v1 or a1.UserInputType ~= Enum.UserInputType.Touch then
                        v1 = true

                        if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
                            v1 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
                        end

                        if v1 and a1.KeyCode == Enum.KeyCode.ButtonA then
                            endDrag()

                            v1 = table.find(u1347, m)

                            if v1 then
                                table.remove(u1347, v1)

                                u989 = nil
                                u1384()
                            end
                        end
                    else
                        v1 = true

                        if u1061 == nil then
                            v1 = os.clock() - u3159 < 0.3
                        end

                        if not v1 then
                            endDrag()

                            v1 = table.find(u1347, m)

                            if v1 then
                                table.remove(u1347, v1)

                                u989 = nil
                                u1384()
                            end
                        else
                            v1 = true

                            if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
                                v1 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
                            end

                            if v1 and a1.KeyCode == Enum.KeyCode.ButtonA then
                                endDrag()

                                v1 = table.find(u1347, m)

                                if v1 then
                                    table.remove(u1347, v1)

                                    u989 = nil
                                    u1384()
                                end
                            end
                        end
                    end
                end
            end)
        end

        v1.MouseEnter:Connect(function()
            -- Line: 1335
            -- upvalues: u3214 (upval), u372 (upval), u78 (val), u106 (val), m (val), a2 (val)
            if not u3214 then
                u372(u78, u106.root)
            end

            quickOver("sale", m, u78, a2[m])
        end)

        v1.MouseLeave:Connect(function() -- Line: 1336; upvalues: u3244 (upval), u106 (val), u373 (upval), m (val)
            if u3244 == u106.root then
                u373()
            end

            quickOut("sale", m)
        end)

        v1.SelectionGained:Connect(function() -- Line: 1337; upvalues: m (val), u78 (val), a2 (val)
            quickOver("sale", m, u78, a2[m])
        end)

        v1.SelectionLost:Connect(function() -- Line: 1338; upvalues: m (val)
            quickOut("sale", m)
        end)

        v1.MouseButton1Down:Connect(function()
            -- Line: 1339
            -- upvalues: u3009 (upval), UserInputService (upval), u3214 (upval), m (val), u78 (val), u1061 (upval)
            -- upvalues: GuiService (upval), u106 (val)
            if not (u3009 and u3009.active())
                and (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Touch then
                u3214 = {
                    kind = "sale",
                    slot = m,
                    id = u78,
                    at = u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset(),
                    cell = u106,
                }
            end
        end)

        v1.InputBegan:Connect(function(a1) -- Line: 1343; upvalues: touchHold (upval), m (val), u78 (val), u106 (val)
            touchHold(
                a1,
                {kind = "sale", slot = m, id = u78, cell = u106}
            )
        end)

        local function saleMenu() -- Line: 1344; upvalues: u374 (upval), u1347 (upval), m (val), u1384 (upval)
            u374({
                {
                    "Take",
                    function() -- Line: 1345; upvalues: u1347 (upval), m (upval), u1384 (upval)
                        local v1 = table.find(u1347, m)

                        if v1 then
                            table.remove(u1347, v1)
                        end

                        u1384()
                    end,
                },
            })
        end

        v1.MouseButton2Click:Connect(saleMenu)

        v1.Activated:Connect(function(a1) -- Line: 1352; upvalues: RR_Pad (upval), LocalPlayer (upval), saleMenu (val)
            if a1 and a1.KeyCode == Enum.KeyCode.ButtonA and RR_Pad.active() then
                local v1 = true

                if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
                    v1 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
                end

                if not v1 then
                    saleMenu()
                end
            end
        end)
    end

    u1503(v6)
    ScreenGui:SetAttribute("OfferedCount", #u1347)
    padFocusFirst()
end

local u1561 = {
    ["Assault Rifle"] = "Rifles",
    ["Submachine Gun"] = "Submachine Guns",
    Shotgun = "Shotguns",
    Pistol = "Pistols",
    Ammo = "Ammo",
    Armor = "Armor",
    Bag = "Bags",
    Belt = "Belts",
    Medicine = "Medicine",
    Grenade = "Grenades",
    Tool = "Tools",
    ["Car Part"] = "Modifications",
    ["Helicopter Key"] = "Helicopters",
}
local Frame_3 = Instance.new("Frame")
Frame_3.Name = "ShopCategories"
Frame_3.BackgroundTransparency = 1
Frame_3.AnchorPoint = Vector2.new(0, 0)
Frame_3.Size = UDim2.fromOffset(700, 30)
Frame_3.ZIndex = 30
Frame_3.Visible = false
local v39 = Instance.new("UIListLayout")
v39.FillDirection = Enum.FillDirection.Horizontal
v39.Padding = UDim.new(0, 6)
v39.Parent = Frame_3

local function traderPages() -- Line: 1374; upvalues: Loot (val), u3419 (ref), u1561 (val)
    local v1
    local v2 = {}
    local v3 = {}
    local items = Loot.SHOPS[u3419.shop].items
    local v4 = nil
    local v5 = nil

    for i, j in items, v4, v5 do
        v1 = u1561[Loot.ITEMS[j].type] or "Other"

        if not v3[v1] then
            v3[v1] = {name = v1, items = {}}
            table.insert(v2, v3[v1])
        end

        table.insert(v3[v1].items, j)
    end

    return v2
end

local function u1600()
    -- Line: 1383
    -- upvalues: traderPages (val), u3419 (ref), Frame_3 (val), RobRushUI (val), White (val), u1384 (ref)
    local Main, TextButton
    local v1 = traderPages()
    u3419.page = math.clamp(u3419.page or 1, 1, #v1)

    for i, j in Frame_3:GetChildren() do
        if j:IsA("TextButton") then
            j:Destroy()
        end
    end

    local v2 = nil
    local v3 = nil

    for k, n in v1, v2, v3 do
        TextButton = Instance.new("TextButton")
        TextButton.AutoButtonColor = false
        Main = not (k ~= u3419.page) and RobRushUI.palette.Main
            or Color3.fromRGB(38, 37, 37)
        TextButton.BackgroundColor3 = Main
        TextButton.BorderSizePixel = 0
        TextButton.FontFace = RobRushUI.fonts.A
        TextButton.TextSize = 16
        TextButton.TextColor3 = not (k ~= u3419.page) and Color3.fromRGB(23, 21, 20) or White
        TextButton.Text = n.name
        TextButton.Size = UDim2.fromOffset(RobRushUI.textWidth(n.name, 16) + 22, 30)
        TextButton.LayoutOrder = k
        TextButton.ZIndex = 31
        TextButton.Parent = Frame_3

        TextButton.Activated:Connect(function() -- Line: 1400; upvalues: u3419 (upval), k (val), u1384 (upval)
            u3419.page = k
            u1384()
        end)
    end

    return v1[u3419.page].items
end

local function showTouchOffer(a1, a2)
    -- Line: 1405
    -- upvalues: u3419 (ref), Loot (val), u3009 (val), u3404 (ref), showTouchMenu (val), Inventory (val)
    local u2 = u3419
    local u5 = Loot.ITEMS[a2]

    if u3009 and u3009.active() and u3404 and u2 and u2.trader == a1 and u5 then
        local price = Loot.shopPrice(a2, u2.shop)

        if not price then
            price = u5.price
        end

        if not price then
            return
        end

        local lot = u5.stack and u5.lot or 1
        showTouchMenu(
            {
                {
                    "Buy",
                    function()
                        -- Line: 1411
                        -- upvalues: u3404 (upval), u3419 (upval), u2 (val), a1 (val), Loot (upval), a2 (val), u5 (val)
                        -- upvalues: price (val), Inventory (upval)
                        if u3404
                            and u3419 == u2
                            and a1.Parent
                            and (a1:GetAttribute("Shop")) == u2.shop then
                            local price_2 = Loot.shopPrice(a2, u2.shop) or u5.price

                            if price_2 == price then
                                Inventory:FireServer("buy", a1, a2)
                            end
                        end
                    end,
                },
            },
            {name = u5.name, count = lot, price = price}
        )
    end
end

local function refreshExt()
    -- Line: 1418
    -- upvalues: u2803 (val), u3419 (ref), u1600 (ref), u3384 (ref), drawGrid (val), u3314 (val), u2806 (val)
    -- upvalues: COLUMNS (val), ScrollingFrame (val), u3009 (val), Loot (val), makeCell (val), RobRushUI (val)
    -- upvalues: u3214 (ref), u372 (ref), u3244 (ref), u373 (ref), UserInputService (val), u1061 (ref), GuiService (val)
    -- upvalues: touchHold (val), itemActions (val), showTouchOffer (val), u374 (ref), Inventory (val), u3364 (val)
    local GothamBold, ItemIcon, Main, TextLabel, v1, v2, v3, v4, v5
    local v6 = u2803
    local v7 = v6

    for i, j in v7 do
        j:destroy()
    end

    table.clear(v6)

    if not u3419 then
        return
    end

    if u3419.trader then
        u3419.cells = u1600()
    end

    v6 = if not u3419.trader then
        math.clamp(math.floor((tonumber(u3419.n)) or 36), 1, 300)
    else
        36

    if v6 ~= u3384 then
        u3384 = v6
        drawGrid(u3314, u2806, v6)

        v7 = math.ceil(v6 / COLUMNS)
        local Parent = u3314:gui("InventoryItems").Parent
        Parent.AnchorPoint = Vector2.zero
        Parent.Position = UDim2.new()
        Parent.Size = UDim2.fromOffset(COLUMNS * 76, v7 * 76)
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v7 * 76)
    end

    v7 = u3314:gui("InventoryItems")
    local trader_2 = u3419.trader and u3009 and u3009.active()
    local v8 = u3314:gui("InventoryCellsBg")
    v8.Visible = not trader_2
    v8 = 0

    for k = 1, v6 do
        local u94 = u3419.cells[k]
        v5 = u94 and Loot.ITEMS[u94]

        if v5 then
            local counts = u3419.counts

            if counts then
                counts = u3419.counts[k]
            end

            v1 = if u94 ~= "cash_1" then
                Loot.worth(u94, counts)
            else
                if not counts then Loot.worth(u94, counts) else counts
            v8 = v8 + v1
            v2 = v7
            v3 = k
            v4 = if v5.stack then counts or nil else not (u94 ~= "cash_1") and counts or nil
            local u158 = makeCell(v2, u94, v3, v4)
            u2803[k] = u158

            if trader_2 then
                u158:rect(
                    u158.top,
                    {0, 1, 0, 1, (k - 1) % 3 * 152, -((k - 1) // 3 * 100), 148, 96, 0, 1}
                )

                ItemIcon = (u158:gui(1557)):FindFirstChild("ItemIcon")

                if ItemIcon then
                    v3 = UDim2.new(0.5, 0, 0.5, -14)
                    v4 = UDim2.fromOffset(136, 62)
                    ItemIcon.Position = v3
                    ItemIcon.Size = v4
                    v2 = ItemIcon:FindFirstChildWhichIsA("TextLabel")

                    if v2 then
                        ItemIcon.ImageTransparency = 1
                        v3 = UDim2.fromScale(0.5, 1)
                        v4 = UDim2.fromScale(1, 1)
                        v2.Position = v3
                        v2.Size = v4
                        v2.TextScaled = true
                        v2.TextWrapped = true
                    end
                end

                TextLabel = Instance.new("TextLabel")
                TextLabel.Name = "ShopPrice"
                TextLabel.Text = (RobRushUI.number(Loot.shopPrice(u94, u3419.shop) or v5.price))
                    .. "$"
                GothamBold = Enum.Font.GothamBold
                Main = RobRushUI.palette.Main
                TextLabel.Font = GothamBold
                TextLabel.TextColor3 = Main
                TextLabel.TextScaled = true
                v3 = UDim2.new(0, 2, 1, -28)
                v4 = UDim2.new(1, -4, 0, 26)
                TextLabel.Position = v3
                TextLabel.Size = v4
                TextLabel.ZIndex = 32
                TextLabel.BorderSizePixel = 0
                TextLabel.BackgroundColor3 = Color3.fromRGB(29, 32, 29)
                TextLabel.Parent = u158.root
            end

            v2 = u158:button(u158.top)
            local trader = u3419.trader

            v2.MouseEnter:Connect(function()
                -- Line: 1468
                -- upvalues: u3214 (upval), u372 (upval), u94 (val), u158 (val), trader (val), k (val), counts (val)
                if not u3214 then
                    u372(u94, u158.root, trader ~= nil)
                end

                quickOver("ext", k, u94, counts)
            end)

            v2.MouseLeave:Connect(function() -- Line: 1472; upvalues: u3244 (upval), u158 (val), u373 (upval), k (val)
                if u3244 == u158.root then
                    u373()
                end

                quickOut("ext", k)
            end)

            v2.SelectionGained:Connect(function() -- Line: 1476; upvalues: k (val), u94 (val), counts (val)
                quickOver("ext", k, u94, counts)
            end)

            v2.SelectionLost:Connect(function() -- Line: 1477; upvalues: k (val)
                quickOut("ext", k)
            end)

            v2.MouseButton1Down:Connect(function()
                -- Line: 1478
                -- upvalues: u3009 (upval), UserInputService (upval), u3214 (upval), k (val), u94 (val), u1061 (upval)
                -- upvalues: GuiService (upval), u158 (val)
                if not (u3009 and u3009.active())
                    and (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Touch then
                    u3214 = {
                        kind = "ext",
                        slot = k,
                        id = u94,
                        at = u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset(),
                        cell = u158,
                    }
                end
            end)

            v2.InputBegan:Connect(function(a1)
                -- Line: 1482
                -- upvalues: touchHold (upval), k (val), u94 (val), u158 (val)
                touchHold(
                    a1,
                    {kind = "ext", slot = k, id = u94, cell = u158}
                )
            end)

            itemActions(
                v2,
                function()
                    -- Line: 1483
                    -- upvalues: u3419 (upval), trader (val), u3009 (upval), showTouchOffer (upval), u94 (val)
                    -- upvalues: u374 (upval), Inventory (upval), k (val)
                    local node = u3419

                    if node then
                        node = u3419.node
                    end

                    if trader and u3009 and u3009.active() then
                        showTouchOffer(trader, u94)
                        return
                    end

                    if trader then
                        u374({
                            {
                                "Buy",
                                function() -- Line: 1488; upvalues: Inventory (upval), trader (upval), u94 (upval)
                                    Inventory:FireServer("buy", trader, u94)
                                end,
                            },
                        })
                        return
                    end

                    u374({
                        {
                            "Take",
                            function() -- Line: 1490; upvalues: node (val), Inventory (upval), k (upval)
                                if node then
                                    Inventory:FireServer("take", node, k)
                                end
                            end,
                        },
                    })
                end
            )
        end
    end

    u3314:text("MainHeaderText", u3419.name)

    pcall(function() -- Line: 1497; upvalues: u3314 (upval), u3419 (upval)
        u3314:show("TimerText", u3419.timer ~= nil)
        u3314:show("OwnerLabel", u3419.owner ~= nil)

        if u3419.owner then
            u3314:text("OwnerLabel", u3419.owner)
        end

        if u3419.timer then
            local v1 = math.max(0, (math.ceil(u3419.timer - (workspace:GetServerTimeNow()))))
            u3314:text("TimerText", (string.format("%02d:%02d", v1 // 60, v1 % 60)))
        end
    end)

    u3314:text("TotalCostText", v8 > 0 and not u3419.trader and (RobRushUI.number(v8)) .. "$" or "")
    u3314:show(u3364, u3419.trader == nil)
end

task.spawn(function() -- Line: 1509; upvalues: u3419 (ref), u3314 (val)
    while true do
        task.wait(1)

        if u3419 and u3419.timer then
            pcall(function() -- Line: 1513; upvalues: u3419 (upval), u3314 (upval)
                local v1 = math.max(0, (math.ceil(u3419.timer - (workspace:GetServerTimeNow()))))
                u3314:text("TimerText", (string.format("%02d:%02d", v1 // 60, v1 % 60)))
            end)
        end
    end
end)

function u1384()
    -- Line: 1520
    -- upvalues: endDrag (val), u373 (ref), u2578 (val), u2603 (ref), u2605 (ref), RR_Pad (val), refreshBag (val)
    -- upvalues: u3413 (ref), refreshSale (val), u3404 (ref), u3149 (ref), refreshExt (val), Hud (val), u3119 (ref)
    -- upvalues: u3109 (ref)
    local v1, v2, v3, v4
    endDrag()
    u373()

    u2578.root.Visible = false

    if u2603 then
        u2603:Destroy()

        u2603 = nil
        v1 = u2605
        u2605 = nil

        if v1 and v1.Parent and RR_Pad.active() then
            game:GetService("GuiService").SelectedObject = v1
        end
    end

    v1, v2, v3, v4 = refreshBag()

    if u3413 then
        refreshSale(v1, v4)
    end

    if u3404 then
        u3149()
    end

    refreshExt()
    Hud.setBag(v2, v3)

    u3119 = v2

    if u3109 then
        u3109:refresh()
    end
end

local u1630 = nil

local function setHold(a1, a2)
    -- Line: 1534
    -- upvalues: u2821 (ref), u3109 (ref), u1630 (ref), u3139 (val), u3294 (val), u3304 (val), RobRushUI (val)
    -- upvalues: u3314 (val), u3374 (val)
    local v1
    u2821 = a1 and os.clock() or nil

    if not a1 and u3109 then
        u3109:progress(0)
    end

    u1630 = if not a1 then nil else a2 or "deal"
    u3139:show(u3294, u1630 == "deal")

    local v2 = if not v1 then 0 else 1
    u3139:color(u3294, Color3.new(1, 1, 1), v2)
    u3139:color(u3304, RobRushUI.palette.Main, if not v1 then 0 else 1)
    u3139:fill(u3304, 0)
    u3314:fill(u3374, 0)
end

local function setOpen(a1, a2, a3)
    -- Line: 1545
    -- upvalues: u3404 (ref), ScreenGui (val), u3413 (ref), LocalPlayer (val), ReplicatedStorage (val), u3419 (ref)
    -- upvalues: u1347 (val), setHold (val), u3129 (val), u3314 (val), Frame_3 (val), u3009 (val), ScrollingFrame (val)
    -- upvalues: UIScale (val), u3139 (val), u240 (ref), Finish (val), u3334 (val), u3344 (val), u3354 (val)
    -- upvalues: Menus (val), u2818 (val), drawGrid (val), COLUMNS (val), u1384 (ref), RR_Pad (val), Loot (val)
    -- upvalues: u2809 (val)
    if a1 then
        local Character = game:GetService("Players").LocalPlayer.Character

        if Character and Character:GetAttribute("RRBribedHold") then
            return
        end
    end

    local v1 = not a1 and u3404 and ScreenGui:GetAttribute("TutorialBagLesson") == true
    u3404 = a1
    u3413 = a1 and a2 or nil

    ScreenGui:SetAttribute("FenceOpen", u3413 ~= nil)

    if not a1 then
        ScreenGui:SetAttribute("TutorialBagLesson", nil)

        if v1 and LocalPlayer:GetAttribute("RRTutorialStep") == "inventory" then
            local RRTutorialInput = ReplicatedStorage:FindFirstChild("RRTutorialInput")

            if RRTutorialInput then
                RRTutorialInput:FireServer("inventory_seen")
            end
        end
    end

    u3419 = a1 and a3 or nil
    table.clear(u1347)
    setHold(false)
    u3129:state(if not u3413 then u3419 and u3419.state or "inventory" else "buyer")

    u3314.root.Visible = u3419 ~= nil
    local v2 = Frame_3
    local v3 = false

    if u3419 ~= nil then
        v3 = u3419.trader ~= nil
    end

    v2.Visible = v3

    if Frame_3.Parent == nil and u3009 then
        local InventoryScrolled = ScrollingFrame:FindFirstAncestor("InventoryScrolled")

        if InventoryScrolled then
            Frame_3.Parent = InventoryScrolled
            Frame_3.Position = UDim2.fromOffset(0, 470)
        end
    end

    if Frame_3.Parent == nil then
        Frame_3.Parent = u3314.root
        local u136 = u3314:gui("InventoryItems")

        task.defer(function() -- Line: 1576; upvalues: UIScale (upval), u136 (val), u3314 (upval), Frame_3 (upval)
            local Scale = UIScale.Scale
            local v1 = (u136.AbsolutePosition - u3314.root.AbsolutePosition) / Scale
            Frame_3.Position = UDim2.fromOffset(v1.X, v1.Y + 456 + 14)
        end)
    end

    if u3419 then
        ScrollingFrame.CanvasPosition = Vector2.zero
    end

    u3129:show("TakeOnly", false)
    u3129:show(1255, false)

    u3129.root.Visible = a1
    u3139.root.Visible = u3413 ~= nil
    ScreenGui.Enabled = a1

    if a1 and u240 then
        u240()
    end

    if a1 then
        Finish.reveal(u3334)

        if u3413 then
            Finish.reveal(u3344)
        end

        if u3419 then
            Finish.reveal(u3354)
        end
    end

    Menus.set("bag", a1)

    if u3413 and #u2818 == 0 then
        drawGrid(u3139, u2818, 7 * COLUMNS)
    end

    u1384()

    if a1 and RR_Pad.active() then
        v2 = true

        if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
            v2 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
        end

        if not v2 then
            task.defer(function()
                -- Line: 1598
                -- upvalues: u3404 (upval), LocalPlayer (upval), Loot (upval), u2809 (upval)
                local GuiButton, v1

                if not u3404 then
                    return
                end

                for i = 1, LocalPlayer:GetAttribute("RRSlots") or Loot.SLOTS do
                    v1 = u2809[i]
                    GuiButton = v1 and v1.root:FindFirstChildWhichIsA("GuiButton", true)

                    if GuiButton then
                        game:GetService("GuiService").SelectedObject = GuiButton
                        return
                    end
                end
            end)
        end
    end
end

u3129.root.Visible = false

function u1385(a1) -- Line: 1609; upvalues: setOpen (val)
    task.defer(setOpen, a1)
end

local v40 = Instance.new("BindableEvent")
v40.Name = "RRTutorialDismiss"

v40.Event:Connect(function() -- Line: 1612; upvalues: u3404 (ref), ScreenGui (val), setOpen (val)
    if u3404 and ScreenGui:GetAttribute("TutorialBagLesson") then
        setOpen(false)
    end
end)

v40.Parent = ScreenGui

local function tutorialBagStep() -- Line: 1616; upvalues: LocalPlayer (val), ScreenGui (val), setOpen (val)
    if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
        if ScreenGui:GetAttribute("TutorialBagLesson") then
            setOpen(false)
        end

        return
    end

    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid and 0 < Humanoid.Health and not ScreenGui:GetAttribute("TutorialBagLesson") then
        setOpen(true)
        ScreenGui:SetAttribute("TutorialBagLesson", true)
    end
end

;(LocalPlayer:GetAttributeChangedSignal("RRTutorialStep")):Connect(tutorialBagStep)

LocalPlayer.CharacterAdded:Connect(function(a1) -- Line: 1629; upvalues: tutorialBagStep (val)
    if a1:WaitForChild("Humanoid", 10) then
        task.defer(tutorialBagStep)
    end
end)

task.defer(tutorialBagStep)

if isSands then
    if not u3009 then
        isSands.close(
            ScreenGui,
            function() -- Line: 1635; upvalues: setOpen (val)
                setOpen(false)
            end
        )
    end

    u3129:show("BtHintGroup", false)
end

local u1692 = u3129:find("BtHintGroup")
local v41 = u3129:button(
    u1692,
    function() -- Line: 1640; upvalues: setOpen (val)
        setOpen(false)
    end
)

if u3009 then
    local u1710 = SandsMenus.close(
        ScreenGui,
        function() -- Line: 1642; upvalues: setOpen (val)
            setOpen(false)
        end
    )
    v7 = (function() -- Line: 1643; upvalues: LocalPlayer (val), Loot (val), COLUMNS (val), u3384 (ref)
        return function(a1, a2, a3, a4, a5)
            -- Line: 1645
            -- upvalues: LocalPlayer (upval), Loot (upval), COLUMNS (upval), u3384 (upval)
            local UserInputService = game:GetService("UserInputService")
            local GuiService = game:GetService("GuiService")
            local u19 = Color3.fromRGB(28, 31, 28)
            local u24 = Color3.fromRGB(46, 51, 46)
            local u29 = Color3.fromRGB(201, 248, 72)
            local u34 = Color3.fromRGB(248, 248, 240)

            local function make(a1, a2, a3) -- Line: 1652
                local v1 = Instance.new(a1)

                for i, j in a3 do
                    v1[i] = j
                end

                v1.Parent = a2

                return v1
            end

            local u40 = Instance.new("Frame")

            for i, j in {
                Name = "TouchInventory",
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 80,
                BackgroundColor3 = u19,
            } do
                u40[i] = j
            end

            u40.Parent = a1

            local function button(a1, a2, a3) -- Line: 1660; upvalues: u24 (val), u34 (val)
                local v1 = {
                    BorderSizePixel = 0,
                    TextSize = 15,
                    Selectable = false,
                    Name = a2,
                    Text = a3,
                    BackgroundColor3 = u24,
                    Font = Enum.Font.GothamBold,
                    TextColor3 = u34,
                }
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

                return v2
            end

            local function column(a1) -- Line: 1668; upvalues: u40 (val), u19 (val), u24 (val), u34 (val), u29 (val)
                local v1 = Instance.new("Frame")

                for i, j in {BorderSizePixel = 0, Name = a1, BackgroundColor3 = u19} do
                    v1[i] = j
                end

                v1.Parent = u40
                local v2 = {
                    Name = "Heading",
                    BorderSizePixel = 0,
                    TextSize = 16,
                    BackgroundColor3 = u24,
                    Font = Enum.Font.GothamBold,
                    TextColor3 = u34,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Size = UDim2.new(1, 0, 0, 46),
                }
                local v3 = Instance.new("TextLabel")

                for k, n in v2 do
                    v3[k] = n
                end

                v3.Parent = v1
                v2 = {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 8)}
                local UIPadding = Instance.new("UIPadding")

                for m, i5 in v2 do
                    UIPadding[m] = i5
                end

                UIPadding.Parent = v3
                local v4 = {
                    Name = "Items",
                    Active = true,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    ScrollBarThickness = 4,
                    ClipsDescendants = true,
                    CanvasSize = UDim2.new(),
                    ScrollBarImageColor3 = u29,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    ElasticBehavior = Enum.ElasticBehavior.Never,
                }
                v2 = Instance.new("ScrollingFrame")

                for i6, i7 in v4 do
                    v2[i6] = i7
                end

                v2.Parent = v1
                v4 = Instance.new("Frame")

                for i8, i9 in {Name = "Content", BackgroundTransparency = 1} do
                    v4[i8] = i9
                end

                v4.Parent = v2
                local v5 = {body = v1, title = v3, scroll = v2, host = v4}
                local v6 = Instance.new("UIScale")

                for i10, i11 in {Scale = 1} do
                    v6[i10] = i11
                end

                v6.Parent = v4
                v5.scale = v6

                return v5
            end

            local u62 = column("External")
            local u66 = column("Bag")
            local Equipment = column("Equipment")
            local u70 = {u62, u66, Equipment}

            local function detail(a1) -- Line: 1683; upvalues: u34 (val)
                local v1 = {
                    Name = "Detail",
                    BackgroundTransparency = 1,
                    TextSize = 13,
                    Font = Enum.Font.GothamMedium,
                    TextColor3 = u34,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Position = UDim2.new(0.42, 0, 0, 0),
                    Size = UDim2.new(0.58, -10, 0, 46),
                }
                local v2 = Instance.new("TextLabel")

                for i, j in v1 do
                    v2[i] = j
                end

                v2.Parent = a1

                return v2
            end

            local u77 = detail(u66.body)
            local u80 = detail(u62.body)
            local v1 = {PaddingRight = UDim.new(0, 9)}
            local v2 = Instance.new("UIPadding")

            for k, n in v1 do
                v2[k] = n
            end

            v2.Parent = u80
            local u108 = button(u62.body, "HoldAction", "")
            u108.AnchorPoint = Vector2.new(0, 1)
            u108.Position = UDim2.new(0, 5, 1, -4)
            u108.Size = UDim2.new(1, -10, 0, 44)
            local v3 = {
                Name = "Progress",
                BorderSizePixel = 0,
                BackgroundColor3 = u29,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 2, 1, -2),
                Size = UDim2.new(),
            }
            local u142 = Instance.new("Frame")

            for m, i5 in v3 do
                u142[m] = i5
            end

            u142.Parent = u108
            local body = u62.body
            local v4 = {
                Name = "Categories",
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                ScrollBarThickness = 3,
                CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.X,
                ScrollingDirection = Enum.ScrollingDirection.X,
                ScrollBarImageColor3 = u29,
                Position = UDim2.fromOffset(5, 48),
                Size = UDim2.new(1, -10, 0, 48),
            }
            local u176 = Instance.new("ScrollingFrame")

            for i6, i7 in v4 do
                u176[i6] = i7
            end

            u176.Parent = body
            local v5 = {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 3),
            }
            local UIListLayout = Instance.new("UIListLayout")

            for i8, i9 in v5 do
                UIListLayout[i8] = i9
            end

            UIListLayout.Parent = u176
            local u211 = ""
            local u212 = nil
            local u213 = nil
            local u214 = nil
            local u215 = nil
            local u216 = nil
            local u217 = false
            local u218 = false
            local u219 = {}

            function u219.progress(a1, a2) -- Line: 1705; upvalues: u142 (val)
                u142.Size = UDim2.new(math.clamp(a2 or 0, 0, 1), 0, 0, 3)
            end

            local function release() -- Line: 1708; upvalues: u214 (ref), a5 (val), u213 (ref), u219 (val)
                if u214 then
                    a5(false, u214)
                end

                u213 = nil
                u214 = nil

                u219:progress(0)
            end

            function u219.lock(a1, a2) -- Line: 1713; upvalues: u70 (val)
                for i, j in u70 do
                    j.scroll.ScrollingEnabled = not a2
                end
            end

            local u226 = {}
            local u227 = {}

            local function restoreGear() -- Line: 1719; upvalues: u226 (val), u227 (val)
                local v1, v2, v3

                for i, j in u226 do
                    v1 = j[1]
                    v2 = j[2]
                    v3 = j[3]
                    i.Position = v1
                    i.Size = v2
                    i.AnchorPoint = v3

                    if j[4] then
                        i.TextSize = j[4]
                    end
                end

                for k, n in u227 do
                    n:Destroy()
                end

                table.clear(u227)
                table.clear(u226)
            end

            local function setSlot(a1, a2, a3, a4, a5) -- Line: 1728; upvalues: u226 (val)
                if not u226[a1] then
                    u226[a1] = {
                        a1.Position,
                        a1.Size,
                        a1.AnchorPoint,
                        a1:IsA("TextLabel") and a1.TextSize or nil,
                    }
                end

                a1.AnchorPoint = Vector2.zero
                local v1 = UDim2.fromOffset(a2, a3)
                local v2 = UDim2.fromOffset(a4, a5)
                a1.Position = v1
                a1.Size = v2
            end

            local function mount(a1, a2)
                -- Line: 1735
                -- upvalues: a3 (val), LocalPlayer (upval), Loot (upval), COLUMNS (upval), u3384 (upval)
                if a1.node == a2 then
                    return
                end

                if a1.node then
                    local old = a1.old
                    a1.node.Parent = old.parent
                    local node = a1.node
                    local node_2 = a1.node
                    local node_3 = a1.node
                    local anchor = old.anchor
                    local pos = old.pos
                    local size = old.size
                    node.AnchorPoint = anchor
                    node_2.Position = pos
                    node_3.Size = size

                    if a1.node == a3.bag then
                        local v1 = math.ceil((LocalPlayer:GetAttribute("RRSlots") or Loot.SLOTS) / COLUMNS)
                        a1.node.Size = UDim2.fromOffset(456, (math.max(682, v1 * 76)))
                    elseif a1.node == a3.container then
                        a1.node.Size = UDim2.fromOffset(456, math.ceil(u3384 / COLUMNS) * 76)
                    end

                    a1.old = nil
                end

                a1.node = a2
                a1.scroll.CanvasPosition = Vector2.zero

                if a2 then
                    a1.old = {
                        parent = a2.Parent,
                        anchor = a2.AnchorPoint,
                        pos = a2.Position,
                        size = a2.Size,
                    }
                    a2.Parent = a1.host
                end
            end

            local function place(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 1757
                a1.body.Position = UDim2.fromOffset(a2, 0)
                a1.body.Size = UDim2.fromOffset(a3, a4)
                a1.scroll.Position = UDim2.fromOffset(4, a5)
                a1.scroll.Size = UDim2.fromOffset(a3 - 8, (math.max(1, a4 - a5 - a6)))
                a1.host.Size = UDim2.fromOffset(a7, a8)
                a1.host.Position = UDim2.fromOffset(math.max(0, (math.floor((a3 - 8 - a7 * a9) / 2))), 0)
                a1.scale.Scale = a9
                a1.node.AnchorPoint = Vector2.zero
                a1.node.Position = UDim2.new()
                a1.node.Size = UDim2.fromOffset(a7, a8)
                a1.scroll.CanvasSize = UDim2.fromOffset(0, (math.ceil(a8 * a9)))
            end

            local function layoutGear(a1, a2, a3_2, a4)
                -- Line: 1770
                -- upvalues: a3 (val), u227 (val), restoreGear (val), u226 (val), setSlot (val), place (val)
                -- upvalues: Equipment (val)
                local Offset, Position, Size, v1, v2, v3, v4, v5, v6, v7, v8, v9
                local gear = a3.gear
                local v10 = gear:FindFirstChild("Text (TMP)")

                if not (44 <= a4 * 74) and not (a2 < 110) and v10 then
                    local v11, v12, v13, v14, v15
                    v7 = a3_2 - 50
                    v8 = math.min(a2 - 2, 149)
                    v9 = if not (v8 >= 140) then 3 else 4
                    local v16 = math.min(44, (math.floor((v8 - 38) / 2)))
                    local v17 = v16 * 2 + 4
                    v3 = math.clamp(math.min(math.floor((v7 - v17 - 6) / 3), (math.round(92 * a4))), 38, 50)
                    v4 = math.clamp(math.floor((v7 - v17 - v3 * 3) / 3), 2, 4)
                    local v18 = v3 * 3 + v4 * 2
                    local v19 = v18 + (v7 - v18 - v17 < 18 and v4 or 18)
                    v18 = v19 + v17
                    v8 = math.min(v8, a2 - (if not (v7 < v18) then 0 else 4) - 2)
                    local v20 = v8 - 2 * (v16 + v9)
                    local v21 = (v8 - v9) / 2

                    place(Equipment, a1, a2, a3_2, 48, 2, v8 / a4, v18 / a4, a4)

                    Equipment.scroll.Position = UDim2.fromOffset(0, 48)
                    Equipment.scroll.Size = UDim2.fromOffset(a2, v7)
                    Equipment.host.Position = UDim2.fromOffset(math.floor((a2 - v12 - v8) / 2), 0)
                    Equipment.scroll.CanvasSize = UDim2.fromOffset(0, v18)
                    local v22 = {"weapon_0", "weapon_1", "vest", "backpack"}
                    local v23 = nil
                    local v24 = nil
                    v6 = a4

                    for i, j in v22, v23, v24 do
                        v13 = gear[j]
                        v14 = (math.min(i, 3) - 1) * (v3 + v4) / v6
                        v15 = (i < 3 and v8 or v21) / v6

                        setSlot(v13, not (i ~= 4) and (v21 + v9) / v6 or 0, v14, v15, v3 / v6)
                    end

                    local v25 = (v11 and v20 or v8) / v6
                    setSlot(v10, 0, (v11 and v19 or v19 - 16) / v6, v25, 14 / v6)

                    v10.TextSize = math.floor((if not v11 then 11 else 9) / v6)
                    local belt = gear.belt
                    v25 = v20 / v6
                    v13 = v11 and v17 - 16 or v17

                    setSlot(belt, 0, (v11 and v19 + 16 or v19) / v6, v25, v13 / v6)

                    for k = 0, 3 do
                        v21 = gear["pocket_" .. k]
                        v12 = u227[v21]

                        if not v12 then
                            v12 = Instance.new("UIScale")

                            for n, m in {Name = "TouchPocketScale"} do
                                v12[n] = m
                            end

                            v12.Parent = v21
                            u227[v21] = v12
                        end

                        v12.Scale = v16 / (74 * v6)
                        setSlot(v21, (v20 + v9 + k % 2 * (v16 + v9)) / v6, (v19 + (math.floor(k / 2)) * (v16 + 4)) / v6, 74, 74)
                    end

                    return
                end

                if next(u227) then
                    restoreGear()
                end

                v7 = {weapon_0 = 0, weapon_1 = 102, vest = 204, backpack = 204}
                v8 = nil
                v9 = nil
                v1, v2, v5, v6 = a1, a2, a3_2, a4

                for i5, i6 in v7, v8, v9 do
                    v3 = gear:FindFirstChild(i5)

                    if v3 then
                        v4 = u226[v3]
                        Position = v4 and v4[1] or v3.Position
                        Offset = Position.X.Offset
                        Size = v4 and v4[2] or v3.Size

                        setSlot(v3, Offset, i6, Size.X.Offset, 92)
                    end
                end

                place(Equipment, v1, v2, v5, 50, 4, 274, 486, v6)
            end

            local function schedule() -- Line: 1828; upvalues: u218 (ref), u219 (val)
                if u218 then
                    return
                end

                u218 = true
                task.defer(function() -- Line: 1831; upvalues: u218 (upval), u219 (upval)
                    u218 = false
                    u219:refresh()
                end)
            end

            function u219.refresh(a1_2)
                -- Line: 1833
                -- upvalues: a4 (val), a2 (val), u217 (ref), u214 (ref), a5 (val), u213 (ref), u219 (val)
                -- upvalues: restoreGear (val), u70 (val), mount (val), a3 (val), u212 (ref), u40 (val), u176 (val)
                -- upvalues: u215 (ref), a1 (val), u62 (val), u66 (val), Equipment (val), u77 (val), place (val)
                -- upvalues: layoutGear (val), u108 (val), u34 (val), u80 (val), u24 (val), u211 (ref), button (val)
                -- upvalues: u29 (val), u216 (ref)
                local u722 = a4()

                if u722.open and a2.active() then
                    local fromOffset_3, v1, v2
                    local v3 = u722.owner or true

                    if not u217 then
                        for i, j in u70 do
                            j.scroll.CanvasPosition = Vector2.zero
                        end

                        u176.CanvasPosition = Vector2.zero
                        u215 = nil

                        if u214 then
                            a5(false, u214)
                        end

                        u213 = nil
                        u214 = nil

                        u219:progress(0)
                    elseif u212 ~= v3 then
                        for k, n in u70 do
                            n.scroll.CanvasPosition = Vector2.zero
                        end

                        u176.CanvasPosition = Vector2.zero
                        u215 = nil

                        if u214 then
                            a5(false, u214)
                        end

                        u213 = nil
                        u214 = nil

                        u219:progress(0)
                    end

                    u217 = true
                    u212 = v3
                    local AbsoluteSize = a1.AbsoluteSize
                    local v4 = math.clamp(u722.header or 0, 0, (math.max(0, AbsoluteSize.Y - 156)))
                    local container = u722.container or u722.fence
                    local v5 = math.max(1, (math.floor(AbsoluteSize.X)) - 8)
                    local v6 = math.max(1, (math.floor(AbsoluteSize.Y - v4)) - 4)
                    local v7 = math.max(1, v6 - 54)
                    local v8 = math.min(math.floor(v5 * (if not container then 0.32 else 0.217)), (math.clamp(math.floor(v7 * 0.54), 140, 300)))
                    v5 = math.max(1, (math.min(math.floor(((math.floor((v5 - v8) / (if not container then 1 else 2))) - 6 - 16) / 6), (math.clamp(math.floor(v7 / 5), if not (v4 > 0) then 42 else 40, 84)))))
                    local v9 = v5 * 6 + 16
                    local v10 = v9 + 6 + v8
                    local v11 = v10 + (container and v9 + 6 or 0)
                    v10 = container and v9 + 6 or 0
                    u40.BackgroundTransparency = 1
                    u40.Position = UDim2.fromOffset(math.floor((AbsoluteSize.X - v11) / 2), v4 + 2)
                    u40.Size = UDim2.fromOffset(v11, v6)
                    a3.close.Position = UDim2.fromOffset(u40.Position.X.Offset + v11 - 2, v4 + 3)
                    a3.canvas.Visible = false
                    u40.Visible = true
                    u62.body.Visible = not not container

                    mount(u66, a3.bag)
                    mount(Equipment, a3.gear)

                    local offer = u722.fence and a3.offer
                        or u722.container and a3.container or nil
                    mount(u62, offer)

                    v11 = math.max(1, (math.ceil(u722.capacity / 6)))
                    u66.title.Text = "BAG"
                    u77.Text = u722.used .. " / " .. u722.capacity
                    Equipment.title.Text = if not (v8 < 166) then "EQUIPMENT" else "GEAR"
                    local title_2 = Equipment.title
                    local v12 = v8 < 166 and math.clamp(math.floor((v8 - 64) / 3), 10, 14)
                        or math.clamp(math.floor((v8 - 64) / 7), 10, 16)
                    title_2.TextSize = v12
                    Equipment.title.Size = UDim2.new(1, -46, 0, 46)

                    place(u66, v10, v9, v6, 50, 4, 456, v11 * 76, v5 / 76)

                    v11 = math.min((v8 - 16) / 274, (math.clamp(v7 / 486, 0.41, 1.1)))
                    layoutGear(v10 + v9 + 6, v8, v6, v11)

                    if not container then
                        return
                    end

                    u108.Visible = not u722.shop
                    u108.Interactable = not u722.fence or 0 < u722.offered
                    u108.Text = if not u722.fence then "Hold · Take all" else "Hold · Complete deal"
                    u108.TextSize = if not (v9 < 200) then 15 else 13
                    u108.TextColor3 = u108.Interactable and u34 or Color3.fromRGB(153, 155, 149)
                    local title_3 = u62.title
                    v12 = u722.fence and "OFFER  " .. u722.offered
                        or string.upper(u722.name)
                    title_3.Text = v12
                    u80.Text = u722.fence and u722.total or ""
                    u80.BackgroundTransparency = if not u722.fence then 1 else 0
                    u80.BackgroundColor3 = u24
                    local fence = u722.fence and v9 < 240
                    v12 = fence and UDim2.fromOffset(0, 23) or UDim2.new(0.49, 0, 0, 0)
                    u80.Position = v12
                    v12 = fence and UDim2.new(1, 0, 0, 23) or UDim2.new(0.51, 0, 0, 46)
                    u80.Size = v12
                    local title_4 = u62.title
                    v12 = fence and UDim2.new(1, 0, 0, 23)
                        or UDim2.new(if not u722.fence then 1 else 0.49, 0, 0, 46)
                    title_4.Size = v12
                    u176.Visible = not not u722.shop
                    local categories = u722.shop and u722.categories or {}
                    v11 = table.concat(categories, "\t")

                    if v11 ~= u211 then
                        u211 = v11

                        for m, i5 in u176:GetChildren() do
                            if i5:IsA("GuiButton") then
                                i5:Destroy()
                            end
                        end

                        for i6, i7 in categories do
                            v8 = button(u176, "Category" .. i6, i7)
                            v8.LayoutOrder = i6

                            v8.Activated:Connect(function()
                                -- Line: 1911
                                -- upvalues: a2 (upval), u62 (upval), u722 (val), i6 (val)
                                if a2.active() then
                                    u62.scroll.CanvasPosition = Vector2.zero
                                    u722.setCategory(i6)
                                end
                            end)
                        end
                    end

                    for i8, i9 in u176:GetChildren() do
                        if i9:IsA("GuiButton") then
                            fromOffset_3 = UDim2.fromOffset
                            v2 = math.max(54, #i9.Text * 8 + 10, (math.floor((v9 - 10) / #categories)) - 3)
                            i9.Size = fromOffset_3(v2, 44)
                            i9.TextSize = 13
                            v1 = not (i9.LayoutOrder ~= u722.category) and u29 or u34
                            i9.TextColor3 = v1

                            if i9.LayoutOrder == u722.category then
                                if u215 ~= i9 or u216 ~= v9 then
                                    u215 = i9
                                    u216 = v9

                                    task.defer(function()
                                        -- Line: 1924
                                        -- upvalues: i9 (val), u215 (upval), u176 (upval), u40 (upval)
                                        if i9 == u215
                                            and i9.Parent == u176
                                            and u40.Visible
                                            and u176.Visible then
                                            local v1 = i9.AbsolutePosition.X
                                                - u176.AbsolutePosition.X
                                            local v2 = v1 < 0 and v1
                                                or math.max(0, v1 + i9.AbsoluteSize.X - u176.AbsoluteSize.X)

                                            if v2 ~= 0 then
                                                u176.CanvasPosition = Vector2.new(math.max(0, u176.CanvasPosition.X + v2), 0)
                                            end
                                        end
                                    end)
                                end
                            end
                        end
                    end

                    v10 = math.max(1, (math.ceil(u722.otherCells / (if not u722.shop then 6 else 3))))
                    v1 = if not u722.shop then 50 else 100
                    v2 = if not u108.Visible then 4 else 52
                    local v13 = (if not u722.shop then 76 else 100) * v10

                    place(u62, 0, v9, v6, v1, v2, 456, v13, v5 / 76)

                    return
                end

                if u217 then
                    if u214 then
                        a5(false, u214)
                    end

                    u213 = nil
                    u214 = nil

                    u219:progress(0)
                    restoreGear()

                    for i10, i11 in u70 do
                        mount(i11, nil)
                    end

                    a3.canvas.Visible = true
                    a3.close.Position = UDim2.new(1, -8, 0, 6)
                end

                u217 = false
                u212 = nil
                u40.Visible = false
            end

            u108.InputBegan:Connect(function(a1)
                -- Line: 1936
                -- upvalues: u213 (ref), u108 (val), a2 (val), a4 (val), u214 (ref), a5 (val)
                if a1.UserInputType == Enum.UserInputType.Touch
                    and not u213
                    and u108.Interactable
                    and a2.active() then
                    local v1 = a4()
                    local v2 = if not v1.fence then
                        if not v1.container then nil else if v1.shop then nil else "take"
                    else
                        if not (0 < v1.offered) then
                            if not v1.container then nil else if v1.shop then nil else "take"
                        else
                            "deal"

                    if v2 and v1.open then
                        u213 = a1
                        u214 = v2

                        a5(true, v2)
                    end
                end
            end)

            UserInputService.InputEnded:Connect(function(a1)
                -- Line: 1944
                -- upvalues: u213 (ref), u214 (ref), a5 (val), u219 (val)
                if a1 == u213 then
                    if u214 then
                        a5(false, u214)
                    end

                    u213 = nil
                    u214 = nil

                    u219:progress(0)
                end
            end)

            UserInputService.InputChanged:Connect(function(a1)
                -- Line: 1945
                -- upvalues: u213 (ref), u108 (val), u214 (ref), a5 (val), u219 (val)
                if a1 == u213 then
                    local v1 = (Vector2.new(a1.Position.X, a1.Position.Y))
                        - u108.AbsolutePosition

                    if v1.X < 0
                        or v1.Y < 0
                        or u108.AbsoluteSize.X < v1.X
                        or u108.AbsoluteSize.Y < v1.Y then
                        if u214 then
                            a5(false, u214)
                        end

                        u213 = nil
                        u214 = nil

                        u219:progress(0)
                    end
                end
            end)

            UserInputService.WindowFocusReleased:Connect(release)
            GuiService.MenuOpened:Connect(release)
            ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(schedule)

            ;(a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 1954
                -- upvalues: u213 (ref), u214 (ref), a5 (val), u219 (val), u218 (ref)
                if u213 then
                    if u214 then
                        a5(false, u214)
                    end

                    u213 = nil
                    u214 = nil

                    u219:progress(0)
                end

                if u218 then
                    return
                end

                u218 = true
                task.defer(function() -- Line: 1831; upvalues: u218 (upval), u219 (upval)
                    u218 = false
                    u219:refresh()
                end)
            end)

            ;(a1:GetPropertyChangedSignal("Enabled")):Connect(schedule)

            return u219
        end
    end)()
    local u1726 = u3139:gui("DirtySumCashLabel")
    u3109 = v7(
        ScreenGui,
        u3009,
        {
            canvas = Frame_2,
            close = u1710,
            bag = u3129:gui("InventoryItems").Parent,
            gear = u3129:gui(1065),
            container = u3314:gui("InventoryItems").Parent,
            offer = u3139:gui("InventoryItems").Parent,
        },
        function()
            -- Line: 1965
            -- upvalues: LocalPlayer (val), u3419 (ref), traderPages (val), u3404 (ref), u3413 (ref), u1347 (val)
            -- upvalues: u1726 (val), Loot (val), u3119 (ref), COLUMNS (val), u1384 (ref)
            local RRTutorial = LocalPlayer.PlayerGui:FindFirstChild("RRTutorial")
            local v1 = {}

            if u3419 and u3419.trader then
                for i, j in traderPages() do
                    v1[i] = j.name
                end
            end

            local v2 = {open = u3404}
            v2.owner = u3413 or u3419 and u3419.node
            v2.container = u3419 ~= nil
            v2.shop = u3419 and u3419.trader
            v2.fence = u3413 ~= nil
            v2.offered = #u1347
            v2.total = u1726.Text
            local Attribute = LocalPlayer:GetAttribute("RRSlots") or Loot.SLOTS
            v2.capacity = Attribute
            v2.used = u3119 or 0
            v2.otherCells = u3413 and 7 * COLUMNS
                or (if not u3419 then
                    0
                else
                    u3419.trader and #u3419.cells or u3419.n or 0)
            v2.name = u3419 and u3419.name or ""
            v2.header = RRTutorial and RRTutorial.Enabled and RRTutorial:GetAttribute("OccupiedHeight")
                or 0
            v2.category = u3419 and u3419.page
            v2.categories = v1

            function v2.setCategory(a1) -- Line: 1973; upvalues: u3419 (upval), u1384 (upval)
                if u3419 and u3419.trader then
                    u3419.page = a1
                    u1384()
                end
            end

            return v2
        end,
        setHold
    )

    SandsMenus.bindBackdrop(ScreenGui:WaitForChild("TouchInventory"), 0.32)

    function v9() -- Line: 1976; upvalues: u3224 (ref), u3214 (ref), u3159 (ref), endDrag (val)
        u3224 = nil

        if u3214 then
            if u3214.touch then
                u3159 = os.clock()
            end

            local cell = u3214.cell
            endDrag()

            if cell and cell.root and cell.root.Parent then
                cell:alpha(cell.top, 1)
            end
        end
    end

    ;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 1985
        -- upvalues: u3224 (ref), u3214 (ref), u3159 (ref), endDrag (val)
        if u3224 or u3214 and u3214.touch then
            u3224 = nil

            if u3214 then
                if u3214.touch then
                    u3159 = os.clock()
                end

                local cell = u3214.cell
                endDrag()

                if cell and cell.root and cell.root.Parent then
                    cell:alpha(cell.top, 1)
                end
            end
        end
    end)

    function v7()
        -- Line: 1988
        -- upvalues: u3224 (ref), u3214 (ref), u3159 (ref), endDrag (val), u1710 (val), u3009 (val), isSands (val)
        -- upvalues: u373 (ref), u2578 (val), u2603 (ref), u2605 (ref), RR_Pad (val), u3404 (ref), u3419 (ref)
        -- upvalues: refreshExt (val), u3129 (val), u1692 (val)
        u3224 = nil

        if u3214 then
            if u3214.touch then
                u3159 = os.clock()
            end

            local cell = u3214.cell
            endDrag()

            if cell and cell.root and cell.root.Parent then
                cell:alpha(cell.top, 1)
            end
        end

        u1710.Visible = u3009 and u3009.active() or not not isSands
        local v1 = u3009 and u3009.active()

        if not v1 then
            u2578.root.Visible = false

            if u2603 then
                u2603:Destroy()

                u2603 = nil
                v1 = u2605
                u2605 = nil

                if v1 and v1.Parent and RR_Pad.active() then
                    game:GetService("GuiService").SelectedObject = v1
                end
            end
        else
            u373()
        end

        if u3404 and u3419 and u3419.trader then
            refreshExt()
        end

        u3129:show(u1692, not (u3009 and u3009.active()) and not isSands)
    end

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(v7)
    v7()
end

pcall(function() -- Line: 1999; upvalues: u1692 (val)
    for i, j in u1692:GetDescendants() do
        if j:IsA("TextLabel") and j.Text:upper():gsub("%s", "") == "ESC" then
            j.Text = "E"
        end
    end
end)

v41.MouseEnter:Connect(function() -- Line: 2004; upvalues: u3129 (val), u1692 (val)
    u3129:alpha("Frame", 1)
    u3129:state("status_active", u1692)
end)

v41.MouseLeave:Connect(function() -- Line: 2005; upvalues: u3129 (val), u1692 (val)
    u3129:alpha("Frame", 0)
    u3129:state("status_inactive", u1692)
end)

local u1852 = u3139:button(v20)
u1852.MouseButton1Down:Connect(function() -- Line: 2008; upvalues: u3009 (val), u1347 (val), setHold (val)
    if (not u3009 or not u3009.active()) and #u1347 > 0 then
        setHold(true, "deal")
    end
end)

u1852.MouseButton1Up:Connect(function() -- Line: 2009; upvalues: u3009 (val), setHold (val)
    if not u3009 or not u3009.active() then
        setHold(false)
    end
end)

u1852.MouseLeave:Connect(function() -- Line: 2010; upvalues: u3009 (val), setHold (val)
    if not u3009 or not u3009.active() then
        setHold(false)
    end
end)

local u1871 = nil
u1852.InputBegan:Connect(function(a1)
    -- Line: 2014
    -- upvalues: u3413 (ref), u3009 (val), LocalPlayer (val), u1347 (val), u1871 (ref), setHold (val)
    if a1.UserInputType == Enum.UserInputType.Touch and u3413 then
        local v1 = u3009 and u3009.active()

        if not v1 then
            v1 = true

            if LocalPlayer:GetAttribute("RRTutorialStep") ~= "inventory" then
                v1 = LocalPlayer:GetAttribute("RRTutorialStep") == "trade"
            end

            if v1 and #u1347 > 0 then
                u1871 = a1
                setHold(true, "deal")
            end
        elseif #u1347 > 0 then
            u1871 = a1
            setHold(true, "deal")
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 2020; upvalues: u1871 (ref), u1630 (ref), setHold (val)
    if u1871 == a1 then
        u1871 = nil

        if u1630 == "deal" then
            setHold(false)
        end
    end
end)

local u1896 = u3314:button(u3364)
u1896.MouseEnter:Connect(function() -- Line: 2026; upvalues: u3314 (val), u3364 (val)
    u3314:alpha("Frame", 1)
    u3314:state("status_active", u3364)
end)

u1896.MouseLeave:Connect(function()
    -- Line: 2027
    -- upvalues: u3314 (val), u3364 (val), u3009 (val), u1630 (ref), setHold (val)
    u3314:alpha("Frame", 0)
    u3314:state("status_inactive", u3364)

    if (not u3009 or not u3009.active()) and u1630 == "take" then
        setHold(false)
    end
end)

u1896.MouseButton1Down:Connect(function() -- Line: 2028; upvalues: u3009 (val), u3419 (ref), setHold (val)
    if (not u3009 or not u3009.active()) and u3419 then
        setHold(true, "take")
    end
end)

u1896.MouseButton1Up:Connect(function() -- Line: 2029; upvalues: u3009 (val), u1630 (ref), setHold (val)
    if (not u3009 or not u3009.active()) and u1630 == "take" then
        setHold(false)
    end
end)

if u3009 then
    local u1918 = nil

    function v8() -- Line: 2033; upvalues: u1918 (ref), u1630 (ref), setHold (val)
        if u1918 and u1630 == "take" then
            setHold(false)
        end

        u1918 = nil
    end

    u1896.InputBegan:Connect(function(a1)
        -- Line: 2037
        -- upvalues: u3009 (val), u3419 (ref), u1918 (ref), setHold (val)
        if a1.UserInputType == Enum.UserInputType.Touch
            and u3009
            and u3009.active()
            and u3419
            and not u3419.trader
            and not u1918 then
            u1918 = a1
            setHold(true, "take")
        end
    end)

    UserInputService.InputEnded:Connect(function(a1) -- Line: 2043; upvalues: u1918 (ref), u1630 (ref), setHold (val)
        if u1918 == a1 then
            if u1918 and u1630 == "take" then
                setHold(false)
            end

            u1918 = nil
        end
    end)

    function v9(a1, a2) -- Line: 2044
        local v1 = (Vector2.new(a1.Position.X, a1.Position.Y))
            - a2.AbsolutePosition
        local v2 = false

        if 0 <= v1.X then
            v2 = false

            if 0 <= v1.Y then
                v2 = false

                if v1.X <= a2.AbsoluteSize.X then
                    v2 = v1.Y <= a2.AbsoluteSize.Y
                end
            end
        end

        return v2
    end

    UserInputService.InputChanged:Connect(function(a1)
        -- Line: 2048
        -- upvalues: u1918 (ref), u1896 (val), u1630 (ref), setHold (val), u1871 (ref), u1852 (val)
        local v1, v2

        if u1918 == a1 then
            v2 = (Vector2.new(a1.Position.X, a1.Position.Y))
                - u1896.AbsolutePosition
            v1 = false

            if 0 <= v2.X then
                v1 = false

                if 0 <= v2.Y then
                    v1 = false

                    if v2.X <= u1896.AbsoluteSize.X then
                        v1 = v2.Y <= u1896.AbsoluteSize.Y
                    end
                end
            end

            if not v1 then
                if u1918 and u1630 == "take" then
                    setHold(false)
                end

                u1918 = nil
            end
        end

        if u1871 == a1 then
            v2 = (Vector2.new(a1.Position.X, a1.Position.Y))
                - u1852.AbsolutePosition
            v1 = false

            if 0 <= v2.X then
                v1 = false

                if 0 <= v2.Y then
                    v1 = false

                    if v2.X <= u1852.AbsoluteSize.X then
                        v1 = v2.Y <= u1852.AbsoluteSize.Y
                    end
                end
            end

            if not v1 then
                u1871 = nil
                setHold(false)
            end
        end
    end)

    local function v42() -- Line: 2052; upvalues: u1918 (ref), u1630 (ref), setHold (val), u1871 (ref)
        if u1918 and u1630 == "take" then
            setHold(false)
        end

        u1918 = nil

        if u1871 then
            u1871 = nil
            setHold(false)
        end
    end

    UserInputService.WindowFocusReleased:Connect(v42)
    game:GetService("GuiService").MenuOpened:Connect(v42)

    ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
        -- Line: 2058
        -- upvalues: u3009 (val), u1918 (ref), u1630 (ref), setHold (val), u1871 (ref)
        if not u3009 or not u3009.active() then
            if u1918 and u1630 == "take" then
                setHold(false)
            end

            u1918 = nil

            if u1871 then
                u1871 = nil
                setHold(false)
            end
        end
    end)
end

function v7(a1, a2) -- Line: 2064; upvalues: u3413 (ref), u1347 (val), COLUMNS (val)
    if u3413 and a2 ~= "cash_1" and not table.find(u1347, a1) and #u1347 < 7 * COLUMNS then
        table.insert(u1347, a1)
    end
end

function v8(a1) -- Line: 2067; upvalues: u1347 (val)
    local v1 = table.find(u1347, a1)

    if v1 then
        table.remove(u1347, v1)
    end
end

function u753(a1) -- Line: 2072; upvalues: u3413 (ref), u1347 (val), COLUMNS (val), u989 (ref), u1384 (ref)
    if a1.kind ~= "bag" then
        local v1 = table.find(u1347, a1.slot)

        if v1 then
            table.remove(u1347, v1)
        end
    else
        local slot = a1.slot
        local id = a1.id

        if u3413
            and id ~= "cash_1"
            and not table.find(u1347, slot)
            and #u1347 < 7 * COLUMNS then
            table.insert(u1347, slot)
        end
    end

    u989 = nil
    u1384()
end

local function moveDrag()
    -- Line: 2077
    -- upvalues: u1061 (ref), UserInputService (val), GuiService (val), u3214 (ref), startGhost (val), Frame_2 (val)
    -- upvalues: UIScale (val), ScreenGui (val), LocalPlayer (val), Loot (val), gridCell (val), u3129 (val)
    -- upvalues: setShadow (val), u3413 (ref), u3139 (val), COLUMNS (val)
    local v1 = u1061 or (UserInputService:GetMouseLocation()) - GuiService:GetGuiInset()

    if not u3214.ghost then
        if (v1 - u3214.at).Magnitude < 6 then
            return
        end

        startGhost()
    end

    if u3214.ghost.Parent ~= Frame_2 then
        u3214.ghost.Position = UDim2.fromOffset(v1.X - ScreenGui.AbsolutePosition.X, v1.Y - ScreenGui.AbsolutePosition.Y)
    else
        u3214.ghost.Position = UDim2.fromOffset((v1.X - Frame_2.AbsolutePosition.X) / UIScale.Scale, (v1.Y - Frame_2.AbsolutePosition.Y) / UIScale.Scale)
    end

    local v2, v3, v4 = gridCell(u3129, LocalPlayer:GetAttribute("RRSlots") or Loot.SLOTS)
    setShadow(u3129, v2 and v3 or nil, v4)

    local v5 = nil
    local v6 = nil
    local v7 = nil

    if u3413 and u3214.kind == "bag" and u3214.id ~= "cash_1" then
        local v8, v9, v10 = gridCell(u3139, 7 * COLUMNS)
        v5 = v8
        v6 = v9
        v7 = v10
    end

    setShadow(u3139, v5 and v6 or nil, v7)
end

UserInputService.InputChanged:Connect(function(a1) -- Line: 2095; upvalues: u3214 (ref), u1061 (ref), moveDrag (val)
    if not u3214 then
        return
    end

    if not u3214.touch then
        if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
            return
        end

        moveDrag()

        return
    end

    if a1 ~= u3214.touch then
        return
    end

    u1061 = Vector2.new(a1.Position.X, a1.Position.Y)
    moveDrag()
end)

local function dropDrag()
    -- Line: 2105
    -- upvalues: u3214 (ref), LocalPlayer (val), Loot (val), gridCell (val), u3129 (val), u3413 (ref), u3139 (val)
    -- upvalues: COLUMNS (val), equipAt (val), endDrag (val), Inventory (val), u3419 (ref), u3009 (val), u1384 (ref)
    -- upvalues: showTouchOffer (val), UserInputService (val), u1347 (val), openSplit (val)
    local v1 = u3214
    local v2 = v1.ghost ~= nil
    local v3 = gridCell(u3129, LocalPlayer:GetAttribute("RRSlots") or Loot.SLOTS)
    local v4 = u3413 and gridCell(u3139, 7 * COLUMNS) or nil
    local v5 = equipAt()

    endDrag()

    if v1.kind ~= "equip" and v1.kind ~= "pocket" then
        local v6, v7

        if v1.kind == "bag" and v2 and v5 then
            v6 = tonumber((v5:match("^pocket_(%d)$")))

            if v6 then
                Inventory:FireServer("pocket", v1.slot, v6 + 1)
                return
            end

            Inventory:FireServer("equip", v1.slot, v5)

            return
        end

        if v1.kind == "ext" and u3419 and u3419.trader then
            if not v1.touch then
                v6 = u3009 and u3009.active()

                if not v6 then
                    v6 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
                        or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)

                    if v2 and v3 then
                        Inventory:FireServer("buy", u3419.trader, v1.id)
                        return
                    end

                    if not v2 and v6 then
                        Inventory:FireServer("buy", u3419.trader, v1.id)
                        return
                    end

                    if v2 then
                        u1384()
                    end

                    return
                end
            end

            local trader_2 = u3419.trader

            if v2 then
                u1384()
            end

            if v2 and v3 then
                showTouchOffer(trader_2, v1.id)
            end

            return
        end

        if v1.kind == "ext" then
            v6 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
                or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)

            if u3419 then
                if v2 and v3 then
                    Inventory:FireServer("take", u3419.node, v1.slot)
                    return
                end

                if not v2 and v6 then
                    Inventory:FireServer("take", u3419.node, v1.slot)
                    return
                end
            end

            if v2 then
                u1384()
            end

            return
        end

        if not v2 then
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
                or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
                if v1.kind ~= "bag" then
                    v7 = table.find(u1347, v1.slot)

                    if v7 then
                        table.remove(u1347, v7)
                    end
                else
                    local slot_4 = v1.slot
                    local id_2 = v1.id

                    if u3413
                        and id_2 ~= "cash_1"
                        and not table.find(u1347, slot_4)
                        and #u1347 < 7 * COLUMNS then
                        table.insert(u1347, slot_4)
                    end
                end

                u1384()
            end

            return
        end

        if v1.kind ~= "bag" then
            if v3 or not v4 then
                v7 = table.find(u1347, v1.slot)

                if v7 then
                    table.remove(u1347, v7)
                end
            end

            u1384()

            return
        end

        if v4 then
            local slot_6 = v1.slot
            local id_3 = v1.id

            if u3413
                and id_3 ~= "cash_1"
                and not table.find(u1347, slot_6)
                and #u1347 < 7 * COLUMNS then
                table.insert(u1347, slot_6)
            end

            u1384()

            return
        end

        if v3 and v3 ~= v1.slot and not table.find(u1347, v3) then
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) then
                local v8
                v6, _, v8 = Loot.decode(LocalPlayer:GetAttribute("RRInv"))
                v7 = Loot.ITEMS[v1.id]
                v2 = v8 and v8[v1.slot] or 1

                if v7 and v7.stack and not v6[v3] and v2 > 1 then
                    openSplit(v1.slot, v1.id, v2, v3)
                    u1384()

                    return
                end
            end

            Inventory:FireServer("move", v1.slot, v3)

            return
        end

        u1384()

        return
    end

    if v2 and v3 then
        Inventory:FireServer(if v1.kind ~= "pocket" then "unequip" else "unpocket", v1.slot, v3)
    end
end

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 2178
    -- upvalues: u3214 (ref), u1061 (ref), dropDrag (val), u3159 (ref)
    if not u3214 then
        return
    end

    if not u3214.touch then
        if a1.UserInputType == Enum.UserInputType.MouseButton1 then
            dropDrag()
        end

        return
    end

    if a1 ~= u3214.touch then
        return
    end

    u1061 = Vector2.new(a1.Position.X, a1.Position.Y)
    dropDrag()

    u1061 = nil
    u3159 = os.clock()
end)

UserInputService.InputChanged:Connect(function(a1) -- Line: 2193; upvalues: u3224 (ref)
    local v1 = u3224

    if v1
        and a1 == v1.input
        and 10
            < ((Vector2.new(a1.Position.X, a1.Position.Y)) - v1.at).Magnitude then
        u3224 = nil
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 2197; upvalues: u3224 (ref)
    if u3224 and a1 == u3224.input then
        u3224 = nil
    end
end)

v13.Heartbeat:Connect(function()
    -- Line: 2200
    -- upvalues: u3224 (ref), u3214 (ref), u3404 (ref), u2578 (val), u2603 (ref), u2605 (ref), RR_Pad (val), u1061 (ref)
    -- upvalues: u3109 (ref), startGhost (val), moveDrag (val)
    local v1 = u3224

    if not v1 then
        return
    end

    local UserInputState = v1.input.UserInputState

    if not u3214
        and u3404
        and UserInputState ~= Enum.UserInputState.End
        and UserInputState ~= Enum.UserInputState.Cancel then
        if os.clock() - v1.t0 < 0.3 then
            return
        end

        u3224 = nil
        u2578.root.Visible = false

        if u2603 then
            u2603:Destroy()

            u2603 = nil
            local v2 = u2605
            u2605 = nil

            if v2 and v2.Parent and RR_Pad.active() then
                game:GetService("GuiService").SelectedObject = v2
            end
        end

        u3214 = {
            kind = v1.spec.kind,
            slot = v1.spec.slot,
            id = v1.spec.id,
            at = v1.at,
            cell = v1.spec.cell,
            touch = v1.input,
        }
        u1061 = Vector2.new(v1.input.Position.X, v1.input.Position.Y)

        if u3109 and u3109.lock then
            u3109:lock(true)
        end

        startGhost()
        moveDrag()

        return
    end

    u3224 = nil
end)

local function v43() -- Line: 2218; upvalues: LocalPlayer (val)
    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local v1 = false

    if Humanoid ~= nil then
        v1 = false

        if 0 < Humanoid.Health then
            v1 = Character:GetAttribute("RRState") == nil
        end
    end

    return v1
end

RR_Pad.Bag.Event:Connect(function()
    -- Line: 2223
    -- upvalues: u3404 (ref), setOpen (val), LocalPlayer (val), isSands (val), Menus (val)
    if u3404 then
        setOpen(false)
        return
    end

    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local v1 = false

    if Humanoid ~= nil then
        v1 = false

        if 0 < Humanoid.Health then
            v1 = Character:GetAttribute("RRState") == nil
        end
    end

    if v1 then
        if not isSands or not Menus.isOpen() then
            setOpen(true)
        end
    end
end)

if u3009 then
    u3009.Bag.Event:Connect(function()
        -- Line: 2227
        -- upvalues: u3009 (val), LocalPlayer (val), u3404 (ref), Menus (val), setOpen (val)
        if u3009.active() then
            local Character = LocalPlayer.Character
            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
            local v1 = false

            if Humanoid ~= nil then
                v1 = false

                if 0 < Humanoid.Health then
                    v1 = Character:GetAttribute("RRState") == nil
                end
            end

            if v1 and not u3404 and not Menus.isOpen() then
                setOpen(true)
            end
        end
    end)
end

local u2105 = nil
UserInputService.InputBegan:Connect(function(a1, a2)
    -- Line: 2232
    -- upvalues: UserInputService (val), ScreenGui (val), setOpen (val), u3413 (ref), LocalPlayer (val), u1347 (val)
    -- upvalues: setHold (val), RR_Pad (val), u2578 (val), overMenu (val), u2603 (ref), u2605 (ref), u3404 (ref)
    -- upvalues: u3419 (ref), u3453 (ref), quickSend (val), u989 (ref), u2105 (ref), isSands (val), Menus (val)
    -- upvalues: COLUMNS (val), u1384 (ref), u3444 (ref)
    local Character, GuiService, Humanoid, SelectedObject, id, slot, u135, u143, v1, v2, v3, v4, v5, v6, v7
    local dispatch = 0

    while true do
        if dispatch < 57 then
            if dispatch < 27 then
                if dispatch < 13 then
                    if dispatch < 6 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                dispatch = if not UserInputService:GetFocusedTextBox() then 2 else 1
                            elseif dispatch < 2 then
                                return
                            else
                                dispatch = if not ScreenGui:GetAttribute("TutorialBagLesson") then 5 else 3
                            end
                        elseif dispatch < 4 then
                            dispatch = if a1.KeyCode ~= Enum.KeyCode.ButtonB then 5 else 4
                        elseif dispatch < 5 then
                            setOpen(false)
                            return
                        else
                            dispatch = if not u3413 then 14 else 6
                        end
                    elseif dispatch < 9 then
                        if dispatch < 7 then
                            v2 = true
                            dispatch = if LocalPlayer:GetAttribute("RRTutorialStep") == "inventory" then
                                10
                            else
                                7
                        elseif dispatch < 8 then
                            dispatch = if LocalPlayer:GetAttribute("RRTutorialStep") == "trade" then 9 else 8
                        else
                            v2 = false
                            dispatch = 10
                        end
                    elseif dispatch < 11 then
                        if dispatch < 10 then
                            v2 = true
                            dispatch = 10
                        else
                            dispatch = if not v2 then 14 else 11
                        end
                    else
                        dispatch = if dispatch < 12 then
                            if a1.KeyCode ~= Enum.KeyCode.ButtonX then 14 else 12
                        else
                            if not (#u1347 > 0) then 14 else 13
                    end
                elseif dispatch < 20 then
                    if dispatch < 16 then
                        if dispatch < 14 then
                            setHold(true, "deal")
                            return
                        elseif dispatch < 15 then
                            v1 = RR_Pad.wrap(a1)
                            dispatch = if v1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                                22
                            else
                                15
                        else
                            dispatch = if not u2578.root.Visible then 22 else 16
                        end
                    elseif dispatch < 18 then
                        if dispatch < 17 then
                            dispatch = if overMenu() then 22 else 17
                        else
                            u2578.root.Visible = false
                            dispatch = if not u2603 then 22 else 18
                        end
                    elseif dispatch < 19 then
                        u2603:Destroy()

                        u2603 = nil
                        v2 = u2605
                        u2605 = nil
                        dispatch = if not v2 then 22 else 19
                    else
                        dispatch = if not v2.Parent then 22 else 20
                    end
                elseif dispatch < 23 then
                    if dispatch < 21 then
                        dispatch = if not RR_Pad.active() then 22 else 21
                    elseif dispatch < 22 then
                        game:GetService("GuiService").SelectedObject = v2
                        dispatch = 22
                    else
                        dispatch = if v1.KeyCode ~= Enum.KeyCode.Escape then 33 else 23
                    end
                elseif dispatch < 25 then
                    dispatch = if dispatch < 24 then
                        if not u3404 then 33 else 24
                    else
                        if not u2603 then 31 else 25
                elseif dispatch < 26 then
                    dispatch = if not RR_Pad.active() then 31 else 26
                else
                    u2578.root.Visible = false
                    dispatch = if not u2603 then 32 else 27
                end
            elseif dispatch < 41 then
                if not (dispatch < 34) then
                    dispatch = if dispatch < 37 then
                        if dispatch < 35 then
                            if not RR_Pad.active() then 53 else 35
                        else
                            if dispatch < 36 then
                                if LocalPlayer:GetAttribute("RRTutorialSolo") then 53 else 36
                            else
                                if not u3404 then 39 else 37
                    else
                        if dispatch < 39 then
                            if dispatch < 38 then
                                if not u3419 then 39 else 38
                            else
                                if not u3419.trader then 42 else 39
                        else
                            if dispatch < 40 then
                                if not u3413 then 53 else 40
                            else
                                if not u3419 then 42 else 41
                elseif dispatch < 30 then
                    if dispatch < 28 then
                        u2603:Destroy()

                        u2603 = nil
                        v2 = u2605
                        u2605 = nil
                        dispatch = if not v2 then 32 else 28
                    else
                        dispatch = if dispatch < 29 then
                            if not v2.Parent then 32 else 29
                        else
                            if not RR_Pad.active() then 32 else 30
                    end
                elseif dispatch < 32 then
                    if dispatch < 31 then
                        game:GetService("GuiService").SelectedObject = v2
                        return
                    else
                        setOpen(false)

                        dispatch = 32
                    end
                elseif dispatch < 33 then
                    return
                else
                    dispatch = if v1.KeyCode ~= Enum.KeyCode.DPadRight then 53 else 34
                end
            elseif dispatch < 48 then
                if dispatch < 44 then
                    if dispatch < 42 then
                        dispatch = if u3419.node then 53 else 42
                    elseif dispatch < 43 then
                        GuiService = game:GetService("GuiService")
                        SelectedObject = GuiService.SelectedObject
                        u135 = SelectedObject
                        dispatch = if not u135 then 44 else 43
                    else
                        u135 = SelectedObject.AbsolutePosition + SelectedObject.AbsoluteSize / 2
                        dispatch = 44
                    end
                elseif dispatch < 46 then
                    if dispatch < 45 then
                        u143 = false
                        dispatch = if SelectedObject == nil then 48 else 45
                    else
                        dispatch = if SelectedObject:FindFirstAncestor("KeyboardMouseExternalInventoryDialog")
                            ~= nil then
                            47
                        else
                            46
                    end
                else
                    u143 = not (dispatch < 47)
                    dispatch = 48
                end
            elseif dispatch < 53 then
                if dispatch < 49 then
                    u3453 = nil
                    quickSend(u989)

                    dispatch = if not u135 then 52 else 49
                else
                    if not (dispatch < 52) then
                        return
                    end

                    v5 = {0.3, 0.7}
                    v6 = nil
                    v7 = nil
                    local dispatchExit = nil

                    for m, i5 in v5, v6, v7 do
                        local dispatch2 = 50

                        while true do
                            task.delay(
                                i5,
                                function()
                                    -- Line: 2261
                                    -- upvalues: ScreenGui (upval), RR_Pad (upval), GuiService (val), u143 (val)
                                    -- upvalues: u135 (val)
                                    if ScreenGui.Enabled and RR_Pad.active() then
                                        local Magnitude, v1, v2
                                        local SelectedObject = GuiService.SelectedObject

                                        if SelectedObject
                                            and SelectedObject:IsA("GuiButton")
                                            and SelectedObject:FindFirstAncestor("InventoryItems") then
                                            return
                                        end

                                        local v3 = nil
                                        local v4 = nil

                                        for i, j in ScreenGui:GetDescendants() do
                                            if j:IsA("GuiButton")
                                                and j.Selectable
                                                and j.Visible
                                                and j:FindFirstAncestor("InventoryItems") then
                                                v1 = j:FindFirstAncestor("KeyboardMouseExternalInventoryDialog")
                                                    ~= nil
                                                    == u143
                                                Magnitude = (j.AbsolutePosition + j.AbsoluteSize / 2 - u135).Magnitude
                                                v2 = Magnitude + (if not v1 then 100000 else 0)

                                                if not v4 or v2 < v4 then
                                                    v3 = j
                                                    v4 = v2
                                                end
                                            end
                                        end

                                        if v3 then
                                            GuiService.SelectedObject = v3
                                        end
                                    end
                                end
                            )
                            break
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 52
                end
            elseif dispatch < 55 then
                if not (dispatch < 54) then
                    return
                end

                dispatch = if not a2 then 55 else 54
            else
                dispatch = if dispatch < 56 then
                    if v1.KeyCode ~= Enum.KeyCode.E then 58 else 56
                else
                    if not u3404 then 58 else 57
            end
        elseif dispatch < 85 then
            if dispatch < 71 then
                if dispatch < 64 then
                    if dispatch < 60 then
                        if dispatch < 58 then
                            u2105 = os.clock()
                            dispatch = 58
                        else
                            dispatch = if dispatch < 59 then
                                if (require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushSettings")).remap(v1, "Inventory"))
                                    ~= Enum.KeyCode.Tab then
                                    72
                                else
                                    59
                            else
                                if not u3404 then 61 else 60
                        end
                    elseif dispatch < 62 then
                        if dispatch < 61 then
                            setOpen(false)
                            return
                        else
                            Character = LocalPlayer.Character
                            Humanoid = Character
                            dispatch = if not Humanoid then 63 else 62
                        end
                    elseif dispatch < 63 then
                        Humanoid = Character:FindFirstChildOfClass("Humanoid")
                        dispatch = 63
                    else
                        v2 = false
                        dispatch = if Humanoid == nil then 68 else 64
                    end
                elseif dispatch < 67 then
                    if dispatch < 65 then
                        v2 = false
                        dispatch = if not (0 < Humanoid.Health) then 68 else 65
                    elseif dispatch < 66 then
                        dispatch = if Character:GetAttribute("RRState") == nil then 67 else 66
                    else
                        v2 = false
                        dispatch = 68
                    end
                elseif not (dispatch < 69) then
                    dispatch = if dispatch < 70 then
                        if not isSands then 71 else 70
                    else
                        if Menus.isOpen() then 112 else 71
                elseif dispatch < 68 then
                    v2 = true
                    dispatch = 68
                else
                    dispatch = if not v2 then 112 else 69
                end
            elseif dispatch < 78 then
                if dispatch < 74 then
                    if dispatch < 72 then
                        setOpen(true)
                        return
                    else
                        dispatch = if dispatch < 73 then
                            if v1.KeyCode ~= Enum.KeyCode.E then 76 else 73
                        else
                            if not u3413 then 76 else 74
                    end
                elseif dispatch < 76 then
                    if not (dispatch < 75) then
                        setHold(true, "deal")
                        return
                    end

                    dispatch = if not (#u1347 > 0) then 76 else 75
                else
                    dispatch = if dispatch < 77 then
                        if v1.KeyCode ~= Enum.KeyCode.E then 80 else 77
                    else
                        if not u3419 then 80 else 78
                end
            elseif dispatch < 81 then
                if dispatch < 79 then
                    dispatch = if u3419.trader then 80 else 79
                elseif dispatch < 80 then
                    setHold(true, "take")
                    return
                else
                    dispatch = if v1.KeyCode ~= Enum.KeyCode.G then 99 else 81
                end
            elseif dispatch < 83 then
                if dispatch < 82 then
                    dispatch = if not u3413 then 99 else 82
                else
                    v2 = true
                    dispatch = if LocalPlayer:GetAttribute("RRTutorialStep") == "inventory" then 86 else 83
                end
            elseif dispatch < 84 then
                dispatch = if LocalPlayer:GetAttribute("RRTutorialStep") == "trade" then 85 else 84
            else
                v2 = false
                dispatch = 86
            end
        elseif dispatch < 99 then
            if dispatch < 92 then
                if dispatch < 88 then
                    if dispatch < 86 then
                        v2 = true
                        dispatch = 86
                    else
                        dispatch = if dispatch < 87 then
                            if not v2 then 99 else 87
                        else
                            if not u989 then 99 else 88
                    end
                elseif not (dispatch < 90) then
                    dispatch = if dispatch < 91 then
                        if id == "cash_1" then 112 else 91
                    else
                        if table.find(u1347, slot) then 112 else 92
                elseif dispatch < 89 then
                    v2 = u989
                    dispatch = if v2.kind ~= "bag" then 95 else 89
                else
                    slot = v2.slot
                    id = v2.id
                    dispatch = if not u3413 then 112 else 90
                end
            elseif dispatch < 95 then
                if not (dispatch < 93) then
                    if dispatch < 94 then
                        return
                    end

                    table.insert(u1347, slot)

                    u989 = nil
                    u1384()

                    return
                end

                v4 = #u1347
                dispatch = if not (7 * COLUMNS <= v4) then 94 else 93
            elseif not (dispatch < 97) then
                if not (dispatch < 98) then
                    u989 = nil
                    u1384()

                    return
                end

                table.remove(u1347, v3)

                dispatch = 98
            elseif dispatch < 96 then
                dispatch = if v2.kind ~= "sale" then 112 else 96
            else
                v3 = table.find(u1347, v2.slot)
                dispatch = if not v3 then 98 else 97
            end
        elseif dispatch < 106 then
            dispatch = if dispatch < 102 then
                if dispatch < 100 then
                    if v1.KeyCode ~= Enum.KeyCode.G then 112 else 100
                else
                    if dispatch < 101 then
                        if not u3404 then 103 else 101
                    else
                        if not u3419 then 103 else 102
            else
                if dispatch < 104 then
                    if dispatch < 103 then
                        if not u3419.trader then 111 else 103
                    else
                        if not u3413 then 112 else 104
                else
                    if dispatch < 105 then
                        if not u3419 then 106 else 105
                    else
                        if u3419.node then 112 else 106
        elseif dispatch < 109 then
            if dispatch < 107 then
                v2 = true
                dispatch = if LocalPlayer:GetAttribute("RRTutorialStep") == "inventory" then 110 else 107
            elseif dispatch < 108 then
                dispatch = if LocalPlayer:GetAttribute("RRTutorialStep") == "trade" then 109 else 108
            else
                v2 = false
                dispatch = 110
            end
        elseif not (dispatch < 111) then
            if not (dispatch < 112) then
                return
            end

            u3444 = true
            u3453 = nil

            quickSend(u989)

            dispatch = 112
        elseif dispatch < 110 then
            v2 = true
            dispatch = 110
        else
            dispatch = if v2 then 112 else 111
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1)
    -- Line: 2299
    -- upvalues: u2821 (ref), setHold (val), RR_Pad (val), u2105 (ref), u3404 (ref), setOpen (val), u3444 (ref)
    -- upvalues: u3453 (ref)
    if a1.KeyCode == Enum.KeyCode.E then
        if u2821 then
            setHold(false)
        end
    elseif a1.KeyCode == Enum.KeyCode.ButtonX and u2821 then
        setHold(false)
    end

    local v1 = RR_Pad.wrap(a1)

    if v1.KeyCode == Enum.KeyCode.E and u2105 then
        local v2 = os.clock() - u2105 < 0.25
        u2105 = nil

        if v2 and u3404 then
            setOpen(false)
        end
    end

    if v1.KeyCode == Enum.KeyCode.G then
        u3444 = false
        u3453 = nil
    end
end)

task.spawn(function() -- Line: 2313; upvalues: StarterGui (val)
    for i = 1, 20 do
        if pcall(function() -- Line: 2315; upvalues: StarterGui (upval)
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        end) then
            break
        end

        task.wait(0.5)
    end
end)

Inventory.OnClientEvent:Connect(function(a1, a2, a3, a4)
    -- Line: 2321
    -- upvalues: Loot (val), addRow (val), RobRushUI (val), Roles (val), LocalPlayer (val), setOpen (val), u3419 (ref)
    -- upvalues: u1384 (ref), u1347 (val)
    local v1, v2, v3

    if a1 == "loot" then
        for i, j in a2 do
            v3 = Loot.ITEMS[j]

            if v3 then
                addRow("+ " .. v3.name, j, v3.rarity, false)
            end
        end

        if type(a3) == "number" and a3 > 0 then
            addRow("+ " .. (RobRushUI.number(a3)) .. "$", "cash_1", nil, false)
        end

        if not a4 then
            return
        end

        Roles.tip("Not enough space")

        return
    end

    if a1 == "full" then
        Roles.tip("Not enough space")
        return
    end

    if a1 == "fence" and typeof(a2) == "Instance" then
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        v1 = false

        if Humanoid ~= nil then
            v1 = false

            if 0 < Humanoid.Health then
                v1 = Character:GetAttribute("RRState") == nil
            end
        end

        if not v1 then
            return
        end

        setOpen(true, a2)

        return
    end

    if a1 == "container" and typeof(a2) == "Instance" then
        local v4

        if type(a4) ~= "string" then
            if u3419 and u3419.node == a2 then
                setOpen(false)
                return
            end

            return
        end

        if u3419 and u3419.node == a2 then
            v1, v2, v4 = Loot.decode(a4)
            local v5 = u3419
            v3 = u3419
            u3419.cells = v1
            v5.counts = v4
            v3.n = v2

            u1384()

            return
        end

        local Character_2 = LocalPlayer.Character
        local Humanoid_2 = Character_2 and Character_2:FindFirstChildOfClass("Humanoid")
        v1 = false

        if Humanoid_2 ~= nil then
            v1 = false

            if 0 < Humanoid_2.Health then
                v1 = Character_2:GetAttribute("RRState") == nil
            end
        end

        if v1 and type(a3) == "table" then
            v1, v2, v4 = Loot.decode(a4)
            local v6 = {node = a2}
            v6.name = tostring(a3.name)
            v6.state = tostring(a3.state)
            v6.cells = v1
            v6.counts = v4
            v6.n = v2
            v6.timer = tonumber(a3.timer)
            local v7 = a3.owner and tostring(a3.owner) or nil
            v6.owner = v7

            setOpen(true, nil, v6)

            return
        end

        return
    end

    if a1 == "trader" and typeof(a2) == "Instance" then
        v1 = Loot.SHOPS[tostring(a3)]
        local Character_3 = LocalPlayer.Character
        local Humanoid_3 = Character_3 and Character_3:FindFirstChildOfClass("Humanoid")
        v2 = false

        if Humanoid_3 ~= nil then
            v2 = false

            if 0 < Humanoid_3.Health then
                v2 = Character_3:GetAttribute("RRState") == nil
            end
        end

        if v2 and v1 then
            setOpen(
                true,
                nil,
                {
                    state = "trader",
                    node = a2,
                    trader = a2,
                    shop = tostring(a3),
                    name = v1.name,
                    cells = {},
                }
            )
            return
        end

        return
    end

    if a1 == "sold" then
        if a3 ~= -1 then
            table.clear(u1347)
            Roles.tip("Deal done - take your cash from the table")
            setOpen(false)
        else
            addRow("+ " .. (RobRushUI.number(a2)) .. "$", "cash_1", nil, false)
        end

        u1384()
    end
end)

for i26, i27 in {"RRInv", "RRSlots", "RRDirtyCash"} do
    (LocalPlayer:GetAttributeChangedSignal(i27)):Connect(function()
        -- Line: 2363
        -- upvalues: refreshCash (val), u3404 (ref), u1384 (ref), Loot (val), LocalPlayer (val), Hud (val)
        refreshCash()

        if u3404 then
            u1384()
            return
        end

        local v1 = 0

        for i in (Loot.decode(LocalPlayer:GetAttribute("RRInv"))) do
            v1 = v1 + 1
        end

        Hud.setBag(v1, LocalPlayer:GetAttribute("RRSlots") or Loot.SLOTS)
    end)
end

;(LocalPlayer:GetAttributeChangedSignal("RRCash")):Connect(refreshCash)

for i28, i29 in {
    "RREq_weapon_0",
    "RREq_weapon_1",
    "RREq_vest",
    "RREq_backpack",
    "RREq_belt",
    "RRPockets",
    "RRMag_0",
    "RRMag_1",
    "RRArmor",
    "RRWear_0",
    "RRWear_1",
    "RRWear_v",
} do
    (LocalPlayer:GetAttributeChangedSignal(i29)):Connect(function() -- Line: 2375; upvalues: u3404 (ref), u3149 (ref)
        if u3404 then
            u3149()
        end
    end)
end

refreshCash()
u1384()

v13.RenderStepped:Connect(function(a1)
    -- Line: 2381
    -- upvalues: u3059 (val), u3404 (ref), LocalPlayer (val), setOpen (val), u3413 (ref), u3419 (ref), u2821 (ref)
    -- upvalues: u1630 (ref), u3109 (ref), u3139 (val), u3304 (val), setHold (val), u1347 (val), Inventory (val)
    -- upvalues: u3314 (val), u3374 (val)
    local v1, v2, v3, v4, v5, y
    local v6 = os.clock()

    for i = #u3059, 1, -1 do
        v3 = u3059[i]

        if 3.5 < v6 - v3.t0 then
            v3.ui:destroy()
            table.remove(u3059, i)
        end
    end

    local v7 = nil

    for j, k in u3059, v7 do
        v4 = v6 - k.t0
        v5 = (math.clamp(v4 / 0.15, 0, 1)) * math.clamp((3.5 - v4) / 0.35, 0, 1)
        y = k.y
        v1 = (j - 1) * 34 - k.y
        v2 = 14 * a1
        k.y = y + v1 * math.min(1, v2)
        k.ui.root.Position = UDim2.new(0.5, (1 - math.clamp(v4 / 0.15, 0, 1)) * -24, 0.5, k.y)

        if k.a ~= v5 then
            k.a = v5
            k.ui:alpha(k.ui.top, v5)
        end
    end

    if not u3404 then
        return
    end

    local Character = LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local v8 = false

    if Humanoid ~= nil then
        v8 = false

        if 0 < Humanoid.Health then
            v8 = Character:GetAttribute("RRState") == nil
        end
    end

    if not v8 then
        setOpen(false)
        return
    end

    local node = u3413 or u3419 and u3419.node

    if not node then
        if u2821 and u1630 == "deal" and u3413 then
            v8 = (v6 - u2821) / 0.75

            if u3109 then
                u3109:progress(v8)
            end

            u3139:fill(u3304, (math.clamp(v8, 0, 1)))

            if v8 >= 1 then
                setHold(false)

                if #u1347 > 0 then
                    Inventory:FireServer("sell", u3413, (table.clone(u1347)))
                    return
                end
            end

            return
        end

        if u2821 and u1630 == "take" and u3419 then
            v7 = (v6 - u2821) / 0.6

            if u3109 then
                u3109:progress(v7)
            end

            u3314:fill(u3374, (math.clamp(v7, 0, 1)))

            if not (v7 >= 1) then
                return
            end

            setHold(false)
            Inventory:FireServer("takeall", u3419.node)

            return
        end

        if u2821 then
            setHold(false)
        end

        return
    end

    local Character_2 = LocalPlayer.Character
        and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

    if node.Parent and Character_2 then
        local Magnitude = (Character_2.Position - node.Position).Magnitude

        if not (12 + node.Size.Magnitude / 2 < Magnitude) then
            if u2821 and u1630 == "deal" and u3413 then
                v8 = (v6 - u2821) / 0.75

                if u3109 then
                    u3109:progress(v8)
                end

                u3139:fill(u3304, (math.clamp(v8, 0, 1)))

                if v8 >= 1 then
                    setHold(false)

                    if #u1347 > 0 then
                        Inventory:FireServer("sell", u3413, (table.clone(u1347)))
                        return
                    end
                end

                return
            end

            if u2821 and u1630 == "take" and u3419 then
                v7 = (v6 - u2821) / 0.6

                if u3109 then
                    u3109:progress(v7)
                end

                u3314:fill(u3374, (math.clamp(v7, 0, 1)))

                if not (v7 >= 1) then
                    return
                end

                setHold(false)
                Inventory:FireServer("takeall", u3419.node)

                return
            end

            if u2821 then
                setHold(false)
            end

            return
        end
    end

    setOpen(false)
end)