-- Instance: StarterPlayer.PlayerModule.ControlModule.TouchJump
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.ControlModule.TouchJump
-- Decompile time: 3.26 ms

local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"))
local ConnectionUtil = CommonUtils.get("ConnectionUtil")
local CharacterUtil = CommonUtils.get("CharacterUtil")
local FlagUtil = CommonUtils.get("FlagUtil")
local u25 = FlagUtil.getUserFlag("UserPlayerScriptsCCLIntegrationD")

if not u25 then
    u25 = FlagUtil.getUserFlag("UserPlayerScriptsCCLIntegrationDGA")
end

local UserPlayerScriptsRefactor1 = FlagUtil.getUserFlag("UserPlayerScriptsRefactor1")
local UserPlayerScriptsFixTouchJumpVisibility = FlagUtil.getUserFlag("UserPlayerScriptsFixTouchJumpVisibility")
local u41 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"))
local u42 = {
    "rbxasset://textures/ui/Input/JumpButtonRegular.png",
    "rbxasset://textures/ui/Input/JumpButtonPressed.png",
}
local ActionController = require(script.Parent:WaitForChild("ActionController"))
local u57 = setmetatable(
    {},
    ActionController
)
u57.__index = u57

function u57.new(a1)
    -- Line: 64
    -- upvalues: ActionController (val), u57 (val), UserPlayerScriptsFixTouchJumpVisibility (val), ConnectionUtil (val)
    local v1 = ActionController.new()
    local u6 = setmetatable(v1, u57)
    u6.data = a1
    u6._actionsReloadedConn = (a1.eventBus:subscribe("ACTIONS_RELOADED")):Connect(function()
        -- Line: 68
        -- upvalues: u6 (val), UserPlayerScriptsFixTouchJumpVisibility (upval)
        u6:Create()

        if UserPlayerScriptsFixTouchJumpVisibility and u6._active then
            u6._active = false
            u6:EnableButton(true)
        end
    end)
    u6.parentUIFrame = nil
    u6.jumpButton = nil
    u6.externallyEnabled = false
    u6._active = false
    u6._connectionUtil = ConnectionUtil.new()

    return u6
end

function u57:_reset() -- Line: 86; upvalues: u25 (val), u41 (val), u42 (val)
    if self.jumpButton then
        if not u25 and u41.isEnabled() then
            self.jumpButton.Image = u42[1]
            return
        end

        self.jumpButton.ImageRectOffset = Vector2.new(1, 146)
    end
end

function u57:EnableButton(a2) -- Line: 99
    if a2 == self._active then
        return
    end

    if a2 then
        if not self.jumpButton then
            self:Create()
        end

        self.jumpButton.Visible = true
    elseif self.jumpButton then
        self.jumpButton.Visible = false
    end

    self:_reset()

    self._active = a2
end

function u57:UpdateEnabled() -- Line: 118; upvalues: CharacterUtil (val)
    local v1 = CharacterUtil.getChild("Humanoid", "Humanoid")

    if v1 and self.externallyEnabled then
        if v1.UseJumpPower and 0 < v1.JumpPower then
            if v1:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
                self:EnableButton(true)
                return
            end

            self:EnableButton(false)

            return
        end

        if not v1.UseJumpPower
            and 0 < v1.JumpHeight
            and v1:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
            self:EnableButton(true)
            return
        end
    end

    self:EnableButton(false)
end

function u57:_setupConfigurations() -- Line: 132; upvalues: CharacterUtil (val)
    local function update() -- Line: 133; upvalues: self (val)
        self:UpdateEnabled()
    end

    self._connectionUtil:trackConnection(
        "HUMANOID",
        (CharacterUtil.onChild(
            "Humanoid",
            "Humanoid",
            function(a1) -- Line: 138; upvalues: self (val), update (val)
                self:UpdateEnabled()
                self:_reset()
                self._connectionUtil:trackConnection("HUMANOID_JUMP_POWER", ((a1:GetPropertyChangedSignal("JumpPower")):Connect(update)))
                self._connectionUtil:trackConnection("HUMANOID_JUMP_HEIGHT", ((a1:GetPropertyChangedSignal("JumpHeight")):Connect(update)))

                self._connectionUtil:trackConnection(
                    "HUMANOID_STATE_ENABLED_CHANGED",
                    (a1.StateEnabledChanged:Connect(function(a1, a2) -- Line: 151; upvalues: self (upval)
                        if a1 == Enum.HumanoidStateType.Jumping and a2 ~= self._active then
                            self:UpdateEnabled()
                        end
                    end))
                )
            end
        ))
    )
end

function u57.Enable(a1, a2, a3) -- Line: 163; upvalues: ActionController (val)
    if a3 then
        a1.parentUIFrame = a3
    end

    if a1.externallyEnabled == a2 then
        return
    end

    a1.externallyEnabled = a2
    ActionController.Enable(a1, a2)
    a1:UpdateEnabled()

    if a2 then
        a1:_setupConfigurations()
        return
    end

    a1._connectionUtil:disconnectAll()
