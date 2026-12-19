-- Instance: ReplicatedStorage.RR_CityTouchStick
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_CityTouchStick
-- Decompile time: 7.63 ms

local Players = game:GetService("Players")
local StarterPlayer = game:GetService("StarterPlayer")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local v1 = {}
local u21 = false
local u22 = {ThumbstickStart = true, ThumbstickEnd = true, ThumbstickMiddle = true}

local function dot(a1, a2, a3, a4) -- Line: 13
    local Frame = Instance.new("Frame")
    Frame.Name = a2
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(a3, a3)
    Frame.BackgroundColor3 = Color3.fromRGB(22, 27, 26)
    Frame.BackgroundTransparency = math.min(0.78, a4 + 0.17)
    Frame.BorderSizePixel = 0
    Frame.Parent = a1
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = Frame
    local Frame_2 = Instance.new("Frame")
    Frame_2.Name = "Light"
    Frame_2.Size = UDim2.fromScale(1, 1)
    Frame_2.Position = UDim2.fromOffset(0, -1)
    Frame_2.BorderSizePixel = 0
    Frame_2.BackgroundColor3 = Color3.fromRGB(246, 248, 239)
    Frame_2.BackgroundTransparency = a4
    Frame_2.Parent = Frame
    UICorner:Clone().Parent = Frame_2

    return Frame
end

local function nativeAction(a1) -- Line: 37; upvalues: StarterPlayer (val)
    local InputContexts, PlayerModule, ThumbstickAction, v1
    local v2 = {StarterPlayer, (a1:FindFirstChild("PlayerScripts"))}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        PlayerModule = j:FindFirstChild("PlayerModule")
        InputContexts = PlayerModule and PlayerModule:FindFirstChild("InputContexts")
        v1 = InputContexts and InputContexts:FindFirstChild("TransformerContext")
        ThumbstickAction = v1 and v1:FindFirstChild("ThumbstickAction")

        if ThumbstickAction and ThumbstickAction:IsA("InputAction") then
            return ThumbstickAction
        end
    end
end

