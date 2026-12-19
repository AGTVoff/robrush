-- Instance: ReplicatedStorage.LS_TouchInput
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").LS_TouchInput
-- Decompile time: 15.71 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")
local u40 = true

if game.PlaceId ~= 134478737307892 then
    u40 = false

    if game.PlaceId == 0 then
        u40 = RunService:IsStudio()

        if u40 then
            u40 = workspace:GetAttribute("LSTouchRehearsal") == true
        end
    end
end

local u41 = {aiming = false, firing = false}

for i, j in {"Crouch", "Trigger", "Reload", "Slot", "Pocket", "Bag", "Map"} do
    u41[j] = (Instance.new("BindableEvent"))
    u41[j].Name = j
end

function u41.active() -- Line: 16; upvalues: u40 (val), UserInputService (val)
    return u40
        and UserInputService.TouchEnabled
            and UserInputService.PreferredInput == Enum.PreferredInput.Touch
end

u41.DockChanged = Instance.new("BindableEvent")

function u41.dock(a1) -- Line: 22
    local v1 = math.clamp(math.round((math.min(a1.X, a1.Y)) * 0.105), 44, 54)
    local v2 = math.clamp(math.round(a1.X * 0.1), 36, 78)

    return 8, 5, v1, (math.max(93, (math.floor(a1.X * 0.5)) - v2 - 8))
end

function u41.promptLift() -- Line: 31; upvalues: u41 (val)
    return (u41.dockDepth or 53) + 14
end

function u41.promptOffset(a1, a2) -- Line: 34
    return (math.max(0, (math.ceil(a2 * 0.5 - a1 * 0.1 + 8))))
end

function u41.setDockDepth(a1) -- Line: 37; upvalues: u41 (val)
    if a1 == u41.dockDepth then
        return
    end

    u41.dockDepth = a1
    u41.DockChanged:Fire()
end

function u41.jumpSpot(a1) -- Line: 43; upvalues: u41 (val)
    local v1, v2
    v1, _, v2 = u41.dock(a1)
    local v3 = math.clamp(math.round((math.min(a1.X, a1.Y)) * 0.136), 48, 66)
    local v4 = math.round(v3 * 1.17)
    local v5 = math.clamp(math.round(v3 * 0.18), 9, 12)
    local v6 = a1.Y - v1 - v2 - v5

    return (Vector2.new(a1.X - v1 - v4 * 0.5, v6 - v4 * 0.5)), v4, v5, v3
end

local u71 = {}
local u72 = {}

function u41.watchImage(a1, a2) -- Line: 55; upvalues: u72 (val), u71 (val), ContentProvider (val)
    local u2 = nil
    local u3 = false

    local function onScreen() -- Line: 58; upvalues: a1 (val)
        local Parent = a1

        while Parent do
            if Parent:IsA("GuiObject") and not Parent.Visible then
                return false
            end

            if Parent:IsA("ScreenGui") then
                return Parent.Enabled
            end

            Parent = Parent.Parent
        end

        return false
    end

    local function sync() -- Line: 67; upvalues: a1 (val), a2 (val), u72 (upval), u3 (ref), onScreen (val)
        local Image = a1.Image
        local v1 = a2
        local v2 = true

        if Image ~= "" then
            v2 = not a1.IsLoaded and not u72[Image]
        end

        v1.Visible = v2

        if Image ~= "" and a2.Visible and not u3 and onScreen() then
            u3 = true
            task.spawn(function()
                -- Line: 74
                -- upvalues: onScreen (upval), a1 (upval), u72 (upval), a2 (upval), u3 (upval)
                for i = 1, 120 do
                    task.wait(0.25)

                    if not onScreen() or a1.Image == "" then
                        break
                    end

                    if not a1.IsLoaded and not u72[a1.Image] then
                        continue
                    end

                    a2.Visible = false
                    break
                end

                u3 = false
            end)
        end
    end

    local function changed()
        -- Line: 84
        -- upvalues: u2 (ref), u71 (upval), sync (val), a1 (val), a2 (val), ContentProvider (upval), u72 (upval)
        if u2 and u71[u2] then
            local v1 = u71[u2]
            v1[sync] = nil
        end

        local Image = a1.Image
        u2 = Image

        sync()

        if Image ~= "" and a2.Visible then
            if not u71[Image] then
                u71[Image] = {}
                task.defer(function()
                    -- Line: 92
                    -- upvalues: ContentProvider (upval), Image (val), u72 (upval), u71 (upval)
                    pcall(function() -- Line: 93; upvalues: ContentProvider (upval), Image (upval), u72 (upval)
                        ContentProvider:PreloadAsync(
                            {Image},
                            function(a1, a2) -- Line: 94; upvalues: u72 (upval), Image (upval)
                                if a2 == Enum.AssetFetchStatus.Success then
                                    u72[Image] = true
                                end
                            end
                        )
                    end)

                    local v1 = u71[Image]
                    u71[Image] = nil

                    for i in v1 do
                        i()
                    end
                end)
            end

            local v2 = u71[Image]
            v2[sync] = true
        end
    end

    ;(a1:GetPropertyChangedSignal("Image")):Connect(changed)
    ;(a1:GetPropertyChangedSignal("IsLoaded")):Connect(sync)
    changed()

    return sync
