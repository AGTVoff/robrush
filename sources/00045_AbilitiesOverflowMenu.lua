-- Instance: StarterPlayer.PlayerModule.ControlModule.AbilitiesOverflowMenu
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.ControlModule.AbilitiesOverflowMenu
-- Decompile time: 9.91 ms

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local ConnectionUtil = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("ConnectionUtil")
local u38 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer)
local u47 = require(script.Parent:WaitForChild("InputSlots"))
local AbilityButton = require(script.Parent:WaitForChild("AbilityButton"))
local u56 = {28, 44}
local u59 = {36, 56}
local u62 = {16, 12}
local u65 = {16, 12}

local function IsPortrait() -- Line: 32; upvalues: Players (val)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return false
    end

    return PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait
end

local u69 = {}
u69.__index = u69

function u69.new(a1) -- Line: 49; upvalues: u69 (val), ConnectionUtil (val)
    local v1 = setmetatable(
        {},
        u69
    )
    v1.parentUIFrame = a1
    v1.managedButtons = {}
    v1.created = false
    v1.enabled = false
    v1.enabledChangedEvent = Instance.new("BindableEvent")
    v1.selectionMode = false
    v1.selectedVisibleSlot = 1
    v1.numVisibleSlots = 0
    v1.abilityButtonsByVisibleSlot = {}
    v1.selectionRing = nil
    v1.activeActionSlot = nil
    v1.activeButton = nil
    v1.scrollHighlightDirection = "none"
    v1.connections = ConnectionUtil.new()
    v1.inputFolder = nil
    v1.navContext = nil

    return v1
end

function u69.Enable(a1, a2) -- Line: 74
    if a1.enabled == a2 then
        return
    end

    a1.enabled = a2

    if a2 and not a1.created then
        a1:Create()

        a1.created = true
    end

    if not a2 then
        a1:ExitSelectionMode()
    end

    if a1.created then
        a1:UpdateInputMode()
    end

    a1.enabledChangedEvent:Fire()
end

