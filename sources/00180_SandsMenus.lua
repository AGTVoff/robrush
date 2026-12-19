-- Instance: ReplicatedStorage.RobRushUI.SandsMenus
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushUI.SandsMenus
-- Decompile time: 2.78 ms

local SandsClose = require(script.Parent:WaitForChild("SandsClose"))
local v1 = {}
local u9 = nil
local u10 = nil
local u11 = {}

local function updateBackdrop() -- Line: 9; upvalues: u11 (val), u9 (ref), u10 (ref)
    local owner
    local v1 = nil
    local v2 = nil
    local v3 = nil

    for i, j in u11, v2, v3 do
        owner = j.owner

        if owner.Enabled then
            if i == owner or i.Visible then
                if not v1 or v1.owner.DisplayOrder < owner.DisplayOrder then
                    v1 = j
                end
            end
        end
    end

    if v1 then
        u9.DisplayOrder = v1.owner.DisplayOrder - 1
        u10.BackgroundColor3 = v1.color
        u10.BackgroundTransparency = v1.transparency
    end

    u9.Enabled = v1 ~= nil
end

function v1.bindBackdrop(a1, a2) -- Line: 29; upvalues: u9 (ref), u10 (ref), u11 (val), updateBackdrop (val)
    local v1 = a1:IsA("ScreenGui") and a1 or a1:FindFirstAncestorOfClass("ScreenGui")

    if not u9 then
        u9 = Instance.new("ScreenGui")
        u9.Name = "SandsModalBackdrop"
        u9.ResetOnSpawn = false
        u9.ScreenInsets = Enum.ScreenInsets.None
        u9.ClipToDeviceSafeArea = false
        u9.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
        u9.Enabled = false
        u10 = Instance.new("Frame")
        u10.Name = "Shade"
        u10.Size = UDim2.fromScale(1, 1)
        u10.BorderSizePixel = 0
        u10.Active = false
        u10.Selectable = false
        u10.Parent = u9
        u9.Parent = v1.Parent
    end

    local BackgroundColor3 = Color3.fromRGB(11, 14, 16)

    if a2 == nil then
        BackgroundColor3 = a1.BackgroundColor3
        a2 = a1.BackgroundTransparency
        a1.BackgroundTransparency = 1
    end

    u11[a1] = {owner = v1, color = BackgroundColor3, transparency = a2}
    local u76 = (v1:GetPropertyChangedSignal("Enabled")):Connect(updateBackdrop)

    if a1 ~= v1 then
        (a1:GetPropertyChangedSignal("Visible")):Connect(updateBackdrop)
    end

    a1.Destroying:Once(function() -- Line: 59; upvalues: u76 (val), u11 (upval), a1 (val), updateBackdrop (upval)
        u76:Disconnect()

        u11[a1] = nil
        updateBackdrop()
    end)

    updateBackdrop()
end

function v1.close(a1, a2, a3) -- Line: 67; upvalues: SandsClose (val)
    local TextButton = Instance.new("TextButton")
    TextButton.Name = "Close"
    TextButton.AnchorPoint = Vector2.new(1, 0)
    TextButton.Position = UDim2.new(1, -8, 0, 6)
    TextButton.ZIndex = 1500

    if a3 then
        (a3:GetPropertyChangedSignal("Scale")):Connect(function() -- Line: 73; upvalues: a3 (val), TextButton (val)
            local v1 = math.ceil(44 / (a3 and a3.Scale or 1))
            TextButton.Size = UDim2.fromOffset(v1, v1)
        end)
    end

    local v1 = math.ceil(44 / (a3 and a3.Scale or 1))
    TextButton.Size = UDim2.fromOffset(v1, v1)

    SandsClose.attach(TextButton)
    TextButton.Activated:Connect(a2)

    TextButton.Parent = a1

    return TextButton
end

function v1.wardrobe(a1, a2, a3) -- Line: 85
    local AbsoluteSize = a1.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local v1 = math.min((AbsoluteSize.X - 24) / 330, 1.15)
        a3.Scale = v1
        a2.AnchorPoint = Vector2.new(0.5, 0.5)
        a2.Position = UDim2.fromScale(0.5, 0.5)
        a2.Size = UDim2.fromOffset(330, (math.min(560, (AbsoluteSize.Y - 20) / v1)))
    end
end

function v1.clan(a1, a2, a3, a4) -- Line: 95
    local AbsoluteSize = a1.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local v1 = math.min(1.15, (math.max(0.9, (AbsoluteSize.X - 24) / a4.X.Offset)))
        a3.Scale = v1
        a2.Size = UDim2.fromOffset(math.min(a4.X.Offset, (AbsoluteSize.X - 24) / v1), (math.min(a4.Y.Offset, (AbsoluteSize.Y - 16) / v1)))
    end
end

function v1.inventory(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 104
    local AbsoluteSize = a1.AbsoluteSize

    if not (AbsoluteSize.X <= 0) and not (AbsoluteSize.Y <= 0) then
        local new_2
        local v1 = math.max(56, a9 or 0)
        local v2 = Vector2.new(math.max(1, AbsoluteSize.X - 16), (math.max(1, AbsoluteSize.Y - v1 - 8)))
        local v3 = math.min(v2.X / (if not a8 then 784 else 1295), v2.Y / 804)
        local v4 = a8 and math.min(v2.X / 784, v2.Y / 1624) or 0
        local v5 = v3 < v4
        local v6 = math.min(1.2, (math.max(v3, v4)))
        a3.Scale = v6
        a2.Size = UDim2.fromOffset(AbsoluteSize.X / v6, v2.Y / v6)
        a2.Position = UDim2.new(0.5, 0, 0.5, (v1 - 8) / 2)
        v6 = if not a8 then 0 else if v5 then 0 else 255
        v4 = if not v5 then 0 else 410

        for i, j in {a4, a5} do
            j.AnchorPoint = Vector2.new(0.5, 0.5)
            j.Position = UDim2.new(0.5, v6, 0.5, v4)
        end

        local v7 = {a6, a7}
        local v8 = nil
        local v9 = nil

        for k, n in v7, v8, v9 do
            n.AnchorPoint = Vector2.new(0.5, 0.5)
            new_2 = UDim2.new
            n.Position = new_2(0.5, if not v5 then -400 else 0, 0.5, if not v5 then 0 else -410)
        end

        return v5
    end
end

return v1