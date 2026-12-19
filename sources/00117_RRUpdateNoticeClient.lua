-- Instance: Players.NebulaHub_041.PlayerScripts.RRUpdateNoticeClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RRUpdateNoticeClient
-- Decompile time: 9.26 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local v1 = false

if game.GameId == 10778875696 then
    v1 = true

    if game.PlaceId ~= 134478737307892 then
        v1 = game.PlaceId == 106029229464386
    end
end

local v2 = RunService:IsStudio()

if v2 then
    v2 = false

    if game.PlaceId == 0 then
        v2 = workspace:GetAttribute("LSTouchRehearsal") == true
    end
end

if not v1 and not v2 then
    return
end

local UnixTimestamp = (DateTime.fromUniversalTime(2026, 12, 18, 8, 0, 0)).UnixTimestamp
local LocalPlayer = Players.LocalPlayer
local u70 = LocalPlayer:WaitForChild("PlayerGui")

if u70:FindFirstChild("RRUpdateNotice") then
    return
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RRUpdateNotice"
ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 12
ScreenGui.Enabled = false
ScreenGui.Parent = u70
local Frame = Instance.new("Frame")
Frame.Name = "Announcement"
Frame.AnchorPoint = Vector2.new(0.5, 0)
Frame.BackgroundColor3 = Color3.fromRGB(23, 26, 23)
Frame.BackgroundTransparency = 0.08
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui
local v3 = Instance.new("UICorner", Frame)
v3.CornerRadius = UDim.new(0, 9)
local u111 = Color3.fromRGB(197, 247, 53)
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = u111
UIStroke.Transparency = 0.22
UIStroke.Parent = Frame

