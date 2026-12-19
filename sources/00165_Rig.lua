-- Instance: ReplicatedStorage.RobRushCharacter.Rig
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCharacter.Rig
-- Decompile time: 48.60 ms

local JogB, v1, v2, v3, v4
local u277 = {
    WORLD = 1,
    HEIGHT = 5.2,
    TAG = "RRRig",
    TUNE = {},
    GAIT = 0,
    REACH_FROM = 0.2,
    REACH_FULL = 0.5,
    ARM_GAIN = 0.62,
    ARM_CAP = 0.5585053606381855,
    LEG_GROUND = 0.7,
    LEG_AIR = 0.5,
    LEG_FREE = 0.3,
    LEG_CAP = 0.9599310885968813,
    LEAN_FREE = 8,
    LEAN_KEEP = 0.25,
    FOOT_FLAT = 0.85,
    SWAY_KEEP = 0.4,
    HEADROOM = 0.6,
    SEAT_SINK = 1.3,
    SEAT_DROP = 0.3,
    CHEST_FOLLOW = 0.4,
    AIR_LEAN = 0,
    RUN_HEAD = 3,
    RUN_HEAD_HOLD = 0.9,
    CROUCH_DEPTH = 1,
    CROUCH_FLOOR = 1.15,
    KNEEL_FLOOR = 1.72,
    KNEE_MIN = 78,
    KNEEL_SINK = 0.05,
    CLIP_SPEED = {
        Walk = 4,
        Jog = 8.8,
        JogL = 7.4,
        JogB = 6,
        Sprint = 17.3,
    },
    STRIDE_MAX = 1.6,
    RATE_MIN = 0.8,
    RATE_MAX = 1.35,
    GAIT_DROP = 0.2,
    GAIT_SWAY = 0.5,
    GAIT_LEAN = 0.35,
    GAIT_LEAN_CAP = 16,
    GAIT_HIP_LEAN = 0.4,
    GAIT_TWIST = 0.5,
    GAIT_ROLL = 0.3,
    GAIT_HEAD = 0.9,
    GAIT_FOOT = 0.7,
}
local u284 = {
    {"LowerTorso", "M_spine_1_jnt", "Root", "flat"},
    {"UpperTorso", "M_spine_3_jnt", "Waist", "flat"},
    {"Head", "M_head_1_jnt", "Neck", "flat"},
    {"LeftUpperArm", "L_arm_1_jnt", "LeftShoulder", "limb", "L_arm_2_jnt"},
    {"LeftLowerArm", "L_arm_2_jnt", "LeftElbow", "limb", "L_arm_3_jnt"},
    {"LeftHand", "L_arm_3_jnt", "LeftWrist", "hand", "L_arm_2_jnt"},
    {"RightUpperArm", "R_arm_1_jnt", "RightShoulder", "limb", "R_arm_2_jnt"},
    {"RightLowerArm", "R_arm_2_jnt", "RightElbow", "limb", "R_arm_3_jnt"},
    {"RightHand", "R_arm_3_jnt", "RightWrist", "hand", "R_arm_2_jnt"},
    {"LeftUpperLeg", "L_leg_1_jnt", "LeftHip", "limb", "L_leg_2_jnt"},
    {"LeftLowerLeg", "L_leg_2_jnt", "LeftKnee", "limb", "L_leg_3_jnt"},
    {"LeftFoot", "L_leg_3_jnt", "LeftAnkle", "flat"},
    {"RightUpperLeg", "R_leg_1_jnt", "RightHip", "limb", "R_leg_2_jnt"},
    {"RightLowerLeg", "R_leg_2_jnt", "RightKnee", "limb", "R_leg_3_jnt"},
    {"RightFoot", "R_leg_3_jnt", "RightAnkle", "flat"},
}
u277.PAIRS = u284
u277.bound = setmetatable(
    {},
    {__mode = "k"}
)
local u291 = {}
local AnimationIds = script.Parent:FindFirstChild("AnimationIds")
local v5 = AnimationIds and require(AnimationIds) or {}
local v6 = nil
local v7 = nil

for i, j in v5, v6, v7 do
    if i == "Rifle_Sprint_F" or i == "Pistol_Sprint_F" then
        u291[(tostring(j))] = 4
    elseif i == "City_Sprint" or i:find("^Man_City_Jog_[FBLR][LR]?$") then
        u291[(tostring(j))] = 1
    elseif i == "Man_City_Crouch_Idle" then
        u291[(tostring(j))] = 2
    elseif i:find("^Man_City_Crouch_Walk_") then
        u291[(tostring(j))] = 3
    end
end

local u297 = setmetatable(
    {},
    {__mode = "k"}
)
local u261 = {}
local AnimationIds_2 = script.Parent:FindFirstChild("AnimationIds")
local CLIP_SPEED = u277.CLIP_SPEED
local v8 = AnimationIds_2 and require(AnimationIds_2) or {}
local v9 = nil
local v10 = nil

for k, n in v8, v9, v10 do
    v2, v3 = k:match("^Man_City_(%a+)_([FBLR][LR]?)$")

    if k == "City_Sprint" or k == "Rifle_Sprint_F" or k == "Pistol_Sprint_F" then
        v4 = tostring(n)
        u261[v4] = CLIP_SPEED.Sprint
    elseif v2 == "Walk" then
        v4 = tostring(n)
        u261[v4] = CLIP_SPEED.Walk
    elseif v2 == "Jog" then
        v4 = tostring(n)
        JogB = not (v3:sub(1, 1) ~= "B") and CLIP_SPEED.JogB
            or not (v3 ~= "L") and CLIP_SPEED.JogL or CLIP_SPEED.Jog
        u261[v4] = JogB
    end
end

local u186 = setmetatable(
    {},
    {__mode = "k"}
)

local function jointOf(a1) -- Line: 152
    if a1:IsA("Motor6D") then
        if a1.Part0 and a1.Part1 then
            return {
                joint = a1,
                part0 = a1.Part0,
                part1 = a1.Part1,
                c0 = a1.C0,
                c1 = a1.C1,
            }
        end

        return nil
    end

    if a1:IsA("AnimationConstraint") then
        local Attachment0 = a1.Attachment0
        local Attachment1 = a1.Attachment1

        if Attachment0 and Attachment1 and Attachment0.Parent and Attachment1.Parent then
            return {
                joint = a1,
                part0 = Attachment0.Parent,
                part1 = Attachment1.Parent,
                c0 = Attachment0.CFrame,
                c1 = Attachment1.CFrame,
            }
        end
    end

    return nil
end

local function restBody(a1, a2) -- Line: 163; upvalues: jointOf (val)
    local v1, v2
    local v3 = {}
    v3[a2] = CFrame.identity
    local v4 = {}
    local v5 = {}
    local v6 = {}

    for i, j in a1:GetDescendants() do
        if j:IsA("Motor6D") then
            if j.Name ~= "RootJoint" and j.Name ~= "RRWear" then
                v2 = jointOf(j)

                if v2 then
                    table.insert(v6, v2)
                end
            end
        elseif j:IsA("AnimationConstraint") and j.Name ~= "RootJoint" and j.Name ~= "RRWear" then
            v2 = jointOf(j)

            if v2 then
                table.insert(v6, v2)
            end
        end
    end

    local v7 = true

    while v7 do
        v7 = false

        for k = #v6, 1, -1 do
            v1 = v6[k]
            v2 = v3[v1.part0]

            if v2 then
                v3[v1.part1] = v2 * v1.c0 * v1.c1:Inverse()
                v4[v1.joint.Name] = (v2 * v1.c0).Position
                v5[v1.joint.Name] = v1

                table.remove(v6, k)

                v7 = true
            end
        end
    end

    return v3, v4, v5
end

u277.restBody = restBody

local function groundOffset(a1, a2) -- Line: 191
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    return (Humanoid and Humanoid.HipHeight or 2) + a2.Size.Y / 2
end

local function restBones(a1, a2) -- Line: 197
    local walk
    local u2 = {}

    function walk(a1, a2) -- Line: 199; upvalues: u2 (val), walk (val)
        local v1

        for i, j in a1:GetChildren() do
            if j:IsA("Bone") then
                v1 = a2 * j.CFrame
                u2[j.Name] = v1

                walk(j, v1)
            end
        end
    end

    walk(a1, a2)

    return u2
end

