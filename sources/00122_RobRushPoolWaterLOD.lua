-- Instance: Players.NebulaHub_041.PlayerScripts.RobRushPoolWaterLOD
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.RobRushPoolWaterLOD
-- Decompile time: 8.79 ms

local DistantSurface, Folder, detach, drawFar, restore, stop, success, u36, u49, u55, u56, u74, u83, update
local RunService = game:GetService("RunService")
local ContentProvider = game:GetService("ContentProvider")
local v1 = script:GetAttribute("RobRushLocalTest") == true

if game.PlaceId == 134478737307892 then
    DistantSurface = script:WaitForChild("DistantSurface", 15)

    if DistantSurface and DistantSurface:IsA("MeshPart") then
        u36 = {
            {"villas", "Cottage_02", "P00076"},
            {"villas", "Cottage_01", "P02756"},
            {"resort", "SwimmingPool_02", "P02980"},
        }
        u49 = {}
        Folder = Instance.new("Folder")
        Folder.Name = "RobRushDistantPoolVisuals"
        Folder.Archivable = false
        u55 = nil
        u56 = true

        function restore(a1) -- Line: 23
            if a1.far then
                if a1.source.LocalTransparencyModifier == 1 then
                    a1.source.LocalTransparencyModifier = a1.base
                end

                a1.far = false
            end

            if a1.visual then
                a1.visual.Parent = nil
            end
        end

        function detach(a1) -- Line: 33; upvalues: u49 (val)
            local v1 = u49[a1]

            if not v1 then
                return
            end

            u49[a1] = nil
            v1.ancestry:Disconnect()

            if v1.far then
                if v1.source.LocalTransparencyModifier == 1 then
                    v1.source.LocalTransparencyModifier = v1.base
                end

                v1.far = false
            end

            if v1.visual then
                v1.visual.Parent = nil
            end

            if v1.visual then
                v1.visual:Destroy()
            end
        end

        function stop() -- Line: 42; upvalues: u56 (ref), u55 (ref), u36 (val), u49 (val), Folder (val)
            local v1

            if not u56 then
                return
            end

            u56 = false

            if u55 then
                u55:Disconnect()
            end

            local v2 = #u36

            for i = 1, v2 do
                v1 = u49[i]

                if v1 then
                    u49[i] = nil
                    v1.ancestry:Disconnect()

                    if v1.far then
                        if v1.source.LocalTransparencyModifier == 1 then
                            v1.source.LocalTransparencyModifier = v1.base
                        end

                        v1.far = false
                    end

                    if v1.visual then
                        v1.visual.Parent = nil
                    end

                    if v1.visual then
                        v1.visual:Destroy()
                    end
                end
            end

            Folder:Destroy()
        end

        script.Destroying:Connect(stop)

        script.AncestryChanged:Connect(function() -- Line: 50; upvalues: stop (val)
            if not script:IsDescendantOf(game) then
                stop()
            end
        end)

        function drawFar(a1) -- Line: 54; upvalues: DistantSurface (val), Folder (val)
            local source = a1.source
            local visual = a1.visual

            if not visual then
                visual = DistantSurface:Clone()
                visual.Name = source.Name
                visual.Archivable = false
                a1.visual = visual
            end

            visual.Size = source.Size
            visual.CFrame = source.CFrame + Vector3.new(0, 0.019999999552965164, 0)
            visual.Material = source.Material
            visual.MaterialVariant = source.MaterialVariant
            visual.Color = source.Color
            visual.Transparency = source.Transparency
            visual.Reflectance = source.Reflectance
            visual.DoubleSided = source.DoubleSided
            visual.CastShadow = source.CastShadow
            a1.base = source.LocalTransparencyModifier
            visual.LocalTransparencyModifier = a1.base
            visual.Parent = Folder
            source.LocalTransparencyModifier = 1
            a1.far = true
        end

        function update() -- Line: 79; upvalues: u36 (val), u49 (val), drawFar (val)
            local v1, v2, v3, v4, v5, v6, v7
            local CurrentCamera = workspace.CurrentCamera

            if not CurrentCamera then
                return
            end

            local LootyMap = workspace:FindFirstChild("LootyMap")
            local Lots = LootyMap and LootyMap:FindFirstChild("Lots")
            local Position = CurrentCamera.CFrame.Position

            for i, v in ipairs(u36) do
                v1 = Lots and Lots:FindFirstChild(v[1])
                v7 = v1 and v1:FindFirstChild(v[2])
                local u54 = v7

                if u54 then
                    u54 = v7:FindFirstChild(v[3])
                end

                if not u54
                    or not u54:IsA("MeshPart")
                    or u54.MeshId ~= "rbxassetid://138043666255099" then
                    u54 = nil
                end

                local u97 = u49[i]

                if u97 and u97.source ~= u54 then
                    v7 = u49[i]

                    if v7 then
                        u49[i] = nil
                        v7.ancestry:Disconnect()

                        if v7.far then
                            if v7.source.LocalTransparencyModifier == 1 then
                                v7.source.LocalTransparencyModifier = v7.base
                            end

                            v7.far = false
                        end

                        if v7.visual then
                            v7.visual.Parent = nil
                        end

                        if v7.visual then
                            v7.visual:Destroy()
                        end
                    end

                    u97 = nil
                end

                if u54 then
                    if not u97 then
                        u97 = {far = false, source = u54}
                        u49[i] = u97
                        u97.ancestry = u54.AncestryChanged:Connect(function()
                            -- Line: 99
                            -- upvalues: u49 (upval), i (val), u97 (ref), u54 (ref)
                            if u49[i] == u97 and not u54:IsDescendantOf(workspace) then
                                local v1 = u49[i]

                                if not v1 then
                                    return
                                end

                                u49[i] = nil
                                v1.ancestry:Disconnect()

                                if v1.far then
                                    if v1.source.LocalTransparencyModifier == 1 then
                                        v1.source.LocalTransparencyModifier = v1.base
                                    end

                                    v1.far = false
                                end

                                if v1.visual then
                                    v1.visual.Parent = nil
                                end

                                if v1.visual then
                                    v1.visual:Destroy()
                                end
                            end
                        end)
                    end

                    v1 = u54.CFrame:PointToObjectSpace(Position)
                    v2 = u54.Size * 0.5
                    v3 = math.max((math.abs(v1.X)) - v2.X, 0)
                    v4 = math.max((math.abs(v1.Y)) - v2.Y, 0)
                    v5 = math.max((math.abs(v1.Z)) - v2.Z, 0)
                    v2 = if not u97.far then 96 else 82
                    v6 = v3 * v3 + v4 * v4 + v5 * v5
                    v1 = v2 * v2 <= v6

                    if v1 ~= u97.far then
                        if not v1 then
                            v6 = u97

                            if v6.far then
                                if v6.source.LocalTransparencyModifier == 1 then
                                    v6.source.LocalTransparencyModifier = v6.base
                                end

                                v6.far = false
                            end

                            if v6.visual then
                                v6.visual.Parent = nil
                            end
                        else
                            drawFar(u97)
                        end
                    end
                end
            end
        end

        u74 = false
        success = pcall(function() -- Line: 119; upvalues: ContentProvider (val), DistantSurface (val), u74 (ref)
            ContentProvider:PreloadAsync(
                {DistantSurface},
                function(a1, a2) -- Line: 120; upvalues: DistantSurface (upval), u74 (upval)
                    if a1 == DistantSurface.MeshId then
                        u74 = a2 == Enum.AssetFetchStatus.Success
                    end
                end
            )
        end)

        if not u56 then
            return
        end

        if success and u74 then
            Folder.Parent = workspace
            update()

            u83 = 0
            u55 = (RunService.Heartbeat:Connect(function(a1) -- Line: 132; upvalues: u83 (ref), update (val)
                u83 = u83 + a1

                if u83 >= 0.15 then
                    u83 = 0
                    update()
                end
            end))

            return
        end

        stop()

        return
    end

    return
