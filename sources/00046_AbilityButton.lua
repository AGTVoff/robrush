-- Instance: StarterPlayer.PlayerModule.ControlModule.AbilityButton
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.ControlModule.AbilityButton
-- Decompile time: 2.84 ms

local Players = game:GetService("Players")
local u20 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserAbilitiesUserInterfaceD")
local u31 = require(script.Parent:WaitForChild("AvatarAbilitiesInterface")).get(Players.LocalPlayer)

return {
    create = function(a1, a2, a3, a4, a5, a6, a7) -- Line: 30; upvalues: u20 (val), u31 (val)
        local ButtonAssetId = "rbxassetid://136780077406114"
        local ButtonPressedAssetId = "rbxassetid://76895455502876"
        local ButtonInvalidAssetId = nil
        local u10 = false
        local u11 = false

        if a3.ButtonAssetId then
            ButtonAssetId = a3.ButtonAssetId
        end

        if a3.ButtonPressedAssetId then
            ButtonPressedAssetId = a3.ButtonPressedAssetId
        end

        if a3.ButtonInvalidAssetId then
            ButtonInvalidAssetId = a3.ButtonInvalidAssetId
        end

        local ImageButton = Instance.new("ImageButton")
        ImageButton.Name = a2 .. "Button"
        ImageButton.Visible = false
        ImageButton.BackgroundTransparency = 1
        ImageButton.Image = ButtonAssetId
        ImageButton.Parent = a1.parentUIFrame

        for i, j in a4:GetChildren() do
            if string.find(j.Name, "Touch") and j:IsA("InputBinding") then
                j.UIButton = ImageButton
                break
            end
        end

        local function ResizeButton() -- Line: 60; upvalues: a1 (val), a5 (val), ImageButton (val), a6 (val)
            local small = (math.min(a1.parentUIFrame.AbsoluteSize.x, a1.parentUIFrame.AbsoluteSize.y))
                <= 500
                and a5.small
                or a5.large
            local v1 = small[1]
            local v2 = small[2]
            local v3 = small[3]
            local v4 = -v2 - v1
            ImageButton.Size = UDim2.fromOffset(v1, v1)

            if a6 then
                ImageButton.Position = UDim2.new(1, v4, 0, v3)
                return
            end

            ImageButton.Position = UDim2.new(1, v4, 1, -v3 - v1)
        end

        ResizeButton()

        local u78 = {}
        table.insert(u78, ((a1.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize")):Connect(ResizeButton)))

        local function UpdateButtonState()
            -- Line: 87
            -- upvalues: ImageButton (val), u20 (upval), u31 (upval), a2 (val), u10 (ref), u11 (ref), a1 (val), a4 (val)
            -- upvalues: a7 (val), ButtonInvalidAssetId (ref), ButtonAssetId (ref), ButtonPressedAssetId (ref)
            if ImageButton.Parent == nil then
                return
            end

            if u20 then
                local AbilityUIState = u31:GetAbilityUIState(a2)
                local v1 = u10 or u11
                local v2 = AbilityUIState == 0
                local enabled = a1.enabled and a4.Enabled and (a7 or not v2)
                ImageButton.Visible = enabled

                if not ImageButton.Visible then
                    return
                end

                if AbilityUIState ~= 1 and not v2 then
                    if AbilityUIState ~= 3 and not v1 then
                        ImageButton.Image = ButtonAssetId
                        ImageButton.ImageTransparency = 0

                        return
                    end

                    ImageButton.Image = ButtonPressedAssetId
                    ImageButton.ImageTransparency = 0

                    return
                end

                if ButtonInvalidAssetId then
                    ImageButton.Image = ButtonInvalidAssetId
                    ImageButton.ImageTransparency = 0

                    return
                end

                ImageButton.Image = ButtonAssetId
                ImageButton.ImageTransparency = 0.6

                return
            end

            local AbilityValid = u31:GetAbilityValid(a2)
            local AbilityActive = u31:GetAbilityActive(a2)
            local enabled_2 = a1.enabled and a4.Enabled
            ImageButton.Visible = enabled_2

            if not ImageButton.Visible then
                return
            end

            if AbilityActive then
                ImageButton.Image = ButtonPressedAssetId
                ImageButton.ImageTransparency = 0

                return
            end

            if (u10 or u11) and AbilityValid then
                ImageButton.Image = ButtonPressedAssetId
                ImageButton.ImageTransparency = 0

                return
            end

            if AbilityValid then
                ImageButton.Image = ButtonAssetId
                ImageButton.ImageTransparency = 0

                return
            end

            if ButtonInvalidAssetId then
                ImageButton.Image = ButtonInvalidAssetId
                ImageButton.ImageTransparency = 0

                return
            end

            ImageButton.Image = ButtonAssetId
            ImageButton.ImageTransparency = 0.6
        end

        UpdateButtonState()

        local function FireSelectionActivation(a1) -- Line: 141; upvalues: a4 (val)
            local SelectionActivateBinding = a4:FindFirstChild("SelectionActivateBinding")

            if not SelectionActivateBinding then
                SelectionActivateBinding = Instance.new("InputBinding")
                SelectionActivateBinding.Name = "SelectionActivateBinding"
                SelectionActivateBinding.Type = Enum.InputBindingType.Scriptable
                SelectionActivateBinding.Parent = a4
            end

            SelectionActivateBinding:Fire(a1)
        end

        ImageButton.MouseButton1Down:Connect(function() -- Line: 152; upvalues: u10 (ref), UpdateButtonState (val)
            u10 = true
            UpdateButtonState()
        end)

        ImageButton.MouseButton1Up:Connect(function() -- Line: 157; upvalues: u10 (ref), UpdateButtonState (val)
            u10 = false
            UpdateButtonState()
        end)

        ImageButton.MouseLeave:Connect(function() -- Line: 162; upvalues: u10 (ref), UpdateButtonState (val)
            u10 = false
            UpdateButtonState()
        end)

        if not u20 then
            table.insert(u78, ((u31:GetAbilityActiveChangedSignal(a2)):Connect(UpdateButtonState)))
            table.insert(u78, ((u31:GetAbilityValidChangedSignal(a2)):Connect(UpdateButtonState)))
        else
            table.insert(u78, ((u31:GetAbilityUIStateChangedSignal(a2)):Connect(UpdateButtonState)))
        end

        table.insert(u78, (a1.enabledChangedEvent.Event:Connect(UpdateButtonState)))
        table.insert(u78, ((a4:GetPropertyChangedSignal("Enabled")):Connect(UpdateButtonState)))

        ImageButton.Destroying:Connect(function() -- Line: 185; upvalues: u78 (val)
            for i, j in u78 do
                j:Disconnect()
            end

            table.clear(u78)
        end)

        return {
            instance = ImageButton,
            Destroy = function(a1) -- Line: 196; upvalues: ImageButton (val)
                ImageButton:Destroy()
            end,
            SetSelectionPressed = function(a1, a2) -- Line: 200; upvalues: u11 (ref), a4 (val), UpdateButtonState (val)
                if u11 == a2 then
                    return
                end

                u11 = a2
                local SelectionActivateBinding = a4:FindFirstChild("SelectionActivateBinding")

                if not SelectionActivateBinding then
                    SelectionActivateBinding = Instance.new("InputBinding")
                    SelectionActivateBinding.Name = "SelectionActivateBinding"
                    SelectionActivateBinding.Type = Enum.InputBindingType.Scriptable
                    SelectionActivateBinding.Parent = a4
                end

                SelectionActivateBinding:Fire(a2)
                UpdateButtonState()
            end,
        }
    end,
}