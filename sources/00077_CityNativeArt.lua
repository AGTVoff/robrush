-- Instance: Players.NebulaHub_041.PlayerScripts.CityNativeArt
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CityNativeArt
-- Decompile time: 5.47 ms

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContentProvider = game:GetService("ContentProvider")
local CityNativeArtMeshes = ReplicatedStorage:WaitForChild("CityNativeArtMeshes")
local u24 = workspace:WaitForChild("LootyMap")
local Folder = Instance.new("Folder")
Folder.Name = "CityNativeArtVisuals"
Folder.Archivable = false
Folder.Parent = workspace
local u31 = {}
local u32 = {}
local u33 = {}
local u34 = {}
local u35 = true
local u36 = nil

local function key(a1) -- Line: 18
    return a1.MeshId:match("(%d+)$")
end

local function remove(a1) -- Line: 21; upvalues: u32 (val), u33 (val), u31 (val)
    local v1 = u32[a1]

    if v1 then
        if u33[v1] then
            local v2 = u33[v1]
            v2[a1] = nil
        end

        u32[a1] = nil
    end

    v1 = u31[a1]

    if not v1 then
        return
    end

    u31[a1] = nil

    for i, j in v1.connections do
        j:Disconnect()
    end

    v1.visual:Destroy()

    if a1.Parent and a1.LocalTransparencyModifier == 1 then
        a1.LocalTransparencyModifier = v1.base
    end
end

local function appearance(a1) -- Line: 34
    return a1:IsA("SurfaceAppearance") or a1:IsA("Decal")
end

local function requestFamily(a1, a2)
    -- Line: 37
    -- upvalues: u34 (val), u33 (val), u35 (ref), ContentProvider (val), u32 (val), u36 (ref)
    if not u34[a1] and a2 and u33[a1] then
        u34[a1] = "loading"
        task.defer(function()
            -- Line: 40
            -- upvalues: u35 (upval), u33 (upval), a1 (val), u34 (upval), ContentProvider (upval), a2 (val), u32 (upval)
            -- upvalues: u36 (upval)
            local u16 = false

            for i = 1, 2 do
                if u35 and next(u33[a1]) then
                    if pcall(function() -- Line: 44; upvalues: ContentProvider (upval), a2 (upval), u16 (ref)
                            ContentProvider:PreloadAsync(
                                {a2},
                                function(a1, a2_2) -- Line: 45; upvalues: a2 (upval), u16 (upval)
                                    if a1 == a2.MeshId then
                                        local v1

                                        if a2_2 == Enum.AssetFetchStatus.Success then
                                            v1 = true
                                        else
                                            v1 = false
                                        end

                                        u16 = v1
                                    end
                                end
                            )
                        end)
                        and u16 then
                        break
                    end

                    u16 = false

                    if i == 1 then
                        task.wait(3)
                    end

                    continue
                end

                u34[a1] = nil

                return
            end

            if not u35 then
                return
            end

            u34[a1] = if not u16 then "unavailable" else "ready"
            local v1 = u33[a1]
            u33[a1] = nil

            for j in v1 do
                u32[j] = nil

                if u16 then
                    u36(j)
                end
            end
        end)
    end
end

