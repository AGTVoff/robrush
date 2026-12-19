-- Instance: StarterPlayer.PlayerModule.ControlModule.AbilitiesKeybindBar
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.ControlModule.AbilitiesKeybindBar
-- Decompile time: 7.76 ms

local UserInputService = game:GetService("UserInputService")
local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local InputSlots = require(script.Parent:WaitForChild("InputSlots"))
local ConnectionUtil = CommonUtils.get("ConnectionUtil")
local DPadUp = Enum.KeyCode.DPadUp
local M = Enum.KeyCode.M
local u31 = Color3.fromRGB(18, 18, 21)
local BuilderSans = Enum.Font.BuilderSans
local u37 = Color3.fromRGB(247, 247, 248)
local BuilderSansBold = Enum.Font.BuilderSansBold
local u43 = Color3.fromRGB(247, 247, 248)
local u48 = Color3.fromRGB(18, 18, 21)
local u49 = {}

for i, j in {
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonB,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonY,
    Enum.KeyCode.ButtonL1,
    Enum.KeyCode.ButtonR1,
    Enum.KeyCode.ButtonL2,
    Enum.KeyCode.ButtonR2,
    Enum.KeyCode.ButtonL3,
    Enum.KeyCode.ButtonR3,
    Enum.KeyCode.ButtonStart,
    Enum.KeyCode.ButtonSelect,
    Enum.KeyCode.DPadLeft,
    Enum.KeyCode.DPadRight,
    Enum.KeyCode.DPadUp,
    Enum.KeyCode.DPadDown,
    Enum.KeyCode.Thumbstick1,
    Enum.KeyCode.Thumbstick2,
} do
    u49[j] = true
end

local u78 = {
    [Enum.KeyCode.ButtonCenter] = true,
    [Enum.KeyCode.ButtonUp] = true,
    [Enum.KeyCode.ButtonDown] = true,
    [Enum.KeyCode.ButtonLeft] = true,
    [Enum.KeyCode.ButtonRight] = true,
}

local function actionKeyCode(a1)
    -- Line: 85
    -- upvalues: UserInputService (val), u49 (val), u78 (val)
    -- types: a1: userdata
    local KeyCode, v1, v2

    for i, j in a1:GetChildren() do
        if j:IsA("InputBinding") then
            KeyCode = j.KeyCode

            if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
                v2 = false

                if KeyCode ~= Enum.KeyCode.None then
                    v2 = not u49[KeyCode] and not u78[KeyCode]
                end

                v1 = v2
            else
                v1 = u49[KeyCode] == true
            end

            if v1 then
                return KeyCode
            end
        end
    end

    return nil
end

local function createEntryFrame(a1, a2, a3) -- Line: 105; types: a1: userdata, a2: string, a3: number
    local Frame = Instance.new("Frame")
    Frame.Name = a2
    Frame.LayoutOrder = a3
    Frame.Size = UDim2.fromOffset(0, 28)
    Frame.AutomaticSize = Enum.AutomaticSize.X
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = a1
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingRight = UDim.new(0, 8)
    UIPadding.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 4)
    UIListLayout.Parent = Frame

    return Frame
end

