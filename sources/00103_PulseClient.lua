-- Instance: Players.NebulaHub_041.PlayerScripts.PulseClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.PulseClient
-- Decompile time: 0.35 ms

local RRPulse = (game:GetService("ReplicatedStorage")):WaitForChild("RRPulse", 60)

if not RRPulse then
    return
end

local u27 = false
pcall(function() -- Line: 9; upvalues: u27 (ref)
    u27 = game:GetService("GuiService"):IsTenFootInterface() == true
end)

if game:GetService("RunService"):IsStudio() and workspace:GetAttribute("RRConsoleTest") == true then
    u27 = true
end

local v1 = 0

while true do
    v1 = v1 + 1
    RRPulse:FireServer(v1, u27)
    task.wait(0.25)
end