function u36(a1)
    -- Line: 63
    -- upvalues: u35 (ref), u31 (val), u24 (val), CollectionService (val), u34 (val), CityNativeArtMeshes (val)
    -- upvalues: u32 (val), u33 (val), ContentProvider (val), u36 (ref), Folder (val)
    if u35
        and not u31[a1]
        and a1:IsA("MeshPart")
        and a1:IsDescendantOf(u24)
        and CollectionService:HasTag(a1, "RRCityNativeArt20261130") then
        local u22 = a1.MeshId:match("(%d+)$")

        if u22 and u34[u22] ~= "unavailable" then
            local v1
            local u29 = CityNativeArtMeshes:FindFirstChild(u22)

            if u34[u22] ~= "ready" then
                u32[a1] = u22
                local v2 = u33
                local v3 = u33[u22] or {}
                v2[u22] = v3
                v2 = u33[u22]
                v2[a1] = true

                if not u34[u22] and u29 then
                    if not u33[u22] then
                        return
                    end

                    u34[u22] = "loading"
                    task.defer(function()
                        -- Line: 40
                        -- upvalues: u35 (upval), u33 (upval), u22 (val), u34 (upval), ContentProvider (upval)
                        -- upvalues: u29 (val), u32 (upval), u36 (upval)
                        local u16 = false

                        for i = 1, 2 do
                            if u35 and next(u33[u22]) then
                                if pcall(function()
                                        -- Line: 44
                                        -- upvalues: ContentProvider (upval), u29 (upval), u16 (ref)
                                        ContentProvider:PreloadAsync(
                                            {u29},
                                            function(a1, a2) -- Line: 45; upvalues: u29 (upval), u16 (upval)
                                                if a1 == u29.MeshId then
                                                    local v1

                                                    if a2 == Enum.AssetFetchStatus.Success then
                                                        v1 = true
                                                    else
                                                        v1 = false
                                                    end

                                                    u16 = v1
                                                end
                                            end
                                        )
                                    end)
                                    and u16 then
                                    break
                                end

                                u16 = false

                                if i == 1 then
                                    task.wait(3)
                                end

                                continue
                            end

                            u34[u22] = nil

                            return
                        end

                        if not u35 then
                            return
                        end

                        u34[u22] = if not u16 then "unavailable" else "ready"
                        local v1 = u33[u22]
                        u33[u22] = nil

                        for j in v1 do
                            u32[j] = nil

                            if u16 then
                                u36(j)
                            end
                        end
                    end)
                end

                return
            end

            if not u29 then
                return
            end

            local u139 = u29:Clone()
            u139.CanCollide = false
            u139.CanQuery = false
            u139.CanTouch = false
            u139.Anchored = true
            u139.Archivable = false
            u139.Name = a1.Name
            u139.Size = a1.Size
            u139.CFrame = a1.CFrame
            u139.CastShadow = a1.CastShadow
            u139.Material = a1.Material
            u139.MaterialVariant = a1.MaterialVariant
            u139.Reflectance = a1.Reflectance
            u139.Color = a1.Color
            u139.Transparency = a1.Transparency
            u139.TextureContent = a1.TextureContent
            local DoubleSided = a1.DoubleSided or u22 == "112301366716121"
            u139.DoubleSided = DoubleSided
            local u130 = {visual = u139, base = a1.LocalTransparencyModifier}
            u130.connections = {}
            u130.copies = {}
            u31[a1] = u130

            local function addAppearance(a1) -- Line: 86; upvalues: u130 (val), u139 (val)
                local v1 = a1:IsA("SurfaceAppearance") or a1:IsA("Decal")

                if v1 and not u130.copies[a1] and a1.Archivable then
                    v1 = a1:Clone()

                    if v1 then
                        u130.copies[a1] = v1
                        v1.Parent = u139
                    end
                end
            end

            for i, j in a1:GetChildren() do
                v1 = j:IsA("SurfaceAppearance") or j:IsA("Decal")

                if v1 and not u130.copies[j] and j.Archivable then
                    v1 = j:Clone()

                    if v1 then
                        u130.copies[j] = v1
                        v1.Parent = u139
                    end
                end
            end

            u130.connections[1] = (a1.ChildAdded:Connect(addAppearance))
            u130.connections[2] = (a1.ChildRemoved:Connect(function(a1) -- Line: 94; upvalues: u130 (val)
                local v1 = u130.copies[a1]

                if v1 then
                    u130.copies[a1] = nil
                    v1:Destroy()
                end
            end))
            u139.LocalTransparencyModifier = u130.base
            u139.Parent = Folder
            a1.LocalTransparencyModifier = 1
            u130.connections[3] = (a1.Changed:Connect(function(a1_2)
                -- Line: 102
                -- upvalues: u139 (val), a1 (val), u130 (val)
                if a1_2 ~= "CFrame"
                    and a1_2 ~= "Size"
                    and a1_2 ~= "Transparency"
                    and a1_2 ~= "Color"
                    and a1_2 ~= "CastShadow"
                    and a1_2 ~= "Material"
                    and a1_2 ~= "MaterialVariant"
                    and a1_2 ~= "Reflectance"
                    and a1_2 ~= "TextureContent" then
                    if a1_2 == "LocalTransparencyModifier" and a1.LocalTransparencyModifier ~= 1 then
                        u130.base = a1.LocalTransparencyModifier
                        u139.LocalTransparencyModifier = u130.base
                        a1.LocalTransparencyModifier = 1
                    end

                    return
                end

                u139[a1_2] = a1[a1_2]
            end))
        end
    end
