-- Instance: ReplicatedStorage.RobRushWeapons.HudSlots
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushWeapons.HudSlots
-- Decompile time: 3.89 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RobRushUI = require(ReplicatedStorage:WaitForChild("RobRushUI"))
local Loot = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Loot"))

return function(a1, a2, a3, a4) -- Line: 9; upvalues: RobRushUI (val), ReplicatedStorage (val), Loot (val)
    local gui, v1, v2, v3, v4
    local Main = RobRushUI.palette.Main
    local u271 = RobRushUI.build("QuickSlots", a2)
    u271.root.ZIndex = 3
    local u274 = nil

    if game:GetService("UserInputService").TouchEnabled then
        if game.PlaceId == 134478737307892
            or game.PlaceId == 0
                and game:GetService("RunService"):IsStudio()
                    and workspace:GetAttribute("LSTouchRehearsal") == true then
            local LS_TouchInput = require(ReplicatedStorage:WaitForChild("LS_TouchInput"))
            u274 = require(ReplicatedStorage:WaitForChild("LS_TouchLoadout"))(LS_TouchInput, u271.root, a1.gui, a4, a3.Icon_Inventory)
        end
    end

    u271:rect(
        "InventoryGroup",
        {0, 1, 0, 1, 670.279, 0, 42, 84, 0, 1}
    )

    u271:rect(
        "QuickSlotsPanel",
        {0, 1, 0, 1, 40.07899999999995, 0, 604, 62, 0, 1}
    )

    local u261 = {}
    a1.slotWeapons = {}
    a1.rects = a3
    a1.ATLAS = a4
    local v5 = {
        "WeaponQuickSlotItem",
        "WeaponQuickSlotItem (1)",
        "QuickSlotItem",
        "QuickSlotItem 1",
        "QuickSlotItem 2",
        "QuickSlotItem 3",
    }
    local v6 = nil
    local v7 = nil

    for i, j in v5, v6, v7 do
        v1 = u271:find(j)
        v2 = tostring(i)
        v3 = {
            empty = u271:find("IconEmpty", v1),
            progress = u271:find("Progress", v1),
            sel = u271:find("Frame_select", v1),
            ammo = u271:find(if not (i <= 2) then "Count" else "Ammo", v1),
            root = v1,
        }

        u271:alpha(u271:find("RarityBackground", v1), 0)
        u271:text(v3.ammo, "")
        u271:text(u271:find("Letter", (u271:find("IconCntHint", v1))), v2)

        gui = v3.progress.gui
        gui.AnchorPoint = Vector2.new(0, 0)
        gui.Position = UDim2.new()
        gui.Size = UDim2.fromScale(0, 1)

        u271:color(v3.progress, Main, 0.706)

        v4 = u271:find("InventoryIcon", v1)
        v1 = Instance.new("ImageLabel")
        v1.Name = "WeaponIcon"
        v1.BackgroundTransparency = 1
        v1.Image = a4
        v1.ScaleType = Enum.ScaleType.Fit
        v1.AnchorPoint = Vector2.new(0.5, 0.5)
        v1.Position = UDim2.fromScale(0.5, 0.5)
        v1.Size = UDim2.fromOffset(if not (i <= 2) then 40 else 120, 40)
        v1.Visible = false
        v1.Parent = v4.gui
        v3.icon = v1
        u261[v2] = v3
    end

    local function show(a1, a2) -- Line: 67; upvalues: Loot (upval), a3 (val), a4 (val), RobRushUI (upval), u271 (val)
        local v1 = a2 and Loot.ITEMS[a2]
        local v2 = a2 and a3[a2]
        local NameText = a1.icon:FindFirstChild("NameText")

        if NameText then
            NameText.Visible = false
        end

        if not v1 then
            if v2 then
                a1.icon.Image = a4
                a1.icon.ImageRectOffset = Vector2.new(v2[1], v2[2])
                a1.icon.ImageRectSize = Vector2.new(v2[3], v2[4])
            elseif v1 then
                a1.icon.Image = ""

                if not NameText then
                    NameText = Instance.new("TextLabel")
                    NameText.Name = "NameText"
                    NameText.BackgroundTransparency = 1
                    NameText.Size = UDim2.fromScale(1, 1)
                    NameText.FontFace = RobRushUI.fonts.A
                    NameText.TextSize = 13
                    NameText.TextColor3 = RobRushUI.palette.White
                    NameText.TextWrapped = true
                    NameText.Parent = a1.icon
                end

                NameText.Text = v1.name
                NameText.Visible = true
            end
        elseif v1.rect then
            local icon = a1.icon
            local sheet = v1.sheet or Loot.ICONS
            icon.Image = sheet
            a1.icon.ImageRectOffset = Vector2.new(v1.rect[1], v1.rect[2])
            a1.icon.ImageRectSize = Vector2.new(v1.rect[3], v1.rect[4])
        elseif v2 then
            a1.icon.Image = a4
            a1.icon.ImageRectOffset = Vector2.new(v2[1], v2[2])
            a1.icon.ImageRectSize = Vector2.new(v2[3], v2[4])
        elseif v1 then
            a1.icon.Image = ""

            if not NameText then
                NameText = Instance.new("TextLabel")
                NameText.Name = "NameText"
                NameText.BackgroundTransparency = 1
                NameText.Size = UDim2.fromScale(1, 1)
                NameText.FontFace = RobRushUI.fonts.A
                NameText.TextSize = 13
                NameText.TextColor3 = RobRushUI.palette.White
                NameText.TextWrapped = true
                NameText.Parent = a1.icon
            end

            NameText.Text = v1.name
            NameText.Visible = true
        end

        a1.icon.Visible = v1 ~= nil
        u271:show(a1.empty, v1 == nil)

        return v1 ~= nil
    end

    function a1.setSlotWeapon(a1_2, a2)
        -- Line: 100
        -- upvalues: u261 (val), a1 (val), show (val), u271 (val), u274 (ref)
        local v1 = u261[a1_2]

        if not v1 then
            return
        end

        a1.slotWeapons[a1_2] = show(v1, a2) and a2 or nil

        if not a1.slotWeapons[a1_2] then
            u271:text(v1.ammo, "")
        end

        if u274 then
            u274:item(tonumber(a1_2), a1.slotWeapons[a1_2], v1.icon)
        end
    end

    function a1.setSlotAmmo(a1, a2, a3) -- Line: 107; upvalues: u261 (val), u271 (val), u274 (ref)
        local v1 = u261[a1]

        if v1 then
            u271:text(v1.ammo, a2 and (tostring(a2)) .. "|" .. tostring(a3 or 0) or "")
        end

        if u274 then
            local v2 = tonumber(a1)
            u274:ammo(v2, a2, a3)
        end
    end

    function a1.setSlotItem(a1, a2, a3, a4) -- Line: 113; upvalues: u261 (val), show (val), u271 (val), u274 (ref)
        local v1 = u261[a1]

        if not v1 then
            return
        end

        show(v1, a2)
        u271:text(v1.ammo, a2 and a3 and a3 > 1 and tostring(a3) or "")
        u271:alpha(v1.root, if not a4 then 1 else 0.35)

        if u274 then
            u274:item(tonumber(a1), a2, v1.icon, a3, a4)
        end
    end

    function a1.setSelected(a1) -- Line: 121; upvalues: u261 (val), u271 (val), Main (val), u274 (ref)
        local v1 = nil
        local v2 = nil
        local v3 = a1

        for i, j in u261, v1, v2 do
            u271:color(j.sel, Main, if i ~= v3 then 0 else 1)
        end

        if u274 then
            u274:select((tonumber(v3)))
        end
    end

    function a1.setReload(a1, a2) -- Line: 125; upvalues: u274 (ref), u261 (val)
        local gui, v1

        if u274 then
            v1 = tonumber(a1)
            u274:reload(v1, a2)
        end

        local v2 = {"1", "2"}
        local v3 = nil
        v1 = nil
        local v4, v5 = a1, a2

        for i, j in v2, v3, v1 do
            gui = u261[j].progress.gui
            gui.Size = UDim2.fromScale(not (j ~= v4) and v5 and math.clamp(v5, 0, 1) or 0, 1)
        end
    end

    function a1.setUse(a1, a2) -- Line: 132; upvalues: u274 (ref), u261 (val)
        if u274 then
            local v1 = tonumber(a1)
            u274:use(v1, a2)
        end

        local v2 = u261[a1]

        if v2 then
            v2.progress.gui.Size = UDim2.fromScale(a2 and math.clamp(a2, 0, 1) or 0, 1)
        end
    end

    local u133 = u271:find("HintInventory")
    local u138 = u271:find("Image_2", u133)

    function a1.setBag(a1, a2) -- Line: 141; upvalues: u271 (val), u133 (val), u138 (val), u274 (ref)
        local v1 = a2 and a2 > 0 and math.clamp(a1 / a2, 0, 1) or 0
        u271:state(if not (v1 >= 1) then "default" else "full", u133)
        u271:fill(u138, v1)

        if u274 then
            u274:bag(a1, a2)
        end
    end

    a1.setBag(0, 1)

    return u271
end