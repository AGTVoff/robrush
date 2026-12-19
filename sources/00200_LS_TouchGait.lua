-- Instance: StarterPlayer.StarterCharacterScripts.Animate.LS_TouchGait
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").StarterCharacterScripts.Animate.LS_TouchGait
-- Decompile time: 3.07 ms

local StarterPlayer = game:GetService("StarterPlayer")
local LS_TouchInput = require((game:GetService("ReplicatedStorage")):WaitForChild("LS_TouchInput"))
local u16 = {}
u16.__index = u16

local function findMoveAction(a1) -- Line: 7
    local InputContexts = a1 and a1:FindFirstChild("InputContexts")
    local CharacterContext = InputContexts and InputContexts:FindFirstChild("CharacterContext")
    local v1 = CharacterContext and CharacterContext:FindFirstChild("MoveAction")

    return v1 and v1:IsA("InputAction") and v1 or nil
end

local function smooth(a1, a2, a3) -- Line: 14
    local v1 = math.clamp((a3 - a1) / (a2 - a1), 0, 1)
    return v1 * v1 * (3 - v1 * 2)
end

function u16.new(a1, a2, a3) -- Line: 19; upvalues: u16 (val), LS_TouchInput (val)
    local v1 = {nextLookup = 0, walking = true, sprinting = false, player = a1}
    local v2 = setmetatable(v1, u16)
    local u13 = LS_TouchInput.Crouch.Event:Connect(function()
        -- Line: 21
        -- upvalues: LS_TouchInput (upval), a1 (val), a2 (val), a3 (val)
        if LS_TouchInput.active() and a1.Character == a2 then
            a3()
        end
    end)

    a2.AncestryChanged:Connect(function(a1, a2) -- Line: 24; upvalues: u13 (val)
        if not a2 then
            u13:Disconnect()
        end
    end)

    return v2
end

function u16:readStick() -- Line: 30; upvalues: StarterPlayer (val)
    if self.legacy then
        local MoveVector = self.legacy:GetMoveVector()
        return Vector2.new(MoveVector.X, -MoveVector.Z)
    end

    if self.action and self.action.Parent then
        return self.action:GetState()
    end

    if os.clock() < self.nextLookup then
        return nil
    end

    self.nextLookup = os.clock() + 0.5
    local player = self.player
    local InputContexts = player and player:FindFirstChild("InputContexts")
    local CharacterContext = InputContexts and InputContexts:FindFirstChild("CharacterContext")
    local v1 = CharacterContext and CharacterContext:FindFirstChild("MoveAction")
    local v2 = v1 and v1:IsA("InputAction") and v1 or nil

    if not v2 then
        local PlayerModule_2 = StarterPlayer:FindFirstChild("PlayerModule")
        local InputContexts_2 = PlayerModule_2 and PlayerModule_2:FindFirstChild("InputContexts")
        local CharacterContext_2 = InputContexts_2 and InputContexts_2:FindFirstChild("CharacterContext")
        v1 = CharacterContext_2 and CharacterContext_2:FindFirstChild("MoveAction")
        v2 = v1 and v1:IsA("InputAction") and v1 or nil
    end

    self.action = v2

    if self.action then
        return self.action:GetState()
    end

    local PlayerScripts = self.player:FindFirstChild("PlayerScripts")
    local PlayerModule = PlayerScripts

    if PlayerModule then
        PlayerModule = PlayerScripts:FindFirstChild("PlayerModule")
    end

    if PlayerModule and self.requested ~= PlayerModule then
        self.requested = PlayerModule
        task.defer(function() -- Line: 45; upvalues: PlayerModule (val), self (val)
            local success, err = pcall(require, PlayerModule)

            if success and type(err) == "table" and type(err.GetControls) == "function" then
                local Controls = err:GetControls()

                if Controls and type(Controls.GetMoveVector) == "function" then
                    self.legacy = Controls
                end
            end
        end)
    end

    return nil
end