end

local u49 = (CollectionService:GetInstanceAddedSignal("RRCityNativeArt20261130")):Connect(function(a1)
    -- Line: 111
    -- upvalues: u36 (ref)
    task.defer(u36, a1)
end)
local u57 = (CollectionService:GetInstanceRemovedSignal("RRCityNativeArt20261130")):Connect(remove)
local u62 = u24.DescendantAdded:Connect(function(a1) -- Line: 113; upvalues: CollectionService (val), u36 (ref)
    if CollectionService:HasTag(a1, "RRCityNativeArt20261130") then
        task.defer(u36, a1)
    end
end)
local u67 = u24.DescendantRemoving:Connect(remove)
local u72 = CityNativeArtMeshes.ChildAdded:Connect(function(a1)
    -- Line: 117
    -- upvalues: u34 (val), u33 (val), u35 (ref), ContentProvider (val), u32 (val), u36 (ref)
    local Name = a1.Name

    if not u34[Name] and a1 then
        if not u33[Name] then
            return
        end

        u34[Name] = "loading"
        task.defer(function()
            -- Line: 40
            -- upvalues: u35 (upval), u33 (upval), Name (val), u34 (upval), ContentProvider (upval), a1 (val)
            -- upvalues: u32 (upval), u36 (upval)
            local u16 = false

            for i = 1, 2 do
                if u35 and next(u33[Name]) then
                    if pcall(function() -- Line: 44; upvalues: ContentProvider (upval), a1 (upval), u16 (ref)
                            ContentProvider:PreloadAsync(
                                {a1},
                                function(a1_2, a2) -- Line: 45; upvalues: a1 (upval), u16 (upval)
                                    if a1_2 == a1.MeshId then
                                        local v1

                                        if a2 == Enum.AssetFetchStatus.Success then
                                            v1 = true
                                        else
                                            v1 = false
                                        end

                                        u16 = v1
                                    end
                                end
                            )
                        end)
                        and u16 then
                        break
                    end

                    u16 = false

                    if i == 1 then
                        task.wait(3)
                    end

                    continue
                end

                u34[Name] = nil

                return
            end

            if not u35 then
                return
            end

            u34[Name] = if not u16 then "unavailable" else "ready"
            local v1 = u33[Name]
            u33[Name] = nil

            for j in v1 do
                u32[j] = nil

                if u16 then
                    u36(j)
                end
            end
        end)
    end
end)

for i, j in CollectionService:GetTagged("RRCityNativeArt20261130") do
    u36(j)
end

script.Destroying:Connect(function()
    -- Line: 119
    -- upvalues: u35 (ref), u49 (val), u57 (val), u72 (val), u62 (val), u67 (val), u31 (val), remove (val), Folder (val)
    u35 = false
    u49:Disconnect()
    u57:Disconnect()
    u72:Disconnect()
    u62:Disconnect()
    u67:Disconnect()

    for i in u31 do
        remove(i)
    end

    Folder:Destroy()
end)