local function createKeyIndicator(a1, a2, a3)
    -- Line: 130
    -- upvalues: UserInputService (val), u43 (val), BuilderSansBold (val), u48 (val)
    -- types: a1: userdata, a3: number
    if a2 and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        local ImageForKeyCode = UserInputService:GetImageForKeyCode(a2)

        if ImageForKeyCode ~= "" then
            local ImageLabel = Instance.new("ImageLabel")
            ImageLabel.Name = "Key"
            ImageLabel.LayoutOrder = a3
            ImageLabel.Size = UDim2.fromOffset(24, 24)
            ImageLabel.BackgroundTransparency = 1
            ImageLabel.Image = ImageForKeyCode
            ImageLabel.Parent = a1

            return
        end
    end

    local Name = "?"

    if a2 and a2 ~= Enum.KeyCode.None then
        Name = UserInputService:GetStringForKeyCode(a2, Enum.KeyCodeStringFormat.Abbreviated)

        if Name:match("^%s*$") then
            Name = a2.Name
        end
    end

    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Key"
    TextLabel.LayoutOrder = a3
    TextLabel.AutomaticSize = Enum.AutomaticSize.XY
    TextLabel.Size = UDim2.new(0, 0, 0, 0)
    TextLabel.BackgroundColor3 = u43
    TextLabel.BackgroundTransparency = 0
    TextLabel.BorderSizePixel = 0
    TextLabel.Font = BuilderSansBold
    TextLabel.TextSize = 14
    TextLabel.TextColor3 = u48
    TextLabel.Text = Name
    TextLabel.Parent = a1
    local v1 = Instance.new("UICorner")
    v1.CornerRadius = UDim.new(0, 2)
    v1.Parent = TextLabel
    v1 = Instance.new("UISizeConstraint")
    v1.MinSize = Vector2.new(10, 10)
    v1.Parent = TextLabel
    v1 = Instance.new("UIPadding")
    v1.PaddingLeft = UDim.new(0, 5)
    v1.PaddingRight = UDim.new(0, 5)
    v1.PaddingTop = UDim.new(0, 1)
    v1.PaddingBottom = UDim.new(0, 2)
    v1.Parent = TextLabel
end

local function createLabel(a1, a2, a3)
    -- Line: 183
    -- upvalues: BuilderSans (val), u37 (val)
    -- types: a1: userdata, a2: string, a3: number
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Label"
    TextLabel.LayoutOrder = a3
    TextLabel.AutomaticSize = Enum.AutomaticSize.X
    TextLabel.Size = UDim2.fromOffset(0, 28)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Font = BuilderSans
    TextLabel.TextSize = 18
    TextLabel.TextColor3 = u37
    TextLabel.Text = a2
    TextLabel.Parent = a1
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingTop = UDim.new(0, -0)
    UIPadding.PaddingBottom = UDim.new(0, 0)
    UIPadding.Parent = TextLabel
end

local u100 = {}
u100.__index = u100

function u100.new(a1) -- Line: 211; upvalues: u100 (val), ConnectionUtil (val); types: a1: userdata
    local v1 = setmetatable(
        {},
        u100
    )
    v1.parent = a1
    v1.characterContext = nil
    v1.created = false
    v1.enabled = false
    v1.bar = nil
    v1.connections = ConnectionUtil.new()
    v1.contextConnections = ConnectionUtil.new()

    return v1
end

function u100.GetInputContextsParent(a1) -- Line: 226
    return script:FindFirstAncestor("PlayerModule")
end

function u100:ResolveCharacterContext() -- Line: 230
    local InputContextsParent = self:GetInputContextsParent()
    local InputContexts = InputContextsParent and InputContextsParent:FindFirstChild("InputContexts")

    if not InputContexts then
        return nil
    end

    return InputContexts:FindFirstChild("CharacterContext")
end

function u100:ResolveAndBind() -- Line: 239
    self.connections:disconnect("ResolveWatcher")

    local v1 = self:ResolveCharacterContext()

    if v1 then
        self:BindCharacterContext(v1)
        return
    end

    local InputContextsParent = self:GetInputContextsParent()

    if not InputContextsParent then
        return
    end

    local function bindWhenCharacterContextReady(a1) -- Line: 253; upvalues: self (val); types: a1: userdata
        local CharacterContext = a1:FindFirstChild("CharacterContext")

        if not CharacterContext then
            self.connections:trackConnection(
                "ResolveWatcher",
                (a1.ChildAdded:Connect(function(a1) -- Line: 262; upvalues: self (upval)
                    if a1.Name == "CharacterContext" then
                        self.connections:disconnect("ResolveWatcher")
                        self:BindCharacterContext(a1)
                    end
                end))
            )
            return
        end

        self.connections:disconnect("ResolveWatcher")
        self:BindCharacterContext(CharacterContext)
    end

    local InputContexts = InputContextsParent:FindFirstChild("InputContexts")

    if InputContexts then
        bindWhenCharacterContextReady(InputContexts)
        return
    end

    self.connections:trackConnection(
        "ResolveWatcher",
        (InputContextsParent.ChildAdded:Connect(function(a1)
            -- Line: 278
            -- upvalues: bindWhenCharacterContextReady (val)
            if a1.Name == "InputContexts" then
                bindWhenCharacterContextReady(a1)
            end
        end))
    )
