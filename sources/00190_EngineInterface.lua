-- Instance: StarterPlayer.PlayerModule.EngineInterface
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.EngineInterface
-- Decompile time: 0.31 ms

local Players = game:GetService("Players")
require(script.Parent.Types)

return {
    update = function(a1) -- Line: 18; upvalues: Players (val)
        local engineInterface = a1.engineInterface
        local LocalPlayer = Players.LocalPlayer
        local Character = if not LocalPlayer then nil else LocalPlayer.Character
        local Humanoid = if not Character then nil else Character:FindFirstChildOfClass("Humanoid")

        if LocalPlayer ~= engineInterface.player
            or Character ~= engineInterface.character
            or Humanoid ~= engineInterface.humanoid then
            engineInterface.player = LocalPlayer
            engineInterface.character = Character
            engineInterface.humanoid = Humanoid
            engineInterface.characterChanged = true
        end
    end,
    cleanDirty = function(a1) -- Line: 37
        a1.engineInterface.characterChanged = false
    end,
}