local function label(a1, a2, a3, a4) -- Line: 38; upvalues: Frame (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = a1
    TextLabel.Text = a2
    TextLabel.Font = a3
    TextLabel.TextColor3 = a4
    TextLabel.BackgroundTransparency = 1
    TextLabel.RichText = false
    TextLabel.TextWrapped = true
    TextLabel.Parent = Frame

    return TextLabel
end

local u121 = Color3.fromRGB(249, 247, 235)
local GothamBold = Enum.Font.GothamBold
local u126 = Instance.new("TextLabel")
u126.Name = "Title"
u126.Text = ""
u126.Font = GothamBold
u126.TextColor3 = u121
u126.BackgroundTransparency = 1
u126.RichText = false
u126.TextWrapped = true
u126.Parent = Frame
local GothamBlack = Enum.Font.GothamBlack
local u136 = Instance.new("TextLabel")
u136.Name = "Message"
u136.Text = ""
u136.Font = GothamBlack
u136.TextColor3 = u111
u136.BackgroundTransparency = 1
u136.RichText = false
u136.TextWrapped = true
u136.Parent = Frame

local function fit() -- Line: 50; upvalues: ScreenGui (val), u136 (val), Frame (val), u126 (val)
    local v1
    local AbsoluteSize = ScreenGui.AbsoluteSize
    local v2 = true

    if not (AbsoluteSize.Y < 420) then
        v2 = AbsoluteSize.X < 720
    end

    local v3 = math.min(math.max(1, AbsoluteSize.X - 16), (math.clamp(math.floor(AbsoluteSize.X * 0.55), 286, 488)))
    Frame.Size = UDim2.fromOffset(v3, if not (u136:GetAttribute("Release") == true) then if not v2 then 96 else 80 else if not v2 then 69 else 60)
    Frame.Position = UDim2.new(0.5, 0, 0, if not v2 then 43 else 29)
    u126.Position = UDim2.fromOffset(8, if not v2 then 7 else 6)
    u126.Size = UDim2.new(1, -16, 0, if not v2 then 23 else 20)
    u126.TextSize = if not v2 then 17 else if not (v3 < 340) then 15 else 13
    u136.Position = UDim2.fromOffset(9, if not v2 then 31 else 26)
    u136.Size = UDim2.new(1, -18, 1, if not v2 then -39 else -32)
    u136.TextSize = if not v2 then 16 else 14
    u126.TextWrapped = false
    u126.TextScaled = true
    u126.UITextSizeConstraint.MaxTextSize = u126.TextSize
    u136.TextScaled = true
    local v4 = if not v1 then if not v2 then 17 else 15 else if not v2 then 22 else 19
    u136.MaxSize.MaxTextSize = v4
end

local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
UITextSizeConstraint.Name = "MaxSize"
UITextSizeConstraint.MinTextSize = 9
UITextSizeConstraint.Parent = u136
local UITextSizeConstraint_2 = Instance.new("UITextSizeConstraint")
UITextSizeConstraint_2.MinTextSize = 9
UITextSizeConstraint_2.Parent = u126

;(ScreenGui:GetPropertyChangedSignal("AbsoluteSize")):Connect(fit)
fit()

local function active(a1, a2) -- Line: 77; upvalues: u70 (val)
    local v1 = u70:FindFirstChild(a1)

    if v1 and v1:IsA("ScreenGui") and v1.Enabled then
        if not a2 then
            return true
        end

        local v2 = v1:FindFirstChild(a2)

        return v2 and v2.Visible
    end

    return false
end

local function available(a1)
    -- Line: 84
    -- upvalues: LocalPlayer (val), u70 (val), GuiService (val), UserInputService (val)
    if game:IsLoaded() and LocalPlayer:GetAttribute("RRDataReady") then
        local RRHud = u70:FindFirstChild("RRHud")

        if if not RRHud then
            false
        else
            if not RRHud:IsA("ScreenGui") then false else if RRHud.Enabled then true else false then
            if not LocalPlayer:GetAttribute("RRHeadingHome")
                and not LocalPlayer:GetAttribute("RRTravelling")
                and not LocalPlayer:GetAttribute("RRTutorialSolo")
                and not LocalPlayer:GetAttribute("RRWiping")
                and not LocalPlayer:GetAttribute("RRMenuOpen")
                and not LocalPlayer:GetAttribute("RRCityMapOpen")
                and not GuiService.MenuIsOpen
                and not UserInputService:GetFocusedTextBox() then
                local RobRushLoading = u70:FindFirstChild("RobRushLoading")

                if not (if not RobRushLoading then
                    false
                else
                    if not RobRushLoading:IsA("ScreenGui") then
                        false
                    else
                        if RobRushLoading.Enabled then true else false) then
                    local RRRestart = u70:FindFirstChild("RRRestart")

                    if not (if not RRRestart then
                        false
                    else
                        if not RRRestart:IsA("ScreenGui") then
                            false
                        else
                            if RRRestart.Enabled then true else false) then
                        local RRWipeCover = u70:FindFirstChild("RRWipeCover")

                        if not (if not RRWipeCover then
                            false
                        else
                            if not RRWipeCover:IsA("ScreenGui") then
                                false
                            else
                                if RRWipeCover.Enabled then true else false) then
                            local Visible
                            local RRWipe = u70:FindFirstChild("RRWipe")

                            if not RRWipe or not RRWipe:IsA("ScreenGui") then
                                Visible = false
                            elseif RRWipe.Enabled then
                                local Banner = RRWipe:FindFirstChild("Banner")
                                Visible = Banner and Banner.Visible
                            else
                                Visible = false
                            end

                            if not Visible then
                                local Visible_2
                                local RRWipe_2 = u70:FindFirstChild("RRWipe")

                                if not RRWipe_2 or not RRWipe_2:IsA("ScreenGui") then
                                    Visible_2 = false
                                elseif RRWipe_2.Enabled then
                                    local Message = RRWipe_2:FindFirstChild("Message")
                                    Visible_2 = Message and Message.Visible
                                else
                                    Visible_2 = false
                                end

                                if not Visible_2 then
                                    local Visible_3
                                    local RRWipe_3 = u70:FindFirstChild("RRWipe")

                                    if not RRWipe_3 or not RRWipe_3:IsA("ScreenGui") then
                                        Visible_3 = false
                                    elseif RRWipe_3.Enabled then
                                        local Welcome = RRWipe_3:FindFirstChild("Welcome")
                                        Visible_3 = Welcome and Welcome.Visible
                                    else
                                        Visible_3 = false
                                    end

                                    if not Visible_3 then
                                        local Visible_4
                                        local RRWipe_4 = u70:FindFirstChild("RRWipe")

                                        if not RRWipe_4 or not RRWipe_4:IsA("ScreenGui") then
                                            Visible_4 = false
                                        elseif RRWipe_4.Enabled then
                                            local Announce = RRWipe_4:FindFirstChild("Announce")
                                            Visible_4 = Announce and Announce.Visible
                                        else
                                            Visible_4 = false
                                        end

                                        if not Visible_4 then
                                            local Visible_5
                                            local RRWipe_5 = u70:FindFirstChild("RRWipe")

                                            if not RRWipe_5 or not RRWipe_5:IsA("ScreenGui") then
                                                Visible_5 = false
                                            elseif RRWipe_5.Enabled then
                                                local InfoPanel = RRWipe_5:FindFirstChild("InfoPanel")
                                                Visible_5 = InfoPanel and InfoPanel.Visible
                                            else
                                                Visible_5 = false
                                            end

                                            if not Visible_5 then
                                                local RRTutorial = u70:FindFirstChild("RRTutorial")

                                                if not (if not RRTutorial then
                                                    false
                                                else
                                                    if not RRTutorial:IsA("ScreenGui") then
                                                        false
                                                    else
                                                        if RRTutorial.Enabled then true else false) then
                                                    local RRInventory = u70:FindFirstChild("RRInventory")

                                                    if not (if not RRInventory then
                                                        false
                                                    else
                                                        if not RRInventory:IsA("ScreenGui") then
                                                            false
                                                        else
                                                            if RRInventory.Enabled then true else false) then
                                                        local RRGoldStore = u70:FindFirstChild("RRGoldStore")

                                                        if not (if not RRGoldStore then
                                                            false
                                                        else
                                                            if not RRGoldStore:IsA("ScreenGui") then
                                                                false
                                                            else
                                                                if RRGoldStore.Enabled then true else false) then
                                                            local RRShop = u70:FindFirstChild("RRShop")

                                                            if not (if not RRShop then
                                                                false
                                                            else
                                                                if not RRShop:IsA("ScreenGui") then
                                                                    false
                                                                else
                                                                    if RRShop.Enabled then true else false) then
                                                                local RRTouchEditor = u70:FindFirstChild("RRTouchEditor")

                                                                if not (if not RRTouchEditor then
                                                                    false
                                                                else
                                                                    if not RRTouchEditor:IsA("ScreenGui") then
                                                                        false
                                                                    else
                                                                        if RRTouchEditor.Enabled then
                                                                            true
                                                                        else
                                                                            false) then
                                                                    local Visible_6
                                                                    local RRTouchMenu = u70:FindFirstChild("RRTouchMenu")

                                                                    if not RRTouchMenu
                                                                        or not RRTouchMenu:IsA("ScreenGui") then
                                                                        Visible_6 = false
                                                                    elseif RRTouchMenu.Enabled then
                                                                        local ShopButton = RRTouchMenu:FindFirstChild("ShopButton")
                                                                        Visible_6 = ShopButton
                                                                            and ShopButton.Visible
                                                                    else
                                                                        Visible_6 = false
                                                                    end

                                                                    if not Visible_6 then
                                                                        local Visible_7
                                                                        local RREvent = u70:FindFirstChild("RREvent")

                                                                        if not RREvent
                                                                            or not RREvent:IsA("ScreenGui") then
                                                                            Visible_7 = false
                                                                        elseif RREvent.Enabled then
                                                                            local Panel = RREvent:FindFirstChild("Panel")
                                                                            Visible_7 = Panel
                                                                                and Panel.Visible
                                                                        else
                                                                            Visible_7 = false
                                                                        end

                                                                        if not Visible_7 then
                                                                            local RewardPopup = u70:FindFirstChild("RewardPopup")

                                                                            if not (if not RewardPopup then
                                                                                false
                                                                            else
                                                                                if not RewardPopup:IsA("ScreenGui") then
                                                                                    false
                                                                                else
                                                                                    if RewardPopup.Enabled then
                                                                                        true
                                                                                    else
                                                                                        false) then
                                                                                local Visible_8
                                                                                local RRSettings = u70:FindFirstChild("RRSettings")

                                                                                if not RRSettings
                                                                                    or not RRSettings:IsA("ScreenGui") then
                                                                                    Visible_8 = false
                                                                                elseif RRSettings.Enabled then
                                                                                    local Shade = RRSettings:FindFirstChild("Shade")
                                                                                    Visible_8 = Shade
                                                                                        and Shade.Visible
                                                                                else
                                                                                    Visible_8 = false
                                                                                end

                                                                                if not Visible_8 then
                                                                                    local Character = LocalPlayer.Character
                                                                                    local Humanoid = Character
                                                                                        and Character:FindFirstChildOfClass("Humanoid")
                                                                                    local v1 = Humanoid

                                                                                    if v1 then
                                                                                        v1 = false

                                                                                        if 0 < Humanoid.Health then
                                                                                            v1 = if not a1 then
                                                                                                not Character:GetAttribute("RRState")
                                                                                                    and not Character:GetAttribute("RRCargo")
                                                                                            else
                                                                                                not Humanoid.SeatPart
                                                                                                    and not Character:GetAttribute("RRState")
                                                                                                        and not Character:GetAttribute("RRCargo")
                                                                                        end
                                                                                    end

                                                                                    return v1
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                return false
            end

            return false
        end
    end

    return false
end

local u170 = 0

local function play(a1, a2)
    -- Line: 104
    -- upvalues: u170 (ref), ScreenGui (val), u136 (val), u126 (val), u121 (val), u111 (val), fit (val), available (val)
    -- upvalues: LocalPlayer (val), RunService (val), TeleportService (val)
    u170 = u170 + 1
    local u4 = u170
    ScreenGui.Enabled = false
    local u8 = a1 == "You can now sell loot in Looty Sands for 40% of the value!!!"

    u136:SetAttribute("Release", u8)

    u126.Text = if not u8 then "ROB RUSH" else "You can now sell loot in Looty Sands"
    u136.Text = if not u8 then a1 else "for 40% of the value!!!"
    u126.TextColor3 = u8 and u121 or u111
    u136.TextColor3 = u8 and u111 or u121
    u136.Font = u8 and Enum.Font.GothamBlack or Enum.Font.GothamBold

    fit()

    task.spawn(function()
        -- Line: 116
        -- upvalues: u8 (val), a1 (val), a2 (val), ScreenGui (upval), u4 (val), u170 (upval), available (upval)
        -- upvalues: LocalPlayer (upval), RunService (upval), TeleportService (upval)
        local v1, v2
        local v3 = if not u8 then math.clamp(6 + (utf8.len(a1) or 120) / 20, 7, 12) else 7
        local v4 = false
        local v5 = if not a2 then 90 else 300
        local v6 = (os.clock()) + v5
        local v7 = nil

        while ScreenGui.Parent do
            if not (os.clock() < v6) or not (v3 > 0) then
                break
            end

            v5 = task.wait(0.2)

            if u4 ~= u170 then
                return
            end

            if not available(a2) then
                v7 = nil
                ScreenGui.Enabled = false
            else
                v7 = v7 or os.clock()
                v2 = os.clock() - v7

                if (if not a2 then 0.2 else 1) <= v2 then
                    ScreenGui.Enabled = true
                    v3 = v3 - math.min(0.35, v5)

                    if u8 and not v4 and v3 <= v1 - 2 then
                        v4 = true
                        LocalPlayer:SetAttribute("RR_SandsVanNotice_Live_v1", true)

                        if not RunService:IsStudio() then
                            pcall(function() -- Line: 132; upvalues: TeleportService (upval)
                                TeleportService:SetTeleportSetting("RR_SandsVanNotice_Live_v1", true)
                            end)
                        end
                    end
                end
            end
        end

        if u4 == u170 then
            ScreenGui.Enabled = false
        end
    end)
end

task.spawn(function() -- Line: 144; upvalues: play (val)
    local RRNews = (game:GetService("ReplicatedStorage")):WaitForChild("RRNews", 30)

    if not RRNews then
        return
    end

    RRNews.OnClientEvent:Connect(function(a1, a2) -- Line: 147; upvalues: play (upval)
        if a1 == "show" and type(a2) == "string" and a2 ~= "" then
            play(a2, false)
        end
    end)
end)

if not v2 and UnixTimestamp <= workspace:GetServerTimeNow() then
    return
end

if LocalPlayer:GetAttribute("RR_SandsVanNotice_Live_v1") then
    return
end

if not RunService:IsStudio() then
    local success, err = pcall(function() -- Line: 156; upvalues: TeleportService (val)
        return TeleportService:GetTeleportSetting("RR_SandsVanNotice_Live_v1")
    end)

    if success and err then
        return
    end
end

if u170 == 0 then
    play("You can now sell loot in Looty Sands for 40% of the value!!!", true)
end