-- Instance: ReplicatedStorage.RobRushUI.Finish
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushUI.Finish
-- Decompile time: 1.05 ms

local TweenService = game:GetService("TweenService")
local image = require(script.Parent:WaitForChild("Atlas")).image
local SandsStyle = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushUI")):WaitForChild("SandsStyle"))
local u29 = {}
u29.sands = SandsStyle.decorated == true
local u35 = {
    panel = {x = 0, transparency = 0.66, scale = 1},
    slot = {x = 68, transparency = 0.76, scale = 0.8},
    focus = {x = 136, transparency = 0.3, scale = 1},
    control = {x = 204, transparency = 0.7, scale = 0.85},
}
local u44 = TweenInfo.new(0.117, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

function u29.edge(a1, a2) -- Line: 14; upvalues: u29 (val), u35 (val), image (val)
    if not u29.sands then
        return nil
    end

    local v1 = u35[a2]
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "RRVisualEdge"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.BorderSizePixel = 0
    ImageLabel.Active = false
    ImageLabel.Interactable = false
    ImageLabel.Selectable = false
    ImageLabel.Size = UDim2.fromScale(1, 1)
    ImageLabel.Image = image
    ImageLabel.ImageRectOffset = Vector2.new(v1.x, 880)
    ImageLabel.ImageRectSize = Vector2.new(64, 64)
    ImageLabel.ScaleType = Enum.ScaleType.Slice
    ImageLabel.SliceCenter = Rect.new(12, 12, 52, 52)
    ImageLabel.SliceScale = v1.scale
    ImageLabel.ImageColor3 = Color3.fromRGB(237, 233, 228)
    ImageLabel.ImageTransparency = v1.transparency
    ImageLabel.ZIndex = a1.ZIndex

    ImageLabel:SetAttribute("RestingTransparency", v1.transparency)

    ImageLabel.Parent = a1

    return ImageLabel
end

function u29.reveal(a1) -- Line: 39; upvalues: TweenService (val), u44 (val)
    if not a1 then
        return
    end

    a1.ImageTransparency = 1
    TweenService:Create(
        a1,
        u44,
        {ImageTransparency = a1:GetAttribute("RestingTransparency")}
    ):Play()
end

function u29.target(a1, a2) -- Line: 48; upvalues: image (val)
    a1.Image = image
    a1.ImageRectSize = Vector2.new(32, 32)
    a1.ImageRectOffset = Vector2.new(if not a2 then 272 else 308, 880)
end

return u29