end

function u41.mount(a1, a2)
    -- Line: 112
    -- upvalues: u41 (val), u40 (val), UserInputService (val), Players (val), GuiService (val), RunService (val)
    if not u41.gui and u40 and UserInputService.TouchEnabled then
        local LocalPlayer = Players.LocalPlayer
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "LS_TouchActions"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.DisplayOrder = 6
        ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
        ScreenGui.Enabled = false
        ScreenGui.Parent = PlayerGui
        u41.gui = ScreenGui
        local Frame = Instance.new("Frame")
        Frame.Name = "SafeArea"
        Frame.BackgroundTransparency = 1
        Frame.Size = UDim2.fromScale(1, 1)
        Frame.Parent = ScreenGui
        local u32 = {}

        local function button(a1, a2, a3) -- Line: 132; upvalues: Frame (val), u32 (val), u41 (upval)
            local ImageButton = Instance.new("ImageButton")
            ImageButton.Name = a1
            ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
            ImageButton.BackgroundColor3 = Color3.fromRGB(28, 33, 32)
            ImageButton.BackgroundTransparency = 0.51
            ImageButton.BorderSizePixel = 0
            ImageButton.AutoButtonColor = false
            ImageButton.Selectable = false
            ImageButton.ScaleType = Enum.ScaleType.Fit
            ImageButton.Image = script:GetAttribute("IconAtlas") or ""
            ImageButton.ImageRectOffset = Vector2.new(a2 * 128, a3 * 128)
            ImageButton.ImageRectSize = Vector2.new(128, 128)
            ImageButton.ImageTransparency = 0.08
            ImageButton.Parent = Frame
            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0.5, 0)
            UICorner.Parent = ImageButton
            local UIStroke = Instance.new("UIStroke")
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            UIStroke.Thickness = 1
            UIStroke.Color = Color3.fromRGB(231, 235, 227)
            UIStroke.Transparency = 0.61
            UIStroke.Parent = ImageButton
            local TextLabel = Instance.new("TextLabel")
            TextLabel.Name = "LoadingLabel"
            TextLabel.Size = UDim2.fromScale(1, 1)
            TextLabel.BackgroundTransparency = 1
            TextLabel.BorderSizePixel = 0
            TextLabel.Font = Enum.Font.GothamMedium
            TextLabel.TextColor3 = Color3.new(1, 1, 1)
            TextLabel.TextSize = 14
            TextLabel.Text = a1
            TextLabel.Parent = ImageButton

            table.insert(u32, (u41.watchImage(ImageButton, TextLabel)))

            return ImageButton
        end

        local u38 = button("Crouch", 0, 0)
        local u43 = button("Aim", 1, 0)
        local u48 = button("Fire", 0, 1)
        local v1 = game:GetService("ReplicatedStorage")
        local RobRushSettings = require(v1:WaitForChild("RobRushSettings"))
        local RR_TouchLayout = require(v1:WaitForChild("RR_TouchLayout"))
        local u68 = RobRushSettings.getHUD()
        local u69 = nil
        local u70 = nil
        local u71 = nil
        local u72 = {}
        local u73 = {}
        local u79 = Color3.fromRGB(208, 255, 82)
        local u84 = Color3.new(1, 1, 1)

        local function selected(a1, a2) -- Line: 182; upvalues: u73 (val), u72 (val), u79 (val), u84 (val)
            u73[a1] = a2
            local v1 = u72[a1] or 1
            a1.ImageColor3 = a2 and u79 or u84
            a1.ImageTransparency = 1 - v1 * (if not a2 then 0.92 else 1)
            a1.BackgroundTransparency = 1 - v1 * (if not a2 then 0.49 else 0.65)
            a1.LoadingLabel.TextTransparency = 1 - v1
            local UIStroke = a1:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                UIStroke.Transparency = 1 - 0.39 * v1
            end
        end

        local u86 = nil
        local u87 = {}
        local u88 = {}
        local u89 = {}

        local function restoreJump() -- Line: 196; upvalues: u86 (ref), u89 (val), u88 (val)
            if u86 and u86.Parent then
                local v1 = {"Size", "Position", "ImageTransparency"}
                local v2 = nil
                local v3 = nil

                for i, j in v1, v2, v3 do
                    if u89[j] and u86[j] == u89[j] then
                        u86[j] = u88[j]
                    end

                    u89[j] = nil
                end
            end
        end

        local function placeJump(a1, a2) -- Line: 203; upvalues: u86 (ref), Frame (val), u89 (val)
            if u86 and u86.Parent then
                local v1 = Frame.AbsolutePosition - u86.Parent.AbsolutePosition
                local v2 = (u86.AnchorPoint - (Vector2.new(0.5, 0.5))) * a2
                local v3 = a1 + v1 + v2
                v2 = UDim2.fromOffset(a2, a2)
                v1 = UDim2.fromOffset(math.round(v3.X), (math.round(v3.Y)))
                u89.Size = v2
                u89.Position = v1

                if u86.Size ~= v2 then
                    u86.Size = v2
                end

                if u86.Position ~= v1 then
                    u86.Position = v1
                end
            end
        end

        local function layout()
            -- Line: 214
            -- upvalues: u41 (upval), restoreJump (val), Frame (val), u69 (ref), u70 (ref), RR_TouchLayout (val)
            -- upvalues: u68 (ref), u38 (val), u43 (val), u48 (val), u72 (val), selected (val), u73 (val)
            -- upvalues: ScreenGui (val), placeJump (val), u86 (ref), u88 (val), u71 (ref), u89 (val)
            if not u41.active() then
                restoreJump()
                return
            end

            local AbsoluteSize = Frame.AbsoluteSize

            if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
                local v1

                if not u69 or AbsoluteSize ~= u70 then
                    u70 = AbsoluteSize
                    local u18 = RR_TouchLayout.region(u41, AbsoluteSize)
                    u69 = RR_TouchLayout.resolve(u18, u68)
                    local u28 = RR_TouchLayout.sight(u18, u69)

                    Frame:SetAttribute("SightCenter", u28 and Vector2.new(u28.x, u28.y))
                    Frame:SetAttribute("SightDiameter", u28 and u28.d)

                    function u41.placeHint(a1, a2, a3, a4)
                        -- Line: 225
                        -- upvalues: Frame (upval), RR_TouchLayout (upval), u18 (val), u69 (upval), u28 (val)
                        -- upvalues: u41 (upval)
                        local AimMode = Frame:FindFirstChild("AimMode")
                        return RR_TouchLayout.hint(u18, u69, AimMode and AimMode.Visible and u28, u41.promptLift(), a1, a2, a3, a4)
                    end
                end

                for i, j in {u38, u43, u48} do
                    v1 = u69[j.Name]
                    j.Size = UDim2.fromOffset(v1.d, v1.d)
                    j.Position = UDim2.fromOffset(v1.x, v1.y)
                    u72[j] = v1.a / 100

                    selected(j, u73[j])
                end

                local Jump = u69.Jump

                if not ScreenGui.Enabled then
                    placeJump(u41.jumpSpot(AbsoluteSize))
                else
                    placeJump(Vector2.new(Jump.x, Jump.y), Jump.d)
                end

                if u86 and u86.Parent and u88.ImageTransparency then
                    local v2 = if not u71 then ScreenGui.Enabled and Jump.a / 100 or 1 else 0
                    u89.ImageTransparency = 1 - (1 - u88.ImageTransparency) * v2
                    u86.ImageTransparency = u89.ImageTransparency
                end
            end
        end

        local function watchJump()
            -- Line: 250
            -- upvalues: PlayerGui (val), u86 (ref), u87 (val), restoreJump (val), u88 (val), u89 (val), u41 (upval)
            -- upvalues: layout (val)
            local TouchGui = PlayerGui:FindFirstChild("TouchGui")
            local TouchControlFrame = TouchGui and TouchGui:FindFirstChild("TouchControlFrame")
            local v1 = TouchControlFrame and TouchControlFrame:FindFirstChild("JumpButton")

            if v1 ~= u86 then
                for i, j in u87 do
                    j:Disconnect()
                end

                table.clear(u87)
                restoreJump()

                u86 = v1
                table.clear(u88)
                table.clear(u89)

                if u86 then
                    if u86:IsA("ImageButton") then
                        u88.ImageTransparency = u86.ImageTransparency
                    end

                    for k, n in {"Size", "Position"} do
                        u88[n] = u86[n]
                        table.insert(
                            u87,
                            ((u86:GetPropertyChangedSignal(n)):Connect(function()
                                -- Line: 265
                                -- upvalues: u86 (upval), n (val), u89 (upval), u88 (upval), u41 (upval), layout (upval)
                                if u86 and u86[n] ~= u89[n] then
                                    u88[n] = u86[n]

                                    if u41.active() then
                                        task.defer(layout)
                                    end
                                end
                            end))
                        )
                    end

                    table.insert(u87, ((TouchControlFrame:GetPropertyChangedSignal("AbsolutePosition")):Connect(layout)))
                end
            end

            layout()
        end

        function u41.previewHUD(a1) -- Line: 277; upvalues: u71 (ref), layout (val)
            u71 = a1
            layout()
        end

        RobRushSettings.onChange(function(a1)
            -- Line: 281
            -- upvalues: u68 (ref), RobRushSettings (val), u69 (ref), layout (val)
            if a1 == "hud" or a1 == "all" then
                u68 = RobRushSettings.getHUD()
                u69 = nil

                layout()
            end
        end)

        ;(GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(function()
            -- Line: 288
            -- upvalues: u69 (ref), layout (val)
            u69 = nil
            layout()
        end)

        u41.DockChanged.Event:Connect(layout)
        ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(layout)
        ;(UserInputService:GetPropertyChangedSignal("TouchEnabled")):Connect(layout)
        ;(Frame:GetPropertyChangedSignal("AbsoluteSize")):Connect(layout)
        ;(Frame:GetPropertyChangedSignal("AbsolutePosition")):Connect(layout)

        PlayerGui.DescendantAdded:Connect(function(a1) -- Line: 294; upvalues: watchJump (val)
            if a1.Name == "JumpButton" then
                task.defer(watchJump)
            end
        end)

        PlayerGui.DescendantRemoving:Connect(function(a1) -- Line: 297; upvalues: u86 (ref), watchJump (val)
            if a1 == u86 then
                task.defer(watchJump)
            end
        end)

        watchJump()

        local u161 = nil
        local u162 = nil
        local u163 = nil
        local u164 = nil
        local u165 = nil
        local zero = Vector2.zero
        local u167 = nil
        local u168 = nil
        local u169 = nil
        local zero_2 = Vector2.zero
        local u171 = nil

        local function stopLook()
            -- Line: 308
            -- upvalues: u169 (ref), RunService (upval), u167 (ref), zero_2 (ref), zero (ref)
            if u169 then
                RunService:UnbindFromRenderStep("LSFireTouchLook")

                u169 = false
            end

            if u167 and u167.Parent and zero_2 ~= Vector2.zero then
                u167:Fire(Vector2.zero)
            end

            local zero_4 = Vector2.zero
            local zero_5 = Vector2.zero
            zero_2 = zero_4
            zero = zero_5
        end

        local function prepareLook() -- Line: 313; upvalues: u167 (ref), LocalPlayer (val), u168 (ref)
            if u167 and u167.Parent then
                return
            end

            local StarterPlayer = game:GetService("StarterPlayer")
            local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")
            local PlayerModule = StarterPlayer:FindFirstChild("PlayerModule")
                or PlayerScripts and PlayerScripts:FindFirstChild("PlayerModule")
            local v1 = PlayerModule and PlayerModule:FindFirstChild("InputContexts")
            local CameraContext = v1 and v1:FindFirstChild("CameraContext")
            v1 = CameraContext and CameraContext:FindFirstChild("CameraRotationAction")

            if v1 and v1:IsA("InputAction") then
                u168 = v1:FindFirstChild("TouchBinding")
                u167 = Instance.new("InputBinding")
                u167.Name = "LSFirePan"
                u167.Type = Enum.InputBindingType.Scriptable
                u167.Parent = v1
            end
        end

        local function release(a1)
            -- Line: 334
            -- upvalues: u163 (ref), u164 (ref), zero (ref), u169 (ref), RunService (upval), u167 (ref), zero_2 (ref)
            -- upvalues: u165 (ref), u41 (upval), u48 (val), u73 (val), u72 (val), u84 (val)
            local v1

            if not a1 or not u163 then
                if u169 then
                    RunService:UnbindFromRenderStep("LSFireTouchLook")

                    u169 = false
                end

                if u167 and u167.Parent and zero_2 ~= Vector2.zero then
                    u167:Fire(Vector2.zero)
                end

                local zero_4 = Vector2.zero
                local zero_5 = Vector2.zero
                zero_2 = zero_4
                zero = zero_5
            else
                local v2 = u163

                if v2 == u163 and u164 then
                    v1 = Vector2.new(v2.Position.X, v2.Position.Y)
                    zero = zero + (v1 - u164)
                    u164 = v1
                end
            end

            if u165 then
                u165:Disconnect()

                u165 = nil
            end

            u163 = nil
            u164 = nil

            if u41.firing then
                u41.firing = false
                u41.Trigger:Fire(false)
            end

            u73[u48] = false
            v1 = u72[u48] or 1
            u48.ImageColor3 = u84
            u48.ImageTransparency = 1 - v1 * 0.92
            u48.BackgroundTransparency = 1 - v1 * 0.49
            u48.LoadingLabel.TextTransparency = 1 - v1
            local UIStroke = u48:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                UIStroke.Transparency = 1 - 0.39 * v1
            end
        end

        local function available()
            -- Line: 349
            -- upvalues: u41 (upval), u161 (ref), LocalPlayer (val), u162 (ref), GuiService (upval)
            -- upvalues: UserInputService (upval)
            local v1 = u41.active()

            if v1 then
                v1 = u161

                if v1 then
                    v1 = false

                    if u161 == LocalPlayer.Character then
                        v1 = u162

                        if v1 then
                            v1 = false

                            if 0 < u162.Health then
                                v1 = not u162.SeatPart
                                    and not u161:GetAttribute("RRState")
                                        and not u161:GetAttribute("RRCargo")
                                            and not LocalPlayer:GetAttribute("RRMenuOpen")
                                                and not LocalPlayer:GetAttribute("RRCityMapOpen")
                                                    and not GuiService.MenuIsOpen
                                                        and not UserInputService:GetFocusedTextBox()
                            end
                        end
                    end
                end
            end

            return v1
        end

        local function refresh()
            -- Line: 356
            -- upvalues: available (val), LocalPlayer (val), a1 (val), a2 (val), u48 (val), release (val), u41 (upval)
            -- upvalues: u43 (val), selected (val), u38 (val), u161 (ref), ScreenGui (val), u68 (ref), layout (val)
            -- upvalues: u32 (val)
            local v1
            local v2 = not not available() and not LocalPlayer:GetAttribute("RRGearBusy") and a1()
            local v3 = v1 and LocalPlayer:GetAttribute("LSTouchThrowableReady") == true
            local v4 = v1 and not LocalPlayer:GetAttribute("RRGearBusy") and a2()
            local v5 = v2 or v3 or v4
            local v6 = if not v3 then if not v4 then "Fire" else "Punch" else "Throw"
            u48.LoadingLabel.Text = v6
            v4 = not (v6 ~= "Fire") and script:GetAttribute("IconAtlas") or ""

            if u48.Image ~= v4 then
                u48.Image = v4
            end

            if not v5 then
                release()
            end

            if not v2 then
                u41.aiming = false
            end

            u43.Visible = not not v2
            u48.Visible = not not v5

            selected(u43, u41.aiming)
            selected(u38, u161 and u161:GetAttribute("RRCrouch") == true)

            ScreenGui.Enabled = v1

            if not v1 and u68.Jump then
                layout()
            end

            if v1 then
                for i, j in u32 do
                    j()
                end

                layout()
            end
        end

        u38.Activated:Connect(function(a1) -- Line: 379; upvalues: available (val), u41 (upval)
            if a1 and a1.UserInputType == Enum.UserInputType.Touch and available() then
                u41.Crouch:Fire()
            end
        end)

        u43.Activated:Connect(function(a1)
            -- Line: 382
            -- upvalues: available (val), u43 (val), u41 (upval), selected (val)
            if a1
                and a1.UserInputType == Enum.UserInputType.Touch
                and available()
                and u43.Visible then
                u41.aiming = not u41.aiming
                selected(u43, u41.aiming)
            end
        end)

        u48.InputBegan:Connect(function(a1)
            -- Line: 388
            -- upvalues: u163 (ref), available (val), u48 (val), u164 (ref), u41 (upval), u73 (val), u72 (val)
            -- upvalues: u79 (val), u84 (val), u165 (ref), release (val), prepareLook (val), u169 (ref)
            -- upvalues: RunService (upval), u171 (ref)
            if a1.UserInputType == Enum.UserInputType.Touch
                and not u163
                and available()
                and u48.Visible then
                u163 = a1
                u164 = Vector2.new(a1.Position.X, a1.Position.Y)
                u41.firing = true
                local v1 = u48
                u73[v1] = true
                local v2 = u72[v1] or 1
                v1.ImageColor3 = u79 or u84
                v1.ImageTransparency = 1 - v2 * 1
                v1.BackgroundTransparency = 1 - v2 * 0.65
                v1.LoadingLabel.TextTransparency = 1 - v2
                local UIStroke = v1:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    UIStroke.Transparency = 1 - 0.39 * v2
                end

                u165 = (a1:GetPropertyChangedSignal("UserInputState")):Connect(function()
                    -- Line: 394
                    -- upvalues: a1 (val), release (upval)
                    if a1.UserInputState == Enum.UserInputState.End then
                        release(true)
                        return
                    end

                    if a1.UserInputState == Enum.UserInputState.Cancel then
                        release()
                    end
                end)
                prepareLook()

                if not u169 then
                    u169 = true
                    RunService:BindToRenderStep("LSFireTouchLook", Enum.RenderPriority.Camera.Value - 3, u171)
                end

                u41.Trigger:Fire(true)
            end
        end)

        UserInputService.TouchEnded:Connect(function(a1) -- Line: 406; upvalues: u163 (ref), release (val)
            if a1 == u163 then
                release(true)
            end
        end)

        UserInputService.TouchMoved:Connect(function(a1) -- Line: 328; upvalues: u163 (ref), u164 (ref), zero (ref)
            if a1 == u163 and u164 then
                local v1 = Vector2.new(a1.Position.X, a1.Position.Y)
                zero = zero + (v1 - u164)
                u164 = v1
            end
        end)

        function u171(a1)
            -- Line: 410
            -- upvalues: u163 (ref), u164 (ref), zero (ref), ScreenGui (val), u167 (ref), u169 (ref), RunService (upval)
            -- upvalues: zero_2 (ref), u168 (ref)
            local v1, zero_4, zero_5

            if u163 then
                v1 = u163

                if v1 == u163 and u164 then
                    local v2 = Vector2.new(v1.Position.X, v1.Position.Y)
                    zero = zero + (v2 - u164)
                    u164 = v2
                end
            end

            v1 = zero
            zero = Vector2.zero
            local CurrentCamera = workspace.CurrentCamera

            if ScreenGui.Enabled
                and CurrentCamera
                and CurrentCamera.CameraType == Enum.CameraType.Custom
                and u167
                and u167.Parent then
                if not u163 and v1 == Vector2.zero then
                    if u169 then
                        RunService:UnbindFromRenderStep("LSFireTouchLook")

                        u169 = false
                    end

                    if u167 and u167.Parent and zero_2 ~= Vector2.zero then
                        u167:Fire(Vector2.zero)
                    end

                    zero_4 = Vector2.zero
                    zero_5 = Vector2.zero
                    zero_2 = zero_4
                    zero = zero_5

                    return
                end

                local Vector2Scale = u168 and u168.Vector2Scale
                    or Vector2.new(0.017453292519943295, 0.011519173063162575)
                local v3 = v1 * Vector2Scale * (CurrentCamera.FieldOfView / 70)
                    / math.max(a1, 0.001)

                if v3 ~= zero_2 then
                    u167:Fire(v3)

                    zero_2 = v3
                end

                return
            end

            if u169 then
                RunService:UnbindFromRenderStep("LSFireTouchLook")

                u169 = false
            end

            if u167 and u167.Parent and zero_2 ~= Vector2.zero then
                u167:Fire(Vector2.zero)
            end

            zero_4 = Vector2.zero
            zero_5 = Vector2.zero
            zero_2 = zero_4
            zero = zero_5
        end

        local u207 = {}

        local function watchCharacter(a1)
            -- Line: 425
            -- upvalues: u207 (val), release (val), u41 (upval), u43 (val), u73 (val), u72 (val), u84 (val), u161 (ref)
            -- upvalues: u162 (ref), refresh (val)
            local v1

            for i, j in u207 do
                j:Disconnect()
            end

            table.clear(u207)
            release()

            u41.aiming = false
            local v2 = u43
            u73[v2] = false
            local v3 = u72[v2] or 1
            v2.ImageColor3 = u84
            v2.ImageTransparency = 1 - v3 * 0.92
            v2.BackgroundTransparency = 1 - v3 * 0.49
            v2.LoadingLabel.TextTransparency = 1 - v3
            local UIStroke = v2:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                UIStroke.Transparency = 1 - 0.39 * v3
            end

            u161 = a1
            u162 = nil

            refresh()

            if not a1 then
                return
            end

            local function changed(a1) -- Line: 432; upvalues: u207 (upval)
                table.insert(u207, a1)
            end

            for k, n in {"RRState", "RRCargo", "RRCrouch"} do
                v1 = (a1:GetAttributeChangedSignal(n)):Connect(refresh)
                table.insert(u207, v1)
            end

            v3 = (a1:GetAttributeChangedSignal("Weapon")):Connect(function()
                -- Line: 436
                -- upvalues: release (upval), u41 (upval), u43 (upval), u73 (upval), u72 (upval), u84 (upval)
                -- upvalues: refresh (upval)
                release()

                u41.aiming = false
                local v1 = u43
                u73[v1] = false
                local v2 = u72[v1] or 1
                v1.ImageColor3 = u84
                v1.ImageTransparency = 1 - v2 * 0.92
                v1.BackgroundTransparency = 1 - v2 * 0.49
                v1.LoadingLabel.TextTransparency = 1 - v2
                local UIStroke = v1:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    UIStroke.Transparency = 1 - 0.39 * v2
                end

                refresh()
            end)
            table.insert(u207, v3)

            local function watchHumanoid(a1_2)
                -- Line: 437
                -- upvalues: u161 (upval), a1 (val), u162 (upval), refresh (upval), u207 (upval)
                if u161 == a1 and a1_2:IsA("Humanoid") and u162 ~= a1_2 then
                    u162 = a1_2
                    local v1 = (a1_2:GetPropertyChangedSignal("SeatPart")):Connect(refresh)

                    table.insert(u207, v1)

                    v1 = a1_2.Died:Connect(refresh)
                    table.insert(u207, v1)
                    refresh()
                end
            end

            local v4 = a1.ChildAdded:Connect(watchHumanoid)

            table.insert(u207, v4)

            local Humanoid = a1:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                watchHumanoid(Humanoid)
            end
        end

        LocalPlayer.CharacterAdded:Connect(watchCharacter)

        LocalPlayer.CharacterRemoving:Connect(function(a1)
            -- Line: 449
            -- upvalues: u161 (ref), u207 (val), release (val), u41 (upval), u43 (val), u73 (val), u72 (val), u84 (val)
            -- upvalues: u162 (ref), refresh (val)
            if a1 == u161 then
                for i, j in u207 do
                    j:Disconnect()
                end

                table.clear(u207)
                release()

                u41.aiming = false
                u73[u43] = false
                local v1 = u72[u43] or 1
                u43.ImageColor3 = u84
                u43.ImageTransparency = 1 - v1 * 0.92
                u43.BackgroundTransparency = 1 - v1 * 0.49
                u43.LoadingLabel.TextTransparency = 1 - v1
                local UIStroke = u43:FindFirstChildOfClass("UIStroke")

                if UIStroke then
                    UIStroke.Transparency = 1 - 0.39 * v1
                end

                u161 = nil
                u162 = nil

                refresh()
            end
        end)

        watchCharacter(LocalPlayer.Character)

        for i, j in {
            "RRRole",
            "RRMenuOpen",
            "RRCityMapOpen",
            "RRDetainedUntil",
            "RRGearBusy",
            "LSTouchThrowableReady",
        } do
            (LocalPlayer:GetAttributeChangedSignal(j)):Connect(refresh)
        end

        ;(UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
            -- Line: 454
            -- upvalues: release (val), u41 (upval), u43 (val), u73 (val), u72 (val), u84 (val), refresh (val)
            release()

            u41.aiming = false
            u73[u43] = false
            local v1 = u72[u43] or 1
            u43.ImageColor3 = u84
            u43.ImageTransparency = 1 - v1 * 0.92
            u43.BackgroundTransparency = 1 - v1 * 0.49
            u43.LoadingLabel.TextTransparency = 1 - v1
            local UIStroke = u43:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                UIStroke.Transparency = 1 - 0.39 * v1
            end

            refresh()
        end)

        ;(UserInputService:GetPropertyChangedSignal("TouchEnabled")):Connect(refresh)
        ;(GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(refresh)
        UserInputService.TextBoxFocused:Connect(refresh)

        UserInputService.TextBoxFocusReleased:Connect(function() -- Line: 458; upvalues: refresh (val)
            task.defer(refresh)
        end)

        UserInputService.WindowFocusReleased:Connect(function()
            -- Line: 344
            -- upvalues: release (val), u41 (upval), u43 (val), u73 (val), u72 (val), u84 (val)
            release()

            u41.aiming = false
            u73[u43] = false
            local v1 = u72[u43] or 1
            u43.ImageColor3 = u84
            u43.ImageTransparency = 1 - v1 * 0.92
            u43.BackgroundTransparency = 1 - v1 * 0.49
            u43.LoadingLabel.TextTransparency = 1 - v1
            local UIStroke = u43:FindFirstChildOfClass("UIStroke")

            if UIStroke then
                UIStroke.Transparency = 1 - 0.39 * v1
            end
        end)
    end
end

return u41