-- Instance: ReplicatedStorage.LS_TouchLoadout
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").LS_TouchLoadout
-- Decompile time: 10.03 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Config = require((ReplicatedStorage:WaitForChild("RobRushWeapons")):WaitForChild("Config"))

return function(a1, a2, a3, a4, a5)
    -- Line: 7
    -- upvalues: Players (val), ReplicatedStorage (val), GuiService (val), UserInputService (val), Config (val)
    local LocalPlayer = Players.LocalPlayer
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "LS_TouchLoadout"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 6
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.Enabled = false
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local Frame = Instance.new("Frame")
    Frame.Name = "SafeArea"
    Frame.Size = UDim2.fromScale(1, 1)
    Frame.BackgroundTransparency = 1
    Frame.Parent = ScreenGui
    local u33 = Color3.fromRGB(208, 255, 82)
    local u38 = Color3.fromRGB(133, 142, 132)
    local u43 = Color3.fromRGB(27, 32, 30)
    local u44 = {}
    local u45 = nil
    local u46 = nil
    local RR_TouchLayout = require(ReplicatedStorage:WaitForChild("RR_TouchLayout"))
    local u54 = false
    local v1 = {}

    local function text(a1, a2, a3) -- Line: 32
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = a2
        TextLabel.BackgroundTransparency = 1
        TextLabel.Font = Enum.Font.GothamBold
        TextLabel.TextColor3 = Color3.fromRGB(250, 250, 242)
        TextLabel.TextSize = a3
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd
        TextLabel.Text = ""
        TextLabel.Parent = a1

        return TextLabel
    end

    local function enabled()
        -- Line: 44
        -- upvalues: a1 (val), a3 (val), LocalPlayer (val), GuiService (upval), UserInputService (upval)
        return a1.active()
            and a3.Enabled
                and not LocalPlayer:GetAttribute("RRMenuOpen")
                    and not LocalPlayer:GetAttribute("RRCityMapOpen")
                        and not GuiService.MenuIsOpen and not UserInputService:GetFocusedTextBox()
    end

    local function chip(a1_2, a2, a3)
        -- Line: 49
        -- upvalues: u43 (val), Frame (val), u38 (val), text (val), u33 (val), a1 (val), enabled (val), u54 (ref)
        -- upvalues: u44 (val)
        local TextButton = Instance.new("TextButton")
        TextButton.Name = a2
        TextButton.Text = ""
        TextButton.BackgroundColor3 = u43
        TextButton.BackgroundTransparency = 0.17
        TextButton.BorderSizePixel = 0
        TextButton.Selectable = false
        TextButton.Visible = false
        TextButton.Parent = Frame
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 8)
        UICorner.Parent = TextButton
        local UIStroke = Instance.new("UIStroke")
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Color = u38
        UIStroke.Transparency = 0.24
        UIStroke.Parent = TextButton
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Name = "Icon"
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.ScaleType = Enum.ScaleType.Fit
        ImageLabel.Position = UDim2.fromOffset(5, 2)
        ImageLabel.Size = UDim2.new(1, -10, 1, -16)
        ImageLabel.Parent = TextButton
        local v1 = text(TextButton, "LoadingName", 11)
        v1.Text = a3
        v1.Position = ImageLabel.Position
        v1.Size = ImageLabel.Size
        v1.TextWrapped = true
        local v2 = text(TextButton, "Detail", 11)
        v2.AnchorPoint = Vector2.new(0, 1)
        v2.Position = UDim2.new(0, 1, 1, -3)
        v2.Size = UDim2.new(1, -2, 0, 13)
        local Frame_2 = Instance.new("Frame")
        Frame_2.Name = "Progress"
        Frame_2.AnchorPoint = Vector2.new(0, 1)
        Frame_2.Position = UDim2.new(0, 3, 1, -1)
        Frame_2.Size = UDim2.new()
        Frame_2.BackgroundColor3 = u33
        Frame_2.BorderSizePixel = 0
        Frame_2.Parent = TextButton
        local v3 = a1.watchImage(ImageLabel, v1)

        TextButton.Activated:Connect(function(a1_3)
            -- Line: 92
            -- upvalues: enabled (upval), a1_2 (val), a1 (upval), u54 (upval), TextButton (val)
            if a1_3 and a1_3.UserInputType == Enum.UserInputType.Touch and enabled() then
                if a1_2 <= 2 then
                    a1.Slot:Fire(a1_2 - 1)
                    return
                end

                if a1_2 <= 6 then
                    a1.Pocket:Fire(a1_2 - 2)
                    return
                end

                if a1_2 ~= 7 then
                    a1.Bag:Fire()
                    return
                end

                if u54 and TextButton.Visible and a1.gui and a1.gui.Enabled then
                    a1.Reload:Fire()
                end
            end
        end)

        u44[a1_2] = {
            shown = false,
            progressValue = 0,
            button = TextButton,
            icon = ImageLabel,
            fallback = v1,
            detail = v2,
            outline = UIStroke,
            progress = Frame_2,
            weapon = a1_2 <= 2,
            sync = v3,
        }
    end

    for i, j in {"Main", "Secondary", "Pocket1", "Pocket2", "Pocket3", "Pocket4", "Reload", "Bag"} do
        chip(i, j, j)
    end

    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Name = "Equipment"
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X
    ScrollingFrame.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    ScrollingFrame.ScrollBarThickness = 0
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0)
    ScrollingFrame.Parent = Frame
    u44[3].button.Parent = ScrollingFrame
    u44[4].button.Parent = ScrollingFrame
    u44[5].button.Parent = ScrollingFrame
    u44[6].button.Parent = ScrollingFrame
    u44[7].button.Parent = ScrollingFrame
    u44[8].button.Parent = ScrollingFrame
    local u104 = u44[7]
    u104.icon.Image = ReplicatedStorage.LS_TouchInput:GetAttribute("IconAtlas") or ""
    u104.icon.ImageRectOffset = Vector2.new(128, 128)
    u104.icon.ImageRectSize = Vector2.new(128, 128)
    u104.button.Parent = Frame
    u104.icon.AnchorPoint = Vector2.new(0, 0.5)
    u104.icon.Position = UDim2.new(0, 7, 0.5, 0)
    u104.icon.Size = UDim2.fromOffset(28, 28)
    u104.fallback.Text = "↻"
    u104.fallback.AnchorPoint = u104.icon.AnchorPoint
    u104.fallback.Position = u104.icon.Position
    u104.fallback.Size = u104.icon.Size
    u104.fallback.TextSize = 22
    u104.detail.AnchorPoint = Vector2.zero
    u104.detail.Position = UDim2.fromOffset(36, 0)
    u104.detail.Size = UDim2.new(1, -40, 1, 0)
    u104.detail.TextSize = 13
    u104.detail.Text = "RELOAD"

    local function showReload() -- Line: 134; upvalues: u104 (val), a1 (val)
        local button = u104.button
        local shown = u104.shown

        if shown then
            shown = false

            if a1.gui ~= nil then
                shown = a1.gui.Enabled
            end
        end

        button.Visible = shown

        if u104.button.Visible then
            u104.sync()
        end
    end

    if not a1.gui then
        ScreenGui.Parent.ChildAdded:Connect(function(a1) -- Line: 138; upvalues: showReload (val)
            if a1.Name == "LS_TouchActions" then
                (a1:GetPropertyChangedSignal("Enabled")):Connect(showReload)
                task.defer(showReload)
            end
        end)
    else
        local gui = a1.gui

        if gui.Name == "LS_TouchActions" then
            (gui:GetPropertyChangedSignal("Enabled")):Connect(showReload)
            task.defer(showReload)
        end
    end

    local u197 = u44[8]
    u197.shown = true
    u197.icon.Image = a4
    u197.icon.ImageRectOffset = Vector2.new(a5[1], a5[2])
    u197.icon.ImageRectSize = Vector2.new(a5[3], a5[4])

    local function layout()
        -- Line: 151
        -- upvalues: ScreenGui (val), Frame (val), RR_TouchLayout (val), a1 (val), u104 (val), u44 (val)
        -- upvalues: ScrollingFrame (val)
        if not ScreenGui.Enabled then
            return
        end

        local AbsoluteSize = Frame.AbsoluteSize

        if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
            local u93, v1, v2, v3, v4, v5, v6
            local v7 = RR_TouchLayout.reloadBox(a1, AbsoluteSize)
            u104.button.Size = UDim2.fromOffset(v7.w, v7.h)
            u104.button.Position = UDim2.fromOffset(v7.x, v7.y)
            local button = u104.button
            local shown = u104.shown

            if shown then
                shown = false

                if a1.gui ~= nil then
                    shown = a1.gui.Enabled
                end
            end

            button.Visible = shown

            if u104.button.Visible then
                u104.sync()
            end

            local v8, u502, u757, v9 = a1.dock(AbsoluteSize)
            v7 = math.min(u757 + 14, (math.floor((v9 - u502) / 2)))
            local v10 = {}
            local v11 = u44[1]
            v11.button.Visible = v11.shown

            if v11.shown then
                table.insert(v10, v11)
            end

            v11 = u44[2]
            v11.button.Visible = v11.shown

            if v11.shown then
                table.insert(v10, v11)
            end

            if not (#v10 > 0) then
                u93 = 0
            else
                u93 = #v10 * v7 + (#v10 - 1) * u502

                if not u93 then
                    u93 = 0
                end
            end

            local v12 = {}
            local u509 = {}

            for i, j in {8, 3, 4, 5, 6} do
                v2 = u44[j]
                v2.button.Visible = v2.shown

                if v2.shown then
                    table.insert(v12, v2)
                end
            end

            local function span(a1) -- Line: 175; upvalues: u757 (val), u502 (val)
                return (math.max(0, a1 * (u757 + u502) - u502))
            end

            local v13 = math.max(0, #v12 * (u757 + u502) - u502) + u93
            local v14 = v13 + (u93 > 0 and #v12 > 0 and u502 or 0)
            v13 = v9 < v14
            local v15 = math.ceil(AbsoluteSize.X * 0.4) + v8
            v1, v2, v3, v4 = a1.jumpSpot(AbsoluteSize)
            local v16 = math.floor(v1.X - v2 * 0.5 - v3 - v4) - v8
            v4 = v8 + math.min(210, (math.floor(AbsoluteSize.X * 0.33))) + 6

            if 54 < v8 + u757 then
                v4 = math.max(v4, v15)
            end

            v3 = math.min(AbsoluteSize.X - v8, v16)

            local function bottomWidth() -- Line: 184; upvalues: u509 (val), u757 (val), u502 (val), u93 (val)
                local v1 = math.max(0, #u509 * (u757 + u502) - u502) + u93
                return v1 + (u93 > 0 and #u509 > 0 and u502 or 0)
            end

            if v13 then
                local v17, v18
                v9 = math.max(u757, v16 - v15)

                while #v12 > 1 do
                    v6 = #v12

                    if not (v9 < math.max(0, v6 * (u757 + u502) - u502)) then
                        v6 = math.max(0, #u509 * (u757 + u502) - u502) + u93

                        if v6 + (u93 > 0 and #u509 > 0 and u502 or 0) ~= 0 then
                            break
                        end
                    end

                    v17 = math.max(0, #u509 * (u757 + u502) - u502) + u93
                    v6 = v17 + (u93 > 0 and #u509 > 0 and u502 or 0) + u757
                    v18 = math.max(0, #u509 * (u757 + u502) - u502) + u93
                    v5 = v6
                        + (0 < v18 + (u93 > 0 and #u509 > 0 and u502 or 0) and u502 or 0)

                    if v3 - v4 < v5 then
                        break
                    end

                    table.insert(u509, 1, (table.remove(v12, 1)))
                end
            end

            v1 = math.max(0, #v12 * (u757 + u502) - u502)
            v5 = math.min(v9, v1)

            if not v13 then
                v9 = v14
            else
                v6 = math.max(0, #u509 * (u757 + u502) - u502) + u93
                v9 = v6 + (u93 > 0 and #u509 > 0 and u502 or 0) or v14
            end

            v2 = math.round((math.max(v4, (math.min((AbsoluteSize.X - v9) / 2, v3 - v9)))))
            v4 = v2

            if not v13 and v5 > 0 then
                v4 = v4 + (v5 + u502)
            end

            for k, n in u509 do
                n.button.Parent = Frame
                n.button.Size = UDim2.fromOffset(u757, u757)
                n.button.Position = UDim2.new(0, v4, 1, -v8 - u757)

                n.sync()

                v4 = v4 + (u757 + u502)
            end

            for m, i5 in v10 do
                i5.button.Size = UDim2.fromOffset(v7, u757)
                i5.button.Position = UDim2.new(0, v4, 1, -v8 - u757)

                i5.sync()

                v4 = v4 + (v7 + u502)
            end

            for i6, i7 in v12 do
                i7.button.Parent = ScrollingFrame
                i7.button.Size = UDim2.fromOffset(u757, u757)
                i7.button.Position = UDim2.fromOffset((i6 - 1) * (u757 + u502), 1)

                i7.sync()
            end

            v6 = v8 + u757
            v4 = v6 + (v13 and u757 + u502 or 0)
            v3 = math.max(v15, (math.min((AbsoluteSize.X - v5) / 2, v16 - v5)))
            ScrollingFrame.Position = UDim2.new(0, v13 and math.round(v3) or v2, 1, -v4 - 1)
            ScrollingFrame.Size = UDim2.fromOffset(v5, u757 + 2)
            ScrollingFrame.CanvasSize = UDim2.fromOffset(v1, u757 + 2)
            ScrollingFrame.ScrollingEnabled = v5 < v1

            if not ScrollingFrame.ScrollingEnabled then
                ScrollingFrame.CanvasPosition = Vector2.zero
            end

            a1.setDockDepth(v4 + 1)
        end
    end

    local function setShown(a1, a2) -- Line: 228; upvalues: layout (val)
        if a1.shown == a2 then
            return
        end

        a1.shown = a2
        layout()
    end

    local function refreshReload()
        -- Line: 233
        -- upvalues: u45 (ref), u44 (val), Config (upval), u104 (val), u54 (ref), u46 (ref), u33 (val), u38 (val)
        -- upvalues: a1 (val)
        local v1 = u45 and u44[u45]
        local id = v1 and v1.id and Config[v1.id]
        local v2 = false

        if id ~= nil then
            v2 = false

            if id.kind == "gun" then
                v2 = v1.shown == true
            end
        end

        u104.shown = v2
        local shown = u104.shown

        if shown then
            shown = false

            if type(v1.mag) == "number" then
                shown = false

                if v1.mag < id.mag then
                    shown = false

                    if 0 < (v1.reserve or 0) then
                        shown = not u46
                    end
                end
            end
        end

        u54 = shown
        u104.button.Interactable = u54
        v2 = u54 and u33 or u38
        u104.outline.Color = v2
        v2 = u54 and u33 or u38
        u104.icon.ImageColor3 = v2
        u104.detail.TextColor3 = u54 and u33 or Color3.fromRGB(183, 190, 184)
        v2 = if not u46 then 13 else 11
        u104.detail.TextSize = v2
        v2 = if not u46 then "RELOAD" else "RELOADING"
        u104.detail.Text = v2
        local button = u104.button
        local shown_2 = u104.shown

        if shown_2 then
            shown_2 = false

            if a1.gui ~= nil then
                shown_2 = a1.gui.Enabled
            end
        end

        button.Visible = shown_2

        if u104.button.Visible then
            u104.sync()
        end
    end

    local function progress(a1, a2) -- Line: 247
        local v1 = math.round((math.clamp(a2 or 0, 0, 1)) * (math.max(0, a1.button.AbsoluteSize.X - 6)))

        if a1.progressValue ~= v1 then
            a1.progressValue = v1
            a1.progress.Size = UDim2.fromOffset(v1, 2)
        end
    end

    function v1.item(a1, a2, a3, a4, a5, a6)
        -- Line: 256
        -- upvalues: u44 (val), layout (val), u45 (ref), refreshReload (val)
        local v1 = u44[a2]

        if not v1 then
            return
        end

        if v1.id ~= a3 then
            v1.mag = nil
            v1.reserve = nil
            v1.detail.Text = ""
        end

        v1.id = a3

        if a3 and not a6 then
            v1.icon.Image = a4.Image
            v1.icon.ImageRectOffset = a4.ImageRectOffset
            v1.icon.ImageRectSize = a4.ImageRectSize
            local NameText = a4:FindFirstChild("NameText")
            local fallback = v1.fallback
            local Text = NameText and NameText.Visible and NameText.Text
                or tostring(a3):gsub("_", " ")
            fallback.Text = Text

            if not v1.weapon then
                v1.detail.Text = a5 and a5 > 1 and tostring(a5) or ""
            end
        end

        local v2 = false

        if a3 ~= nil then
            v2 = not a6
        end

        if v1.shown ~= v2 then
            v1.shown = v2
            layout()
        end

        if u45 == a2 then
            refreshReload()
        end
    end

    function v1.ammo(a1, a2, a3, a4) -- Line: 275; upvalues: u44 (val), u45 (ref), refreshReload (val)
        local v1 = u44[a2]

        if not v1 then
            return
        end

        if v1.mag == a3 and v1.reserve == a4 then
            return
        end

        v1.mag = a3
        v1.reserve = a4
        local detail = v1.detail
        local v2 = a3 and (tostring(a3)) .. " | " .. tostring(a4 or 0) or ""
        detail.Text = v2

        if u45 == a2 then
            refreshReload()
        end
    end

    function v1.select(a1, a2) -- Line: 282; upvalues: u45 (ref), u44 (val), u38 (val), u33 (val), refreshReload (val)
        if u45 == a2 then
            return
        end

        if u45 then
            u44[u45].outline.Color = u38
            u44[u45].outline.Thickness = 1
        end

        u45 = a2

        if a2 then
            u44[a2].outline.Color = u33
            u44[a2].outline.Thickness = 2
        end

        refreshReload()
    end

    function v1.reload(a1, a2, a3) -- Line: 289; upvalues: u46 (ref), u44 (val), refreshReload (val)
        local v1
        local v2 = a3 and a2 or nil

        if u46 ~= v2 then
            if u46 then
                v1 = u44[u46]
                local v3 = math.round((math.max(0, v1.button.AbsoluteSize.X - 6)) * 0)

                if v1.progressValue ~= v3 then
                    v1.progressValue = v3
                    v1.progress.Size = UDim2.fromOffset(v3, 2)
                end
            end

            u46 = v2
            refreshReload()
        end

        if v2 then
            v1 = u44[v2]
            local v4 = math.round((math.clamp(a3 or 0, 0, 1)) * (math.max(0, v1.button.AbsoluteSize.X - 6)))

            if v1.progressValue ~= v4 then
                v1.progressValue = v4
                v1.progress.Size = UDim2.fromOffset(v4, 2)
            end
        end
    end

    function v1.use(a1, a2, a3) -- Line: 298; upvalues: u44 (val)
        if u44[a2] then
            local v1 = u44[a2]
            local v2 = math.round((math.clamp(a3 or 0, 0, 1)) * (math.max(0, v1.button.AbsoluteSize.X - 6)))

            if v1.progressValue ~= v2 then
                v1.progressValue = v2
                v1.progress.Size = UDim2.fromOffset(v2, 2)
            end
        end
    end

    function v1.bag(a1, a2, a3) -- Line: 301; upvalues: u197 (val)
        local detail = u197.detail
        local v1 = a3 and a3 > 0 and (tostring(a2)) .. "/" .. tostring(a3) or ""
        detail.Text = v1
        local detail_2 = u197.detail
        v1 = a3 and a3 > 0 and a3 <= a2 and Color3.fromRGB(255, 126, 105)
            or Color3.new(1, 1, 1)
        detail_2.TextColor3 = v1
    end

    local function visibility()
        -- Line: 305
        -- upvalues: a2 (val), a1 (val), ScreenGui (val), enabled (val), layout (val)
        a2.Visible = not a1.active()
        ScreenGui.Enabled = not not enabled()

        layout()
    end

    for k, n in {"TouchEnabled", "PreferredInput"} do
        (UserInputService:GetPropertyChangedSignal(n)):Connect(visibility)
    end

    ;(GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(visibility)
    ;(a3:GetPropertyChangedSignal("Enabled")):Connect(visibility)

    for m, i5 in {"RRMenuOpen", "RRCityMapOpen"} do
        (LocalPlayer:GetAttributeChangedSignal(i5)):Connect(visibility)
    end

    UserInputService.TextBoxFocused:Connect(visibility)

    UserInputService.TextBoxFocusReleased:Connect(function() -- Line: 315; upvalues: visibility (val)
        task.defer(visibility)
    end)

    ;(Frame:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
    ;(Frame:GetPropertyChangedSignal("AbsolutePosition")):Connect(layout)

    a2.Visible = not a1.active()
    ScreenGui.Enabled = not not enabled()

    layout()

    return v1
end