function v1.mount(a1)
    -- Line: 48
    -- upvalues: u21 (ref), UserInputService (val), Players (val), dot (val), GuiService (val), nativeAction (val)
    -- upvalues: u22 (val)
    if not u21 and UserInputService.TouchEnabled then
        u21 = true
        local LocalPlayer = Players.LocalPlayer
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
        local u11 = nil
        local u12 = nil

        local function attach(a1_2)
            -- Line: 54
            -- upvalues: dot (upval), GuiService (upval), nativeAction (upval), LocalPlayer (val), a1 (val), u22 (upval)
            -- upvalues: UserInputService (upval), u11 (ref)
            local v1, v2
            local Frame = Instance.new("Frame")
            Frame.Name = "CityStickNativeArt"
            Frame.Size = UDim2.fromScale(1, 1)
            Frame.BackgroundTransparency = 1
            Frame.Visible = false
            Frame.Parent = a1_2
            local Frame_2 = Instance.new("Frame")
            Frame_2.Name = "CityStickDots"
            Frame_2.BackgroundTransparency = 1
            Frame_2.Size = UDim2.fromScale(1, 1)
            Frame_2.ZIndex = 10
            Frame_2.Parent = a1_2
            local u26 = dot(Frame_2, "Handle", 16, 0.15)
            local u32 = dot(Frame_2, "Origin", 8, 0.32)
            local u33 = {}

            for i = 1, 24 do
                v2 = dot
                v1 = "Trail" .. i
                u33[i] = (v2(Frame_2, v1, 5, 0.27))
                u33[i].Visible = false
            end

            local u56 = {}

            local function watch(a1, a2) -- Line: 76; upvalues: u56 (val)
                table.insert(u56, (a1:Connect(a2)))
            end

            local u58 = nil
            local u59 = nil
            local u60 = nil
            local u61 = nil
            local u62 = nil
            local u63 = nil
            local u64 = nil
            local u65 = nil
            local u66 = nil
            local u67 = nil
            local u68 = nil
            local zero = Vector2.zero
            local u70 = false
            local u71 = false
            local u72 = 0

            local function showDots(a1) -- Line: 86; upvalues: u72 (ref), u33 (val)
                local v1

                if not (u72 < a1) then
                    local v2 = a1 + 1
                    local v3 = u72

                    for i = v2, v3 do
                        v1 = u33[i]
                        v1.Visible = false
                    end
                else
                    for j = u72 + 1, a1 do
                        v1 = u33[j]
                        v1.Visible = true
                    end
                end

                u72 = a1
            end

            local function place(a1, a2) -- Line: 94
                a1.Position = UDim2.fromOffset(math.round(a2.X), (math.round(a2.Y)))
            end

            local function draw()
                -- Line: 97
                -- upvalues: u71 (ref), a1_2 (val), u67 (ref), u68 (ref), u26 (val), zero (ref), u32 (val), u72 (ref)
                -- upvalues: u33 (val)
                local v1, v2

                if not u71 then
                    return
                end

                local AbsolutePosition = a1_2.AbsolutePosition

                if u67 and u68 then
                    local v3, v4
                    v1 = u68 - u67
                    local Magnitude = v1.Magnitude
                    v2 = u68 - AbsolutePosition
                    u26.Position = UDim2.fromOffset(math.round(v2.X), (math.round(v2.Y)))
                    u32.Visible = Magnitude >= 12
                    v2 = u67 - AbsolutePosition
                    u32.Position = UDim2.fromOffset(math.round(v2.X), (math.round(v2.Y)))
                    local v5 = math.clamp(math.floor((Magnitude - 8) / 14), 0, 24)

                    if not (u72 < v5) then
                        local v6 = v5 + 1
                        v2 = u72

                        for i = v6, v2 do
                            v3 = u33[i]
                            v3.Visible = false
                        end
                    else
                        for j = u72 + 1, v5 do
                            v3 = u33[j]
                            v3.Visible = true
                        end
                    end

                    u72 = v5

                    for k = 1, v5 do
                        v3 = u33[k]
                        v4 = u67 - AbsolutePosition + v1 * (k / (v5 + 1))
                        v3.Position = UDim2.fromOffset(math.round(v4.X), (math.round(v4.Y)))
                    end

                    return
                end

                local v7 = zero - AbsolutePosition
                u26.Position = UDim2.fromOffset(math.round(v7.X), (math.round(v7.Y)))
                u32.Visible = false

                if not (u72 < 2) then
                    v1 = u72

                    for n = 3, v1 do
                        v2 = u33[n]
                        v2.Visible = false
                    end
                else
                    for m = u72 + 1, 2 do
                        v2 = u33[m]
                        v2.Visible = true
                    end
                end

                u72 = 2
                v1 = u33[1]
                v7 = zero - AbsolutePosition - Vector2.new(0, 15)
                v1.Position = UDim2.fromOffset(math.round(v7.X), (math.round(v7.Y)))
                v1 = u33[2]
                v7 = zero - AbsolutePosition - Vector2.new(0, 27)
                v1.Position = UDim2.fromOffset(math.round(v7.X), (math.round(v7.Y)))
            end

            local function layout()
                -- Line: 123
                -- upvalues: u70 (ref), GuiService (upval), a1_2 (val), u58 (ref), zero (ref), draw (val)
                if not u70 then
                    return
                end

                local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
                local AbsolutePosition = a1_2.AbsolutePosition
                local AbsoluteSize = a1_2.AbsoluteSize

                if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
                    local v1 = math.max(AbsolutePosition.X, InsetArea.Min.X)
                    local v2 = math.min(AbsolutePosition.X + AbsoluteSize.X, InsetArea.Min.X + InsetArea.Width * 0.47)
                    local v3 = math.max(AbsolutePosition.Y, InsetArea.Min.Y + InsetArea.Height * 0.28)
                    local v4 = math.max(v3 + 1, InsetArea.Max.Y - 60)

                    if u58 then
                        u58.Position = UDim2.fromOffset(v1 - AbsolutePosition.X, v3 - AbsolutePosition.Y)
                        u58.Size = UDim2.fromOffset(math.max(1, v2 - v1), v4 - v3)
                    end

                    zero = Vector2.new(math.clamp(InsetArea.Min.X + math.clamp(InsetArea.Width * 0.15, 55, 99), v1 + 1, (math.max(v1 + 1, v2 - 1))), (math.clamp(InsetArea.Max.Y - math.clamp(InsetArea.Height * 0.23 + 45, 102, 144), v3, v4)))
                    draw()
                end
            end

            local function observeArt()
                -- Line: 140
                -- upvalues: Frame (val), a1_2 (val), u64 (ref), u63 (ref), u65 (ref), u66 (ref), u61 (ref), u71 (ref)
                -- upvalues: u67 (ref), u68 (ref), draw (val)
                local ThumbstickStart = Frame:FindFirstChild("ThumbstickStart")
                    or a1_2:FindFirstChild("ThumbstickStart")
                local ThumbstickEnd = Frame:FindFirstChild("ThumbstickEnd")
                    or a1_2:FindFirstChild("ThumbstickEnd")

                if ThumbstickEnd == u64 and ThumbstickStart == u63 then
                    return
                end

                if u65 then
                    u65:Disconnect()

                    u65 = nil
                end

                if u66 then
                    u66:Disconnect()

                    u66 = nil
                end

                u63 = ThumbstickStart
                u64 = ThumbstickEnd

                if u63 and u64 then
                    local function legacyMove()
                        -- Line: 148
                        -- upvalues: u61 (upval), u71 (upval), u64 (upval), u67 (upval), u68 (upval), draw (upval)
                        -- upvalues: u63 (upval)
                        if not u61 and u71 then
                            if not u64.Visible then
                                u67 = nil
                                u68 = nil

                                draw()

                                return
                            end

                            if u64:IsA("ImageLabel") and 0.98 < u64.ImageTransparency then
                                u67 = nil
                                u68 = nil

                                draw()

                                return
                            end

                            u67 = u63.AbsolutePosition + u63.AbsoluteSize * u63.AnchorPoint
                            u68 = u64.AbsolutePosition + u64.AbsoluteSize * u64.AnchorPoint

                            draw()
                        end
                    end

                    u65 = (u64:GetPropertyChangedSignal("Position")):Connect(legacyMove)

                    if u64:IsA("ImageLabel") then
                        u66 = (u64:GetPropertyChangedSignal("ImageTransparency")):Connect(legacyMove)
                    end
                end
            end

            local function connectAction()
                -- Line: 158
                -- upvalues: u61 (ref), u62 (ref), nativeAction (upval), LocalPlayer (upval), u71 (ref), u67 (ref)
                -- upvalues: u68 (ref), draw (val), GuiService (upval)
                if u61 and u61.Parent then
                    return
                end

                if u62 then
                    u62:Disconnect()

                    u62 = nil
                end

                u61 = nativeAction(LocalPlayer)

                if not u61 then
                    return
                end

                u62 = u61.StateChanged:Connect(function(a1)
                    -- Line: 163
                    -- upvalues: u71 (upval), u67 (upval), u68 (upval), draw (upval), GuiService (upval)
                    if not u71 then
                        return
                    end

                    if a1 == Vector2.new(-1, -1) then
                        u67 = nil
                        u68 = nil

                        draw()

                        return
                    end

                    local v1 = a1 + GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
                    u67 = u67 or v1
                    u68 = v1

                    draw()
                end)
            end

            local function refresh()
                -- Line: 172
                -- upvalues: u70 (ref), a1 (upval), a1_2 (val), u58 (ref), u59 (ref), u60 (ref), Frame (val)
                -- upvalues: u22 (upval), u71 (ref), LocalPlayer (upval), GuiService (upval), UserInputService (upval)
                -- upvalues: Frame_2 (val), connectAction (val), observeArt (val), u67 (ref), u68 (ref), draw (val)
                -- upvalues: layout (val)
                u70 = a1.active()
                local DynamicThumbstickUIModifier = a1_2:FindFirstChild("DynamicThumbstickUIModifier")

                if DynamicThumbstickUIModifier ~= u58 then
                    u58 = DynamicThumbstickUIModifier

                    if u58 then
                        local Position = u58.Position
                        local Size = u58.Size
                        u59 = Position
                        u60 = Size
                    end
                end

                for i, j in (u70 and a1_2 or Frame):GetChildren() do
                    if u22[j.Name] then
                        j.Parent = u70 and Frame or a1_2
                    end
                end

                u71 = u70
                    and a1_2.Visible
                        and not LocalPlayer:GetAttribute("RRMenuOpen")
                            and not LocalPlayer:GetAttribute("RRCityMapOpen")
                                and not GuiService.MenuIsOpen
                                    and not UserInputService:GetFocusedTextBox()
                Frame_2.Visible = u71

                if u70 then
                    a1_2.BackgroundTransparency = 1
                    connectAction()
                elseif u58 then
                    local v1 = u58
                    local v2 = u60
                    u58.Position = u59
                    v1.Size = v2
                end

                observeArt()

                if not u71 then
                    u67 = nil
                    u68 = nil

                    draw()
                end

                layout()
            end

            table.insert(
                u56,
                (a1_2.ChildAdded:Connect(function(a1)
                    -- Line: 196
                    -- upvalues: u22 (upval), u70 (ref), Frame (val), u11 (upval), a1_2 (val), refresh (val)
                    if u22[a1.Name] or a1.Name == "DynamicThumbstickUIModifier" then
                        if u70 and u22[a1.Name] then
                            a1.Parent = Frame
                        end

                        task.defer(function() -- Line: 199; upvalues: u11 (upval), a1_2 (upval), refresh (upval)
                            if u11 == a1_2 then
                                refresh()
                            end
                        end)
                    end
                end))
            )

            table.insert(
                u56,
                ((a1_2:GetPropertyChangedSignal("BackgroundTransparency")):Connect(function()
                    -- Line: 202
                    -- upvalues: u70 (ref), a1_2 (val)
                    if u70 and a1_2.BackgroundTransparency ~= 1 then
                        a1_2.BackgroundTransparency = 1
                    end
                end))
            )

            table.insert(u56, ((a1_2:GetPropertyChangedSignal("Visible")):Connect(refresh)))
            table.insert(u56, ((a1_2:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)))
            table.insert(u56, ((a1_2:GetPropertyChangedSignal("AbsolutePosition")):Connect(layout)))
            table.insert(u56, ((UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(refresh)))
            table.insert(u56, ((UserInputService:GetPropertyChangedSignal("TouchEnabled")):Connect(refresh)))

            table.insert(
                u56,
                (UserInputService.WindowFocusReleased:Connect(function()
                    -- Line: 119
                    -- upvalues: u67 (ref), u68 (ref), draw (val)
                    u67 = nil
                    u68 = nil

                    draw()
                end))
            )

            table.insert(u56, (UserInputService.TextBoxFocused:Connect(refresh)))

            table.insert(
                u56,
                (UserInputService.TextBoxFocusReleased:Connect(function()
                    -- Line: 212
                    -- upvalues: u11 (upval), a1_2 (val), refresh (val)
                    task.defer(function() -- Line: 212; upvalues: u11 (upval), a1_2 (upval), refresh (upval)
                        if u11 == a1_2 then
                            refresh()
                        end
                    end)
                end))
            )

            table.insert(u56, ((GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(refresh)))
            table.insert(u56, ((GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(layout)))

            for j, k in {"RRMenuOpen", "RRCityMapOpen"} do
                table.insert(u56, ((LocalPlayer:GetAttributeChangedSignal(k)):Connect(refresh)))
            end

            refresh()

            return function()
                -- Line: 217
                -- upvalues: u56 (val), u65 (ref), u66 (ref), u62 (ref), u58 (ref), u59 (ref), u60 (ref), a1_2 (val)
                -- upvalues: Frame (val), Frame_2 (val)
                local v1 = nil

                for i, j in u56, v1 do
                    j:Disconnect()
                end

                if u65 then
                    u65:Disconnect()
                end

                if u66 then
                    u66:Disconnect()
                end

                if u62 then
                    u62:Disconnect()
                end

                if u58 and u58.Parent then
                    v1 = u58
                    local v2 = u60
                    u58.Position = u59
                    v1.Size = v2
                end

                if a1_2.Parent and Frame.Parent then
                    for k, n in Frame:GetChildren() do
                        n.Parent = a1_2
                    end
                end

                Frame_2:Destroy()
                Frame:Destroy()
            end
        end

        local function discover() -- Line: 228; upvalues: PlayerGui (val), u11 (ref), u12 (ref), attach (val)
            local TouchGui = PlayerGui:FindFirstChild("TouchGui")
            local TouchControlFrame = TouchGui and TouchGui:FindFirstChild("TouchControlFrame")
            local v1 = TouchControlFrame and TouchControlFrame:FindFirstChild("DynamicThumbstickFrame")

            if v1 == u11 then
                return
            end

            if u12 then
                u12()

                u12 = nil
            end

            u11 = v1

            if v1 then
                u12 = attach(v1)
            end
        end

        PlayerGui.DescendantAdded:Connect(function(a1) -- Line: 237; upvalues: discover (val)
            if a1.Name == "DynamicThumbstickFrame" then
                task.defer(discover)
            end
        end)

        PlayerGui.DescendantRemoving:Connect(function(a1) -- Line: 238; upvalues: u11 (ref), discover (val)
            if a1 == u11 then
                task.defer(discover)
            end
        end)

        discover()
    end
end

return v1