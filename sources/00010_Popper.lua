-- Instance: StarterPlayer.PlayerModule.CameraModule.ZoomController.Popper
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.CameraModule.ZoomController.Popper
-- Decompile time: 6.11 ms

local NearPlaneZ, v1, v2
local Players = game:GetService("Players")
local CommonUtils = require(script.Parent.Parent.Parent:WaitForChild("CommonUtils"))
local FlagUtil = CommonUtils.get("FlagUtil")
local CameraWrapper = CommonUtils.get("CameraWrapper")
local ConnectionUtil = CommonUtils.get("ConnectionUtil")
local u27 = FlagUtil.getUserFlag("UserCurrentCameraUpdate2")
local UserPlayerConnectionMemoryLeak = FlagUtil.getUserFlag("UserPlayerConnectionMemoryLeak")
local u34 = if not u27 then nil else CameraWrapper.new()
local CurrentCamera = if not u27 then game.Workspace.CurrentCamera else nil

if u27 then
    u34:Enable()
end

local min = math.min
local tan = math.tan
local rad = math.rad
local u50 = RaycastParams.new()
u50.IgnoreWater = true
u50.FilterType = Enum.RaycastFilterType.Exclude
u50.RespectCanCollide = true
local u55 = RaycastParams.new()
u55.IgnoreWater = true
u55.FilterType = Enum.RaycastFilterType.Include
local u66 = if not UserPlayerConnectionMemoryLeak then nil else ConnectionUtil.new()

local function getTotalTransparency(a1) -- Line: 41
    return 1 - (1 - a1.Transparency) * (1 - a1.LocalTransparencyModifier)
end

local u69 = nil
local u70 = nil