end

if v1 and RunService:IsStudio() and game.PlaceId == 0 then
    DistantSurface = script:WaitForChild("DistantSurface", 15)

    if DistantSurface and DistantSurface:IsA("MeshPart") then
        u36 = {
            {"villas", "Cottage_02", "P00076"},
            {"villas", "Cottage_01", "P02756"},
            {"resort", "SwimmingPool_02", "P02980"},
        }
        u49 = {}
        Folder = Instance.new("Folder")
        Folder.Name = "RobRushDistantPoolVisuals"
        Folder.Archivable = false
        u55 = nil
        u56 = true

        function restore(a1) -- Line: 23
            if a1.far then
                if a1.source.LocalTransparencyModifier == 1 then
                    a1.source.LocalTransparencyModifier = a1.base
                end

                a1.far = false
            end

            if a1.visual then
                a1.visual.Parent = nil
            end
        end

        function detach(a1) -- Line: 33; upvalues: u49 (val)
            local v1 = u49[a1]

            if not v1 then
                return
            end

            u49[a1] = nil
            v1.ancestry:Disconnect()

            if v1.far then
                if v1.source.LocalTransparencyModifier == 1 then
                    v1.source.LocalTransparencyModifier = v1.base
                end

                v1.far = false
            end

            if v1.visual then
                v1.visual.Parent = nil
            end

            if v1.visual then
                v1.visual:Destroy()
            end
        end

        function stop() -- Line: 42; upvalues: u56 (ref), u55 (ref), u36 (val), u49 (val), Folder (val)
            local v1

            if not u56 then
                return
            end

            u56 = false

            if u55 then
                u55:Disconnect()
            end

            local v2 = #u36

            for i = 1, v2 do
                v1 = u49[i]

                if v1 then
                    u49[i] = nil
                    v1.ancestry:Disconnect()

                    if v1.far then
                        if v1.source.LocalTransparencyModifier == 1 then
                            v1.source.LocalTransparencyModifier = v1.base
                        end

                        v1.far = false
                    end

                    if v1.visual then
                        v1.visual.Parent = nil
                    end

                    if v1.visual then
                        v1.visual:Destroy()
                    end
                end
            end

            Folder:Destroy()
        end

        script.Destroying:Connect(stop)

        script.AncestryChanged:Connect(function() -- Line: 50; upvalues: stop (val)
            if not script:IsDescendantOf(game) then
                stop()
            end
        end)

        function drawFar(a1) -- Line: 54; upvalues: DistantSurface (val), Folder (val)
            local source = a1.source
            local visual = a1.visual

            if not visual then
                visual = DistantSurface:Clone()
                visual.Name = source.Name
                visual.Archivable = false
                a1.visual = visual
            end

            visual.Size = source.Size
            visual.CFrame = source.CFrame + Vector3.new(0, 0.019999999552965164, 0)
            visual.Material = source.Material
            visual.MaterialVariant = source.MaterialVariant
            visual.Color = source.Color
            visual.Transparency = source.Transparency
            visual.Reflectance = source.Reflectance
            visual.DoubleSided = source.DoubleSided
            visual.CastShadow = source.CastShadow
            a1.base = source.LocalTransparencyModifier
            visual.LocalTransparencyModifier = a1.base
            visual.Parent = Folder
            source.LocalTransparencyModifier = 1
            a1.far = true
        end

        function update() -- Line: 79; upvalues: u36 (val), u49 (val), drawFar (val)
            local v1, v2, v3, v4, v5, v6, v7
            local CurrentCamera = workspace.CurrentCamera

            if not CurrentCamera then
                return
            end

            local LootyMap = workspace:FindFirstChild("LootyMap")
            local Lots = LootyMap and LootyMap:FindFirstChild("Lots")
            local Position = CurrentCamera.CFrame.Position

            for i, v in ipairs(u36) do
                v1 = Lots and Lots:FindFirstChild(v[1])
                v7 = v1 and v1:FindFirstChild(v[2])
                local u54 = v7

                if u54 then
                    u54 = v7:FindFirstChild(v[3])
                end

                if not u54
                    or not u54:IsA("MeshPart")
                    or u54.MeshId ~= "rbxassetid://138043666255099" then
                    u54 = nil
                end

                local u97 = u49[i]

                if u97 and u97.source ~= u54 then
                    v7 = u49[i]

                    if v7 then
                        u49[i] = nil
                        v7.ancestry:Disconnect()

                        if v7.far then
                            if v7.source.LocalTransparencyModifier == 1 then
                                v7.source.LocalTransparencyModifier = v7.base
                            end

                            v7.far = false
                        end

                        if v7.visual then
                            v7.visual.Parent = nil
                        end

                        if v7.visual then
                            v7.visual:Destroy()
                        end
                    end

                    u97 = nil
                end

                if u54 then
                    if not u97 then
                        u97 = {far = false, source = u54}
                        u49[i] = u97
                        u97.ancestry = u54.AncestryChanged:Connect(function()
                            -- Line: 99
                            -- upvalues: u49 (upval), i (val), u97 (ref), u54 (ref)
                            if u49[i] == u97 and not u54:IsDescendantOf(workspace) then
                                local v1 = u49[i]

                                if not v1 then
                                    return
                                end

                                u49[i] = nil
                                v1.ancestry:Disconnect()

                                if v1.far then
                                    if v1.source.LocalTransparencyModifier == 1 then
                                        v1.source.LocalTransparencyModifier = v1.base
                                    end

                                    v1.far = false
                                end

                                if v1.visual then
                                    v1.visual.Parent = nil
                                end

                                if v1.visual then
                                    v1.visual:Destroy()
                                end
                            end
                        end)
                    end

                    v1 = u54.CFrame:PointToObjectSpace(Position)
                    v2 = u54.Size * 0.5
                    v3 = math.max((math.abs(v1.X)) - v2.X, 0)
                    v4 = math.max((math.abs(v1.Y)) - v2.Y, 0)
                    v5 = math.max((math.abs(v1.Z)) - v2.Z, 0)
                    v2 = if not u97.far then 96 else 82
                    v6 = v3 * v3 + v4 * v4 + v5 * v5
                    v1 = v2 * v2 <= v6

                    if v1 ~= u97.far then
                        if not v1 then
                            v6 = u97

                            if v6.far then
                                if v6.source.LocalTransparencyModifier == 1 then
                                    v6.source.LocalTransparencyModifier = v6.base
                                end

                                v6.far = false
                            end

                            if v6.visual then
                                v6.visual.Parent = nil
                            end
                        else
                            drawFar(u97)
                        end
                    end
                end
            end
        end

        u74 = false
        success = pcall(function() -- Line: 119; upvalues: ContentProvider (val), DistantSurface (val), u74 (ref)
            ContentProvider:PreloadAsync(
                {DistantSurface},
                function(a1, a2) -- Line: 120; upvalues: DistantSurface (upval), u74 (upval)
                    if a1 == DistantSurface.MeshId then
                        u74 = a2 == Enum.AssetFetchStatus.Success
                    end
                end
            )
        end)

        if not u56 then
            return
        end

        if success and u74 then
            Folder.Parent = workspace
            update()

            u83 = 0
            u55 = (RunService.Heartbeat:Connect(function(a1) -- Line: 132; upvalues: u83 (ref), update (val)
                u83 = u83 + a1

                if u83 >= 0.15 then
                    u83 = 0
                    update()
                end
            end))

            return
        end

        stop()
    end
end