function u277.build(a1) -- Line: 214; upvalues: restBody (val)
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local DriverRoot = script.Parent:FindFirstChild("DriverRoot")

    if HumanoidRootPart and Humanoid and DriverRoot and a1:FindFirstChild("LowerTorso") then
        local v1
        local v2 = a1:FindFirstChild("RootPart")

        if v2 then
            v2:Destroy()
        end

        _, v1 = restBody(a1, HumanoidRootPart)

        if v1.Root
            and v1.Waist
            and v1.Neck
            and v1.LeftShoulder
            and v1.LeftHip
            and v1.LeftAnkle then
            local walk
            v2 = a1:FindFirstChildOfClass("Humanoid")
            local v3 = (v2 and v2.HipHeight or 2) + HumanoidRootPart.Size.Y / 2
            local v4 = CFrame.new(0, -v3, 0)
            local v5 = DriverRoot:Clone()
            v5.Name = "RootPart"
            local u66 = v3 / 3
            local Magnitude = (v1.Neck - v1.Waist).Magnitude
            local u73 = {M_spine_1_jnt = v1.Root, M_spine_2_jnt = v1.Waist}
            u73.M_spine_3_jnt = v1.Waist:Lerp(v1.Neck, 0.45)
            u73.M_neck_jnt = v1.Neck
            u73.M_head_1_jnt = v1.Neck + Vector3.new(0, Magnitude * 0.12, 0)
            u73.L_arm_0_jnt = Vector3.new(v1.LeftShoulder.X * 0.3, v1.LeftShoulder.Y, v1.LeftShoulder.Z)
            u73.L_arm_1_jnt = v1.LeftShoulder
            u73.R_arm_0_jnt = Vector3.new(v1.RightShoulder.X * 0.3, v1.RightShoulder.Y, v1.RightShoulder.Z)
            u73.R_arm_1_jnt = v1.RightShoulder
            u73.L_leg_1_jnt = v1.LeftHip
            u73.R_leg_1_jnt = v1.RightHip
            local u112 = {}
            u112.L_arm_2_jnt = (v1.LeftElbow - v1.LeftShoulder).Magnitude
            u112.L_arm_3_jnt = (v1.LeftWrist - v1.LeftElbow).Magnitude
            u112.R_arm_2_jnt = (v1.RightElbow - v1.RightShoulder).Magnitude
            u112.R_arm_3_jnt = (v1.RightWrist - v1.RightElbow).Magnitude
            u112.L_leg_2_jnt = (v1.LeftKnee - v1.LeftHip).Magnitude
            u112.L_leg_3_jnt = (v1.LeftAnkle - v1.LeftKnee).Magnitude
            u112.R_leg_2_jnt = (v1.RightKnee - v1.RightHip).Magnitude
            u112.R_leg_3_jnt = (v1.RightAnkle - v1.RightKnee).Magnitude

            function walk(a1, a2, a3) -- Line: 244; upvalues: u73 (val), u112 (val), u66 (val), walk (val)
                local v1, v2
                local v3, v4 = a2, a3

                for i, j in a1:GetChildren() do
                    if j:IsA("Bone") then
                        v1 = v3 * j.CFrame
                        v2 = if not u73[j.Name] then
                            if not u112[j.Name] then
                                v4 * (j.CFrame.Rotation + j.Position * u66)
                            else
                                if not (0.0001 < j.Position.Magnitude) then
                                    v4 * (j.CFrame.Rotation + j.Position * u66)
                                else
                                    v4
                                        * (j.CFrame.Rotation
                                            + j.Position.Unit * u112[j.Name])
                        else
                            (CFrame.new(u73[j.Name])) * v1.Rotation

                        walk(j, v1, v2)

                        j.CFrame = v4:ToObjectSpace(v2)
                    end
                end
            end

            walk(v5, CFrame.new(0, -3, 0), v4)
            v5:SetAttribute("HipRatio", (v1.LeftHip.Y + v3) / 3.2)

            v1 = Instance.new("Motor6D")
            v1.Name = "RootJoint"
            v1.Part0 = HumanoidRootPart
            v1.Part1 = v5
            v1.C0 = v4
            v1.Parent = HumanoidRootPart
            v5.CFrame = HumanoidRootPart.CFrame * v4
            v5.Parent = a1

            return v5
        end

        return nil
    end

    return nil
end

local u193 = {}
u193.__index = u193

local function along(a1) -- Line: 277
    local v1 = -a1.Unit
    local v2 = Vector3.new(0, 0, 1) - v1 * Vector3.new(0, 0, 1):Dot(v1)

    if v2.Magnitude < 0.05 then
        v2 = Vector3.new(0, 1, 0) - v1 * v1.Y
    end

    local Unit = v2.Unit

    return CFrame.fromMatrix(Vector3.new(0, 0, 0), v1:Cross(Unit), v1, Unit)
end

function u277.pace(a1, a2, a3) -- Line: 287; upvalues: u277 (val)
    return (math.clamp((a1 / (math.max(a2 * (a3 or 0.53), 0.01))) ^ 0.4, u277.RATE_MIN, u277.RATE_MAX))
end

function u277.bind(a1) -- Line: 292; upvalues: restBody (val), u193 (val), u284 (val), along (val), u277 (val)
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")
    local RootPart = a1:FindFirstChild("RootPart")
    local RootJoint = HumanoidRootPart and HumanoidRootPart:FindFirstChild("RootJoint")

    if HumanoidRootPart and RootPart and RootJoint then
        local Rotation, v1, v2, v3, v4, v5, v6, v7, v8, walk
        local v9 = RootJoint.C0 * RootJoint.C1:Inverse()
        local u436 = {}

        function walk(a1, a2) -- Line: 199; upvalues: u436 (val), walk (val)
            local v1

            for i, j in a1:GetChildren() do
                if j:IsA("Bone") then
                    v1 = a2 * j.CFrame
                    u436[j.Name] = v1

                    walk(j, v1)
                end
            end
        end

        walk(RootPart, v9)

        _, _, v8 = restBody(a1, HumanoidRootPart)
        local v10 = {
            char = a1,
            hrp = HumanoidRootPart,
            root = RootPart,
            entries = {},
            ratio = RootPart:GetAttribute("HipRatio") or 1,
        }
        local v11 = setmetatable(v10, u193)
        v9 = {}
        v10 = nil
        local v12 = nil
        local v13 = a1

        for i, j in u284, v10, v12 do
            v1 = v13:FindFirstChild(j[1])
            v2 = RootPart:FindFirstChild(j[2], true)
            v3 = v8[j[3]]
            v7 = u436[j[2]]

            if v1 and v2 and v3 and v7 then
                Rotation = v7.Rotation
                v5 = if j[4] == "flat" then
                    Rotation:Inverse()
                else
                    if j[4] ~= "limb" then
                        (Rotation:Inverse()) * along(v7.Position - u436[j[5]].Position)
                    else
                        (Rotation:Inverse()) * along(u436[j[5]].Position - v7.Position)
                v4 = u277.TUNE[j[1]]

                if v4 then
                    v5 = v5
                        * CFrame.Angles(math.rad(v4.X), math.rad(v4.Y), (math.rad(v4.Z)))
                end

                table.insert(
                    v11.entries,
                    {
                        part = v1,
                        bone = v2,
                        motor = v3.joint,
                        O = v5,
                        parent = v9[v3.part0],
                        c0 = v3.c0.Rotation,
                        c1 = v3.c1.Rotation,
                        c0i = v3.c0:Inverse(),
                        c0p = v3.c0.Position,
                        c1p = v3.c1.Position,
                        C0 = v3.c0,
                        C1 = v3.c1,
                        C1i = v3.c1:Inverse(),
                    }
                )

                v9[v1] = #v11.entries
                continue
            end

            return nil
        end

        v11.restPelvis = u436.M_spine_1_jnt.Position
        v11.reach = {0, 0}
        v11.spine2 = RootPart:FindFirstChild("M_spine_2_jnt", true)
        v8 = {}
        v12 = nil

        for k, n in {"L", "R"}, nil, v12 do
            v9 = 1 + k * 3
            v1 = v11.entries[v9]
            v2 = v11.entries[v9 + 1]
            v3 = v11.entries[v9 + 2]
            v9 = RootPart:FindFirstChild(n .. "_arm_0_jnt", true)

            if v9 then
                v4 = v2.c0p - v1.c1p
                v5 = v3.c0p - v2.c1p
                v6 = {
                    clav = v9,
                    j1 = v4,
                    j2 = v5,
                    l1 = v4.Magnitude,
                    l2 = v5.Magnitude,
                }
                v8[k] = v6
            end
        end

        v11.arms = v8[1] and v8[2] and v8 or nil
        v11.hum = v13:FindFirstChildOfClass("Humanoid")
        local Attribute = v13:GetAttribute("RRGround")
            or v11.hum and v11.hum.HipHeight + HumanoidRootPart.Size.Y / 2 or 5
        v11.ground = Attribute
        v11.isPlayer = (game:GetService("Players")):GetPlayerFromCharacter(v13) ~= nil
        local v14 = {0, 0}
        v10 = {0, 0}
        v11.plant = v14
        v11.kneeLeg = v10
        local DriverRoot = script.Parent:FindFirstChild("DriverRoot")
        local v15 = DriverRoot and DriverRoot:FindFirstChild("M_spine_1_jnt")

        if v15 then
            local Y, Y_2, v16, v17, v18, v19, v20
            v8 = {pelvis = v15.Position}
            v14 = {"L", "R"}
            v10 = nil
            v12 = nil

            for m, i5 in v14, v10, v12 do
                v18 = v15:FindFirstChild(i5 .. "_leg_1_jnt")
                v16 = v18 and v18:FindFirstChild(i5 .. "_leg_2_jnt")
                v1 = v16 and v16:FindFirstChild(i5 .. "_leg_3_jnt")
                v2 = v1 and v1:FindFirstChild(i5 .. "_foot_1_jnt")

                if not v2 then
                    v8 = nil
                    break
                end

                v3 = 7 + m * 3
                v4 = v11.entries[v3]
                v5 = v11.entries[v3 + 1]
                v6 = v11.entries[v3 + 2]
                v17 = v5.c0p - v4.c1p
                v19 = v6.c0p - v5.c1p
                v20 = {
                    hip = v18.Position,
                    knee = v16.Position,
                    ankle = v1.Position,
                    toe = v2.Position,
                    j1 = v17,
                    j2 = v19,
                    a = v17.Magnitude,
                    b = v19.Magnitude,
                }
                v8[m] = v20

                if m == 1 then
                    v19 = v15.CFrame * v18.CFrame * v16.CFrame * v1.CFrame
                    Y = v19.Position.Y
                    Y_2 = (v19 * v2.CFrame).Position.Y
                    v8.ankleY = Y
                    v8.toeY = Y_2
                    v8.leg = v16.Position.Magnitude + v1.Position.Magnitude
                end
            end

            v11.src = v8

            if v8 then
                v11.legRatio = (v8[1].a + v8[1].b) / v8.leg
            end
        end

        u277.bound[v13] = v11

        return v11
    end

    return nil