if not u27 then
    local function updateProjection_2()
        -- Line: 71
        -- upvalues: CurrentCamera (ref), rad (val), u70 (ref), tan (val), u69 (ref)
        local v1 = rad(CurrentCamera.FieldOfView)
        local ViewportSize = CurrentCamera.ViewportSize
        local v2 = ViewportSize.X / ViewportSize.Y
        u70 = tan(v1 / 2) * 2
        u69 = v2 * u70
    end

    ;(CurrentCamera:GetPropertyChangedSignal("FieldOfView")):Connect(updateProjection_2)
    ;(CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(updateProjection_2)

    v2 = rad(CurrentCamera.FieldOfView)
    local ViewportSize_2 = CurrentCamera.ViewportSize
    local v3 = ViewportSize_2.X / ViewportSize_2.Y
    u70 = tan(v2 / 2) * 2
    u69 = v3 * u70
    NearPlaneZ = CurrentCamera.NearPlaneZ

    ;(CurrentCamera:GetPropertyChangedSignal("NearPlaneZ")):Connect(function()
        -- Line: 85
        -- upvalues: NearPlaneZ (ref), CurrentCamera (ref)
        NearPlaneZ = CurrentCamera.NearPlaneZ
    end)
else
    local function updateProjection() -- Line: 49; upvalues: u34 (val), rad (val), u70 (ref), tan (val), u69 (ref)
        local v1 = u34:getCamera()
        local v2 = rad(v1.FieldOfView)
        local ViewportSize = v1.ViewportSize
        v1 = ViewportSize.X / ViewportSize.Y
        u70 = tan(v2 / 2) * 2
        u69 = v1 * u70
    end

    u34:Connect("FieldOfView", updateProjection)
    u34:Connect("ViewportSize", updateProjection)

    v2 = u34:getCamera()
    local v4 = rad(v2.FieldOfView)
    local ViewportSize = v2.ViewportSize
    v2 = ViewportSize.X / ViewportSize.Y
    u70 = tan(v4 / 2) * 2
    u69 = v2 * u70
    NearPlaneZ = u34:getCamera().NearPlaneZ

    u34:Connect(
        "NearPlaneZ",
        function() -- Line: 65; upvalues: NearPlaneZ (ref), u34 (val)
            NearPlaneZ = u34:getCamera().NearPlaneZ
        end
    )
end

local u153 = {}
local u154 = {}

local function refreshIgnoreList() -- Line: 95; upvalues: u153 (ref), u154 (val)
    local v1 = 1
    u153 = {}

    for k, v in pairs(u154) do
        u153[v1] = v
        v1 = v1 + 1
    end
end

local function playerAdded(a1)
    -- Line: 104
    -- upvalues: u154 (val), u153 (ref), UserPlayerConnectionMemoryLeak (val), u66 (val)
    local function characterAdded(a1_2) -- Line: 105; upvalues: u154 (upval), a1 (val), u153 (upval)
        u154[a1] = a1_2
        local v1 = 1
        u153 = {}

        for k, v in pairs(u154) do
            u153[v1] = v
            v1 = v1 + 1
        end
    end

    local function characterRemoving() -- Line: 109; upvalues: u154 (upval), a1 (val), u153 (upval)
        u154[a1] = nil
        local v1 = 1
        u153 = {}

        for k, v in pairs(u154) do
            u153[v1] = v
            v1 = v1 + 1
        end
    end

    if not UserPlayerConnectionMemoryLeak then
        a1.CharacterAdded:Connect(characterAdded)
        a1.CharacterRemoving:Connect(characterRemoving)
    else
        u66:trackConnection(("%*CharacterAdded"):format(a1.UserId), (a1.CharacterAdded:Connect(characterAdded)))
        u66:trackConnection(("%*CharacterRemoving"):format(a1.UserId), (a1.CharacterRemoving:Connect(characterRemoving)))
    end

    if a1.Character then
        u154[a1] = a1.Character
        local v1 = 1
        u153 = {}

        for k, v in pairs(u154) do
            u153[v1] = v
            v1 = v1 + 1
        end
    end
end

Players.PlayerAdded:Connect(playerAdded)

Players.PlayerRemoving:Connect(function(a1)
    -- Line: 133
    -- upvalues: u154 (val), u153 (ref), UserPlayerConnectionMemoryLeak (val), u66 (val)
    u154[a1] = nil
    local v1 = 1
    u153 = {}

    for k, v in pairs(u154) do
        u153[v1] = v
        v1 = v1 + 1
    end

    if UserPlayerConnectionMemoryLeak then
        u66:disconnect((("%*CharacterAdded"):format(a1.UserId)))
        u66:disconnect((("%*CharacterRemoving"):format(a1.UserId)))
    end
end)

for i, v in ipairs(Players:GetPlayers()) do
    playerAdded(v)
end

local v5 = 1
u153 = {}

for k, i2 in pairs(u154) do
    u153[v5] = i2
    v5 = v5 + 1
end

local u206 = nil
local u207 = nil

if not u27 then
    (CurrentCamera:GetPropertyChangedSignal("CameraSubject")):Connect(function()
        -- Line: 184
        -- upvalues: CurrentCamera (ref), u207 (ref)
        local CameraSubject = CurrentCamera.CameraSubject

        if CameraSubject:IsA("Humanoid") then
            u207 = CameraSubject.RootPart
            return
        end

        if CameraSubject:IsA("BasePart") then
            u207 = CameraSubject
            return
        end

        u207 = nil
    end)
else
    u34:Connect(
        "CameraSubject",
        function() -- Line: 173; upvalues: u34 (val), u207 (ref)
            local CameraSubject = u34:getCamera().CameraSubject

            if CameraSubject and CameraSubject:IsA("Humanoid") then
                u207 = CameraSubject.RootPart
                return
            end

            if CameraSubject and CameraSubject:IsA("BasePart") then
                u207 = CameraSubject
                return
            end

            u207 = nil
        end
    )
end

local function canOcclude(a1) -- Line: 196; upvalues: u206 (ref)
    local v1 = false

    if 1 - (1 - a1.Transparency) * (1 - a1.LocalTransparencyModifier) < 0.25 then
        v1 = false

        if u206 ~= (a1:GetRootPart() or a1) then
            v1 = not a1:IsA("TrussPart")
        end
    end

    return v1
end

local u226 = {}
v5 = Vector2.new(0.4, 0)
local v6 = Vector2.new(-0.4, 0)
local v7 = Vector2.new(0, -0.4)
local v8 = Vector2.new(0, 0.4)
u226[1] = v5
u226[2] = v6
u226[3] = v7
u226[4] = v8
u226[5] = Vector2.new(0, 0.2)

local function getCollisionPoint(a1, a2) -- Line: 222; upvalues: u50 (val), u153 (ref)
    u50.FilterDescendantsInstances = u153
    local v1 = workspace:Raycast(a1, a2, u50)

    if v1 then
        return v1.Position, true
    end

    return a1 + a2, false
end

local function queryPoint(a1, a2, a3, a4)
    -- Line: 235
    -- upvalues: NearPlaneZ (ref), u50 (val), u153 (ref), u206 (ref), u55 (val)
    local Instance, Magnitude, Position, v1, v2
    debug.profilebegin("queryPoint")

    local v3 = a3 + NearPlaneZ
    local v4 = a1 + a2 * v3
    local v5 = (1 / 0)
    local v6 = (1 / 0)
    local v7 = a1
    local v8 = 0
    u50.FilterDescendantsInstances = u153
    local v9, v10, v11 = a1, a4, a2

    repeat
        v2 = workspace:Raycast(v7, v4 - v7, u50)

        if not v2 then
            break
        end

        v8 = v8 + 1
        Instance = v2.Instance
        Position = v2.Position
        Magnitude = (Position - v9).Magnitude

        if not (v8 >= 64) then
            v1 = false

            if 1 - (1 - Instance.Transparency) * (1 - Instance.LocalTransparencyModifier) < 0.25 then
                v1 = false

                if u206 ~= (Instance:GetRootPart() or Instance) then
                    v1 = not Instance:IsA("TrussPart")
                end
            end

            if v1 then
                u55.FilterDescendantsInstances = {Instance}

                if not workspace:Raycast(v4, Position - v4, u55) then
                    v6 = Magnitude
                elseif if not v10 then
                    false
                else
                    workspace:Raycast(v10, v4 - v10, u55)
                        or workspace:Raycast(v4, v10 - v4, u55) then
                    v6 = Magnitude
                elseif v3 < v5 then
                    v5 = Magnitude
                end
            end
        else
            v6 = Magnitude
        end

        u50:AddToFilter(Instance)

        v7 = Position - v11 * 0.001
    until v6 < (1 / 0) or not Instance

    debug.profileend()

    return v5 - NearPlaneZ, v6 - NearPlaneZ
end

local function queryViewport(a1, a2)
    -- Line: 296
    -- upvalues: CurrentCamera (ref), u27 (val), u34 (val), u69 (ref), u70 (ref), NearPlaneZ (ref), queryPoint (val)
    local v1, v2, v3, v4
    debug.profilebegin("queryViewport")

    local Position = a1.Position
    local rightVector = a1.rightVector
    local upVector = a1.upVector
    local v5 = -a1.lookVector
    CurrentCamera = if not u27 then CurrentCamera else u34:getCamera()
    local ViewportSize = CurrentCamera.ViewportSize
    local v6 = (1 / 0)
    local v7 = (1 / 0)

    for i = 0, 1 do
        v1 = rightVector * ((i - 0.5) * u69)

        for j = 0, 1 do
            v2 = upVector * ((j - 0.5) * u70)
            v3, v4 = queryPoint(Position + NearPlaneZ * (v1 + v2), v5, a2, CurrentCamera:ViewportPointToRay(ViewportSize.x * i, ViewportSize.y * j).Origin)

            if v4 < v6 then
                v6 = v4
            end

            if v3 < v7 then
                v7 = v3
            end
        end
    end

    debug.profileend()

    return v7, v6
end

local function testPromotion(a1, a2, a3)
    -- Line: 336
    -- upvalues: u50 (val), u153 (ref), min (val), queryPoint (val), u226 (val)
    local Position_4, v1, v2, v3
    debug.profilebegin("testPromotion")

    local Position = a1.Position
    local rightVector = a1.rightVector
    local upVector = a1.upVector
    local v4 = -a1.lookVector

    debug.profilebegin("extrapolate")

    local v5 = a3.posVelocity * 1.25
    u50.FilterDescendantsInstances = u153
    local v6 = workspace:Raycast(Position, v5, u50)
    local Position_2 = if not v6 then Position + v5 else v6.Position

    for i = 0, (min(1.25, a3.rotVelocity.magnitude + (Position_2 - Position).Magnitude / a3.posVelocity.magnitude)), 0.0625 do
        v1 = a3.extrapolate(i)

        if a2 <= queryPoint(v1.Position, -v1.lookVector, a2) then
            return false
        end
    end

    debug.profileend()
    debug.profilebegin("testOffsets")

    for i2, v in ipairs(u226) do
        v2 = rightVector * v.x + upVector * v.y
        u50.FilterDescendantsInstances = u153
        v3 = workspace:Raycast(Position, v2, u50)
        Position_4 = if not v3 then Position + v2 else v3.Position

        if queryPoint(Position_4, (Position + v4 * v7 - Position_4).Unit, v7) == (1 / 0) then
            return false
        end
    end

    debug.profileend()
    debug.profileend()

    return true
end

return function(a1, a2, a3) -- Line: 385; upvalues: u206 (ref), u207 (ref), queryViewport (val), testPromotion (val)
    debug.profilebegin("popper")

    u206 = u207 and u207:GetRootPart() or u207
    local v1 = a2
    local v2, v3 = queryViewport(a1, a2)

    if v3 < v1 then
        v1 = v3
    end

    if v2 < v1 and testPromotion(a1, a2, a3) then
        v1 = v2
    end

    u206 = nil
    debug.profileend()

    return v1
end