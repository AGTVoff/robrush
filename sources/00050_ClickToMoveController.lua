-- Instance: StarterPlayer.PlayerModule.ControlModule.ClickToMoveController
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.ControlModule.ClickToMoveController
-- Decompile time: 19.55 ms

local success, err = pcall(function() -- Line: 10
    return UserSettings():IsUserFeatureEnabled("UserExcludeNonCollidableForPathfinding")
end)
local u4 = success and err
local success_2, err_2 = pcall(function() -- Line: 17
    return UserSettings():IsUserFeatureEnabled("UserClickToMoveSupportAgentCanClimb2")
end)
local u9 = success_2 and err_2
local UserInputService = game:GetService("UserInputService")
local u20 = game:GetService("PathfindingService")
local v1 = game:GetService("Players")

game:GetService("Debris")

local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local FlagUtil = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil")
local u62 = FlagUtil.getUserFlag("UserPSIASClickToMoveRelaxTeleport")
local UserPlayerScriptsRefactor2 = FlagUtil.getUserFlag("UserPlayerScriptsRefactor2")
local UserDoubleJumpButtonFix = FlagUtil.getUserFlag("UserDoubleJumpButtonFix")
local CharacterContext = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CharacterContext")
local u85 = CharacterContext:WaitForChild("ClickToMoveAction")
local ClickToMovePositionAction = CharacterContext:WaitForChild("ClickToMovePositionAction")
local u90 = true
local u91 = true
local u92 = false
local u93 = 1
local u94 = 8
local LocalPlayer = v1.LocalPlayer
local u104 = require(script.Parent:WaitForChild("ClickToMoveDisplay"))
local u106 = RaycastParams.new()
u106.FilterType = Enum.RaycastFilterType.Exclude
local u108 = {}

local function findPlayerHumanoid(a1) -- Line: 66; upvalues: u108 (val); types: a1: userdata
    local Character = a1 and a1.Character

    if not Character then
        return
    end

    local v1 = u108[a1]

    if v1 and v1.Parent == Character then
        return v1
    end

    u108[a1] = nil
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        u108[a1] = Humanoid
    end

    return Humanoid
end

local u110 = nil
local u111 = nil
local u112 = nil
local u113 = nil

local function GetCharacter() -- Line: 90; upvalues: LocalPlayer (val)
    return LocalPlayer and LocalPlayer.Character
end

