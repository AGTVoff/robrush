-- Instance: ReplicatedStorage.RobRushUI.SandsClose
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushUI.SandsClose
-- Decompile time: 0.96 ms

local v1 = {}
local u5 = Color3.fromRGB(46, 49, 44)
local u10 = Color3.fromRGB(104, 111, 96)
local u15 = Color3.fromRGB(197, 247, 53)
local u20 = Color3.fromRGB(249, 247, 235)

function v1.attach(a1) -- Line: 9; upvalues: u5 (val), u10 (val), u20 (val), u15 (val)
    if a1:FindFirstChild("SandsCloseGlyph") then
        return a1
    end

    a1.AutoButtonColor = true
    a1.BackgroundTransparency = 0
    a1.BackgroundColor3 = u5
    a1.BorderSizePixel = 0
    a1.Selectable = true

    if a1:IsA("TextButton") then
        a1.Text = "Close"
        a1.TextTransparency = 1
        a1.TextStrokeTransparency = 1
    elseif a1:IsA("ImageButton") then
        a1.ImageTransparency = 1
    end

    local UIStroke = a1:FindFirstChildOfClass("UIStroke")

    if not UIStroke then
        UIStroke = Instance.new("UIStroke")
    end

    UIStroke.Name = "CloseBorder"
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Thickness = 1
    UIStroke.Transparency = 0
    UIStroke.Color = u10
    UIStroke.Parent = a1
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Name = "SandsCloseGlyph"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
    ImageLabel.Size = UDim2.fromScale(0.7, 0.7)
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.ZIndex = a1.ZIndex + 1
    ImageLabel.Image = "rbxassetid://117576221893662"
    ImageLabel.Parent = a1
    local UISizeConstraint = Instance.new("UISizeConstraint")
    UISizeConstraint.MaxSize = Vector2.new(32, 32)
    UISizeConstraint.Parent = ImageLabel
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "CloseGlyphFallback"
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.fromScale(1, 1)
    TextLabel.Text = "×"
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextColor3 = u20
    TextLabel.TextScaled = true
    TextLabel.ZIndex = ImageLabel.ZIndex
    TextLabel.Parent = ImageLabel
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MaxTextSize = 32
    UITextSizeConstraint.Parent = TextLabel

    ;(ImageLabel:GetPropertyChangedSignal("IsLoaded")):Connect(function()
        -- Line: 60
        -- upvalues: TextLabel (val), ImageLabel (val)
        TextLabel.Visible = not ImageLabel.IsLoaded
    end)

    TextLabel.Visible = not ImageLabel.IsLoaded

    local function highlight() -- Line: 65; upvalues: UIStroke (val), u15 (upval)
        UIStroke.Color = u15
    end

    local function rest() -- Line: 66; upvalues: UIStroke (val), u10 (upval)
        UIStroke.Color = u10
    end

    a1.MouseEnter:Connect(highlight)
    a1.MouseLeave:Connect(rest)
    a1.SelectionGained:Connect(highlight)
    a1.SelectionLost:Connect(rest)

    return a1
end

return v1