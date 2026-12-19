-- Instance: ReplicatedStorage.RobRushUI.SandsStyle
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushUI.SandsStyle
-- Decompile time: 1.37 ms

local isSands = require((game:GetService("ReplicatedStorage")):WaitForChild("RobRushPlace")).isSands
local v1 = {
    interface = "rbxassetid://80390233080547",
    hud = "rbxassetid://107111918879642",
    police = "rbxassetid://101353523790380",
    roles = "rbxassetid://79276925980005",
    loot = "rbxassetid://116116759526223",
    gear = "rbxassetid://76525710217153",
}
local v2 = table.clone({
    interface = "rbxassetid://132344088255177",
    hud = "rbxassetid://86128718636224",
    police = "rbxassetid://110719897866327",
    roles = "rbxassetid://123037241625691",
    loot = "rbxassetid://73551498050172",
    gear = "rbxassetid://104266411850353",
})
v2.sands = isSands

if not isSands then
    return v2
end

if not game:GetService("RunService"):IsClient() then
    v1.sands = true
    v1.decorated = true

    return v1
end

local u32 = game:GetService("ContentProvider")
local u33 = {}
local u34 = {}

for i, j in v1 do
    u34[j] = i
    table.insert(u33, j)
end

local u45 = {}
local u46 = true

task.spawn(function() -- Line: 38; upvalues: u32 (val), u33 (val), u34 (val), u45 (val), u46 (ref)
    pcall(function() -- Line: 39; upvalues: u32 (upval), u33 (upval), u34 (upval), u45 (upval)
        u32:PreloadAsync(
            u33,
            function(a1, a2) -- Line: 40; upvalues: u34 (upval), u45 (upval)
                if u34[a1] and a2 == Enum.AssetFetchStatus.Success then
                    u45[u34[a1]] = true
                end
            end
        )
    end)

    u46 = false
end)

local v3 = os.clock() + 2

while u46 do
    if not (os.clock() < v3) then
        break
    end

    task.wait()
end

for k, n in v1 do
    if u45[k] then
        v2[k] = n
    end
end

v2.decorated = u45.interface == true

return v2