local function UpdateIgnoreTag(a1)
    -- Line: 94
    -- upvalues: u111 (ref), u112 (ref), u113 (ref), u110 (ref), LocalPlayer (val), CollectionService (val)
    if a1 == u111 then
        return
    end

    if u112 then
        u112:Disconnect()

        u112 = nil
    end

    if u113 then
        u113:Disconnect()

        u113 = nil
    end

    u111 = a1
    u110 = {LocalPlayer and LocalPlayer.Character}

    if u111 ~= nil then
        for i, v in ipairs((CollectionService:GetTagged(u111))) do
            table.insert(u110, v)
        end

        u112 = (CollectionService:GetInstanceAddedSignal(u111)):Connect(function(a1)
            -- Line: 114
            -- upvalues: u110 (upval)
            table.insert(u110, a1)
        end)
        u113 = (CollectionService:GetInstanceRemovedSignal(u111)):Connect(function(a1)
            -- Line: 118
            -- upvalues: u110 (upval)
            local v1 = #u110

            for i = 1, v1 do
                if u110[i] == a1 then
                    u110[i] = u110[#u110]
                    table.remove(u110)

                    return
                end
            end
        end)
    end
end

local function getIgnoreList() -- Line: 130; upvalues: u110 (ref), LocalPlayer (val)
    if u110 then
        return u110
    end

    u110 = {}
    assert(u110, "")

    local Character = LocalPlayer and LocalPlayer.Character
    table.insert(u110, Character)

    return u110
end

local function minV(a1, a2) -- Line: 140; types: a1: vector, a2: vector
    return (Vector3.new(math.min(a1.X, a2.X), math.min(a1.Y, a2.Y), (math.min(a1.Z, a2.Z))))
end

local function maxV(a1, a2) -- Line: 143
    return (Vector3.new(math.max(a1.X, a2.X), math.max(a1.Y, a2.Y), (math.max(a1.Z, a2.Z))))
end

local function getCollidableExtentsSize(a1) -- Line: 146; types: a1: userdata?
    if a1 ~= nil and a1.PrimaryPart ~= nil then
        local v1, v2, v3
        assert(a1, "")
        assert(a1.PrimaryPart, "")

        local v4 = a1.PrimaryPart.CFrame:Inverse()
        local v5 = Vector3.new((1 / 0), (1 / 0), (1 / 0))
        local v6 = Vector3.new((-1 / 0), (-1 / 0), (-1 / 0))

        for k, v in pairs(a1:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then
                v3 = v4 * v.CFrame
                v1 = Vector3.new(v.Size.X / 2, v.Size.Y / 2, v.Size.Z / 2)

                for i, i2 in ipairs({
                    Vector3.new(v1.X, v1.Y, v1.Z),
                    Vector3.new(v1.X, v1.Y, -v1.Z),
                    Vector3.new(v1.X, -v1.Y, v1.Z),
                    Vector3.new(v1.X, -v1.Y, -v1.Z),
                    Vector3.new(-v1.X, v1.Y, v1.Z),
                    Vector3.new(-v1.X, v1.Y, -v1.Z),
                    Vector3.new(-v1.X, -v1.Y, v1.Z),
                    (Vector3.new(-v1.X, -v1.Y, -v1.Z)),
                }) do
                    v1 = v3 * i2
                    v2 = v5
                    v5 = Vector3.new(math.min(v2.X, v1.X), math.min(v2.Y, v1.Y), (math.min(v2.Z, v1.Z)))
                    v2 = v6
                    v6 = Vector3.new(math.max(v2.X, v1.X), math.max(v2.Y, v1.Y), (math.max(v2.Z, v1.Z)))
                end
            end
        end

        v4 = v6 - v5

        if not (v4.X < 0) and not (v4.Y < 0) and not (v4.Z < 0) then
            return v4
        end

        return nil
    end
end

local function Pather(a1, a2, a3)
    -- Line: 185
    -- upvalues: u92 (ref), LocalPlayer (val), u108 (val), u93 (ref), u4 (val), getCollidableExtentsSize (val), u9 (val)
    -- upvalues: u20 (val), u90 (ref), u104 (val), u94 (ref), u62 (val), u106 (val), u110 (ref), Workspace (val)
    -- types: a3: boolean?
    local v1, v2, v3, v4
    local u3 = {}

    if a3 == nil then
        v1 = u92
        v2 = true
    else
        v1 = a3
        v2 = a3
    end

    u3.Cancelled = false
    u3.Started = false
    u3.Finished = Instance.new("BindableEvent")
    u3.PathFailed = Instance.new("BindableEvent")
    u3.PathComputing = false
    u3.PathComputed = false
    u3.OriginalTargetPoint = a1
    u3.TargetPoint = a1
    u3.TargetSurfaceNormal = a2
    u3.DiedConn = nil
    u3.SeatedConn = nil
    u3.BlockedConn = nil
    u3.TeleportedConn = nil
    u3.CurrentPoint = 0
    u3.HumanoidOffsetFromPath = Vector3.new(0, 0, 0)
    u3.CurrentWaypointPosition = nil
    u3.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
    u3.CurrentWaypointPlaneDistance = 0
    u3.CurrentWaypointNeedsJump = false
    u3.CurrentHumanoidPosition = Vector3.new(0, 0, 0)
    u3.CurrentHumanoidVelocity = 0
    u3.NextActionMoveDirection = Vector3.new(0, 0, 0)
    u3.NextActionJump = false
    u3.Timeout = 0
    local v5 = LocalPlayer
    local Character = v5 and v5.Character

    if not Character then
        v3 = nil
    else
        v4 = u108[v5]

        if not v4 or v4.Parent ~= Character then
            u108[v5] = nil
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                u108[v5] = Humanoid
            end

            v3 = Humanoid
        else
            v3 = v4
        end
    end

    u3.Humanoid = v3
    u3.OriginPoint = nil
    u3.AgentCanFollowPath = false
    u3.DirectPath = false
    u3.DirectPathRiseFirst = false
    u3.stopTraverseFunc = nil
    u3.setPointFunc = nil
    u3.pointList = nil
    local Humanoid_2 = u3.Humanoid and u3.Humanoid.RootPart

    if Humanoid_2 then
        local v6
        u3.OriginPoint = Humanoid_2.CFrame.Position
        v5 = 2
        local v7 = 5
        v4 = true
        local SeatPart = u3.Humanoid.SeatPart

        if not SeatPart or not SeatPart:IsA("VehicleSeat") then
            v6 = nil

            if u4 then
                local Character_2 = LocalPlayer and LocalPlayer.Character

                if Character_2 ~= nil then
                    v6 = getCollidableExtentsSize(Character_2)
                end
            end

            if v6 == nil then
                v6 = (LocalPlayer and LocalPlayer.Character):GetExtentsSize()
            end

            assert(v6, "")

            v5 = u93 * 0.5 * math.sqrt(v6.X * v6.X + v6.Z * v6.Z)
            v7 = u93 * v6.Y
            v4 = 0 < u3.Humanoid.JumpPower
            u3.AgentCanFollowPath = true
            u3.DirectPath = v1
            u3.DirectPathRiseFirst = u3.Humanoid.Sit
        else
            v6 = SeatPart:FindFirstAncestorOfClass("Model")

            if v6 then
                local PrimaryPart = v6.PrimaryPart
                v6.PrimaryPart = SeatPart

                if v2 then
                    local ExtentsSize = v6:GetExtentsSize()
                    v5 = u93 * 0.5
                        * math.sqrt(ExtentsSize.X * ExtentsSize.X + ExtentsSize.Z * ExtentsSize.Z)
                    v7 = u93 * ExtentsSize.Y
                    v4 = false
                    u3.AgentCanFollowPath = true
                    u3.DirectPath = v2
                end

                v6.PrimaryPart = PrimaryPart
            end
        end

        if not u9 then
            u3.pathResult = u20:CreatePath({AgentRadius = v5, AgentHeight = v7, AgentCanJump = v4})
        else
            u3.pathResult = u20:CreatePath({AgentCanClimb = true, AgentRadius = v5, AgentHeight = v7, AgentCanJump = v4})
        end
    end

    function u3.Cleanup(a1) -- Line: 314; upvalues: u3 (val)
        if u3.stopTraverseFunc then
            u3.stopTraverseFunc()

            u3.stopTraverseFunc = nil
        end

        if u3.BlockedConn then
            u3.BlockedConn:Disconnect()

            u3.BlockedConn = nil
        end

        if u3.DiedConn then
            u3.DiedConn:Disconnect()

            u3.DiedConn = nil
        end

        if u3.SeatedConn then
            u3.SeatedConn:Disconnect()

            u3.SeatedConn = nil
        end

        if u3.TeleportedConn then
            u3.TeleportedConn:Disconnect()

            u3.TeleportedConn = nil
        end

        u3.Started = false
    end

    function u3.Cancel(a1) -- Line: 343; upvalues: u3 (val)
        u3.Cancelled = true
        u3:Cleanup()
    end

    function u3.IsActive(a1) -- Line: 348; upvalues: u3 (val)
        return u3.AgentCanFollowPath and u3.Started and not u3.Cancelled
    end

    function u3.OnPathInterrupted(a1) -- Line: 352; upvalues: u3 (val)
        u3.Cancelled = true
        u3:OnPointReached(false)
    end

    function u3.ComputePath(a1) -- Line: 358; upvalues: u3 (val)
        if not u3.OriginPoint then
            return
        end

        if not u3.PathComputed and not u3.PathComputing then
            u3.PathComputing = true

            if u3.AgentCanFollowPath then
                if not u3.DirectPath then
                    u3.pathResult:ComputeAsync(u3.OriginPoint, u3.TargetPoint)

                    u3.pointList = u3.pathResult:GetWaypoints()
                    u3.BlockedConn = u3.pathResult.Blocked:Connect(function(a1) -- Line: 377; upvalues: u3 (upval)
                        u3:OnPathBlocked(a1)
                    end)
                    u3.PathComputed = u3.pathResult.Status == Enum.PathStatus.Success
                else
                    u3.pointList = {
                        PathWaypoint.new(u3.OriginPoint, Enum.PathWaypointAction.Walk),
                        (PathWaypoint.new(u3.TargetPoint, u3.DirectPathRiseFirst and Enum.PathWaypointAction.Jump or Enum.PathWaypointAction.Walk)),
                    }
                    u3.PathComputed = true
                end
            end

            u3.PathComputing = false
        end
    end

    function u3.IsValidPath(a1) -- Line: 387; upvalues: u3 (val)
        u3:ComputePath()
        return u3.PathComputed and u3.AgentCanFollowPath
    end

    u3.Recomputing = false

    function u3.OnPathBlocked(a1, a2) -- Line: 393; upvalues: u3 (val), u90 (upval), u104 (upval)
        if u3.CurrentPoint <= a2 and not u3.Recomputing then
            u3.Recomputing = true

            if u3.stopTraverseFunc then
                u3.stopTraverseFunc()

                u3.stopTraverseFunc = nil
            end

            u3.OriginPoint = u3.Humanoid.RootPart.CFrame.Position
            u3.pathResult:ComputeAsync(u3.OriginPoint, u3.TargetPoint)

            u3.pointList = u3.pathResult:GetWaypoints()

            if #u3.pointList > 0 then
                u3.HumanoidOffsetFromPath = u3.pointList[1].Position - u3.OriginPoint
            end

            u3.PathComputed = u3.pathResult.Status == Enum.PathStatus.Success

            if u90 then
                local v1, v2 = u104.CreatePathDisplay(u3.pointList)
                u3.stopTraverseFunc = v1
                u3.setPointFunc = v2
            end

            if not u3.PathComputed then
                u3.PathFailed:Fire()
                u3:Cleanup()
            else
                u3.CurrentPoint = 1
                u3:OnPointReached(true)
            end

            u3.Recomputing = false
        end
    end

    function u3.OnRenderStepped(a1, a2) -- Line: 429; upvalues: u3 (val), u94 (upval); types: a1: table, a2: number
        if u3.Started and not u3.Cancelled then
            u3.Timeout = u3.Timeout + a2
            local Timeout = u3.Timeout

            if u94 < Timeout then
                u3:OnPointReached(false)
                return
            end

            u3.CurrentHumanoidPosition = u3.Humanoid.RootPart.Position
                + u3.HumanoidOffsetFromPath
            u3.CurrentHumanoidVelocity = u3.Humanoid.RootPart.Velocity

            while u3.Started do
                if not u3:IsCurrentWaypointReached() then
                    break
                end

                u3:OnPointReached(true)
            end

            if u3.Started then
                u3.NextActionMoveDirection = u3.CurrentWaypointPosition - u3.CurrentHumanoidPosition

                if not (1e-06 < u3.NextActionMoveDirection.Magnitude) then
                    u3.NextActionMoveDirection = Vector3.new(0, 0, 0)
                else
                    u3.NextActionMoveDirection = u3.NextActionMoveDirection.Unit
                end

                if u3.CurrentWaypointNeedsJump then
                    u3.NextActionJump = true
                    u3.CurrentWaypointNeedsJump = false

                    return
                end

                u3.NextActionJump = false
            end
        end
    end

    function u3.IsCurrentWaypointReached(a1) -- Line: 467; upvalues: u3 (val)
        local v1

        if if u3.CurrentWaypointPlaneNormal == Vector3.new(0, 0, 0) then
            true
        else
            (u3.CurrentWaypointPlaneNormal:Dot(u3.CurrentHumanoidPosition))
                - u3.CurrentWaypointPlaneDistance
                < math.max(1, 0.0625 * -(u3.CurrentWaypointPlaneNormal:Dot(u3.CurrentHumanoidVelocity))) then
            u3.CurrentWaypointPosition = nil
            u3.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
            u3.CurrentWaypointPlaneDistance = 0
        end

        return v1
    end

    function u3.OnPointReached(a1, a2) -- Line: 494; upvalues: u3 (val)
        if a2 and not u3.Cancelled then
            if u3.setPointFunc then
                u3.setPointFunc(u3.CurrentPoint)
            end

            local v1 = u3.CurrentPoint + 1

            if #u3.pointList < v1 then
                if u3.stopTraverseFunc then
                    u3.stopTraverseFunc()
                end

                u3.Finished:Fire()
                u3:Cleanup()

                return
            end

            local v2 = u3.pointList[u3.CurrentPoint]
            local v3 = u3.pointList[v1]
            local State = u3.Humanoid:GetState()
            local v4 = true

            if State ~= Enum.HumanoidStateType.FallingDown then
                v4 = true

                if State ~= Enum.HumanoidStateType.Freefall then
                    v4 = State == Enum.HumanoidStateType.Jumping
                end
            end

            if v4 then
                local v5 = v3.Action == Enum.PathWaypointAction.Jump

                if not v5 and 1 < u3.CurrentPoint then
                    local v6 = v2.Position - u3.pointList[u3.CurrentPoint - 1].Position
                    local v7 = v3.Position - v2.Position
                    v5 = ((Vector2.new(v6.x, v6.z)).Unit:Dot((Vector2.new(v7.x, v7.z)).Unit))
                        < 0.996
                end

                if v5 then
                    u3.Humanoid.FreeFalling:Wait()
                    wait(0.1)
                end
            end

            u3:MoveToNextWayPoint(v2, v3, v1)

            return
        end

        u3.PathFailed:Fire()
        u3:Cleanup()
    end

    function u3.MoveToNextWayPoint(a1, a2, a3, a4)
        -- Line: 556
        -- upvalues: u3 (val), u9 (upval)
        -- types: a1: table, a2: userdata, a3: userdata, a4: number
        u3.CurrentWaypointPlaneNormal = a2.Position - a3.Position

        if not u9 or a3.Label ~= "Climb" then
            u3.CurrentWaypointPlaneNormal = Vector3.new(u3.CurrentWaypointPlaneNormal.X, 0, u3.CurrentWaypointPlaneNormal.Z)
        end

        if not (1e-06 < u3.CurrentWaypointPlaneNormal.Magnitude) then
            u3.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0)
            u3.CurrentWaypointPlaneDistance = 0
        else
            u3.CurrentWaypointPlaneNormal = u3.CurrentWaypointPlaneNormal.Unit
            u3.CurrentWaypointPlaneDistance = u3.CurrentWaypointPlaneNormal:Dot(a3.Position)
        end

        u3.CurrentWaypointNeedsJump = a3.Action == Enum.PathWaypointAction.Jump
        u3.CurrentWaypointPosition = a3.Position
        u3.CurrentPoint = a4
        u3.Timeout = 0
    end

    function u3.Start(a1, a2) -- Line: 589; upvalues: u3 (val), u104 (upval), u90 (upval), u62 (upval)
        if not u3.AgentCanFollowPath then
            u3.PathFailed:Fire()
            return
        end

        if u3.Started then
            return
        end

        u3.Started = true
        u104.CancelFailureAnimation()

        if u90 then
            if a2 == nil or a2 then
                local v1 = u3
                local v2 = u3
                local v3, v4 = u104.CreatePathDisplay(u3.pointList, u3.OriginalTargetPoint)
                v1.stopTraverseFunc = v3
                v2.setPointFunc = v4
            end
        end

        if not (#u3.pointList > 0) then
            u3.PathFailed:Fire()

            if u3.stopTraverseFunc then
                u3.stopTraverseFunc()
            end

            return
        end

        u3.HumanoidOffsetFromPath = Vector3.new(0, u3.pointList[1].Position.Y - u3.OriginPoint.Y, 0)
        u3.CurrentHumanoidPosition = u3.Humanoid.RootPart.Position + u3.HumanoidOffsetFromPath
        u3.CurrentHumanoidVelocity = u3.Humanoid.RootPart.Velocity
        u3.SeatedConn = u3.Humanoid.Seated:Connect(function(a1, a2) -- Line: 619; upvalues: u3 (upval)
            u3:OnPathInterrupted()
        end)
        u3.DiedConn = u3.Humanoid.Died:Connect(function() -- Line: 622; upvalues: u3 (upval)
            u3:OnPathInterrupted()
        end)

        if not u62 then
            u3.TeleportedConn = (u3.Humanoid.RootPart:GetPropertyChangedSignal("CFrame")):Connect(function()
                -- Line: 636
                -- upvalues: u3 (upval)
                u3:OnPathInterrupted()
            end)
        else
            u3.lastPosition = u3.Humanoid.RootPart.CFrame.Position
            u3.TeleportedConn = (u3.Humanoid.RootPart:GetPropertyChangedSignal("CFrame")):Connect(function()
                -- Line: 627
                -- upvalues: u3 (upval)
                local Position = u3.Humanoid.RootPart.CFrame.Position
                local Magnitude = (Position - u3.lastPosition).Magnitude
                u3.lastPosition = Position

                if u3.Humanoid.WalkSpeed < Magnitude then
                    u3:OnPathInterrupted()
                end
            end)
        end

        u3.CurrentPoint = 1
        u3:OnPointReached(true)
    end

    v3 = u3.TargetPoint + u3.TargetSurfaceNormal * 1.5

    if not u110 then
        u110 = {}
        assert(u110, "")

        local Character_4 = LocalPlayer and LocalPlayer.Character
        table.insert(u110, Character_4)
    end

    u106.FilterDescendantsInstances = u110
    v2 = Workspace:Raycast(v3, Vector3.new(-0, -50, -0), u106)

    if v2 then
        u3.TargetPoint = v2.Position
    end

    u3:ComputePath()

    return u3
end

local function CheckAlive() -- Line: 667; upvalues: LocalPlayer (val), u108 (val)
    local v1
    local v2 = LocalPlayer
    local Character = v2 and v2.Character

    if not Character then
        v1 = nil
    else
        local v3 = u108[v2]

        if not v3 or v3.Parent ~= Character then
            u108[v2] = nil
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                u108[v2] = Humanoid
            end

            v1 = Humanoid
        else
            v1 = v3
        end
    end

    v2 = false

    if v1 ~= nil then
        v2 = 0 < v1.Health
    end

    return v2
end

local function GetEquippedTool(a1) -- Line: 672; types: a1: userdata?
    if a1 ~= nil then
        for k, v in pairs(a1:GetChildren()) do
            if v:IsA("Tool") then
                return v
            end
        end
    end
end

local function DisconnectEvent(a1) -- Line: 682
    if a1 then
        a1:Disconnect()
    end
end

local function calculateLocalMoveVector(a1) -- Line: 688; upvalues: Workspace (val); types: a1: vector
    local v1
    local v2 = Vector3.new(a1.X, 0, a1.Z)

    if v2.Magnitude < 1e-06 then
        return Vector2.zero
    end

    local Unit = v2.Unit
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return Vector2.new(Unit.X, -Unit.Z)
    end

    _, v1 = CurrentCamera.CFrame:ToEulerAnglesYXZ()
    local v3 = (CFrame.Angles(0, v1, 0)):VectorToObjectSpace(Unit)

    return Vector2.new(v3.X, -v3.Z)
end

local u125 = {}
u125.__index = u125

function u125.new() -- Line: 708; upvalues: u125 (val), UserDoubleJumpButtonFix (val)
    local v1 = setmetatable(
        {},
        u125
    )
    v1.mouse2DownTime = tick()
    v1.mouse2DownPos = Vector2.new()
    v1.mouse2UpTime = tick()
    v1.humanoidDiedConn = nil
    v1.characterChildAddedConn = nil
    v1.onCharacterAddedConn = nil
    v1.characterChildRemovedConn = nil
    v1.renderSteppedConn = nil
    v1.menuOpenedConnection = nil
    v1.preferredInputChangedConnection = nil

    if not UserDoubleJumpButtonFix then
        v1.jumpEnabled = true
    end

    v1.clickPressedConn = nil
    v1.clickReleasedConn = nil
    v1.shouldCleanupPath = false
    v1.lastPatherJumped = false
    v1.data = nil
    v1.running = false

    return v1
end

local u127 = nil
local u128 = nil
local u129 = nil

function u125:CleanupPath() -- Line: 742; upvalues: u127 (ref), u128 (ref), u129 (ref)
    if u127 then
        u127:Cancel()

        u127 = nil
    end

    if u128 then
        u128:Disconnect()

        u128 = nil
    end

    if u129 then
        u129:Disconnect()

        u129 = nil
    end

    self.shouldCleanupPath = true
end

function u125:HandleMoveTo(a2, a3, a4, a5, a6)
    -- Line: 761
    -- upvalues: u127 (ref), u128 (ref), GetEquippedTool (val), u129 (ref), u91 (ref), u104 (val)
    self.shouldCleanupPath = false

    if u127 then
        self:CleanupPath()
    end

    u127 = a2
    a2:Start(a6)

    u128 = a2.Finished.Event:Connect(function()
        -- Line: 770
        -- upvalues: self (val), a4 (val), GetEquippedTool (upval), a5 (val)
        self:CleanupPath()

        if a4 then
            local v1 = GetEquippedTool(a5)

            if v1 then
                v1:Activate()
            end
        end
    end)
    u129 = a2.PathFailed.Event:Connect(function()
        -- Line: 779
        -- upvalues: self (val), a6 (val), u91 (upval), u127 (upval), u104 (upval), a3 (val)
        self:CleanupPath()

        if a6 == nil or a6 then
            if u91 and not (u127 and u127:IsActive()) then
                u104.PlayFailureAnimation()
            end

            u104.DisplayFailureWaypoint(a3)
        end
    end)
end

function u125.ShowPathFailedFeedback(a1, a2) -- Line: 791; upvalues: u127 (ref), u91 (ref), u104 (val)
    if u127 and u127:IsActive() then
        u127:Cancel()
    end

    if u91 then
        u104.PlayFailureAnimation()
    end

    u104.DisplayFailureWaypoint(a2)
end

function u125:OnTap(a2, a3)
    -- Line: 801
    -- upvalues: Workspace (val), LocalPlayer (val), u108 (val), u110 (ref), u106 (val), Pather (val)
    -- upvalues: GetEquippedTool (val)
    -- types: self: table, a2: table, a3: vector?
    local Instance_2, v1, v2, v3, v4
    local CurrentCamera = Workspace.CurrentCamera
    local Character = LocalPlayer.Character
    local v5 = LocalPlayer
    local Character_2 = v5 and v5.Character

    if not Character_2 then
        v2 = nil
    else
        v4 = u108[v5]

        if not v4 or v4.Parent ~= Character_2 then
            u108[v5] = nil
            local Humanoid = Character_2:FindFirstChildOfClass("Humanoid")

            if Humanoid then
                u108[v5] = Humanoid
            end

            v2 = Humanoid
        else
            v2 = v4
        end
    end

    local v6 = false

    if v2 ~= nil then
        v6 = 0 < v2.Health
    end

    if not v6 then
        return
    end

    if #a2 ~= 1 and not a3 then
        if #a2 >= 2 and CurrentCamera then
            v6 = GetEquippedTool(Character)

            if v6 then
                v6:Activate()
            end
        end

        return
    end

    if not CurrentCamera then
        return
    end

    v6 = CurrentCamera:ScreenPointToRay(a2[1].X, a2[1].Y)
    v5 = nil

    if not u110 then
        u110 = {}
        assert(u110, "")

        local Character_3 = LocalPlayer and LocalPlayer.Character
        table.insert(u110, Character_3)
    end

    v4 = u110 or {}
    local v7, v8 = a3, self

    repeat
        v1 = true
        u106.FilterDescendantsInstances = v4
        v3 = Workspace:Raycast(v6.Origin, v6.Direction * 1000, u106)

        if v3 then
            Instance_2 = v3.Instance

            if not Instance_2.CanCollide then
                repeat
                    v2 = Instance_2:FindFirstChildOfClass("Humanoid")
                    v5 = Instance_2
                    Instance_2 = Instance_2.Parent
                until v2 or not Instance_2

                if not v2 and Instance_2 then
                    v5 = nil
                    v1 = false

                    table.insert(v4, Instance_2)
                end
            end
        end
    until v1

    if v3 and Character then
        local Position = v3.Position

        if v7 then
            Position = v7
            v5 = nil
        end

        v8:CleanupPath()

        v2 = Pather(Position, v3.Normal)

        if v2:IsValidPath() then
            v8:HandleMoveTo(v2, Position, v5, Character)
            return
        end

        v2:Cleanup()
        v8:ShowPathFailedFeedback(Position)
    end
end

function u125:DisconnectEvents() -- Line: 874
    local humanoidDiedConn = self.humanoidDiedConn

    if humanoidDiedConn then
        humanoidDiedConn:Disconnect()
    end

    local characterChildAddedConn = self.characterChildAddedConn

    if characterChildAddedConn then
        characterChildAddedConn:Disconnect()
    end

    local onCharacterAddedConn = self.onCharacterAddedConn

    if onCharacterAddedConn then
        onCharacterAddedConn:Disconnect()
    end

    local renderSteppedConn = self.renderSteppedConn

    if renderSteppedConn then
        renderSteppedConn:Disconnect()
    end

    local characterChildRemovedConn = self.characterChildRemovedConn

    if characterChildRemovedConn then
        characterChildRemovedConn:Disconnect()
    end

    local menuOpenedConnection = self.menuOpenedConnection

    if menuOpenedConnection then
        menuOpenedConnection:Disconnect()
    end

    local preferredInputChangedConnection = self.preferredInputChangedConnection

    if preferredInputChangedConnection then
        preferredInputChangedConnection:Disconnect()
    end

    local clickPressedConn = self.clickPressedConn

    if clickPressedConn then
        clickPressedConn:Disconnect()
    end

    local clickReleasedConn = self.clickReleasedConn

    if clickReleasedConn then
        clickReleasedConn:Disconnect()
    end
end

function u125.OnPreferredInputChanged(a1) -- Line: 886; upvalues: LocalPlayer (val), UserInputService (val)
    local Character = LocalPlayer.Character

    if Character then
        local v1 = UserInputService.PreferredInput == Enum.PreferredInput.Touch

        for k, v in pairs(Character:GetChildren()) do
            if v:IsA("Tool") then
                v.ManualActivationOnly = v1
            end
        end
    end
end

function u125:OnCharacterAdded(a2)
    -- Line: 898
    -- upvalues: u85 (val), GuiService (val), ClickToMovePositionAction (val), UserPlayerScriptsRefactor2 (val)
    -- upvalues: u127 (ref), UserInputService (val)
    self:DisconnectEvents()

    self.clickPressedConn = u85.Pressed:Connect(function()
        -- Line: 901
        -- upvalues: GuiService (upval), ClickToMovePositionAction (upval), UserPlayerScriptsRefactor2 (upval)
        -- upvalues: self (val)
        local v1
        local GuiInset = GuiService:GetGuiInset()
        local State = ClickToMovePositionAction:GetState()

        if State.X == -1 and State.Y == -1 then
            return
        end

        if not UserPlayerScriptsRefactor2 then
            v1 = Vector2.new(State.X - GuiInset.X, State.Y - GuiInset.Y)
        else
            local Min = GuiService:GetInsetArea(Enum.ScreenInsets.None).Min
            v1 = Vector2.new(State.X + Min.X, State.Y + Min.Y)
        end

        self.mouse2DownPos = v1
        self.mouse2DownTime = tick()
    end)
    self.clickReleasedConn = u85.Released:Connect(function() -- Line: 917; upvalues: self (val), u127 (upval)
        self.mouse2UpTime = tick()
        local mouse2DownPos = self.mouse2DownPos

        if self.data and self.data.controlModule.actions.MoveAction then
            local v1 = u127
                or self.data.controlModule.actions.MoveAction:GetState().Magnitude <= 0

            if self.mouse2UpTime - self.mouse2DownTime < 0.25 and v1 then
                self:OnTap({mouse2DownPos})
            end
        end
    end)
    self.menuOpenedConnection = GuiService.MenuOpened:Connect(function() -- Line: 932; upvalues: self (val)
        self:CleanupPath()
    end)

    local function OnCharacterChildAdded(a1) -- Line: 936; upvalues: UserInputService (upval), self (val)
        if UserInputService.PreferredInput == Enum.PreferredInput.Touch and a1:IsA("Tool") then
            a1.ManualActivationOnly = true
        end

        if a1:IsA("Humanoid") then
            local humanoidDiedConn = self.humanoidDiedConn

            if humanoidDiedConn then
                humanoidDiedConn:Disconnect()
            end

            self.humanoidDiedConn = a1.Died:Connect(function() -- Line: 944
            end)
        end
    end

    self.characterChildAddedConn = a2.ChildAdded:Connect(function(a1)
        -- Line: 952
        -- upvalues: OnCharacterChildAdded (val)
        OnCharacterChildAdded(a1)
    end)
    self.characterChildRemovedConn = a2.ChildRemoved:Connect(function(a1)
        -- Line: 955
        -- upvalues: UserInputService (upval)
        if UserInputService.PreferredInput == Enum.PreferredInput.Touch and a1:IsA("Tool") then
            a1.ManualActivationOnly = false
        end
    end)

    for k, v in pairs(a2:GetChildren()) do
        OnCharacterChildAdded(v)
    end

    self.preferredInputChangedConnection = (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
        -- Line: 967
        -- upvalues: self (val)
        self:OnPreferredInputChanged()
    end)
end

function u125:Start() -- Line: 972
    self:Enable(true)
end

function u125.Stop(a1) -- Line: 976
    a1:Enable(false)
end

function u125:Enable(a2, a3, a4)
    -- Line: 981
    -- upvalues: LocalPlayer (val), UserDoubleJumpButtonFix (val), UserInputService (val), u85 (val)
    -- upvalues: ClickToMovePositionAction (val)
    -- types: self: table, a2: boolean, a3: boolean
    if not a2 then
        if self.running then
            self:DisconnectEvents()
            self:CleanupPath()

            if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                local Character_2 = LocalPlayer.Character

                if Character_2 then
                    for k, v in pairs(Character_2:GetChildren()) do
                        if v:IsA("Tool") then
                            v.ManualActivationOnly = false
                        end
                    end
                end
            end

            self.running = false
        end

        if not UserDoubleJumpButtonFix then
            if self.touchJumpController and not self.jumpEnabled then
                self.touchJumpController:Enable(true)
            end

            self.touchJumpController = nil
        end
    else
        if not self.running then
            if LocalPlayer.Character then
                self:OnCharacterAdded(LocalPlayer.Character)
            end

            self.onCharacterAddedConn = LocalPlayer.CharacterAdded:Connect(function(a1)
                -- Line: 987
                -- upvalues: self (val)
                self:OnCharacterAdded(a1)
            end)
            self.running = true
        end

        if not UserDoubleJumpButtonFix then
            self.touchJumpController = a4

            if self.touchJumpController then
                self.touchJumpController:Enable(self.jumpEnabled)
            end
        end
    end

    u85.Enabled = a2
    ClickToMovePositionAction.Enabled = a2
    self.wasdEnabled = a2 and a3 or false
    self.enabled = a2
end

function u125.Update(a1, a2, a3) -- Line: 1030; upvalues: u127 (ref), calculateLocalMoveVector (val)
    assert(a2.controlModule.actions.MoveAction)
    assert(a2.controlModule.actions.JumpAction)

    if not a1.data then
        a1.data = a2
    end

    local v1 = u127

    if v1 then
        local ClickToMoveScriptableBinding_3
        v1:OnRenderStepped(a3)

        if not u127 then
            if a1.lastPatherJumped then
                if a2.controlModule.actions.JumpAction:GetState() == true then
                    ClickToMoveScriptableBinding_3 = a2.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

                    if ClickToMoveScriptableBinding_3 then
                        ClickToMoveScriptableBinding_3:Fire(false)
                    end
                end

                a1.lastPatherJumped = false
            end
        elseif u127 == v1 then
            local v2 = calculateLocalMoveVector(v1.NextActionMoveDirection)
            local ClickToMoveScriptableBinding = a2.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding")

            if ClickToMoveScriptableBinding then
                ClickToMoveScriptableBinding:Fire(v2)
            end

            a2.controlModule.moveVector = v2

            if v1.NextActionJump then
                if a2.controlModule.actions.JumpAction:GetState() ~= true then
                    local ClickToMoveScriptableBinding_2 = a2.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

                    if ClickToMoveScriptableBinding_2 then
                        ClickToMoveScriptableBinding_2:Fire(true)
                    end
                end

                a1.lastPatherJumped = true
                a2.controlModule.isJumping = true
            elseif a1.lastPatherJumped then
                if a2.controlModule.actions.JumpAction:GetState() == true then
                    v2 = a2.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

                    if v2 then
                        v2:Fire(false)
                    end
                end

                a1.lastPatherJumped = false
                a2.controlModule.isJumping = false
            end
        elseif a1.lastPatherJumped then
            if a2.controlModule.actions.JumpAction:GetState() == true then
                ClickToMoveScriptableBinding_3 = a2.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

                if ClickToMoveScriptableBinding_3 then
                    ClickToMoveScriptableBinding_3:Fire(false)
                end
            end

            a1.lastPatherJumped = false
        end
    end

    if a1.shouldCleanupPath then
        a1.shouldCleanupPath = false
        local ClickToMoveScriptableBinding_4 = a2.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding")

        if ClickToMoveScriptableBinding_4 then
            ClickToMoveScriptableBinding_4:Fire(Vector2.zero)
        end

        a2.controlModule.moveVector = Vector2.zero
        a1.lastPatherJumped = false
        local ClickToMoveScriptableBinding_5 = a2.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding")

        if ClickToMoveScriptableBinding_5 then
            ClickToMoveScriptableBinding_5:Fire(false)
        end

        a2.controlModule.isJumping = false
    end
end

function u125.SetShowPath(a1, a2) -- Line: 1106; upvalues: u90 (ref)
    u90 = a2
end

function u125.GetShowPath(a1) -- Line: 1110; upvalues: u90 (ref)
    return u90
end

function u125.SetWaypointTexture(a1, a2) -- Line: 1114; upvalues: u104 (val)
    u104.SetWaypointTexture(a2)
end

function u125.GetWaypointTexture(a1) -- Line: 1118; upvalues: u104 (val)
    return u104.GetWaypointTexture()
end

function u125.SetWaypointRadius(a1, a2) -- Line: 1122; upvalues: u104 (val)
    u104.SetWaypointRadius(a2)
end

function u125.GetWaypointRadius(a1) -- Line: 1126; upvalues: u104 (val)
    return u104.GetWaypointRadius()
end

function u125.SetEndWaypointTexture(a1, a2) -- Line: 1130; upvalues: u104 (val)
    u104.SetEndWaypointTexture(a2)
end

function u125.GetEndWaypointTexture(a1) -- Line: 1134; upvalues: u104 (val)
    return u104.GetEndWaypointTexture()
end

function u125.SetWaypointsAlwaysOnTop(a1, a2) -- Line: 1138; upvalues: u104 (val)
    u104.SetWaypointsAlwaysOnTop(a2)
end

function u125.GetWaypointsAlwaysOnTop(a1) -- Line: 1142; upvalues: u104 (val)
    return u104.GetWaypointsAlwaysOnTop()
end

function u125.SetFailureAnimationEnabled(a1, a2) -- Line: 1146; upvalues: u91 (ref)
    u91 = a2
end

function u125.GetFailureAnimationEnabled(a1) -- Line: 1150; upvalues: u91 (ref)
    return u91
end

function u125.SetIgnoredPartsTag(a1, a2) -- Line: 1154; upvalues: UpdateIgnoreTag (val)
    UpdateIgnoreTag(a2)
end

function u125.GetIgnoredPartsTag(a1) -- Line: 1158; upvalues: u111 (ref)
    return u111
end

function u125.SetUseDirectPath(a1, a2) -- Line: 1162; upvalues: u92 (ref)
    u92 = a2
end

function u125.GetUseDirectPath(a1) -- Line: 1166; upvalues: u92 (ref)
    return u92
end

function u125.SetAgentSizeIncreaseFactor(a1, a2) -- Line: 1170; upvalues: u93 (ref); types: a1: table, a2: number
    u93 = a2 / 100 + 1
end

function u125.GetAgentSizeIncreaseFactor(a1) -- Line: 1174; upvalues: u93 (ref)
    return (u93 - 1) * 100
end

function u125.SetUnreachableWaypointTimeout(a1, a2) -- Line: 1178; upvalues: u94 (ref)
    u94 = a2
end

function u125.GetUnreachableWaypointTimeout(a1) -- Line: 1182; upvalues: u94 (ref)
    return u94
end

if not UserDoubleJumpButtonFix then
    function u125.SetUserJumpEnabled(a1, a2) -- Line: 1187
        a1.jumpEnabled = a2

        if a1.touchJumpController then
            a1.touchJumpController:Enable(a2)
        end
    end

    function u125.GetUserJumpEnabled(a1) -- Line: 1194
        return a1.jumpEnabled
    end
end

function u125.MoveTo(a1, a2, a3, a4) -- Line: 1199; upvalues: LocalPlayer (val), Pather (val)
    local Character = LocalPlayer.Character

    if Character == nil then
        return false
    end

    local v1 = Pather(a2, Vector3.new(0, 1, 0), a4)

    if v1 and v1:IsValidPath() then
        a1:HandleMoveTo(v1, a2, nil, Character, a3)
        return true
    end

    return false
end

return u125