function u16:stickAmount(a2, a3) -- Line: 56
    local CurrentCamera, Position, Position_2, ViewportSize, v1

    if a3 == 0 then
        return 0
    end

    if self.knob and self.knob.Parent and self.center and self.center.Parent then
        if self.center
            and self.knob
            and self.center.Visible
            and self.knob.Visible then
            Position = self.center.Position
            Position_2 = self.knob.Position
            v1 = Vector2.new(Position_2.X.Offset - Position.X.Offset, Position.Y.Offset - Position_2.Y.Offset)

            if (v1:Dot(a2)) <= 0 then
                return 0
            end

            CurrentCamera = workspace.CurrentCamera

            if not CurrentCamera then
                return a3
            end

            ViewportSize = CurrentCamera.ViewportSize

            return (math.min(a3, v1.Magnitude / (math.clamp(math.min(ViewportSize.X, ViewportSize.Y) * 0.125, 44, 72))))
        end

        return a3
    end

    if os.clock() < (self.nextGuiLookup or 0) then
        return a3
    end

    self.nextGuiLookup = os.clock() + 0.5
    local PlayerGui = self.player:FindFirstChildOfClass("PlayerGui")
    local TouchGui = PlayerGui and PlayerGui:FindFirstChild("TouchGui")
    local v2 = TouchGui and TouchGui:FindFirstChild("TouchControlFrame")
    local DynamicThumbstickFrame = v2 and v2:FindFirstChild("DynamicThumbstickFrame")
    self.center = DynamicThumbstickFrame and DynamicThumbstickFrame:FindFirstChild("ThumbstickStart", true)
    self.knob = DynamicThumbstickFrame and DynamicThumbstickFrame:FindFirstChild("ThumbstickEnd", true)

    if self.center and self.knob and self.center.Visible and self.knob.Visible then
        Position = self.center.Position
        Position_2 = self.knob.Position
        v1 = Vector2.new(Position_2.X.Offset - Position.X.Offset, Position.Y.Offset - Position_2.Y.Offset)

        if (v1:Dot(a2)) <= 0 then
            return 0
        end

        CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return a3
        end

        ViewportSize = CurrentCamera.ViewportSize

        return (math.min(a3, v1.Magnitude / (math.clamp(math.min(ViewportSize.X, ViewportSize.Y) * 0.125, 44, 72))))
    end

    return a3
end

function u16.sample(a1, a2, a3) -- Line: 83; upvalues: LS_TouchInput (val)
    if not LS_TouchInput.active() then
        a1.walking = true
        a1.sprinting = false

        return nil
    end

    local v1 = a1:readStick()

    if not v1 then
        return nil
    end

    local v2 = math.min(v1.Magnitude, 1)
    local v3 = a1:stickAmount(v1, v2)
    local v4 = v2 > 0 and v1.Y / v1.Magnitude or 0
    a1.walking = v3 < (if not a1.walking then 0.52 else 0.6)
    local v5 = a3

    if v5 then
        v5 = false

        if (if not a1.sprinting then 0.9 else 0.8) <= v3 then
            v5 = (if not a1.sprinting then 0.68 else 0.56) <= v4
        end
    end

    a1.sprinting = v5
    v1 = a2.walk * 2
    local v6 = a2.jog - v1
    local v7 = math.clamp((v3 - 0.5) / 0.28, 0, 1)
    v5 = v1 + v6 * (v7 * v7 * (3 - v7 * 2))

    if a3 then
        v6 = math.clamp((v3 - 0.76) / 0.24, 0, 1)
        local v8 = v6 * v6 * (3 - v6 * 2)
        local v9 = math.clamp((v4 - 0.52) / 0.19999999999999996, 0, 1)
        v1 = v8 * (v9 * v9 * (3 - v9 * 2))
        v5 = v5 + (a2.sprint - a2.jog) * v1
    end

    v4 = v2 > 0 and v3 / v2 or 1

    return v5 * v4, a1.walking, a1.sprinting, v4
end

return u16