function u69:CreateOverflowScrollButton(a2)
    -- Line: 96
    -- upvalues: Players (val), u56 (val), u59 (val), u62 (val), u65 (val), u47 (val), ConnectionUtil (val), u69 (val)
    -- types: self: table, a2: string
    local ImageButton = Instance.new("ImageButton")
    ImageButton.Name = "ScrollButton"
    ImageButton.BackgroundTransparency = 1
    ImageButton.Image = "rbxassetid://120193229129639"
    ImageButton.PressedImage = "rbxassetid://122643389561468"
    ImageButton.Parent = self.parentUIFrame

    local function ResizeButton()
        -- Line: 104
        -- upvalues: self (val), Players (upval), u56 (upval), u59 (upval), u62 (upval), u65 (upval), u47 (upval)
        -- upvalues: ImageButton (val), a2 (val)
        local v1
        local v2 = math.min(self.parentUIFrame.AbsoluteSize.x, self.parentUIFrame.AbsoluteSize.y)
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local v3 = if PlayerGui then
            PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait
        else
            false
        v2 = v2 <= 500 and u56 or u59
        local v4 = v1 and u62 or u65
        local v5 = if not v1 then 10 else 8
        local v6 = if not v1 then 56 else 44
        local v7 = v2[1]
        local v8 = v2[2]
        local v9 = v4[1]
        local v10 = v4[2]
        v4 = 0.5 * (v8 - v7)
        v1 = u47.GetNumOverflowSlots()
        v2 = v1 * v6 + (v1 + 1) * v5
        ImageButton.Size = UDim2.fromOffset(v7, v8)

        if a2 == "previous" then
            if v3 then
                ImageButton.Position = UDim2.new(1, -v9 - v8 + v4, 0, v10 + v7 + v2 - v4)
                ImageButton.Rotation = 270

                return
            end

            ImageButton.Position = UDim2.new(1, -v9 - 2 * v7 - v2, 0, v10)
            ImageButton.Rotation = 0

            return
        end

        if v3 then
            ImageButton.Position = UDim2.new(1, -v9 - v8 + v4, 0, v10 - v4)
            ImageButton.Rotation = 90

            return
        end

        ImageButton.Position = UDim2.new(1, -v9 - v7, 0, v10)
        ImageButton.Rotation = 180
    end

    ResizeButton()

    local u15 = ConnectionUtil.new()
    u15:trackConnection("ParentResize", ((self.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize")):Connect(ResizeButton)))

    ImageButton.Activated:Connect(function() -- Line: 161; upvalues: a2 (val), u47 (upval)
        if a2 == "previous" then
            u47.setOverflowScrollIndex(u47.getOverflowScrollIndex() + 1)
            return
        end

        u47.setOverflowScrollIndex(u47.getOverflowScrollIndex() - 1)
    end)

    ImageButton.Destroying:Connect(function() -- Line: 169; upvalues: u15 (val)
        u15:disconnectAll()
    end)

    ImageButton.Selectable = false

    if u69.IsGamepad() then
        ImageButton.Active = false
        ImageButton.AutoButtonColor = false
    end

    return ImageButton
end

function u69:SetScrollHighlight(a2) -- Line: 183; types: self: table, a2: string
    if self.scrollHighlightDirection == a2 then
        return
    end

    self.scrollHighlightDirection = a2

    if self.created then
        self:CreateButtons()
    end
end

function u69:GetScrollDirectionForMove(a2) -- Line: 193; upvalues: u47 (val); types: self: table, a2: string
    if self.selectionMode and not self.activeActionSlot and a2 ~= "none" then
        local v1 = if a2 ~= "previous" then -1 else 1
        local v2 = math.max(0, #(u47.GetAbilitiesInOverflow()) - (u47.GetNumOverflowSlots()))
        local v3 = u47.getOverflowScrollIndex()
        local v4 = self.selectedVisibleSlot + v1

        if v4 < 1 and v3 > 0 then
            return "next"
        end

        if self.numVisibleSlots < v4 and v3 < v2 then
            return "previous"
        end

        return "none"
    end

    return "none"
end

function u69.IsGamepad() -- Line: 212; upvalues: UserInputService (val)
    return UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
end

function u69.IsKeyboardMouse() -- Line: 216; upvalues: UserInputService (val)
    return UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
end

function u69.SupportsSelection() -- Line: 220; upvalues: u69 (val)
    return u69.IsGamepad() or u69.IsKeyboardMouse()
end

function u69:EnsureSelectionRing() -- Line: 224
    if self.selectionRing then
        return
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "SelectionRing"
    Frame.BackgroundTransparency = 1
    Frame.Size = UDim2.new(1, 8, 1, 8)
    Frame.Position = UDim2.fromOffset(-4, -4)
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Thickness = 3
    UIStroke.Color = Color3.new(1, 1, 1)
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Parent = Frame
    self.selectionRing = Frame
end

function u69:EnsureInputObjects() -- Line: 248
    if self.inputFolder then
        return
    end

    local AbilitiesOverflowInput = script:FindFirstChild("AbilitiesOverflowInput")

    if AbilitiesOverflowInput then
        AbilitiesOverflowInput:Destroy()
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "AbilitiesOverflowInput"
    local InputContext = Instance.new("InputContext")
    InputContext.Name = "AbilitiesOverflowNavContext"
    InputContext.Priority = 500
    InputContext.Sink = true
    InputContext.Enabled = false
    InputContext.Parent = Folder

    local function createNavAction(a1, a2) -- Line: 268; upvalues: InputContext (val)
        local InputBinding
        local InputAction = Instance.new("InputAction")
        InputAction.Name = a1
        InputAction.Type = Enum.InputActionType.Bool
        InputAction.Parent = InputContext

        for i, j in a2 do
            InputBinding = Instance.new("InputBinding")
            InputBinding.Name = "Binding" .. i
            InputBinding.KeyCode = j
            InputBinding.Parent = InputAction
        end

        return InputAction
    end

    self.connections:trackConnection(
        "NavPrevious",
        ((createNavAction(
            "NavPreviousAction",
            {
                Enum.KeyCode.ButtonL1,
                Enum.KeyCode.DPadLeft,
                Enum.KeyCode.Left,
            }
        )).StateChanged:Connect(function(a1) -- Line: 288; upvalues: self (val)
            if a1 then
                self:SetScrollHighlight((self:GetScrollDirectionForMove("previous")))
                return
            end

            self:SetScrollHighlight("none")
            self:MoveSelection("previous")
        end))
    )

    self.connections:trackConnection(
        "NavNext",
        ((createNavAction(
            "NavNextAction",
            {
                Enum.KeyCode.ButtonR1,
                Enum.KeyCode.DPadRight,
                Enum.KeyCode.Right,
            }
        )).StateChanged:Connect(function(a1) -- Line: 302; upvalues: self (val)
            if a1 then
                self:SetScrollHighlight((self:GetScrollDirectionForMove("next")))
                return
            end

            self:SetScrollHighlight("none")
            self:MoveSelection("next")
        end))
    )

    self.connections:trackConnection(
        "Exit",
        ((createNavAction(
            "ExitAction",
            {Enum.KeyCode.ButtonB}
        )).Pressed:Connect(function() -- Line: 315; upvalues: self (val)
            self:ExitSelectionMode()
        end))
    )

    self.connections:trackConnection(
        "Activate",
        ((createNavAction(
            "ActivateAction",
            {
                Enum.KeyCode.ButtonA,
                Enum.KeyCode.Return,
                Enum.KeyCode.KeypadEnter,
            }
        )).StateChanged:Connect(function(a1) -- Line: 324; upvalues: self (val)
            if not a1 then
                if self.activeActionSlot then
                    self:ExitSelectionMode()
                end

                return
            end

            self.activeActionSlot = self.selectedVisibleSlot
            self.activeButton = self.abilityButtonsByVisibleSlot[self.activeActionSlot]

            if not self.activeButton then
                return
            end

            self.activeButton:SetSelectionPressed(true)
        end))
    )

    createNavAction(
        "AbilitySinkAction",
        {
            Enum.KeyCode.ButtonX,
            Enum.KeyCode.ButtonY,
            Enum.KeyCode.ButtonL2,
            Enum.KeyCode.ButtonR2,
            Enum.KeyCode.DPadDown,
        }
    )

    Folder.Parent = script
    self.inputFolder = Folder
    self.navContext = InputContext
end

function u69:UpdateInputMode() -- Line: 351; upvalues: u69 (val)
    if not self.parentUIFrame then
        return
    end

    if u69.SupportsSelection() then
        self:EnsureInputObjects()

        if not self.enabled and self.selectionMode then
            self:ExitSelectionMode()
        end
    elseif self.selectionMode then
        self:ExitSelectionMode()
    end

    self.parentUIFrame.Visible = true
end

function u69:EnterSelectionMode() -- Line: 370; upvalues: u69 (val)
    if self.selectionMode then
        return
    end

    if u69.SupportsSelection() and self.enabled then
        if self.numVisibleSlots <= 0 then
            return
        end

        self.selectionMode = true

        if self.navContext then
            self.navContext.Enabled = true
        end

        self.parentUIFrame.Visible = true
        self.selectedVisibleSlot = math.clamp(self.selectedVisibleSlot, 1, self.numVisibleSlots)

        self:RefreshSelection()
    end
end

function u69:ExitSelectionMode() -- Line: 390
    self.selectionMode = false

    if self.navContext then
        self.navContext.Enabled = false
    end

    if self.scrollHighlightDirection ~= "none" then
        self.scrollHighlightDirection = "none"

        if self.created then
            self:CreateButtons()
        end
    end

    if self.activeButton then
        self.activeButton:SetSelectionPressed(false)

        self.activeButton = nil
    end

    self.activeActionSlot = nil

    if self.selectionRing then
        self.selectionRing.Parent = nil
    end
end

function u69:MoveSelection(a2) -- Line: 414; upvalues: u47 (val); types: self: table, a2: string
    if not self.selectionMode or self.activeActionSlot or a2 == "none" then
        return
    end

    local v1 = if a2 ~= "previous" then -1 else 1
    local v2 = math.max(0, #(u47.GetAbilitiesInOverflow()) - (u47.GetNumOverflowSlots()))
    local v3 = u47.getOverflowScrollIndex()
    local v4 = self.selectedVisibleSlot + v1

    if not (v4 < 1) then
        if not (self.numVisibleSlots < v4) then
            self.selectedVisibleSlot = v4
        elseif v3 < v2 then
            self.selectedVisibleSlot = self.numVisibleSlots
            u47.setOverflowScrollIndex(v3 + 1)
        end
    elseif v3 > 0 then
        self.selectedVisibleSlot = 1
        u47.setOverflowScrollIndex(v3 - 1)
    end

    self:RefreshSelection()
end

function u69:RefreshSelection() -- Line: 449; upvalues: u69 (val)
    if u69.SupportsSelection() and self.selectionMode then
        if self.numVisibleSlots <= 0 then
            return
        end

        self.selectedVisibleSlot = math.clamp(self.selectedVisibleSlot, 1, self.numVisibleSlots)
        local v1 = self.abilityButtonsByVisibleSlot[self.selectedVisibleSlot]

        if v1 then
            self:EnsureSelectionRing()

            self.selectionRing.Parent = v1.instance
            self.selectionRing.Visible = true
        end
    end
end

function u69:Teardown() -- Line: 466
    self.connections:disconnectAll()

    self.created = false
    self:ExitSelectionMode()

    if self.inputFolder then
        self.inputFolder:Destroy()

        self.inputFolder = nil
        self.navContext = nil
    end

    if self.selectionRing then
        self.selectionRing:Destroy()

        self.selectionRing = nil
    end
end

function u69:CreateButtons()
    -- Line: 484
    -- upvalues: u38 (val), u47 (val), u56 (val), u59 (val), Players (val), u62 (val), u65 (val), AbilityButton (val)
    -- upvalues: u69 (val)
    local AbilityConfig, PlayerGui, v1

    if self.selectionRing then
        self.selectionRing.Parent = nil
    end

    for i, j in self.managedButtons do
        j:Destroy()
    end

    self.managedButtons = {}
    self.abilityButtonsByVisibleSlot = {}
    self.numVisibleSlots = 0

    if not u38:isEnabled() then
        return
    end

    local v2 = u47.GetAbilitiesInOverflow()
    local v3 = math.min(#v2, (u47.GetNumOverflowSlots()))
    local v4 = 0
    local v5 = 0
    local v6 = nil
    local v7 = nil
    local v8 = #v2

    if u47.GetNumOverflowSlots() < v8 then
        v8 = u47.getOverflowScrollIndex()
        local v9 = #v2 - u47.GetNumOverflowSlots()

        if v8 > 0 then
            table.insert(self.managedButtons, (self:CreateOverflowScrollButton("next")))
        end

        if v8 < v9 then
            table.insert(self.managedButtons, (self:CreateOverflowScrollButton("previous")))
        end

        v4 = u56[1] + 8
        v5 = u59[1] + 10
    end

    if self.scrollHighlightDirection ~= "previous" then
        if self.scrollHighlightDirection == "next" and v7 then
            v7.Image = "rbxassetid://122643389561468"
        end
    elseif v6 then
        v6.Image = "rbxassetid://122643389561468"
    elseif self.scrollHighlightDirection == "next" and v7 then
        v7.Image = "rbxassetid://122643389561468"
    end

    local v10 = self

    for k = 1, v3 do
        v7 = v2[k + u47.getOverflowScrollIndex()]
        v6 = u47.GetOverflowAction(k)

        if v7 and v6 then
            AbilityConfig = u38:GetAbilityConfig(v7)
            PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
            v1 = AbilityButton.create(
                v10,
                v7,
                AbilityConfig,
                v6,
                if not (if PlayerGui then
                    PlayerGui.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait
                else
                    false) then
                    {
                        small = {44, u62[1] + v4 + (k - 1) * 52, u62[2]},
                        large = {56, u65[1] + v5 + (k - 1) * 66, u65[2]},
                    }
                else
                    {
                        small = {44, u62[1], u62[2] + v4 + (k - 1) * 52},
                        large = {56, u65[1], u65[2] + v5 + (k - 1) * 66},
                    },
                true,
                true
            )

            table.insert(v10.managedButtons, v1)

            v10.abilityButtonsByVisibleSlot[k] = v1
            v10.numVisibleSlots = k

            if k == v10.activeActionSlot then
                v10.activeButton = v1
                v1:SetSelectionPressed(true)
            end
        end
    end

    v10.parentUIFrame.Visible = true

    if v10.selectionMode then
        if v10.numVisibleSlots <= 0 then
            v10:ExitSelectionMode()
            return
        end

        if u69.SupportsSelection() then
            v10:RefreshSelection()
        end
    end
end

function u69:Create()
    -- Line: 586
    -- upvalues: u47 (val), u38 (val), UserInputService (val), u69 (val), GuiService (val), Players (val)
    if not self.parentUIFrame then
        return
    end

    self:CreateButtons()

    self.connections:trackConnection(
        "SlotMapChanged",
        ((u47.GetSlotMapChangedSignal()):Connect(function() -- Line: 595; upvalues: self (val)
            self:CreateButtons()

            self.selectedVisibleSlot = self.numVisibleSlots
            self:RefreshSelection()
        end))
    )

    self.connections:trackConnection(
        "AbilitiesEnabledChanged",
        ((u38:GetEnabledChangedSignal()):Connect(function() -- Line: 603; upvalues: self (val)
            self:CreateButtons()
        end))
    )

    self.connections:trackConnection(
        "ScrollIndexChanged",
        ((u47.getScrollIndexChangedEvent()):Connect(function() -- Line: 609; upvalues: self (val)
            self:CreateButtons()
        end))
    )

    self.connections:trackConnection(
        "PreferredInput",
        ((UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
            -- Line: 615
            -- upvalues: self (val)
            self:UpdateInputMode()
            self:CreateButtons()
        end))
    )

    self.connections:trackConnection(
        "InputBegan",
        (UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 623; upvalues: self (val), u69 (upval)
            local v1

            if a2 or not self.enabled then
                return
            end

            if not u69.IsGamepad() then
                v1 = u69.IsKeyboardMouse() and a1.KeyCode == Enum.KeyCode.M
            else
                v1 = true

                if a1.KeyCode ~= Enum.KeyCode.DPadUp then
                    v1 = u69.IsKeyboardMouse() and a1.KeyCode == Enum.KeyCode.M
                end
            end

            if not v1 then
                return
            end

            if self.selectionMode then
                self:ExitSelectionMode()
                return
            end

            self:EnterSelectionMode()
        end))
    )

    self.connections:trackConnection(
        "MenuOpened",
        (GuiService.MenuOpened:Connect(function() -- Line: 645; upvalues: self (val)
            if self.selectionMode then
                self:ExitSelectionMode()
            end
        end))
    )

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if PlayerGui then
        self.connections:trackConnection(
            "ScreenOrientation",
            ((PlayerGui:GetPropertyChangedSignal("CurrentScreenOrientation")):Connect(function()
                -- Line: 656
                -- upvalues: self (val)
                self:CreateButtons()
            end))
        )
    end

    self.parentUIFrame.Destroying:Connect(function() -- Line: 662; upvalues: self (val)
        self:Teardown()
    end)

    self:UpdateInputMode()
end

return u69