end

function u100:BindCharacterContext(a2) -- Line: 286; upvalues: InputSlots (val); types: self: table, a2: userdata?
    self.characterContext = a2
    self.contextConnections:disconnectAll()

    if a2 then
        local v1

        local function watchAction(a1) -- Line: 292; upvalues: self (val); types: a1: userdata
            self.contextConnections:trackConnection(
                a1.Name .. "_Enabled",
                ((a1:GetPropertyChangedSignal("Enabled")):Connect(function() -- Line: 295; upvalues: self (upval)
                    self:Rebuild()
                end))
            )

            self.contextConnections:trackConnection(
                a1.Name .. "_AttributeChanged",
                (a1.AttributeChanged:Connect(function() -- Line: 301; upvalues: self (upval)
                    self:Rebuild()
                end))
            )

            self.contextConnections:trackConnection(
                a1.Name .. "_DisplayName",
                ((a1:GetPropertyChangedSignal("DisplayName")):Connect(function() -- Line: 307; upvalues: self (upval)
                    self:Rebuild()
                end))
            )
        end

        for i = 1, (InputSlots.GetNumAbilitySlots()) do
            v1 = a2:FindFirstChild("AbilityAction" .. i)

            if v1 then
                watchAction(v1)
            end
        end

        self.contextConnections:trackConnection(
            "ChildAdded",
            (a2.ChildAdded:Connect(function(a1) -- Line: 320; upvalues: watchAction (val), self (val)
                if a1:IsA("InputAction") and string.match(a1.Name, "^AbilityAction%d+$") then
                    watchAction(a1)
                    self:Rebuild()
                end
            end))
        )

        self.contextConnections:trackConnection(
            "ChildRemoved",
            (a2.ChildRemoved:Connect(function(a1) -- Line: 329; upvalues: self (val)
                if a1:IsA("InputAction") and string.match(a1.Name, "^AbilityAction%d+$") then
                    self.contextConnections:disconnect(a1.Name .. "_Enabled")
                    self.contextConnections:disconnect(a1.Name .. "_AttributeChanged")
                    self.contextConnections:disconnect(a1.Name .. "_DisplayName")
                    self:Rebuild()
                end
            end))
        )
    end

    self:Rebuild()
end

function u100.IsVisiblePlatform(a1) -- Line: 343; upvalues: UserInputService (val)
    local PreferredInput = UserInputService.PreferredInput
    local v1 = true

    if PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse then
        v1 = PreferredInput == Enum.PreferredInput.Gamepad
    end

    return v1
end

function u100.Enable(a1, a2) -- Line: 348; types: a1: table, a2: boolean
    if a1.enabled == a2 then
        return
    end

    a1.enabled = a2

    if a2 and not a1.created then
        a1:Create()

        a1.created = true
    end

    a1:Rebuild()
end

function u100:CreateEntry(a2, a3, a4)
    -- Line: 362
    -- upvalues: createEntryFrame (val), createKeyIndicator (val), createLabel (val)
    -- types: self: table, a2: number, a3: string
    local v1 = createEntryFrame(self.bar, "Slot" .. a2, a2)
    createKeyIndicator(v1, a4, 1)
    createLabel(v1, a3, 2)
