-- Instance: Players.NebulaHub_041.PlayerScripts.LS_HomeClient.HomeArt
-- Class: ModuleScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.LS_HomeClient.HomeArt
-- Decompile time: 0.80 ms

local TweenService = game:GetService("TweenService")
local u5 = {sheet = "rbxassetid://139015498559539"}
local u6 = {
    laptop = 1,
    cash = 2,
    counter = 3,
    plan = 4,
    trailer = 5,
    garage = 6,
    fence = 7,
    crate = 8,
    vest = 9,
    tools = 10,
    car = 11,
    wheel = 12,
    pouch = 13,
    keys = 14,
    jewels = 15,
    workshop = 16,
}

function u5.paint(a1, a2) -- Line: 4; upvalues: u6 (val), u5 (val)
    local v1 = u6[a2]

    if not v1 then
        return
    end

    a1.Image = u5.sheet
    a1.ImageRectOffset = Vector2.new((v1 - 1) % 4 * 256, math.floor((v1 - 1) / 4) * 256)
    a1.ImageRectSize = Vector2.new(256, 256)
    a1.ScaleType = Enum.ScaleType.Fit
    a1.ImageColor3 = Color3.new(1, 1, 1)
end

function u5.icon(a1, a2, a3) -- Line: 13; upvalues: u5 (val)
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "HomeIcon"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Active = false
    ImageLabel.Selectable = false

    for i, j in a3 or {} do
        ImageLabel[i] = j
    end

    u5.paint(ImageLabel, a2)

    ImageLabel.Parent = a1

    return ImageLabel
end

function u5.edge(a1, a2, a3) -- Line: 24
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Name = "ControlOutline"
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Thickness = 1
    UIStroke.Color = a2
    UIStroke.Transparency = a3 or 0
    UIStroke.Parent = a1

    return UIStroke
end

function u5.reveal(a1) -- Line: 34; upvalues: TweenService (val)
    local LSOpeningRule = a1:FindFirstChild("LSOpeningRule")

    if not LSOpeningRule then
        return
    end

    LSOpeningRule.Size = UDim2.fromScale(0, 1)
    TweenService:Create(
        LSOpeningRule,
        TweenInfo.new(0.117, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {Size = UDim2.fromScale(1, 1)}
    ):Play()
end

return u5