end

function u57:Destroy() -- Line: 183
    if self._actionsReloadedConn then
        self._actionsReloadedConn:Disconnect()

        self._actionsReloadedConn = nil
    end

    if self.jumpButton then
        self.jumpButton:Destroy()

        self.jumpButton = nil
    end

    if self.absoluteSizeChangedConn then
        self.absoluteSizeChangedConn:Disconnect()

        self.absoluteSizeChangedConn = nil
    end

    if self.avatarAbilitiesEnabledChangedConn then
        self.avatarAbilitiesEnabledChangedConn:Disconnect()

        self.avatarAbilitiesEnabledChangedConn = nil
    end

    self._connectionUtil:disconnectAll()

    self.externallyEnabled = false
    self._active = false
    self.parentUIFrame = nil
end

function u57:Create() -- Line: 206; upvalues: u25 (val), UserPlayerScriptsRefactor1 (val), u41 (val), u42 (val)
    if not self.parentUIFrame then
        return
    end

    if self.jumpButton then
        self.jumpButton:Destroy()

        self.jumpButton = nil
    end

    if self.absoluteSizeChangedConn then
        self.absoluteSizeChangedConn:Disconnect()

        self.absoluteSizeChangedConn = nil
    end

    if not u25 and self.avatarAbilitiesEnabledChangedConn then
        self.avatarAbilitiesEnabledChangedConn:Disconnect()

        self.avatarAbilitiesEnabledChangedConn = nil
    end

    self.jumpButton = Instance.new("ImageButton")
    self.jumpButton.Name = "JumpButton"
    self.jumpButton.Visible = false
    self.jumpButton.BackgroundTransparency = 1

    if UserPlayerScriptsRefactor1 then
        self.jumpButton.ZIndex = 10
    end

    if u25 or not u41.isEnabled() then
        self.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
        self.jumpButton.ImageRectOffset = Vector2.new(1, 146)
        self.jumpButton.ImageRectSize = Vector2.new(144, 144)
    else
        self.jumpButton.Image = u42[1]
    end

    local function ResizeJumpButton() -- Line: 244; upvalues: self (val), u25 (upval), u41 (upval), u42 (upval)
        local v1, v2
        local v3 = (math.min(self.parentUIFrame.AbsoluteSize.x, self.parentUIFrame.AbsoluteSize.y))
            <= 500

        if not u25 and u41.isEnabled() then
            local v4
            v1 = if not v3 then 100 else 64
            local v5 = if not v3 then 112 else 64
            v2 = -(if not v3 then 120 else 72) - v1
            v1 = -v4 - v5
            self.jumpButton.Image = u42[1]
            self.jumpButton.ImageRectOffset = Vector2.new(0, 0)
            self.jumpButton.ImageRectSize = Vector2.new(0, 0)
            self.jumpButton.Size = UDim2.fromOffset(v4, v4)
            self.jumpButton.Position = UDim2.new(1, v2, 1, v1)

            return
        end

        v1 = if not v3 then 120 else 70
        self.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png"
        self.jumpButton.ImageRectOffset = Vector2.new(1, 146)
        self.jumpButton.ImageRectSize = Vector2.new(144, 144)
        self.jumpButton.Size = UDim2.fromOffset(v1, v1)
        local jumpButton = self.jumpButton
        v2 = v3 and UDim2.new(1, -(v1 * 1.5 - 10), 1, -v1 - 20)
            or UDim2.new(1, -(v1 * 1.5 - 10), 1, -v1 * 1.75)
        jumpButton.Position = v2
    end

    ResizeJumpButton()

    self.absoluteSizeChangedConn = (self.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize")):Connect(ResizeJumpButton)

    if not u25 then
        self.avatarAbilitiesEnabledChangedConn = u41.GetEnabledChangedSignal():Connect(ResizeJumpButton)
    end

    self.jumpButton.Parent = self.parentUIFrame

    if not self.data.controlModule.actions.JumpAction then
        return
    end

    local TouchBinding = self.data.controlModule.actions.JumpAction:WaitForChild("TouchBinding")
    TouchBinding.UIButton = self.jumpButton

    self.data.controlModule.actions.JumpAction.Pressed:Connect(function()
        -- Line: 288
        -- upvalues: self (val), u25 (upval), u41 (upval), u42 (upval)
        if not self.jumpButton then
            return
        end

        if not u25 and u41.isEnabled() then
            self.jumpButton.Image = u42[2]
            return
        end

        self.jumpButton.ImageRectOffset = Vector2.new(146, 146)
    end)

    self.data.controlModule.actions.JumpAction.Released:Connect(function()
        -- Line: 300
        -- upvalues: self (val), u25 (upval), u41 (upval), u42 (upval)
        if not self.jumpButton then
            return
        end

        if not u25 and u41.isEnabled() then
            self.jumpButton.Image = u42[1]
            return
        end

        self.jumpButton.ImageRectOffset = Vector2.new(1, 146)
    end)
end

return u57