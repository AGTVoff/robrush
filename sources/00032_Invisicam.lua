-- Instance: StarterPlayer.PlayerModule.CameraModule.Invisicam
-- Class: ModuleScript
-- Script path: game:GetService("StarterPlayer").PlayerModule.CameraModule.Invisicam
-- Decompile time: 11.75 ms

local Players = game:GetService("Players")
local u20 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil").getUserFlag("UserPlayerModuleEngineAPI")
local u21 = {
    LIMBS = 2,
    MOVEMENT = 3,
    CORNERS = 4,
    CIRCLE1 = 5,
    CIRCLE2 = 6,
    LIMBMOVE = 7,
    SMART_CIRCLE = 8,
    CHAR_OUTLINE = 9,
}
local u22 = {
    Head = true,
    ["Left Arm"] = true,
    ["Right Arm"] = true,
    ["Left Leg"] = true,
    ["Right Leg"] = true,
    LeftLowerArm = true,
    RightLowerArm = true,
    LeftUpperLeg = true,
    RightUpperLeg = true,
}
local u32 = {}
u32[1] = (Vector3.new(1, 1, -1))
u32[2] = (Vector3.new(1, -1, -1))
u32[3] = (Vector3.new(-1, -1, -1))
u32[4] = (Vector3.new(-1, 1, -1))
local u38 = RaycastParams.new()
u38.FilterType = Enum.RaycastFilterType.Exclude
local u41 = RaycastParams.new()
u41.FilterType = Enum.RaycastFilterType.Include

local function AssertTypes(a1, ...) -- Line: 74
    local v1 = {}
    local v2 = ""

    for k, v in pairs({...}) do
        v1[v] = true
        v2 = v2 .. (if v2 ~= "" then " or " else "") .. v
    end

    local v3 = type(a1)
    assert(v1[v3], v2 .. " type expected, got: " .. v3)
end

