-- Instance: Players.NebulaHub_041.PlayerScripts.LS_TrailerCamera
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.LS_TrailerCamera
-- Decompile time: 6.10 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

if not require(ReplicatedStorage:WaitForChild("RobRushPlace")).isSands then
    return
end

local LocalPlayer = Players.LocalPlayer
local u28 = workspace:WaitForChild("LS_Homes")
local u30 = RaycastParams.new()
u30.FilterType = Enum.RaycastFilterType.Include
u30.RespectCanCollide = true
local u33 = nil
local u34 = nil
local u35 = nil
local u36 = nil
local u37 = nil
local u38 = (-1 / 0)
local u39 = Vector3.new(0, 0, 0)
local u40 = nil
local u41 = nil
local u42 = nil
local u43 = nil

local function selectTrailer(a1, a2)
    -- Line: 18
    -- upvalues: u28 (val), u33 (ref), u43 (ref), u30 (val), u34 (ref), u35 (ref), u36 (ref), u37 (ref), u39 (ref)
    -- upvalues: u38 (ref)
    local Blocker, LS_Door, Magnitude, hm_Trailer_Interior__0027__CP, hm_Trailer_Interior__0028__CP,
        hm_Trailer_Interior__0029__CP
    local v1 = a2
    local v2 = nil
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6 = nil
    local v7 = a1

    for i, j in u28:GetChildren() do
        hm_Trailer_Interior__0027__CP = j:FindFirstChild("hm_Trailer_Interior__0027__CP")
        hm_Trailer_Interior__0028__CP = j:FindFirstChild("hm_Trailer_Interior__0028__CP")
        hm_Trailer_Interior__0029__CP = j:FindFirstChild("hm_Trailer_Interior__0029__CP")
        LS_Door = j:FindFirstChild("LS_Door")
        Blocker = LS_Door and LS_Door:FindFirstChild("Blocker")

        if hm_Trailer_Interior__0027__CP
            and hm_Trailer_Interior__0028__CP
            and hm_Trailer_Interior__0029__CP
            and Blocker then
            Magnitude = ((hm_Trailer_Interior__0027__CP.CFrame:PointToObjectSpace(v7):Abs()) - hm_Trailer_Interior__0027__CP.Size * 0.5):Max((Vector3.new(0, 0, 0))).Magnitude

            if Magnitude < v1 then
                v1 = Magnitude
                v2 = j
                v3 = hm_Trailer_Interior__0028__CP
                v4 = hm_Trailer_Interior__0027__CP
                v5 = hm_Trailer_Interior__0029__CP
                v6 = Blocker
            end
        end
    end

    if v2 ~= u33 then
        u43 = nil
        u30.FilterDescendantsInstances = if not v2 then {} else {v2}
    end

    u33 = v2
    u34 = v3
    u35 = v4
    u36 = v5
    u37 = v6
    local v8 = time()
    u39 = v7
    u38 = v8
end

local u45 = {}
u45[1] = (Vector3.new(1, 0, 0))
u45[2] = (Vector3.new(0, 1, 0))
u45[3] = (Vector3.new(0, 0, 1))
local u49 = {-1, 1}

local function shellLimit(a1, a2, a3, a4, a5, a6)
    -- Line: 45
    -- upvalues: u35 (ref), u34 (ref), u36 (ref), u45 (val), u49 (val), u37 (ref)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local CFrame = u35.CFrame
    local v13 = CFrame:PointToObjectSpace(u34.Position)
    local v14 = v13.Y + u34.Size.Y * 0.5
    local v15 = CFrame:PointToObjectSpace(u36.Position).Y - u36.Size.Y * 0.5
    local v16 = Vector3.new(math.max(-u35.Size.X * 0.5, v13.X - u34.Size.X * 0.5), v14, (math.max(-u35.Size.Z * 0.5, v13.Z - u34.Size.Z * 0.5)))
    v14 = Vector3.new(math.min(u35.Size.X * 0.5, v13.X + u34.Size.X * 0.5), v15, (math.min(u35.Size.Z * 0.5, v13.Z + u34.Size.Z * 0.5)))
    local v17 = (v16 + v14) * 0.5
    local v18 = (v14 - v16) * 0.5
    v16 = CFrame:PointToObjectSpace(a1) - v17
    v15 = CFrame:VectorToObjectSpace(a2)
    v14 = CFrame:VectorToObjectSpace(a4.RightVector):Abs()
    v13 = CFrame:VectorToObjectSpace(a4.UpVector):Abs()
    local v19 = CFrame:VectorToObjectSpace(a4.ZVector):Abs()
    local v20 = nil
    local v21 = nil
    local v22, v23, v24, v25 = a3, a5, a6, a4

    for i, j in u45, v20, v21 do
        v1 = v15:Dot(j)
        v2 = math.abs(v1)

        if not (v2 < 0.0001) then
            v2 = v18:Dot(j)
            v3 = v16:Dot(j)
            v4 = v23 * v14:Dot(j) + v24 * v13:Dot(j) + 0.2 * v19:Dot(j) + 0.02
            v5 = nil
            v6 = nil

            for k, n in u49, v5, v6 do
                v7 = (n * v2 - v3) / v1
                v8 = v7 - v4 / math.abs(v1)

                if not (v7 <= 0) and not (v22 <= v8) then
                    v9 = v16 + v15 * v7
                    v7 = v9:Abs() - v18
                    v10 = math.max(v7.X, v7.Y, v7.Z)

                    if not (v10 > 0.015) then
                        if j ~= Vector3.new(1, 0, 0)
                            or (u37.Parent:GetAttribute("Open") or 0) == 0 then
                            v22 = math.max(0, v8)
                        else
                            v7 = u37.CFrame:PointToObjectSpace((CFrame:PointToWorldSpace(v9 + v17)))
                            v10 = u37.CFrame:VectorToObjectSpace(v25.RightVector):Abs()
                            v11 = u37.CFrame:VectorToObjectSpace(v25.UpVector):Abs()
                            v12 = u37.CFrame:VectorToObjectSpace(v25.ZVector):Abs()

                            if not ((math.abs(v7.Z)) < 1)
                                or not ((math.abs(v7.X)) + v10.X * v23
                                    + v11.X * v24
                                    + v12.X * 0.2
                                    < u37.Size.X * 0.5)
                                or not ((math.abs(v7.Y)) + v10.Y * v23
                                    + v11.Y * v24
                                    + v12.Y * 0.2
                                    < u37.Size.Y * 0.5) then
                                v22 = math.max(0, v8)
                            end
                        end
                    end
                end
            end
        end
    end

    return v22