end

function u193.alive(a1) -- Line: 366
    local v1 = false

    if a1.char.Parent ~= nil then
        v1 = false

        if a1.root.Parent == a1.char then
            v1 = a1.hrp.Parent == a1.char
        end
    end

    return v1
end

local u201 = table.create(#u284)
local u204 = table.create(#u284)
local u205 = {}
local identity = CFrame.identity
local u207 = {"L", "R"}
local u210 = nil

local function origArm() -- Line: 378; upvalues: u210 (ref), u277 (val), u207 (val)
    local v1, v2, v3, v4, v5

    if u210 then
        return u210
    end

    local DriverRoot = script.Parent:FindFirstChild("DriverRoot")

    if not DriverRoot then
        return nil
    end

    local v6 = u277.HEIGHT / 6.45
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in u207, v8, v9 do
        v4 = DriverRoot:FindFirstChild(j .. "_arm_0_jnt", true)
        v5 = v4 and v4:FindFirstChild(j .. "_arm_1_jnt")
        v1 = v5 and v5:FindFirstChild(j .. "_arm_2_jnt")
        v2 = v1 and v1:FindFirstChild(j .. "_arm_3_jnt")

        if not v2 then
            return nil
        end

        v3 = {
            v4.Position * v6,
            v5.Position * v6,
            v1.Position * v6,
            v2.Position * v6,
        }
        v7[i] = v3
    end

    local M_spine_2_jnt = DriverRoot:FindFirstChild("M_spine_2_jnt", true)
    local v10 = M_spine_2_jnt and M_spine_2_jnt:FindFirstChild("M_spine_3_jnt")
    local Position = M_spine_2_jnt and M_spine_2_jnt.Position or Vector3.new(0, 0, 0)
    local Position_2 = v10 and v10.Position or Vector3.new(0, 0, 0)
    v7.s2 = Position
    v7.s3 = Position_2
    v7.f = v6
    u210 = v7

    return v7
end

local function turn(a1, a2, a3) -- Line: 398; upvalues: identity (val)
    local v1 = a1:Cross(a2)
    local Magnitude = v1.Magnitude

    if Magnitude < 1e-05 then
        return identity
    end

    return CFrame.fromAxisAngle(v1 / Magnitude, math.acos((math.clamp(a1:Dot(a2), -1, 1))) * a3)
end

function u193:scan(a2) -- Line: 405; upvalues: u297 (val), u291 (val), u186 (val), u261 (val)
    local v1

    if not self.isPlayer and a2 - (self.scanT or 0) < 0.2 then
        return
    end

    self.scanT = a2
    local animator = self.animator

    if not animator or not animator.Parent then
        self.animator = self.hum and self.hum:FindFirstChildOfClass("Animator")
    end

    local v2 = 0
    local v3 = 0
    local v4 = 0
    local v5 = 0
    local v6 = 0
    local v7 = 0

    if not animator then
        v1 = self
    else
        local Animation, Speed, WeightCurrent, v8, v9
        v1 = self

        for i, j in animator:GetPlayingAnimationTracks() do
            Animation = j.Animation

            if Animation then
                v8 = u297[Animation]

                if v8 == nil then
                    u297[Animation] = u291[Animation.AnimationId:match("%d+$") or ""] or false
                end

                if v8 == 1 then
                    v2 = v2 + j.WeightCurrent
                elseif v8 == 4 then
                    v5 = v5 + j.WeightCurrent
                elseif v8 == 2 then
                    v3 = v3 + j.WeightCurrent
                elseif v8 == 3 then
                    v4 = v4 + j.WeightCurrent
                end

                v8 = u186[Animation]

                if v8 == nil then
                    u186[Animation] = u261[Animation.AnimationId:match("%d+$") or ""] or false
                end

                if v8 then
                    WeightCurrent = j.WeightCurrent
                    Speed = j.Speed
                    v6 = v6 + WeightCurrent
                    v9 = WeightCurrent * v8
                    v7 = v7 + v9 * (Speed > 0.05 and Speed or 1)
                end
            end
        end
    end

    local v10 = math.min(v2, 1)
    local v11 = math.min(v3, 1)
    local v12 = math.min(v3 + v4, 1)
    v1.runT = v10
    v1.kneelT = v11
    v1.crouchT = v12
    v1.gunRunT = math.min(v5, 1)
    v10 = math.min(v6, 1)
    v11 = v6 > 0.001 and v7 / v6 or 0
    v1.gaitT = v10
    v1.gaitV = v11
end

local function fk(a1, a2) -- Line: 452
    return a1 * a2.C0 * a2.motor.Transform * a2.C1i
end

local function back(a1, a2, a3) -- Line: 453
    return a3.c0i * a1:Inverse() * a2 * a3.C1
end

local function lowest(a1, a2) -- Line: 454
    return a1.Y
        - ((math.abs(a1.XVector.Y)) * a2.X
            + (math.abs(a1.YVector.Y)) * a2.Y
            + (math.abs(a1.ZVector.Y)) * a2.Z)
            / 2
end

local function about(a1, a2) -- Line: 457
    return CFrame.new(a1) * a2 * CFrame.new(-a1)
end

local function place(a1, a2, a3) -- Line: 458
    return CFrame.new(a2 - a1 * a3) * a1
end

local function clear(a1, a2, a3, a4, a5) -- Line: 460
    local v1, v2, v3, v4

    local function ok(a1) -- Line: 461; upvalues: a3 (val), a4 (val), a5 (val)
        local v1 = false

        if a4
            <= a1.Y
                - ((math.abs(a1.XVector.Y)) * a3.X
                    + (math.abs(a1.YVector.Y)) * a3.Y
                    + (math.abs(a1.ZVector.Y)) * a3.Z)
                    / 2 then
            v1 = true

            if a5 ~= nil then
                v1 = a5(a1)
            end
        end

        return v1
    end

    local v5 = false

    if a4
        <= a1.Y
            - ((math.abs(a1.XVector.Y)) * a3.X
                + (math.abs(a1.YVector.Y)) * a3.Y
                + (math.abs(a1.ZVector.Y)) * a3.Z)
                / 2 then
        v5 = true

        if a5 ~= nil then
            v5 = a5(a1)
        end
    end

    if v5 then
        return a1
    end

    v5 = (-a1.YVector):Cross((Vector3.new(0, 1, 0)))

    if v5.Magnitude < 0.001 then
        return a1
    end

    local Unit = v5.Unit
    local v6 = 0
    local v7 = 1.7453292519943295
    local v8, v9 = a2, a1

    for i = 1, 7 do
        v1 = (v6 + v7) / 2
        v4 = CFrame.fromAxisAngle(Unit, v1)
        v3 = CFrame.new(v8) * v4 * CFrame.new(-v8) * v9
        v2 = false

        if a4
            <= v3.Y
                - ((math.abs(v3.XVector.Y)) * a3.X
                    + (math.abs(v3.YVector.Y)) * a3.Y
                    + (math.abs(v3.ZVector.Y)) * a3.Z)
                    / 2 then
            v2 = true

            if a5 ~= nil then
                v2 = a5(v3)
            end
        end

        if not v2 then
            v6 = v1
        else
            v7 = v1
        end
    end

    local v10 = CFrame.fromAxisAngle(Unit, v7)

    return CFrame.new(v8) * v10 * CFrame.new(-v8) * v9
end

function u193:crouchFit(a2, a3, a4, a5) -- Line: 476; upvalues: u277 (val), identity (val), clear (val)
    local A_2, Magnitude, Magnitude_2, Magnitude_3, Magnitude_5, Magnitude_6, Magnitude_7, Magnitude_8, Position_2,
        Position_3, Rotation, Rotation_2, Rotation_3, Size, Size_2, Size_3, Size_5, Unit, Unit_10, Unit_2, Unit_3,
        Unit_4, Unit_5, Unit_6, Unit_8, XVector_5, Y_15, a, a_2, a_3, b, b_2, kneeLeg, plant, v1, v2, v3, v4, v5, v6,
        v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21
    local entries = self.entries
    local u1212 = -self.ground
    local v22 = u1212 - u277.KNEEL_SINK
    local v23 = entries[1]
    local v24 = identity * v23.C0 * v23.motor.Transform * v23.C1i
    local Y = (v23.C0 * v23.motor.Transform).Position.Y
    local v25 = u277.HEIGHT / 5.7
    v25 = math.clamp(Y - math.max(a4, u1212 + (u277.CROUCH_FLOOR + (u277.KNEEL_FLOOR - u277.CROUCH_FLOOR) * (math.clamp(a3 / a2, 0, 1))) * v25), -1, 1.5)
        * a2
    local legs = self.legs

    if not legs then
        self.legs = {{}, {}}
    end

    local v26 = math.rad(u277.KNEE_MIN)
    local v27 = 0

    for i = 1, 2 do
        v2 = i * 3 + 7
        v3 = entries[v2]
        v4 = entries[v2 + 1]
        v6 = entries[v2 + 2]
        v2 = legs[i]
        v7 = v24 * v3.C0 * v3.motor.Transform * v3.C1i
        v8 = v7 * v4.C0 * v4.motor.Transform * v4.C1i
        v9 = v8 * v6.C0 * v6.motor.Transform * v6.C1i
        v2.UL = v7
        v2.LL = v8
        v2.FT = v9
        v10 = false

        if (math.abs(v8.YVector.Y)) < 0.5 then
            Size = v4.part.Size
            v10 = v8.Y
                - ((math.abs(v8.XVector.Y)) * Size.X
                    + (math.abs(v8.YVector.Y)) * Size.Y
                    + (math.abs(v8.ZVector.Y)) * Size.Z)
                    / 2
                < u1212 + 0.3
        end

        kneeLeg = v1.kneeLeg
        v12 = kneeLeg[i]
        v14 = (if not v10 then 0 else 1) - v1.kneeLeg[i]
        v17 = 8 * v21
        kneeLeg[i] = v12 + v14 * math.min(1, v17)
        v2.kn = v1.kneeLeg[i] * v5
        plant = v1.plant
        v12 = plant[i]
        v14 = (if not (0.85 < v9.YVector.Y) then 0 else if v10 then 0 else 1) - v1.plant[i]
        v17 = 8 * v21
        plant[i] = v12 + v14 * math.min(1, v17)
        v2.H = (v24 * v3.C0).Position
        v2.K = (v7 * v4.C0).Position
        v2.A = (v8 * v6.C0).Position
        Magnitude = (v2.K - v2.H).Magnitude
        Magnitude_2 = (v2.A - v2.K).Magnitude
        v2.a = Magnitude
        v2.b = Magnitude_2
        A_2 = v2.A
        Size_2 = v6.part.Size
        v2.at = A_2
            - Vector3.new(0, (math.max(0, v9.Y - ((math.abs(v9.XVector.Y)) * Size_2.X + (math.abs(v9.YVector.Y)) * Size_2.Y + (math.abs(v9.ZVector.Y)) * Size_2.Z) / 2 - u1212)) * v1.plant[i] * v5, 0)
        a = v2.a
        b = v2.b
        v10 = math.sqrt(a * a + b * b - 2 * a * b * (math.cos(v26)))
        v12 = v2.at - (v2.H - Vector3.new(0, v25, 0))
        Magnitude_3 = Vector3.new(v12.X, 0, v12.Z).Magnitude

        if Magnitude_3 < v10 then
            Size_3 = v6.part.Size
            v13 = math.clamp(1.25 - (v9.Y - ((math.abs(v9.XVector.Y)) * Size_3.X + (math.abs(v9.YVector.Y)) * Size_3.Y + (math.abs(v9.ZVector.Y)) * Size_3.Z) / 2 - u1212) / 0.6, 0, 1)
            v27 = math.max(v27, ((math.sqrt(v10 * v10 - Magnitude_3 * Magnitude_3)) + v12.Y) * (1 - v2.kn) * v13)
        end
    end

    v26 = v1.kneeUp or 0
    local v28 = v27 - v26
    v26 = v26 + v28 * math.min(1, (if not (v26 < v27) then 2.5 else 14) * v21)
    v1.kneeUp = v26
    v25 = v25 - v26 * v29
    v27 = Vector3.new(0, v25, 0)
    v25 = v24 - v27
    v23.motor.Transform = v23.c0i * identity:Inverse() * v25 * v23.C1

    for j = 1, 2 do
        v26 = j * 3 + 7
        v2 = entries[v26]
        v3 = entries[v26 + 1]
        local u1048 = entries[v26 + 2]
        v26 = legs[j]
        local kn = v26.kn
        v23 = v26.H - v27
        Rotation = v26.UL.Rotation
        Rotation_2 = v26.LL.Rotation
        Rotation_3 = v26.FT.Rotation

        if kn < 0.999 then
            v9 = v26.K - v27
            a_2 = v26.a
            b_2 = v26.b
            v12 = v26.at - v23
            v13 = math.clamp(v12.Magnitude, math.abs(a_2 - b_2) + 0.05, (a_2 + b_2) * 0.98)
            Unit = v12.Unit
            v12 = v23 + Unit * v13
            v15 = (a_2 * a_2 - b_2 * b_2 + v13 * v13) / (v13 * 2)
            v13 = math.sqrt((math.max(a_2 * a_2 - v15 * v15, 0)))
            v11 = v9 - v23 - Unit * (v9 - v23):Dot(Unit)

            if v11.Magnitude < 0.001 then
                v11 = Vector3.new(0, 0, -1) + Unit * Unit.Z
            end

            v10 = v23 + Unit * v15 + v11.Unit * v13
            Unit_2 = (v9 - v23).Unit
            Unit_3 = (v10 - v23).Unit
            v14 = Unit_2:Cross(Unit_3)
            Magnitude_5 = v14.Magnitude
            Unit_4 = ((if not (Magnitude_5 < 1e-05) then CFrame.fromAxisAngle(v14 / Magnitude_5, math.acos((math.clamp(Unit_2:Dot(Unit_3), -1, 1))) * 1) else identity) * (v26.A - v27 - v9)).Unit
            Unit_5 = (v12 - v10).Unit
            v18 = Unit_4:Cross(Unit_5)
            Magnitude_6 = v18.Magnitude
            v11 = if not (Magnitude_6 < 1e-05) then
                CFrame.fromAxisAngle(v18 / Magnitude_6, math.acos((math.clamp(Unit_4:Dot(Unit_5), -1, 1))) * 1)
            else
                identity
            Rotation = v15 * Rotation
            Rotation_2 = v11 * v15 * Rotation_2
        end

        if kn > 0.001 then
            a_3 = v26.a
            Unit_6 = (v26.K - v26.H).Unit
            v11 = Vector3.new(Unit_6.X, 0, Unit_6.Z)
            v11 = 0.05 < v11.Magnitude and v11.Unit or Vector3.new(0, 0, -1)
            v12 = math.clamp(v23.Y - (u1212 + 0.5 * u277.HEIGHT / 5.7), 0, a_3)
            v13 = (Vector3.new(0, -v12, 0))
                + v11 * math.sqrt(a_3 * a_3 - v12 * v12)
            Unit_8 = (v26.A - v26.K).Unit
            v11 = Vector3.new(Unit_8.X, 0, Unit_8.Z)
            v11 = 0.05 < v11.Magnitude and v11.Unit or Vector3.new(0, 0, 1)
            Unit_10 = v13.Unit
            v16 = Unit_6:Cross(Unit_10)
            Magnitude_7 = v16.Magnitude
            v9 = (if not (Magnitude_7 < 1e-05) then
                CFrame.fromAxisAngle(v16 / Magnitude_7, math.acos((math.clamp(Unit_6:Dot(Unit_10), -1, 1))) * 1)
            else
                identity)
                * v26.UL.Rotation
            v10 = Unit_8:Cross(v11)
            Magnitude_8 = v10.Magnitude
            v13 = (if not (Magnitude_8 < 1e-05) then
                CFrame.fromAxisAngle(v10 / Magnitude_8, math.acos((math.clamp(Unit_8:Dot(v11), -1, 1))) * 1)
            else
                identity)
                * v26.LL.Rotation
            Rotation = Rotation:Lerp(v9, kn)
            Rotation_2 = Rotation_2:Lerp(v13, kn)
        end

        v26 = clear(CFrame.new(v23 - Rotation * v2.c1p) * Rotation, v23, v2.part.Size, v22)
        Position_2 = (v26 * v3.C0).Position
        v23 = CFrame.new(Position_2 - Rotation_2 * v3.c1p) * Rotation_2

        if kn > 0.01 then
            v23 = clear(
                v23,
                Position_2,
                v3.part.Size,
                v22 - (1 - kn) * 0.7,
                function(a1) -- Line: 575; upvalues: u1048 (val), u1212 (val), kn (val)
                    local Y = (a1 * u1048.C0).Position.Y
                    return u1212 + 0.47 * kn <= Y
                end
            )
        end

        Position_3 = (v23 * u1048.C0).Position
        v6 = CFrame.new(Position_3 - Rotation_3 * u1048.c1p) * Rotation_3
        Size_5 = u1048.part.Size
        Y_15 = v6.Y
        v15 = (math.abs(v6.XVector.Y)) * Size_5.X
            + (math.abs(v6.YVector.Y)) * Size_5.Y
        v17 = math.abs(v6.ZVector.Y)

        if Y_15 - (v15 + v17 * Size_5.Z) / 2 < v22 then
            XVector_5 = Rotation_3.XVector
            v11 = Vector3.new(XVector_5.X, 0, XVector_5.Z)

            if 0.3 < v11.Magnitude then
                v10 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v11.Unit, (Vector3.new(0, 1, 0)))
                v12 = 0
                v13 = 1

                for k = 1, 6 do
                    v17 = (v12 + v13) / 2
                    v20 = Rotation_3:Lerp(v10, v17)
                    v19 = CFrame.new(Position_3 - v20 * u1048.c1p) * v20

                    if not (v22
                        <= v19.Y
                            - ((math.abs(v19.XVector.Y)) * Size_5.X
                                + (math.abs(v19.YVector.Y)) * Size_5.Y
                                + (math.abs(v19.ZVector.Y)) * Size_5.Z)
                                / 2) then
                        v12 = v17
                    else
                        v13 = v17
                    end
                end

                v14 = Rotation_3:Lerp(v10, v13)
                v6 = CFrame.new(Position_3 - v14 * u1048.c1p) * v14
            end
        end

        v2.motor.Transform = v2.c0i * v25:Inverse() * v26 * v2.C1
        v3.motor.Transform = v3.c0i * v26:Inverse() * v23 * v3.C1
        u1048.motor.Transform = u1048.c0i * v23:Inverse() * v6 * u1048.C1
    end
end

function u193:feetTo() -- Line: 601; upvalues: identity (val)
    local Magnitude, Magnitude_2, Magnitude_4, Magnitude_5, Position, Position_2, Position_3, Position_5, Unit,
        Unit_2, Unit_3, Unit_4, Unit_5, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
    local entries = self.entries
    local CFrame_2 = self.hrp.CFrame
    local v16 = entries[1]
    local v17 = identity * v16.C0 * v16.motor.Transform * v16.C1i

    for i = 1, 2 do
        v13 = self.feet[i]

        if v13 and 0.001 < v13.w then
            v14 = i * 3 + 7
            v15 = entries[v14]
            v1 = entries[v14 + 1]
            v2 = entries[v14 + 2]
            v14 = v17 * v15.C0 * v15.motor.Transform * v15.C1i
            v3 = v14 * v1.C0 * v1.motor.Transform * v1.C1i
            v4 = v3 * v2.C0 * v2.motor.Transform * v2.C1i
            Position = (v17 * v15.C0).Position
            Position_2 = (v14 * v1.C0).Position
            Position_3 = (v3 * v2.C0).Position
            Magnitude = (Position_2 - Position).Magnitude
            Magnitude_2 = (Position_3 - Position_2).Magnitude
            v8 = Position_3:Lerp(CFrame_2:PointToObjectSpace(v13.at), v13.w) - Position
            v9 = math.clamp(v8.Magnitude, math.abs(Magnitude - Magnitude_2) + 0.05, (Magnitude + Magnitude_2) * 0.985)
            Unit = v8.Unit
            v8 = Position + Unit * v9
            v11 = (Magnitude * Magnitude - Magnitude_2 * Magnitude_2 + v9 * v9) / (v9 * 2)
            v9 = math.sqrt((math.max(Magnitude * Magnitude - v11 * v11, 0)))
            v7 = Vector3.new(0, 0.25, -1) - Unit * Unit:Dot((Vector3.new(0, 0.25, -1)))

            if v7.Magnitude < 0.001 then
                v7 = Vector3.new(0, 1, 0)
            end

            v6 = Position + Unit * v11 + v7.Unit * v9
            Unit_2 = (Position_2 - Position).Unit
            Unit_3 = (v6 - Position).Unit
            v10 = Unit_2:Cross(Unit_3)
            Magnitude_4 = v10.Magnitude
            Unit_4 = ((if not (Magnitude_4 < 1e-05) then CFrame.fromAxisAngle(v10 / Magnitude_4, math.acos((math.clamp(Unit_2:Dot(Unit_3), -1, 1))) * 1) else identity) * (Position_3 - Position_2)).Unit
            Unit_5 = (v8 - v6).Unit
            v12 = Unit_4:Cross(Unit_5)
            Magnitude_5 = v12.Magnitude
            v8 = v14.Rotation:Lerp(v11 * v14.Rotation, v13.w)
            v6 = v3.Rotation:Lerp((if not (Magnitude_5 < 1e-05) then CFrame.fromAxisAngle(v12 / Magnitude_5, math.acos((math.clamp(Unit_4:Dot(Unit_5), -1, 1))) * 1) else identity) * v11 * v3.Rotation, v13.w)
            v11 = CFrame.new(Position - v8 * v15.c1p) * v8
            v7 = CFrame.new((v11 * v1.C0).Position - v6 * v1.c1p) * v6
            Position_5 = (v7 * v2.C0).Position
            v6 = v4.Rotation:Lerp(CFrame.identity, v13.w)
            v5 = CFrame.new(Position_5 - v6 * v2.c1p) * v6
            v15.motor.Transform = v15.c0i * v17:Inverse() * v11 * v15.C1
            v1.motor.Transform = v1.c0i * v11:Inverse() * v7 * v1.C1
            v2.motor.Transform = v2.c0i * v7:Inverse() * v5 * v2.C1
        end
    end
end

function u193:handsTo() -- Line: 646; upvalues: identity (val)
    local Magnitude, Magnitude_2, Magnitude_4, Magnitude_5, Position, Position_2, Position_3, Unit, Unit_2, Unit_3,
        Unit_4, Unit_5, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local entries = self.entries
    local CFrame_2 = self.hrp.CFrame
    local v15 = entries[1]
    local v16 = identity * v15.C0 * v15.motor.Transform * v15.C1i
    v15 = entries[2]
    local v17 = v16 * v15.C0 * v15.motor.Transform * v15.C1i

    for i = 1, 2 do
        v16 = self.hands[i]

        if v16 and 0.001 < v16.w then
            v13 = i * 3 + 1
            v14 = entries[v13]
            v1 = entries[v13 + 1]
            v2 = entries[v13 + 2]
            v13 = v17 * v14.C0 * v14.motor.Transform * v14.C1i
            v3 = v13 * v1.C0 * v1.motor.Transform * v1.C1i
            v4 = v3 * v2.C0 * v2.motor.Transform * v2.C1i
            Position = (v17 * v14.C0).Position
            Position_2 = (v13 * v1.C0).Position
            Position_3 = (v3 * v2.C0).Position
            Magnitude = (Position_2 - Position).Magnitude
            Magnitude_2 = (Position_3 - Position_2).Magnitude
            v8 = Position_3:Lerp(CFrame_2:PointToObjectSpace(v16.at), v16.w) - Position
            v9 = math.clamp(v8.Magnitude, math.abs(Magnitude - Magnitude_2) + 0.05, (Magnitude + Magnitude_2) * 0.985)
            Unit = v8.Unit
            v8 = Position + Unit * v9
            v11 = (Magnitude * Magnitude - Magnitude_2 * Magnitude_2 + v9 * v9) / (v9 * 2)
            v9 = math.sqrt((math.max(Magnitude * Magnitude - v11 * v11, 0)))
            v7 = Vector3.new(if i ~= 1 then 0.5 else -0.5, -1, 0.3)
            v6 = v7 - Unit * Unit:Dot(v7)

            if v6.Magnitude < 0.001 then
                v6 = Vector3.new(0, -1, 0)
            end

            v7 = Position + Unit * v11 + v6.Unit * v9
            Unit_2 = (Position_2 - Position).Unit
            Unit_3 = (v7 - Position).Unit
            v10 = Unit_2:Cross(Unit_3)
            Magnitude_4 = v10.Magnitude
            Unit_4 = ((if not (Magnitude_4 < 1e-05) then CFrame.fromAxisAngle(v10 / Magnitude_4, math.acos((math.clamp(Unit_2:Dot(Unit_3), -1, 1))) * 1) else identity) * (Position_3 - Position_2)).Unit
            Unit_5 = (v8 - v7).Unit
            v12 = Unit_4:Cross(Unit_5)
            Magnitude_5 = v12.Magnitude
            v8 = v13.Rotation:Lerp(v11 * v13.Rotation, v16.w)
            v7 = v3.Rotation:Lerp((if not (Magnitude_5 < 1e-05) then CFrame.fromAxisAngle(v12 / Magnitude_5, math.acos((math.clamp(Unit_4:Dot(Unit_5), -1, 1))) * 1) else identity) * v11 * v3.Rotation, v16.w)
            v5 = v4.Rotation:Lerp(v6 * v11 * v4.Rotation, v16.w)
            v11 = CFrame.new(Position - v8 * v14.c1p) * v8
            v6 = CFrame.new((v11 * v1.C0).Position - v7 * v1.c1p) * v7
            v7 = CFrame.new((v6 * v2.C0).Position - v5 * v2.c1p) * v5
            v14.motor.Transform = v14.c0i * v17:Inverse() * v11 * v14.C1
            v1.motor.Transform = v1.c0i * v11:Inverse() * v6 * v1.C1
            v2.motor.Transform = v2.c0i * v6:Inverse() * v7 * v2.C1
        end
    end
end

function u193.update(a1)
    -- Line: 690
    -- upvalues: u204 (val), u201 (val), u277 (val), identity (val), u205 (val), origArm (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23,
        v24, v25, v26, v27, v28, v29, v30
    local CFrame_2 = a1.hrp.CFrame
    local entries = a1.entries
    local v31 = nil

    for i, j in entries do
        v30 = CFrame_2:ToObjectSpace(j.bone.TransformedWorldCFrame)
        u204[i] = v30.Rotation
        v3 = u204[i]
        u201[i] = v3 * j.O

        if i == 1 then
            v31 = v30.Position
        end
    end

    local v32 = nil
    local v33 = os.clock()
    local v34 = math.min(0.1, v33 - (a1.t or v33))
    a1.t = v33

    a1:scan(v33)

    v33 = (a1.runS or 0)
        + ((if not a1.down then
            if not a1.hold then a1.runT or 0 else a1.gunRunT or 0
        else
            0)
            - (a1.runS or 0))
            * math.min(1, v34 * 10)
    local v35 = (a1.kneelS or 0)
        + ((not a1.down and a1.kneelT or 0) - (a1.kneelS or 0))
            * math.min(1, v34 * 10)
    local v36 = (a1.crouchS or 0)
        + ((not a1.down and a1.crouchT or 0) - (a1.crouchS or 0))
            * math.min(1, v34 * 10)
    a1.runS = v33
    a1.kneelS = v35
    a1.crouchS = v36
    v30 = (a1.armed or 0)
        + ((a1.hold and 1 - (a1.gunRunT or 0) or 0) - (a1.armed or 0))
            * math.min(1, v34 * 8)
    a1.armed = v30
    local hum = a1.hum
    local v37 = false

    if hum ~= nil then
        v37 = not a1.hrp.Anchored and hum.FloorMaterial == Enum.Material.Air
    end

    local v38 = (a1.air or 0)
        + ((if not v37 then 0 else 1) - (a1.air or 0)) * math.min(1, v34 * 9)
    a1.air = v38
    v37 = if a1.down or a1.seated then
        0
    else
        if a1.src then (a1.gaitT or 0) * (1 - v36) * (1 - v38) * (u277.GAIT or 0) else 0
    v37 = (a1.gaitS or 0) + (v37 - (a1.gaitS or 0)) * math.min(1, v34 * 12)
    a1.gaitS = v37
    v3 = u201[1]
    local v39 = u201[2]
    local v40 = 0
    local v41 = v30 * (u277.LEG_GROUND + (u277.LEG_AIR - u277.LEG_GROUND) * v38)
        + (1 - v30) * u277.LEG_FREE * v38

    if a1.down then
        v41 = 0
    end

    local v42 = u201[1]
    local v43 = v42:VectorToObjectSpace(-(u201[10].UpVector + u201[13].UpVector))
    local v44 = v41 > 0.001
        and math.clamp(math.atan2(-v43.Z, -v43.Y) * v41, -u277.LEG_CAP, u277.LEG_CAP)
        or 0

    if v36 > 0.001 then
        v44 = v44 * (1 - v36)
    end

    v44 = v44 * (1 - v37)
    v43 = (a1.legA or 0) + (v44 - (a1.legA or 0)) * math.min(1, v34 * 14)
    a1.legA = v43

    if 0.004 < (math.abs(v43)) then
        v44 = v42 * CFrame.Angles(-v43, 0, 0) * v42:Inverse()
        u201[1] = v44 * u201[1]
        u201[10] = v44 * u201[10]
        u201[11] = v44 * u201[11]
        u201[12] = v44 * u201[12]
        u201[13] = v44 * u201[13]
        u201[14] = v44 * u201[14]
        u201[15] = v44 * u201[15]
    end

    v42 = (v43 * u277.CHEST_FOLLOW * (1 - v38) + math.rad(u277.AIR_LEAN) * v38)
        * v30

    if 0.002 < (math.abs(v42)) then
        v32 = CFrame.Angles(-v42, 0, 0)
        u201[2] = v32 * u201[2]
        u201[3] = v32 * u201[3]
        u201[4] = v32 * u201[4]
        u201[5] = v32 * u201[5]
        u201[6] = v32 * u201[6]
        u201[7] = v32 * u201[7]
        u201[8] = v32 * u201[8]
        u201[9] = v32 * u201[9]
    end

    local AssemblyLinearVelocity = a1.hrp.AssemblyLinearVelocity
    v42 = math.clamp((Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude - 1) / 5, 0, 1)
    a1.moving = (a1.moving or 0) + (v42 - (a1.moving or 0)) * math.min(1, v34 * 8)
    v42 = (if not a1.down then a1.moving else 0) * (1 - v37)

    if v42 > 0.01 then
        v41 = 1 - (1 - u277.SWAY_KEEP) * v42
        v43, v44, v4 = u201[1]:ToEulerAnglesYXZ()
        v5 = (CFrame.fromEulerAnglesYXZ(v43, v44 * v41, v4 * v41)) * u201[1]:Inverse()
        u201[1] = v5 * u201[1]
        u201[10] = v5 * u201[10]
        u201[11] = v5 * u201[11]
        u201[12] = v5 * u201[12]
        u201[13] = v5 * u201[13]
        u201[14] = v5 * u201[14]
        u201[15] = v5 * u201[15]
        v6, v7, v8 = u201[2]:ToEulerAnglesYXZ()
        v6 = CFrame.fromEulerAnglesYXZ(v6, v7 * v41, v8 * v41)
        v5 = v6 * u201[2]:Inverse()
        u201[2] = v5 * u201[2]
        u201[3] = v5 * u201[3]
        u201[4] = v5 * u201[4]
        u201[5] = v5 * u201[5]
        u201[6] = v5 * u201[6]
        u201[7] = v5 * u201[7]
        u201[8] = v5 * u201[8]
        u201[9] = v5 * u201[9]
        v32 = v5 * (v32 or identity)
    end

    if not a1.down and v42 > 0.01 then
        v43 = math.rad(u277.LEAN_FREE)
        v44 = 1 - (1 - u277.LEAN_KEEP) * v42 * (1 - v36)
        local UpVector_3 = u201[2].UpVector
        v5 = math.atan2(-UpVector_3.Z, UpVector_3.Y)

        if v43 < v5 then
            v6 = CFrame.Angles((v5 - v43) * (1 - v44), 0, 0)
            u201[2] = v6 * u201[2]
            u201[3] = v6 * u201[3]
            u201[4] = v6 * u201[4]
            u201[5] = v6 * u201[5]
            u201[6] = v6 * u201[6]
            u201[7] = v6 * u201[7]
            u201[8] = v6 * u201[8]
            u201[9] = v6 * u201[9]
            v32 = v6 * (v32 or identity)
        end

        local UpVector_4 = u201[1].UpVector
        v5 = math.atan2(-UpVector_4.Z, UpVector_4.Y)

        if v43 < v5 then
            u201[1] = (CFrame.Angles((v5 - v43) * (1 - v44), 0, 0)) * u201[1]
        end
    end

    if v37 > 0.01 then
        local function fit(a1, a2) -- Line: 783; upvalues: u277 (upval)
            local v1, v2, v3 = a1:ToEulerAnglesYXZ()
            local v4 = -v1
            v4 = v4 > 0 and math.min(v4 * a2, (math.rad(u277.GAIT_LEAN_CAP)))
                or v4 * 0.5

            return (CFrame.fromEulerAnglesYXZ(-v4, v2 * u277.GAIT_TWIST, v3 * u277.GAIT_ROLL)), v4,
                v2 * u277.GAIT_TWIST
        end

        v44 = u201[1]
        local GAIT_HIP_LEAN = u277.GAIT_HIP_LEAN
        v7, v8, v9 = v3:ToEulerAnglesYXZ()
        v10 = -v7
        v5 = CFrame.fromEulerAnglesYXZ(-(v10 > 0 and math.min(v10 * GAIT_HIP_LEAN, (math.rad(u277.GAIT_LEAN_CAP))) or v10 * 0.5), v8 * u277.GAIT_TWIST, v9 * u277.GAIT_ROLL)
        v11 = v8 * u277.GAIT_TWIST
        u201[1] = (v44:Lerp(v5, v37))
        v43 = v37 * (1 - v30)

        if v43 > 0.01 then
            local GAIT_LEAN = u277.GAIT_LEAN
            v7, v8, v9 = v39:ToEulerAnglesYXZ()
            v10 = -v7
            v10 = v10 > 0
                and math.min(v10 * GAIT_LEAN, (math.rad(u277.GAIT_LEAN_CAP)))
                or v10 * 0.5
            v44 = CFrame.fromEulerAnglesYXZ(-v10, v8 * u277.GAIT_TWIST, v9 * u277.GAIT_ROLL)
            v5 = v8 * u277.GAIT_TWIST
            v6 = identity:Lerp(v44 * u201[2]:Inverse(), v43)
            u201[2] = v6 * u201[2]
            u201[3] = v6 * u201[3]
            u201[4] = v6 * u201[4]
            u201[5] = v6 * u201[5]
            u201[6] = v6 * u201[6]
            u201[7] = v6 * u201[7]
            u201[8] = v6 * u201[8]
            u201[9] = v6 * u201[9]
            v32 = v6 * (v32 or identity)
            v8 = u201[3]
            v10 = CFrame.fromEulerAnglesYXZ(-v10 * 0.3, v5 * 0.25, 0)
            u201[3] = (v8:Lerp(v10, v43 * u277.GAIT_HEAD))
        end
    end

    u205[1] = nil
    u205[2] = nil

    if a1.down or not (v38 < 0.99) then
        v1 = a1
    else
        local Size
        v39 = a1.restPelvis + (v31 - a1.restPelvis) * a1.ratio
            - u201[1] * entries[1].c1p
        v3 = (1 / 0)

        for k = 0, 1 do
            v5 = v39
            v6 = 1
            v9 = k * 3 + 10
            v7 = k * 3 + 12

            for n = v9, v7 do
                v30 = entries[n]
                v5 = v5 + u201[v6] * v30.c0p - u201[n] * v30.c1p
                v6 = n
            end

            v7 = u201[k * 3 + 12]
            Size = entries[k * 3 + 12].part.Size
            v6 = v5.Y
                - 0.5
                    * ((math.abs(v7.UpVector.Y)) * Size.Y
                        + (math.abs(v7.LookVector.Y)) * Size.Z
                        + (math.abs(v7.RightVector.Y)) * Size.X)
            u205[k + 1] = v6

            if v6 < v3 then
                v3 = v6
            end
        end

        local ground = a1.ground
        v40 = (math.clamp(-ground - v3, -0.45 * ground, 0.12 * ground)) * (1 - v38)
    end

    v43 = (v1.lift or 0) + (v40 - (v1.lift or 0)) * math.min(1, v34 * 22)
    v1.lift = v43

    if not v1.down and v38 < 0.9 then
        local RightVector_2, footW, footW_2
        local ground_2 = v1.ground

        for m = 1, 2 do
            v6 = u205[m]

            if v6 then
                v7 = (math.clamp(1 - (v6 + v43 + ground_2 - 0.1) / 0.55, 0, 1)) * (1 - v38)
                    * u277.FOOT_FLAT
                footW = v1.footW or {0, 0}
                v1.footW = footW
                footW_2 = v1.footW
                v9 = footW_2[m]
                v11 = v7 - v1.footW[m]
                v14 = v34 * 10
                footW_2[m] = v9 + v11 * math.min(1, v14)
                v7 = v1.footW[m]

                if v7 > 0.01 then
                    v8 = m * 3 + 9
                    RightVector_2 = u201[v8].RightVector
                    v10 = Vector3.new(RightVector_2.X, 0, RightVector_2.Z)

                    if 0.3 < v10.Magnitude then
                        u201[v8] = (u201[v8]:Lerp(CFrame.fromMatrix(Vector3.new(0, 0, 0), v10.Unit, (Vector3.new(0, 1, 0))), v7))
                    end
                end
            end
        end
    end

    v38 = v1.seated == true
    v44 = v1.restPelvis + (v31 - v1.restPelvis) * v1.ratio
        + Vector3.new(0, v43, 0)

    if not v38 then
        v1.sitY = nil
    else
        v44 = (Vector3.new(0, 0.36 - u277.SEAT_DROP, 0)) + (v31 - v1.restPelvis)

        if v1.roofY then
            v43 = CFrame_2:PointToObjectSpace(entries[3].part.Position)
            v4 = CFrame_2:PointToObjectSpace(entries[1].part.Position)
            v4 = math.min(v44.Y, v1.roofY - (v43.Y + (v1.headTop or entries[3].part.Size.Y * 0.5) + u277.HEADROOM - v4.Y))

            if v1.seatY then
                v4 = math.max(v4, v1.seatY + entries[1].part.Size.Y * 0.5 - u277.SEAT_SINK)
            end

            v1.sitY = (v1.sitY or v4)
                + (v4 - (v1.sitY or v4)) * math.min(1, v34 * 10)
            v44 = Vector3.new(v44.X, v1.sitY, v44.Z)
        end
    end

    if not v38 and 0.001 < (v1.sitting or 0) then
        v44 = v44:Lerp((Vector3.new(0, 0.36 - u277.SEAT_DROP, 0)) + (v31 - v1.restPelvis), (math.min(v1.sitting, 1)))
        v1.sitY = v44.Y
    end

    if not (v37 > 0.01) then
        v1.strideS = nil
    else
        local LookVector_2, Magnitude_2, Magnitude_3, Size_2, Unit, Unit_2, Unit_3, Unit_4, Unit_5, Unit_6, a, b, v45,
            v46
        local src = v1.src
        local ground_3 = v1.ground
        local ratio = v1.ratio
        local legRatio = v1.legRatio
        local AssemblyLinearVelocity_2 = v1.hrp.AssemblyLinearVelocity
        v8 = math.clamp((v1.char:GetAttribute("RRLabSpeed") or Vector3.new(AssemblyLinearVelocity_2.X, 0, AssemblyLinearVelocity_2.Z).Magnitude) / (legRatio * math.max(v1.gaitV or 0, 0.5)), 0.6, u277.STRIDE_MAX)
        v9 = (v1.strideS or v8) + (v8 - (v1.strideS or v8)) * math.min(1, v34 * 8)
        v1.strideS = v9
        v8 = v31 - v1.restPelvis
        v10 = src.pelvis + v8
        local restPelvis_3 = v1.restPelvis
        v12 = Vector3.new(restPelvis_3.X + v8.X * ratio * u277.GAIT_SWAY, restPelvis_3.Y + v8.Y * ratio - u277.GAIT_DROP * math.max(0, v9 - 1), restPelvis_3.Z + v8.Z * ratio)
        v11 = v12 - u201[1] * entries[1].c1p

        for i5 = 1, 2 do
            v8 = i5 * 3 + 7
            v16 = entries[v8]
            v17 = entries[v8 + 2]
            v45 = src[i5]
            v18 = if i5 ~= 1 then 1 else -1
            v19 = v10 + u204[1] * v45.hip
            v20 = v19 + u204[v8] * v45.knee
            v21 = v20 + u204[v8 + 1] * v45.ankle
            v22 = v21 + u204[v8 + 2] * v45.toe
            v23 = math.max(0, (math.min(v21.Y - src.ankleY, v22.Y - src.toeY)))
                * ratio
            v22 = v11 + u201[1] * v16.c0p
            v24 = (v21.X - v19.X) * legRatio * v9
            v25 = (v21.Z - v19.Z) * legRatio * v9

            if 0.12 < -v18 * v24 then
                v24 = -v18 * 0.12
            end

            LookVector_2 = (u204[v8 + 2] * v17.O).LookVector
            v26 = math.clamp(1 - v23 / 0.3, 0, 1)
            v26 = (math.asin((math.clamp(LookVector_2.Y, -1, 1)))) * u277.GAIT_FOOT
                * (1 - v26 * 0.75)
            v16 = math.clamp((Vector3.new(LookVector_2.X, 0, LookVector_2.Z).Magnitude - 0.35) / 0.3, 0, 1)
            v27 = CFrame.fromEulerAnglesYXZ(v26, math.atan2(-LookVector_2.X, -LookVector_2.Z) * 0.6 * v16, 0)
            v26 = -(v27 * v17.c1p)
            Size_2 = v17.part.Size
            v17 = v26.Y
                - ((math.abs(v27.XVector.Y)) * Size_2.X
                    + (math.abs(v27.YVector.Y)) * Size_2.Y
                    + (math.abs(v27.ZVector.Y)) * Size_2.Z)
                    / 2
            v26 = Vector3.new(v22.X + v24, -ground_3 + v23 - v17, v22.Z + v25)
            a = v45.a
            b = v45.b
            v25 = v26 - v22
            v26 = math.clamp(v25.Magnitude, math.abs(a - b) + 0.05, (a + b) * 0.985)
            Unit = v25.Unit
            v25 = (a * a - b * b + v26 * v26) / (v26 * 2)
            v28 = math.sqrt((math.max(a * a - v25 * v25, 0)))
            Unit_2 = (v21 - v19).Unit
            v46 = Vector3.new((v20 - v19 - Unit_2 * (v20 - v19):Dot(Unit_2)).X * 0.25, 0, -1)
            v23 = v46 - Unit * v46:Dot(Unit)

            if v23.Magnitude < 0.001 then
                v23 = Vector3.new(0, 1, 0)
            end

            v46 = v22 + Unit * v25 + v23.Unit * v28
            Unit_3 = (u201[v8] * v45.j1).Unit
            Unit_4 = (v46 - v22).Unit
            v25 = Unit_3:Cross(Unit_4)
            Magnitude_2 = v25.Magnitude
            Unit_5 = ((if not (Magnitude_2 < 1e-05) then CFrame.fromAxisAngle(v25 / Magnitude_2, math.acos((math.clamp(Unit_3:Dot(Unit_4), -1, 1))) * 1) else identity) * (u201[v8 + 1] * v45.j2)).Unit
            Unit_6 = (v22 + Unit * v26 - v46).Unit
            v20 = Unit_5:Cross(Unit_6)
            Magnitude_3 = v20.Magnitude
            v46 = (if not (Magnitude_3 < 1e-05) then
                CFrame.fromAxisAngle(v20 / Magnitude_3, math.acos((math.clamp(Unit_5:Dot(Unit_6), -1, 1))) * 1)
            else
                identity)
                * v28
                * u201[v8 + 1]
            u201[v8] = (u201[v8]:Lerp(v28 * u201[v8], v37))
            v29 = v8 + 1
            u201[v29] = (u201[v8 + 1]:Lerp(v46, v37))
            v29 = v8 + 2
            u201[v29] = (u201[v8 + 2]:Lerp(v27, v37))
        end

        v44 = v44:Lerp(v12, v37)
    end

    v4 = u201[2]
    local reach = v1.reach
    v6 = origArm()

    if v6 and v1.arms then
        local v47, v48, v49
        v7 = entries[1]
        v8 = entries[2]
        v9 = v38 and 1 / v6.f or 1
        v10 = nil

        if v38 and v1.spine2 then
            v11 = (CFrame_2:ToObjectSpace(v1.spine2.TransformedWorldCFrame)).Rotation
            v10 = Vector3.new(0, 0.36000001430511475, 0) + (v31 - v1.restPelvis)
                + u204[1] * v6.s2
                + v11 * v6.s3
        end

        v11 = v44 - u201[1] * v7.c1p + u201[1] * v8.c0p
            - u201[2] * v8.c1p
        v12 = {}
        v13 = {}
        v14 = {}
        v15 = {}

        for i6 = 1, 2 do
            v18 = v1.arms[i6]
            v19 = i6 * 3 + 1
            v8 = (CFrame_2:ToObjectSpace(v18.clav.TransformedWorldCFrame)).Rotation
            v22 = u204[2] * v6[i6][1]
            v12[i6] = (v22 + v8 * v6[i6][2]) * v9
            v22 = u204[v19]
            v13[i6] = v22 * v6[i6][3] * v9
            v21 = v13[i6]
            v24 = u204[v19 + 1]
            v14[i6] = v21 + v24 * v6[i6][4] * v9

            if v32 then
                v20 = v32 * v12[i6]
                v21 = v32 * v13[i6]
                v22 = v32 * v14[i6]
                v12[i6] = v20
                v13[i6] = v21
                v14[i6] = v22
            end

            v22 = u201[2]
            v15[i6] = v11 + v22 * entries[v19].c0p
        end

        v16 = (v12[1] + v12[2]) / 2
        v17 = (v15[1] + v15[2]) / 2

        for i7 = 1, 2 do
            v20 = v1.arms[i7]
            v21 = i7 * 3 + 1
            v11 = (v6[i7][3].Magnitude + v6[i7][4].Magnitude) * v9
            v11 = math.clamp((-v4:VectorToObjectSpace(v14[i7]).Z / v11 - u277.REACH_FROM) / (u277.REACH_FULL - u277.REACH_FROM), 0, 1)
            v7 = if not v38 then
                nil
            else
                if v1.wheelL == nil then
                    nil
                else
                    not (i7 ~= 1) and v1.wheelL or v1.wheelR or nil

            if v7 then
                v11 = 1
            end

            reach[i7] = v11

            if v11 > 0.001 then
                v22 = v7 and v7 - v15[i7]
                    or v10 and v10 + v12[i7] + v14[i7] - v15[i7]
                        or v17 + (v12[i7] - v16) + v14[i7] - v15[i7]
                v23 = v20.l1
                v24 = v20.l2
                v25 = math.clamp(v22.Magnitude, math.abs(v23 - v24) + 0.05, v23 + v24 - 0.02)
                v26 = v22.Unit
                v22 = v13[i7] - v26 * v13[i7]:Dot(v26)

                if v22.Magnitude < 0.001 then
                    v22 = Vector3.new(0, -1, 0) + v26 * v26.Y
                end

                v22 = v22.Unit
                v27 = (v23 * v23 - v24 * v24 + v25 * v25) / (v25 * 2)
                v24 = v26 * v27
                    + v22 * math.sqrt((math.max(0, v23 * v23 - v27 * v27)))
                v29 = (u201[v21] * v20.j1).Unit
                v47 = v24.Unit
                v27 = v29:Cross(v47)
                v23 = v27.Magnitude
                u201[v21] = (if not (v23 < 1e-05) then
                    CFrame.fromAxisAngle(v27 / v23, math.acos((math.clamp(v29:Dot(v47), -1, 1))) * v11)
                else
                    identity)
                    * u201[v21]
                v28 = v21 + 1
                v47 = (u201[v21 + 1] * v20.j2).Unit
                v48 = (v26 * v25 - v24).Unit
                v22 = v47:Cross(v48)
                v49 = v22.Magnitude
                u201[v28] = (if not (v49 < 1e-05) then
                    CFrame.fromAxisAngle(v22 / v49, math.acos((math.clamp(v47:Dot(v48), -1, 1))) * v11)
                else
                    identity)
                    * u201[v21 + 1]
            end
        end
    end

    v7 = u277.ARM_GAIN
    v8 = u277.ARM_CAP

    for i8 = 0, 1 do
        v6 = i8 * 3 + 4
        v32 = if i8 ~= 0 then 1 else -1
        v2 = v4:VectorToObjectSpace(-u201[v6].UpVector)
        v12 = v2.X * v32

        if v12 > 0 and v2.Y < 0 then
            v13 = reach[i8 + 1]

            if v13 < 0.999 then
                v13 = math.min(math.atan2(v12, -v2.Y), v8) * v7 * v2.Y
                    * v2.Y
                    * (1 - reach[i8 + 1])
                v14 = v4 * CFrame.Angles(0, 0, -v32 * v13) * v4:Inverse()
                v15 = v6 + 2

                for i9 = v6, v15 do
                    u201[i9] = v14 * u201[i9]
                end
            end
        end
    end

    v11 = nil

    for i10, i11 in entries, nil, v11 do
        v8 = u201[i10]

        if i10 ~= 1 then
            i11.motor.Transform = (u201[i11.parent] * i11.c0):Inverse() * v8 * i11.c1
        else
            i11.motor.Transform = i11.c0i * (CFrame.new(v44) * v8 * i11.c1)
        end
    end

    v33 = v33 * (1 - v37)

    if v33 > 0.01 then
        v5 = entries[3]
        v4 = v5.motor.Transform
        v37 = (v5.c0 * v4.Rotation * (v5.c1:Inverse())):Lerp(CFrame.Angles(math.rad(u277.RUN_HEAD), 0, 0), v33 * u277.RUN_HEAD_HOLD)
        v5.motor.Transform = (CFrame.new(v4.Position))
            * (v5.c0:Inverse() * v37 * v5.c1)
    end

    v1.lookNow = (v1.lookNow or 0) + ((v1.lookUp or 0) - (v1.lookNow or 0)) * 0.15
    v9 = math.abs(v1.lookNow)

    if v9 > 0.2 and not v38 then
        v33 = entries[3]
        v9 = v33.motor.Transform
        v10 = v33.c0 * v9.Rotation * v33.c1:Inverse()
        v33.motor.Transform = (CFrame.new(v9.Position))
            * ((v33.c0:Inverse())
                * (v10 * CFrame.Angles(math.rad(v1.lookNow), 0, 0))
                * v33.c1)
    end

    if not (v36 > 0.01) or v38 then
        v9 = v1.plant
        v10 = v1.plant
        v11 = v1.kneeLeg
        v12 = v1.kneeLeg
        v9[1] = 0
        v10[2] = 0
        v11[1] = 0
        v12[2] = 0
        v1.kneeUp = 0
    else
        v1:crouchFit(v36, v35, v1.restPelvis.Y + (v31.Y - v1.restPelvis.Y) * v1.ratio * u277.CROUCH_DEPTH, v34)
    end

    if v1.feet then
        v1:feetTo()
    end

    if v1.hands then
        v1:handsTo()
    end
end

function u277.hitCF(a1, a2) -- Line: 1050; upvalues: u277 (val)
    local v1 = u277.HEIGHT / 6.45
    local Attribute = a1:GetAttribute("RRGround") or 3 * v1

    return (CFrame.new(a2.X * v1, (a2.Y + 3) * v1 - Attribute, a2.Z * v1))
        * a2.Rotation
end

local u231 = setmetatable(
    {},
    {__mode = "k"}
)

function u277.grip(a1) -- Line: 1059; upvalues: u231 (val), along (val)
    local v1 = u231[a1]

    if v1 == nil then
        v1 = false
        local v2 = a1:FindFirstChild("HumanoidRootPart")
        local v3 = a1:FindFirstChild("RootPart")
        local RightHand = a1:FindFirstChild("RightHand")
        local RootJoint = v2 and v2:FindFirstChild("RootJoint")

        if v3 and RootJoint and RightHand then
            local walk
            local v4 = RootJoint.C0 * RootJoint.C1:Inverse()
            local u32 = {}

            function walk(a1, a2) -- Line: 199; upvalues: u32 (val), walk (val)
                local v1

                for i, j in a1:GetChildren() do
                    if j:IsA("Bone") then
                        v1 = a2 * j.CFrame
                        u32[j.Name] = v1

                        walk(j, v1)
                    end
                end
            end

            walk(v3, v4)

            local R_arm_3_jnt = u32.R_arm_3_jnt
            local R_arm_2_jnt = u32.R_arm_2_jnt

            if R_arm_3_jnt and R_arm_2_jnt then
                v2 = (R_arm_3_jnt.Rotation:Inverse())
                    * along(R_arm_3_jnt.Position - R_arm_2_jnt.Position)
                local RightGripAttachment = RightHand:FindFirstChild("RightGripAttachment")
                local v5 = {hand = RightHand, Oinv = v2:Inverse()}
                local Position = RightGripAttachment and RightGripAttachment.Position
                    or Vector3.new(0, -RightHand.Size.Y * 0.4, 0)
                v5.at = Position
                v1 = v5
            end
        end

        u231[a1] = v1
    end

    if v1 and v1.hand.Parent then
        local CFrame_2 = v1.hand.CFrame
        return (CFrame.new(CFrame_2 * v1.at)) * (CFrame_2.Rotation * v1.Oinv)
    end

    u231[a1] = nil

    return nil
end

function u277.bone(a1, a2) -- Line: 1082
    local RootPart = a1:FindFirstChild("RootPart")
    local v1 = RootPart and RootPart:FindFirstChild(a2, true)

    return v1 and v1.TransformedWorldCFrame or nil
end

return u277