local function Det3x3(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 86
    -- types: a1: number, a2: number, a3: number, a4: number, a5: number, a6: number, a7: number, a8: number, a9: number
    return a1 * (a5 * a9 - a6 * a8) - a2 * (a4 * a9 - a6 * a7)
        + a3 * (a4 * a8 - a5 * a7)
end

local function RayIntersection(a1, a2, a3, a4) -- Line: 104; types: a1: vector, a2: vector, a3: vector, a4: vector
    local v1 = a2:Cross(a4)
    local v2 = a3.X - a1.X
    local v3 = a3.Y - a1.Y
    local v4 = a3.Z - a1.Z
    local X = a2.X
    local v5 = -a4.X
    local X_2 = v1.X
    local Y = a2.Y
    local v6 = -a4.Y
    local Y_2 = v1.Y
    local Z = a2.Z
    local v7 = -a4.Z
    local Z_2 = v1.Z
    local v8 = X * (v6 * Z_2 - Y_2 * v7) - v5 * (Y * Z_2 - Y_2 * Z)
        + X_2 * (Y * v7 - v6 * Z)

    if v8 == 0 then
        return (Vector3.new(0, 0, 0))
    end

    local v9 = -a4.X
    local X_3 = v1.X
    v6 = -a4.Y
    local Y_3 = v1.Y
    local v10 = -a4.Z
    local Z_3 = v1.Z
    local v11 = (v2 * (v6 * Z_3 - Y_3 * v10) - v9 * (v3 * Z_3 - Y_3 * v4)
        + X_3 * (v3 * v10 - v6 * v4))
        / v8
    local X_4 = a2.X
    local X_5 = v1.X
    local Y_4 = a2.Y
    local Y_5 = v1.Y
    local Z_4 = a2.Z
    local Z_5 = v1.Z
    v5 = (X_4 * (v3 * Z_5 - Y_5 * v4) - v2 * (Y_4 * Z_5 - Y_5 * Z_4)
        + X_5 * (Y_4 * v4 - v3 * Z_4))
        / v8
    v8 = a1 + v11 * a2
    v11 = a3 + v5 * a4
    v5 = v8 + (v11 - v8) * 0.5

    if (v11 - v8).Magnitude < 0.25 then
        return v5
    end

    return (Vector3.new(0, 0, 0))
end

local BaseOcclusion = require(script.Parent:WaitForChild("BaseOcclusion"))
local u57 = setmetatable(
    {},
    BaseOcclusion
)
u57.__index = u57

function u57.new() -- Line: 136; upvalues: BaseOcclusion (val), u57 (val), u21 (val)
    local v1 = BaseOcclusion.new()
    local v2 = setmetatable(v1, u57)
    v2.char = nil
    v2.humanoidRootPart = nil
    v2.torsoPart = nil
    v2.headPart = nil
    v2.childAddedConn = nil
    v2.childRemovedConn = nil
    v2.behaviors = {}
    v2.behaviors[u21.LIMBS] = v2.LimbBehavior
    v2.behaviors[u21.MOVEMENT] = v2.MoveBehavior
    v2.behaviors[u21.CORNERS] = v2.CornerBehavior
    v2.behaviors[u21.CIRCLE1] = v2.CircleBehavior
    v2.behaviors[u21.CIRCLE2] = v2.CircleBehavior
    v2.behaviors[u21.LIMBMOVE] = v2.LimbMoveBehavior
    v2.behaviors[u21.SMART_CIRCLE] = v2.SmartCircleBehavior
    v2.behaviors[u21.CHAR_OUTLINE] = v2.CharacterOutlineBehavior
    v2.mode = u21.SMART_CIRCLE
    v2.behaviorFunction = v2.SmartCircleBehavior
    v2.savedHits = {}
    v2.trackedLimbs = {}
    v2.camera = game.Workspace.CurrentCamera
    v2.enabled = false

    return v2
end

function u57.Enable(a1, a2) -- Line: 169
    a1.enabled = a2

    if not a2 then
        a1:Cleanup()
    end
end

function u57.GetOcclusionMode(a1) -- Line: 177
    return Enum.DevCameraOcclusionMode.Invisicam
end

function u57:LimbBehavior(a2) -- Line: 183
    for k, v in pairs(self.trackedLimbs) do
        a2[#a2 + 1] = k.Position
    end
end

function u57:MoveBehavior(a2) -- Line: 189
    local Position, Velocity, v1, v2

    for i = 1, 3 do
        Position = self.humanoidRootPart.Position
        Velocity = self.humanoidRootPart.Velocity
        v2 = Vector3.new(Velocity.X, 0, Velocity.Z).Magnitude / 2
        v1 = (i - 1) * self.humanoidRootPart.CFrame.lookVector * v2
        a2[#a2 + 1] = Position + v1
    end
end

function u57.CornerBehavior(a1, a2) -- Line: 198; upvalues: u32 (val)
    local CFrame_2 = a1.humanoidRootPart.CFrame
    local Position = CFrame_2.Position
    local v1 = CFrame_2 - Position
    local v2 = a1.char:GetExtentsSize() / 2
    a2[#a2 + 1] = Position
    local v3 = #u32

    for i = 1, v3 do
        a2[#a2 + 1] = Position + v1 * (v2 * u32[i])
    end
end

function u57.CircleBehavior(a1, a2) -- Line: 209; upvalues: u21 (val)
    local CFrame_2, v1, v2

    if a1.mode ~= u21.CIRCLE1 then
        local CoordinateFrame = a1.camera.CoordinateFrame
        CFrame_2 = CoordinateFrame - CoordinateFrame.Position + a1.humanoidRootPart.Position
    else
        CFrame_2 = a1.humanoidRootPart.CFrame
    end

    a2[#a2 + 1] = CFrame_2.Position

    for i = 0, 9 do
        v1 = 0.6283185307179586 * i
        v2 = Vector3.new(math.cos(v1), math.sin(v1), 0) * 3
        a2[#a2 + 1] = CFrame_2 * v2
    end
end

function u57.LimbMoveBehavior(a1, a2) -- Line: 225
    a1:LimbBehavior(a2)
    a1:MoveBehavior(a2)
end

function u57.CharacterOutlineBehavior(a1, a2) -- Line: 230; upvalues: u41 (val)
    local Position_2, v1, v2
    local unit = a1.torsoPart.CFrame.upVector.unit
    local unit_2 = a1.torsoPart.CFrame.rightVector.unit
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position + unit
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position - unit
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position + unit_2
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position - unit_2

    if a1.headPart then
        a2[#a2 + 1] = a1.headPart.CFrame.Position
    end

    local new = CFrame.new
    local X = a1.camera.CoordinateFrame.lookVector.X
    local Z = a1.camera.CoordinateFrame.lookVector.Z
    local v3 = new(Vector3.new(0, 0, 0), (Vector3.new(X, 0, Z)))
    local Position = a1.torsoPart and a1.torsoPart.Position
        or a1.humanoidRootPart.Position
    local v4 = {a1.torsoPart}

    if a1.headPart then
        v4[#v4 + 1] = a1.headPart
    end

    local v5 = a2

    for i = 1, 24 do
        v1 = 6.283185307179586 * i / 24
        v2 = v3 * (Vector3.new(math.cos(v1), math.sin(v1), 0) * 3)
        v2 = Vector3.new(v2.X, math.max(v2.Y, -2.25), v2.Z)
        u41.FilterDescendantsInstances = v4
        v1 = game.Workspace:Raycast(Position + v2, -3 * v2, u41)

        if v1 then
            Position_2 = v1.Position
            v5[#v5 + 1] = Position_2 + 0.2 * (Position - Position_2).unit
        end
    end
end

function u57.SmartCircleBehavior(a1, a2) -- Line: 273; upvalues: u38 (val), RayIntersection (val)
    local Normal, Position_2, unit_3, unit_4, v1, v2, v3, v4, v5, v6
    local unit = a1.torsoPart.CFrame.upVector.unit
    local unit_2 = a1.torsoPart.CFrame.rightVector.unit
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position + unit
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position - unit
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position + unit_2
    a2[#a2 + 1] = a1.torsoPart.CFrame.Position - unit_2

    if a1.headPart then
        a2[#a2 + 1] = a1.headPart.CFrame.Position
    end

    local v7 = a1.camera.CFrame - a1.camera.CFrame.Position
    local v8 = Vector3.new(0, 0.5, 0)
    local Position = a1.torsoPart and a1.torsoPart.Position
        or a1.humanoidRootPart.Position
    local v9 = v8 + Position
    local v10, v11 = a1, a2

    for i = 1, 24 do
        v4 = 0.2617993877991494 * i - 1.5707963267948966
        v4 = v9 + v7 * (Vector3.new(math.cos(v4), math.sin(v4), 0) * 2.5)
        v5 = v4 - v10.camera.CFrame.Position
        u38.FilterDescendantsInstances = {v10.char}
        v6 = game.Workspace:Raycast(v9, v4 - v9, u38)
        v1 = v4

        if v6 then
            Position_2 = v6.Position
            Normal = v6.Normal
            v3 = Position_2 + 0.1 * Normal.unit
            v2 = v3 - v9
            unit_3 = v2:Cross(v5).unit:Cross(Normal).unit
            unit_4 = (v3 - v10.camera.CFrame.Position).unit

            if not ((v2.unit:Dot(-unit_3)) < v2.unit:Dot(unit_4)) then
                v1 = v3
            else
                v1 = RayIntersection(v3, unit_3, v4, v5)

                if not (0 < v1.Magnitude) then
                    v1 = v3
                else
                    v6 = game.Workspace:Raycast(v3, v1 - v3, u38)

                    if v6 then
                        v1 = v6.Position + 0.1 * v6.Normal.Unit
                    end
                end
            end

            v6 = game.Workspace:Raycast(v9, v1 - v9, u38)

            if v6 then
                v1 = v6.Position - 0.1 * (v1 - v9).unit
            end
        end

        v11[#v11 + 1] = v1
    end
end

function u57:CheckTorsoReference() -- Line: 359
    if self.char then
        self.torsoPart = self.char:FindFirstChild("Torso")

        if not self.torsoPart then
            self.torsoPart = self.char:FindFirstChild("UpperTorso")

            if not self.torsoPart then
                self.torsoPart = self.char:FindFirstChild("HumanoidRootPart")
            end
        end

        self.headPart = self.char:FindFirstChild("Head")
    end
end

function u57:CharacterAdded(a2, a3)
    -- Line: 373
    -- upvalues: Players (val), u22 (val)
    -- types: self: table, a2: userdata, a3: userdata
    if a3 ~= Players.LocalPlayer then
        return
    end

    if self.childAddedConn then
        self.childAddedConn:Disconnect()

        self.childAddedConn = nil
    end

    if self.childRemovedConn then
        self.childRemovedConn:Disconnect()

        self.childRemovedConn = nil
    end

    self.char = a2
    self.trackedLimbs = {}
    self.childAddedConn = a2.ChildAdded:Connect(function(a1) -- Line: 391; upvalues: u22 (upval), self (val)
        if a1:IsA("BasePart") then
            if u22[a1.Name] then
                self.trackedLimbs[a1] = true
            end

            if a1.Name == "Torso" or a1.Name == "UpperTorso" then
                self.torsoPart = a1
            end

            if a1.Name == "Head" then
                self.headPart = a1
            end
        end
    end)
    self.childRemovedConn = a2.ChildRemoved:Connect(function(a1) -- Line: 407; upvalues: self (val)
        self.trackedLimbs[a1] = nil
        self:CheckTorsoReference()
    end)

    for k, v in pairs(self.char:GetChildren()) do
        if v:IsA("BasePart") then
            if u22[v.Name] then
                self.trackedLimbs[v] = true
            end

            if v.Name == "Torso" or v.Name == "UpperTorso" then
                self.torsoPart = v
            end

            if v.Name == "Head" then
                self.headPart = v
            end
        end
    end
end

function u57.SetMode(a1, a2) -- Line: 421; upvalues: AssertTypes (val), u21 (val); types: a1: table, a2: number
    AssertTypes(a2, "number")

    for k, v in pairs(u21) do
        if v == a2 then
            a1.mode = a2
            a1.behaviorFunction = a1.behaviors[a1.mode]

            return
        end
    end

    error("Invalid mode number")
end

function u57.GetObscuredParts(a1) -- Line: 433
    return a1.savedHits
end

function u57:Cleanup() -- Line: 438
    for k, v in pairs(self.savedHits) do
        k.LocalTransparencyModifier = v
    end
end

function u57.Update(a1, a2, a3, a4, a5)
    -- Line: 444
    -- upvalues: u20 (val)
    -- types: a1: table, a2: number, a3: userdata, a4: userdata
    local engineInterface = a5.engineInterface
    local player = engineInterface.player
    local character = engineInterface.character

    if u20 and engineInterface.characterChanged and player and character then
        a1:CharacterAdded(character, player)
    end

    if a1.enabled and a1.char then
        local add, u441, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
        a1.camera = game.Workspace.CurrentCamera

        if not a1.humanoidRootPart then
            local u40
            local Humanoid = a1.char:FindFirstChildOfClass("Humanoid")

            if Humanoid and Humanoid.RootPart then
                a1.humanoidRootPart = Humanoid.RootPart
                u40 = nil
                u40 = (a1.humanoidRootPart.AncestryChanged:Connect(function(a1_2, a2)
                    -- Line: 477
                    -- upvalues: a1 (val), u40 (ref)
                    if a1_2 == a1.humanoidRootPart and not a2 then
                        a1.humanoidRootPart = nil

                        if u40 and u40.Connected then
                            u40:Disconnect()

                            u40 = nil
                        end
                    end
                end))

                if not a1.torsoPart then
                    a1:CheckTorsoReference()

                    if not a1.torsoPart then
                        return a3, a4
                    end
                end

                v12 = {}
                a1.behaviorFunction(a1, v12)

                u441 = {}
                v13 = {a1.char}

                function add(a1_2) -- Line: 503; upvalues: u441 (val), a1 (val)
                    u441[a1_2] = true

                    if not a1.savedHits[a1_2] then
                        a1.savedHits[a1_2] = a1_2.LocalTransparencyModifier
                    end
                end

                v2 = 0
                v3 = {}
                v4 = 0.75
                v5 = 0.75
                v1 = a1.camera:GetPartsObscuringTarget(
                    {
                        a1.headPart and a1.headPart.CFrame.Position or v12[1],
                        a1.torsoPart and a1.torsoPart.CFrame.Position or v12[2],
                    },
                    v13
                )
                v8 = #v1

                for i = 1, v8 do
                    v7 = v1[i]
                    v2 = v2 + 1
                    v3[v7] = true

                    for k, v in pairs(v7:GetChildren()) do
                        if not v:IsA("Decal") and not v:IsA("Texture") then
                            continue
                        end

                        v2 = v2 + 1
                        break
                    end
                end

                if v2 > 0 then
                    v4 = math.pow(0.375 / v2 + 0.375, 1 / v2)
                    v5 = math.pow(0.25 / v2 + 0.25, 1 / v2)
                end

                v1 = a1.camera:GetPartsObscuringTarget(v12, v13)
                v2 = {}
                v6 = #v1

                for j = 1, v6 do
                    v13 = v1[j]
                    v2[v13] = v3[v13] and v4 or v5

                    if v13.Transparency < v2[v13] then
                        u441[v13] = true

                        if not a1.savedHits[v13] then
                            a1.savedHits[v13] = v13.LocalTransparencyModifier
                        end
                    end

                    for k2, k3 in pairs(v13:GetChildren()) do
                        if k3:IsA("Decal") then
                            if k3.Transparency < v2[v13] then
                                v2[k3] = v2[v13]
                                u441[k3] = true

                                if not a1.savedHits[k3] then
                                    a1.savedHits[k3] = k3.LocalTransparencyModifier
                                end
                            end
                        elseif k3:IsA("Texture") and k3.Transparency < v2[v13] then
                            v2[k3] = v2[v13]
                            u441[k3] = true

                            if not a1.savedHits[k3] then
                                a1.savedHits[k3] = k3.LocalTransparencyModifier
                            end
                        end
                    end
                end

                for k4, n in pairs(a1.savedHits) do
                    if not u441[k4] then
                        k4.LocalTransparencyModifier = n
                        a1.savedHits[k4] = nil
                    else
                        v10 = k4.Transparency < 1
                            and (v2[k4] - k4.Transparency) / (1 - k4.Transparency)
                            or 0
                        k4.LocalTransparencyModifier = v10
                    end
                end

                return v9, v11
            end

            a1.humanoidRootPart = a1.char:FindFirstChild("HumanoidRootPart")

            if not a1.humanoidRootPart then
                return a3, a4
            end

            u40 = nil
            u40 = (a1.humanoidRootPart.AncestryChanged:Connect(function(a1_2, a2)
                -- Line: 477
                -- upvalues: a1 (val), u40 (ref)
                if a1_2 == a1.humanoidRootPart and not a2 then
                    a1.humanoidRootPart = nil

                    if u40 and u40.Connected then
                        u40:Disconnect()

                        u40 = nil
                    end
                end
            end))
        end

        if not a1.torsoPart then
            a1:CheckTorsoReference()

            if not a1.torsoPart then
                return a3, a4
            end
        end

        v12 = {}
        a1.behaviorFunction(a1, v12)

        u441 = {}
        v13 = {}
        v13[1] = a1.char

        function add(a1_2) -- Line: 503; upvalues: u441 (val), a1 (val)
            u441[a1_2] = true

            if not a1.savedHits[a1_2] then
                a1.savedHits[a1_2] = a1_2.LocalTransparencyModifier
            end
        end

        v2 = 0
        v3 = {}
        v4 = 0.75
        v5 = 0.75
        v1 = a1.camera:GetPartsObscuringTarget(
            {
                a1.headPart and a1.headPart.CFrame.Position or v12[1],
                a1.torsoPart and a1.torsoPart.CFrame.Position or v12[2],
            },
            v13
        )
        v8 = #v1

        for m = 1, v8 do
            v7 = v1[m]
            v2 = v2 + 1
            v3[v7] = true

            for k5, i5 in pairs(v7:GetChildren()) do
                if not i5:IsA("Decal") and not i5:IsA("Texture") then
                    continue
                end

                v2 = v2 + 1
                break
            end
        end

        if v2 > 0 then
            v4 = math.pow(0.375 / v2 + 0.375, 1 / v2)
            v5 = math.pow(0.25 / v2 + 0.25, 1 / v2)
        end

        v1 = a1.camera:GetPartsObscuringTarget(v12, v13)
        v2 = {}
        v6 = #v1

        for i6 = 1, v6 do
            v13 = v1[i6]
            v2[v13] = v3[v13] and v4 or v5

            if v13.Transparency < v2[v13] then
                u441[v13] = true

                if not a1.savedHits[v13] then
                    a1.savedHits[v13] = v13.LocalTransparencyModifier
                end
            end

            for k6, i7 in pairs(v13:GetChildren()) do
                if i7:IsA("Decal") then
                    if i7.Transparency < v2[v13] then
                        v2[i7] = v2[v13]
                        u441[i7] = true

                        if not a1.savedHits[i7] then
                            a1.savedHits[i7] = i7.LocalTransparencyModifier
                        end
                    end
                elseif i7:IsA("Texture") and i7.Transparency < v2[v13] then
                    v2[i7] = v2[v13]
                    u441[i7] = true

                    if not a1.savedHits[i7] then
                        a1.savedHits[i7] = i7.LocalTransparencyModifier
                    end
                end
            end
        end

        for k7, i8 in pairs(a1.savedHits) do
            if not u441[k7] then
                k7.LocalTransparencyModifier = i8
                a1.savedHits[k7] = nil
            else
                v10 = k7.Transparency < 1
                    and (v2[k7] - k7.Transparency) / (1 - k7.Transparency)
                    or 0
                k7.LocalTransparencyModifier = v10
            end
        end

        return v9, v11
    end

    return a3, a4
end

return u57