end

local Value = Enum.RenderPriority.Camera.Value

RunService:BindToRenderStep(
    "LSBeforeTrailerCamera",
    Value - 1,
    function() -- Line: 94; upvalues: u42 (ref), u40 (ref), u41 (ref)
        local CurrentCamera = workspace.CurrentCamera

        if u42 and CurrentCamera == u40 and CurrentCamera.CFrame:FuzzyEq(u42, 0.0001) then
            CurrentCamera.CFrame = u41
        end

        u42 = nil
    end
)

RunService:BindToRenderStep(
    "LSFitTrailerCamera",
    Value + 1,
    function(a1)
        -- Line: 100
        -- upvalues: LocalPlayer (val), u43 (ref), u38 (ref), u39 (ref), u33 (ref), u35 (ref), selectTrailer (val)
        -- upvalues: u34 (ref), u36 (ref), u37 (ref), shellLimit (val), u30 (val), u41 (ref), u40 (ref), u42 (ref)
        local CurrentCamera = workspace.CurrentCamera
        local Character = LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

        if CurrentCamera
            and Humanoid
            and CurrentCamera.CameraType == Enum.CameraType.Custom
            and CurrentCamera.CameraSubject == Humanoid
            and not Humanoid.SeatPart
            and LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
            local CFrame = CurrentCamera.CFrame
            local Position = CurrentCamera.Focus.Position
            local v1 = CFrame.Position - Position
            local Magnitude = v1.Magnitude

            if Magnitude < 1 then
                u43 = nil
                return
            end

            local v2 = math.max(Magnitude, LocalPlayer.CameraMaxZoomDistance) + 2

            if 0.3 < time() - u38
                or 5 < (u39 - Position).Magnitude
                or u33 and u35.Parent ~= u33 then
                selectTrailer(Position, v2)
            end

            if u33 and u34.Parent == u33 and u36.Parent == u33 and u37.Parent then
                local v3
                v2 = v1 / Magnitude
                local v4 = (math.abs(CurrentCamera.NearPlaneZ))
                    * math.tan((math.rad(CurrentCamera.FieldOfView)) * 0.5)
                v1 = math.max(0.2, v4)
                local v5 = math.max(0.2, v4 * CurrentCamera.ViewportSize.X / (math.max(1, CurrentCamera.ViewportSize.Y)))
                v4 = shellLimit(Position, v2, Magnitude, CFrame, v5, v1)

                if v4 > 0.01 then
                    v3 = workspace:Spherecast(Position, 0.18, v2 * v4, u30)

                    if v3 then
                        v4 = math.max(0, v3.Distance - 0.035)
                    end
                end

                if v4 > 0.01 then
                    v3 = CFrame.Rotation + Position
                    local v6 = workspace:Blockcast(v3, Vector3.new(v5 * 2, v1 * 2, 0.4), v2 * v4, u30)

                    if v6 then
                        v4 = math.max(0, v6.Distance - 0.035)
                    end
                end

                v5 = v4

                if u43 and u43 < v4 then
                    v5 = v4 - (v4 - u43) * math.exp(-18 * a1)
                end

                if Magnitude - v5 < 0.015 then
                    u43 = nil
                    return
                end

                u43 = v5
                u41 = CFrame
                u40 = CurrentCamera
                u42 = CFrame + v2 * (v5 - Magnitude)
                CurrentCamera.CFrame = u42

                return
            end

            u43 = nil

            return
        end

        u43 = nil
    end
)