end

function u100:CreateActionEntry(a2, a3, a4, a5)
    -- Line: 369
    -- upvalues: createEntryFrame (val), createKeyIndicator (val), createLabel (val)
    -- types: self: table, a2: string, a3: number, a4: string
    local v1 = createEntryFrame(self.bar, a2, a3)
    createKeyIndicator(v1, a5, 1)
    createLabel(v1, a4, 2)
end

function u100:Rebuild()
    -- Line: 381
    -- upvalues: UserInputService (val), InputSlots (val), DPadUp (val), M (val), actionKeyCode (val)
    if not self.bar then
        return
    end

    for i, j in self.bar:GetChildren() do
        if j:IsA("Frame") then
            j:Destroy()
        end
    end

    local characterContext = self.characterContext

    if self.enabled and self:IsVisiblePlatform() and characterContext then
        local DisplayName, v1, v2
        local v3 = false
        local PreferredInput = UserInputService.PreferredInput
        local v4 = #InputSlots.GetAbilitiesInOverflow()

        if v4 > 0 then
            v4 = if PreferredInput ~= Enum.PreferredInput.Gamepad then
                if PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse then nil else M
            else
                DPadUp

            if v4 then
                self:CreateActionEntry("MoreActions", InputSlots.GetNumAbilitySlots() + 1, "More Actions", v4)

                v3 = true
            end
        end

        local v5 = self

        for k = 1, (InputSlots.GetNumAbilitySlots()) do
            v2 = characterContext:FindFirstChild("AbilityAction" .. k)

            if v2 and v2.Enabled then
                DisplayName = v2.DisplayName

                if type(DisplayName) == "string" and DisplayName ~= "" then
                    v1 = actionKeyCode(v2)
                    v5:CreateEntry(k, DisplayName, v1)

                    v3 = true
                end
            end
        end

        v5.bar.Visible = v3

        return
    end

    self.bar.Visible = false
end

function u100:Create() -- Line: 429; upvalues: u31 (val), UserInputService (val), InputSlots (val)
    if not self.parent then
        return
    end

    local Frame = Instance.new("Frame")
    Frame.Name = "AbilityKeybindBar"
    Frame.AnchorPoint = Vector2.new(1, 1)
    Frame.Position = UDim2.new(1, -17, 1, -17)
    Frame.Size = UDim2.fromOffset(0, 28)
    Frame.AutomaticSize = Enum.AutomaticSize.XY
    Frame.BackgroundColor3 = u31
    Frame.BackgroundTransparency = 0.4
    Frame.BorderSizePixel = 0
    Frame.Visible = false
    Frame.Parent = self.parent
    self.bar = Frame
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingLeft = UDim.new(0, 16)
    UIPadding.PaddingRight = UDim.new(0, 12)
    UIPadding.PaddingTop = UDim.new(0, 4)
    UIPadding.PaddingBottom = UDim.new(0, 4)
    UIPadding.Parent = Frame
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 8)
    UIListLayout.Parent = Frame

    self.connections:trackConnection(
        "PreferredInput",
        ((UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
            -- Line: 468
            -- upvalues: self (val)
            self:Rebuild()
        end))
    )

    self.connections:trackConnection(
        "SlotMapChanged",
        ((InputSlots.GetSlotMapChangedSignal()):Connect(function() -- Line: 475; upvalues: self (val)
            self:Rebuild()
        end))
    )

    self.connections:trackConnection(
        "ParentDestroying",
        (self.parent.Destroying:Connect(function() -- Line: 482; upvalues: self (val)
            self:Teardown()
        end))
    )

    self:ResolveAndBind()
end

function u100:Teardown() -- Line: 490
    self.connections:disconnectAll()
    self.contextConnections:disconnectAll()

    if self.bar then
        self.bar:Destroy()

        self.bar = nil
    end

    self.created = false
end

return u100