-- Instance: ReplicatedStorage.RobRushWeapons.Sfx
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushWeapons.Sfx
-- Decompile time: 14.96 ms

local Sound
local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")
local Debris = game:GetService("Debris")
local v1 = {}
local u17 = {
    dry = {95586523448387, 2.5},
    hit_body = {104042947110255, 1.3},
    hit_head = {82712632253737, 1},
    punch_swing = {80441994289876, 8},
    melee_body = {87489636858710, 2.2},
    melee_glass = {91696510103119, 1.1},
    melee_metal = {106518615437678, 1},
    melee_wood = {122902125369966, 1},
    impact_glass = {92998826701598, 1.1},
    glass_break_small = {93549557224847, 2},
    glass_break_medium = {121445018119000, 2},
    box_break = {90295474536201, 0.8},
    till_open = {98236354505788, 3.5},
}
local u57 = {
    handgun_dp9 = 75135853505630,
    handgun_dp9_silenced = 79938865555259,
    handgun_lbr44 = 81068779561004,
    handgun_lbr44_silenced = 115943522467391,
    handgun_valture50 = 90135715903887,
    handgun_valture50_silenced = 94411856436936,
    lmgM2 = 93103114092537,
    rifle_drm14 = 137304265450274,
    rifle_drm14_silenced = 111609738457589,
    rifle_rc556 = 137486835882946,
    rifle_rc556_silenced = 124570476496730,
    smg_jp7 = 131243993558561,
    shotgun_harris500 = 96146386907417,
    rifle_kl545 = 132099367960559,
    rifle_kl545_silenced = 71743672209005,
    rifle_star_h = 75796447835376,
    rifle_star_h_silenced = 76497151191651,
    rifle_sr_reaper = 110886257920691,
}
local u58 = {rifle = "rifle_rc556", smg = "smg_jp7", shotgun = "shotgun_harris500", pistol = "handgun_dp9"}
local u59 = {
    rc556_shot = {"self", {{0, 0.85}, {1.1, 0.85}, {2.2, 0.85}, {3.3, 0.85}, {4.4, 0.85}, {5.5, 0.85}}},
    rc556_tail = {"self", {{6.6, 2.4}, {9.25, 2.4}, {11.9, 2.4}, {14.55, 2.4}}},
    dp9_shot = {"self", {{17.2, 2.2}, {19.65, 2.2}, {22.1, 2.2}, {24.55, 2.2}, {27, 2.2}, {29.45, 2.2}}},
    rc556_reload = {"self", {{31.9, 2.286}, {34.436, 2.4}, {37.086, 2.4}}},
    dp9_reload = {"self", {{39.736, 2.073}, {42.059, 2.035}, {44.344, 2.123}}},
    equip1 = {"self", {{46.717, 1.1}, {48.067, 1.1}, {49.417, 1.1}}},
    unequip1 = {"self", {{50.767, 0.7}, {51.717, 0.733}, {52.7, 0.75}}},
    equip2 = {"self", {{53.7, 1.1}, {55.05, 1.1}, {56.4, 1.1}}},
    unequip2 = {"self", {{57.75, 0.591}, {58.591, 0.68}, {59.521, 0.742}}},
    dry = {"self", {{60.513, 0.251}, {61.014, 0.257}, {61.52, 0.251}}},
    aim_in = {"self", {{62.022, 0.577}, {62.849, 0.656}, {63.755, 0.667}}},
    aim_out = {"self", {{64.672, 0.656}, {65.578, 0.665}, {66.493, 0.574}}},
    hit_body = {"self", {{67.317, 0.207}, {67.773, 0.207}, {68.23, 0.207}}},
    hit_head = {"self", {{68.687, 0.43}, {69.367, 0.68}, {70.297, 0.705}}},
    knock_ui = {"self", {{71.252, 1.336}, {72.838, 1.604}}},
    punch_swing = {"self", {{74.693, 0.564}, {75.507, 0.563}, {76.32, 0.563}}},
    rc556_shot_far = {"world_weapons", {{0, 0.85}, {1.1, 0.85}, {2.2, 0.85}, {3.3, 0.85}, {4.4, 0.85}, {5.5, 0.85}}},
    rc556_tail_far = {"world_weapons", {{6.6, 2.4}, {9.25, 2.4}, {11.9, 2.4}, {14.55, 2.4}}},
    dp9_shot_far = {"world_weapons", {{17.2, 2.2}, {19.65, 2.2}, {22.1, 2.2}, {24.55, 2.2}, {27, 2.2}, {29.45, 2.2}}},
    casing_dp9_concrete = {"world_weapons", {{31.9, 1.271}, {33.421, 1.206}, {34.877, 1.051}}},
    casing_rc556_concrete = {"world_weapons", {{36.178, 1.8}, {38.228, 1.8}, {40.278, 1.8}}},
    casing_dp9_grass = {"world_weapons", {{42.328, 0.393}, {42.971, 0.459}, {43.68, 0.393}}},
    casing_rc556_grass = {"world_weapons", {{44.323, 0.728}, {45.301, 0.958}, {46.509, 0.812}}},
    casing_dp9_ground = {"world_weapons", {{47.571, 0.393}, {48.214, 0.459}, {48.923, 0.393}}},
    casing_rc556_ground = {"world_weapons", {{49.566, 0.728}, {50.544, 0.958}, {51.752, 0.812}}},
    casing_dp9_metal = {"world_weapons", {{52.814, 1.271}, {54.335, 1.206}, {55.791, 1.051}}},
    casing_rc556_metal = {"world_weapons", {{57.092, 1.8}, {59.142, 1.8}, {61.192, 1.8}}},
    casing_dp9_sand = {"world_weapons", {{63.242, 0.393}, {63.885, 0.459}, {64.594, 0.393}}},
    casing_rc556_sand = {"world_weapons", {{65.237, 0.728}, {66.215, 0.958}, {67.423, 0.812}}},
    casing_dp9_water = {"world_weapons", {{68.485, 1.271}, {70.006, 0.867}, {71.123, 0.917}}},
    casing_rc556_water = {"world_weapons", {{72.29, 1.8}, {74.34, 1.8}, {76.39, 1.65}}},
    casing_dp9_wood = {"world_weapons", {{78.29, 1.271}, {79.811, 1.206}, {81.267, 1.051}}},
    casing_rc556_wood = {"world_weapons", {{82.568, 1.8}, {84.618, 1.8}, {86.668, 1.8}}},
    casing_dp9_glass = {"world_weapons", {{88.718, 1.271}, {90.239, 1.206}, {91.695, 1.051}}},
    casing_rc556_glass = {"world_weapons", {{92.996, 1.8}, {95.046, 1.8}, {97.096, 1.8}}},
    whizz = {"world_weapons", {{99.146, 0.6}, {99.996, 0.337}, {100.583, 0.384}, {101.217, 0.6}}},
    impact_concrete = {"world_impacts", {{0, 0.625}, {0.875, 0.828}, {1.953, 0.545}}},
    impact_default = {"world_impacts", {{2.749, 0.616}, {3.614, 0.468}, {4.332, 0.539}}},
    impact_glass = {"world_impacts", {{5.121, 1}, {6.371, 1}, {7.621, 1}}},
    impact_grass = {"world_impacts", {{8.871, 0.414}, {9.535, 0.414}, {10.199, 0.414}}},
    impact_ground = {"world_impacts", {{10.863, 0.414}, {11.527, 0.426}, {12.204, 0.414}}},
    impact_metal = {"world_impacts", {{12.868, 0.625}, {13.743, 0.574}, {14.567, 0.545}}},
    impact_sand = {"world_impacts", {{15.362, 0.788}, {16.401, 0.414}, {17.065, 0.828}}},
    impact_water = {"world_impacts", {{18.143, 1}, {19.393, 1}, {20.643, 1}}},
    impact_wood = {"world_impacts", {{21.893, 1}, {23.143, 1}, {24.393, 1}}},
    impact_car = {"world_impacts", {{25.643, 0.521}, {26.414, 0.616}, {27.28, 0.521}}},
    impact_body = {"world_impacts", {{28.051, 0.3}, {28.601, 0.3}, {29.151, 0.3}}},
    melee_body = {"world_impacts", {{29.701, 0.465}, {30.416, 0.346}, {31.012, 0.395}}},
    melee_concrete = {"world_impacts", {{31.657, 0.754}, {32.662, 0.686}, {33.597, 0.574}}},
    melee_metal = {"world_impacts", {{34.422, 0.8}, {35.472, 0.8}, {36.522, 0.8}}},
    melee_wood = {"world_impacts", {{37.572, 0.48}, {38.302, 0.456}, {39.008, 0.625}}},
    melee_glass = {"world_impacts", {{39.883, 0.21}, {40.342, 0.188}, {40.78, 0.312}}},
    melee_sand = {"world_impacts", {{41.342, 0.8}, {42.392, 0.8}, {43.442, 0.8}}},
    melee_car = {"world_impacts", {{44.492, 0.446}, {45.188, 0.484}, {45.922, 0.452}}},
    fall_ground = {"world_impacts", {{46.624, 1.212}}},
    fall_metal = {"world_impacts", {{48.086, 1.208}}},
    fall_wood = {"world_impacts", {{49.543, 1.21}}},
    fall_sand = {"world_impacts", {{51.003, 1.209}}},
    fall_water = {"world_impacts", {{52.462, 1.341}}},
    fall_glass = {"world_impacts", {{54.053, 1.208}}},
    fall_character = {"world_impacts", {{55.511, 1.208}}},
    car_hit_body = {"world_impacts", {{56.97, 0.621}, {57.84, 0.621}, {58.711, 0.62}}},
    car_bump = {"world_impacts", {{59.581, 0.62}, {60.451, 0.621}, {61.322, 0.621}}},
    car_crash = {"world_impacts", {{62.193, 1.6}, {64.043, 1.6}, {65.892, 1.6}}},
    engine_start_Buletti = {"world_cars", {{0, 1.2093}}},
    engine_idle_Buletti = {"world_cars", {{1.4093, 2.6492}}},
    engine_stop_Buletti = {"world_cars", {{4.2585, 1.378}}},
    door_close_Buletti = {"world_cars", {{5.8366, 0.5696}}},
    engine_start_Tensa = {"world_cars", {{6.6062, 0.6721}}},
    engine_idle_Tensa = {"world_cars", {{7.4783, 2.7341}}},
    engine_stop_Tensa = {"world_cars", {{10.4123, 1.1401}}},
    door_close_Tensa = {"world_cars", {{11.7524, 0.694}}},
    engine_start_Spark = {"world_cars", {{12.6465, 0.6552}}},
    engine_idle_Spark = {"world_cars", {{13.5017, 3.0688}}},
    engine_stop_Spark = {"world_cars", {{16.7705, 1.0837}}},
    door_close_Spark = {"world_cars", {{18.0541, 0.694}}},
    engine_start_RoyalE = {"world_cars", {{18.9482, 0.7554}}},
    engine_idle_RoyalE = {"world_cars", {{19.9036, 2.7237}}},
    engine_stop_RoyalE = {"world_cars", {{22.8272, 1.1562}}},
    door_close_RoyalE = {"world_cars", {{24.1834, 0.5696}}},
    engine_start_RoyalJ = {"world_cars", {{24.9531, 0.7554}}},
    engine_idle_RoyalJ = {"world_cars", {{25.9084, 2.7237}}},
    engine_stop_RoyalJ = {"world_cars", {{28.8321, 1.2135}}},
    door_close_RoyalJ = {"world_cars", {{30.2456, 0.5361}}},
    engine_start_Outrider = {"world_cars", {{30.9817, 0.5226}}},
    engine_idle_Outrider = {"world_cars", {{31.7043, 2.7979}}},
    engine_stop_Outrider = {"world_cars", {{34.7022, 1.2196}}},
    door_close_Outrider = {"world_cars", {{36.1218, 0.8103}}},
    engine_start_Titan = {"world_cars", {{37.1321, 0.6642}}},
    engine_idle_Titan = {"world_cars", {{37.9963, 2.8791}}},
    engine_stop_Titan = {"world_cars", {{41.0755, 1.4452}}},
    door_close_Titan = {"world_cars", {{42.7207, 0.8103}}},
    engine_start_Van = {"world_cars", {{43.731, 0.8154}}},
    engine_idle_Van = {"world_cars", {{44.7464, 3.0192}}},
    engine_stop_Van = {"world_cars", {{47.9657, 1.677}}},
    door_close_Van = {"world_cars", {{49.8427, 0.8149}}},
    engine_start_Wild = {"world_cars", {{50.8576, 0.5273}}},
    engine_idle_Wild = {"world_cars", {{51.5849, 3.066}}},
    engine_stop_Wild = {"world_cars", {{54.851, 1.545}}},
    door_close_Wild = {"world_cars", {{56.596, 0.827}}},
    engine_start_Guard = {"world_cars", {{57.6229, 0.5424}}},
    engine_idle_Guard = {"world_cars", {{58.3653, 3.0956}}},
    engine_stop_Guard = {"world_cars", {{61.6609, 1.0184}}},
    door_close_Guard = {"world_cars", {{62.8793, 0.814}}},
    car_impact_easy = {"world_cars", {{63.8934, 0.6207}, {64.714, 0.6207}, {65.5347, 0.6207}, {66.3554, 0.6202}}},
    car_impact_hard = {"world_cars", {{67.1756, 1.6552}, {69.0307, 1.6552}, {70.8859, 1.6552}, {72.7411, 1.6552}}},
    car_suspension = {"world_cars", {{74.5962, 0.75}, {75.5462, 0.7464}, {76.4926, 0.75}}},
}
local u1110 = {
    rc556_shot = {v = 0.55},
    dp9_shot = {v = 0.55},
    rc556_tail = {v = 0.45},
    rc556_reload = {v = 0.5},
    dp9_reload = {v = 0.5},
    dry = {v = 0.5},
    aim_in = {v = 0.35},
    aim_out = {v = 0.35},
    equip1 = {v = 0.45},
    unequip1 = {v = 0.45},
    equip2 = {v = 0.45},
    unequip2 = {v = 0.45},
    hit_body = {v = 0.5},
    hit_head = {v = 0.55},
    knock_ui = {v = 0.55},
    punch_swing = {v = 0.55},
    rc556_shot_far = {v = 1.2, min = 18, max = 700},
    dp9_shot_far = {v = 1.1, min = 16, max = 600},
    rc556_tail_far = {v = 0.8, min = 30, max = 700},
    whizz = {v = 0.9, min = 4, max = 30},
    casing = {v = 0.4, min = 3, max = 30},
    impact = {v = 0.8, min = 6, max = 110},
    melee = {v = 0.9, min = 5, max = 60},
    fall = {v = 0.8, min = 5, max = 60},
    car_hit_body = {v = 1, min = 8, max = 140},
    car_bump = {v = 0.9, min = 8, max = 140},
    car_crash = {v = 1, min = 10, max = 200},
    engine = {v = 0.6, min = 12, max = 170},
    glass = {v = 0.9, min = 6, max = 110},
    box = {v = 0.9, min = 6, max = 90},
    till = {v = 0.8, min = 5, max = 60},
    shot = {v = 0.55},
    shot_far = {v = 1.2, min = 18, max = 700},
    door = {v = 0.8, min = 6, max = 70},
    car_impact_easy = {v = 0.9, min = 8, max = 140},
    car_impact_hard = {v = 1, min = 10, max = 200},
    car_suspension = {v = 0.7, min = 6, max = 80},
}
local u1148 = {v = 0.6, min = 8, max = 100}

local function mixOf(a1) -- Line: 174; upvalues: u1110 (val), u1148 (val)
    return u1110[a1] or u1110[a1:match("^(%a+)_") or ""] or u1148
end

local u1150 = {}

for i, j in {
    self = "rbxassetid://86635078243847",
    world_weapons = "rbxassetid://78633063938379",
    world_impacts = "rbxassetid://121007540555546",
    world_cars = "rbxassetid://128741753624507",
} do
    Sound = Instance.new("Sound")
    Sound.Name = "RRSfx_" .. i
    Sound.SoundId = j
    Sound.PlaybackRegionsEnabled = true
    Sound.Volume = 0
    Sound.Parent = SoundService
    u1150[i] = Sound
end

local u1161 = {}

local function single(a1) -- Line: 187; upvalues: u1161 (val), SoundService (val)
    local v1 = u1161[a1]

    if not v1 then
        v1 = Instance.new("Sound")
        v1.Name = "RRSfx1"
        v1.SoundId = "rbxassetid://" .. a1
        v1.Volume = 0
        v1.Parent = SoundService
        u1161[a1] = v1
    end

    return v1
end

task.spawn(function()
    -- Line: 199
    -- upvalues: u1150 (val), u17 (val), u1161 (val), SoundService (val), u57 (val), ContentProvider (val)
    local v1, v2
    local u69 = {u1150.self, u1150.world_weapons, u1150.world_impacts, u1150.world_cars}
    local v3 = nil
    local v4 = nil

    for i, j in u17, v3, v4 do
        v2 = j[1]
        v1 = u1161[v2]

        if not v1 then
            v1 = Instance.new("Sound")
            v1.Name = "RRSfx1"
            v1.SoundId = "rbxassetid://" .. v2
            v1.Volume = 0
            v1.Parent = SoundService
            u1161[v2] = v1
        end

        table.insert(u69, v1)
    end

    v3 = nil
    v4 = nil

    for k, n in u57, v3, v4 do
        v1 = u1161[n]

        if not v1 then
            v1 = Instance.new("Sound")
            v1.Name = "RRSfx1"
            v1.SoundId = "rbxassetid://" .. n
            v1.Volume = 0
            v1.Parent = SoundService
            u1161[n] = v1
        end

        table.insert(u69, v1)
    end

    pcall(function() -- Line: 203; upvalues: ContentProvider (upval), u69 (val)
        ContentProvider:PreloadAsync(u69)
    end)
end)

local u1172 = Random.new()
local u1173 = {}

local function make(a1, a2, a3)
    -- Line: 208
    -- upvalues: u17 (val), u1161 (val), SoundService (val), u1110 (val), u1148 (val), u1172 (val), u59 (val)
    -- upvalues: u1173 (val), u1150 (val)
    local v1, v2, v3
    local v4 = u17[a1]

    if v4 then
        v2 = v4[1]
        v1 = u1161[v2]

        if not v1 then
            v1 = Instance.new("Sound")
            v1.Name = "RRSfx1"
            v1.SoundId = "rbxassetid://" .. v2
            v1.Volume = 0
            v1.Parent = SoundService
            u1161[v2] = v1
        end

        if v1.IsLoaded then
            v2 = v1:Clone()
            v2.Name = a1
            v3 = u1110[a1] or u1110[a1:match("^(%a+)_") or ""] or u1148
            v2.Volume = (a2 or 1) * v3.v * v4[2]
            v2.PlaybackSpeed = a3 or 1 + u1172:NextNumber(-0.04, 0.04)

            return v2, (math.max(v1.TimeLength, 0.3)) / v2.PlaybackSpeed, v3
        end
    end

    v4 = u59[a1]

    if not v4 then
        return nil
    end

    v1 = v4[2]
    v2 = u1172:NextInteger(1, #v1)

    if #v1 > 1 and v2 == u1173[a1] then
        v2 = v2 % #v1 + 1
    end

    u1173[a1] = v2
    v3 = v1[v2]
    v2 = u1150[v4[1]]:Clone()
    v2.Name = a1
    v2.PlaybackRegion = NumberRange.new(v3[1], v3[1] + v3[2])
    v1 = u1110[a1] or u1110[a1:match("^(%a+)_") or ""] or u1148
    v2.Volume = (a2 or 1) * v1.v
    v2.PlaybackSpeed = a3 or 1 + u1172:NextNumber(-0.03, 0.03)

    return v2, v3[2] / v2.PlaybackSpeed, v1
end

function v1.has(a1) -- Line: 236; upvalues: u59 (val), u17 (val)
    local v1 = true

    if u59[a1] == nil then
        v1 = u17[a1] ~= nil
    end

    return v1
end

function v1.shot(a1, a2, a3, a4)
    -- Line: 240
    -- upvalues: u58 (val), u57 (val), u1161 (val), SoundService (val), u1110 (val), Debris (val)
    local v1
    local shot = a1.shot or u58[a1.class] or "rifle_rc556"
    local v2 = u57[shot]
    local v3 = 1
    local v4 = 1

    if not v2 then
        v1 = shot:gsub("_silenced$", "")
        local v5 = u58[a1.class] or "rifle_rc556"

        if not a1.silenced then
            if not a1.silenced or not u57[v5 .. "_silenced"] then
                v2 = u57[v5]
                v3 = a1.standPitch or 1
                v4 = if not a1.silenced then 1 else 0.5
            else
                v2 = u57[v5 .. "_silenced"]
                v3 = a1.standPitch or 1
            end
        elseif u57[v1] then
            v2 = u57[v1]
            v3 = 1.12
            v4 = 0.5
        elseif not a1.silenced or not u57[v5 .. "_silenced"] then
            v2 = u57[v5]
            v3 = a1.standPitch or 1
            v4 = if not a1.silenced then 1 else 0.5
        else
            v2 = u57[v5 .. "_silenced"]
            v3 = a1.standPitch or 1
        end
    end

    local v6 = u1161[v2]

    if not v6 then
        v6 = Instance.new("Sound")
        v6.Name = "RRSfx1"
        v6.SoundId = "rbxassetid://" .. v2
        v6.Volume = 0
        v6.Parent = SoundService
        u1161[v2] = v6
    end

    if not v6.IsLoaded then
        return nil
    end

    v2 = u1110[if not a2 then "shot" else "shot_far"]
    v1 = v6:Clone()
    v1.Name = "shot"
    v1.Volume = (a3 or 1) * v4 * v2.v
    v1.PlaybackSpeed = (a4 or 1) * v3
    v4 = (math.max(v6.TimeLength, 0.5)) / v1.PlaybackSpeed

    if a2 == nil then
        v1.Parent = SoundService
        v1:Play()
        Debris:AddItem(v1, v4 + 0.25)

        return v1
    end

    local WorldPosition = not (typeof(a2) ~= "Vector3") and a2
        or a2:IsA("Attachment") and a2.WorldPosition or a2:IsA("BasePart") and a2.Position
    local CurrentCamera = workspace.CurrentCamera

    if not WorldPosition then
        v1:Destroy()
        return nil
    end

    if CurrentCamera and v2.max < (CurrentCamera.CFrame.Position - WorldPosition).Magnitude then
        v1:Destroy()
        return nil
    end

    v1.RollOffMode = Enum.RollOffMode.InverseTapered
    v1.RollOffMinDistance = v2.min
    v1.RollOffMaxDistance = v2.max
    v6 = Instance.new("Attachment")
    v6.Name = "RRSfxAt"
    v6.Parent = workspace.Terrain
    v6.WorldPosition = WorldPosition

    Debris:AddItem(v6, v4 + 0.3)

    v1.Parent = v6
    v1:Play()
    Debris:AddItem(v1, v4 + 0.25)

    return v1
end

function v1.ready(a1) -- Line: 279; upvalues: u59 (val), u1150 (val)
    local v1 = u59[a1]
    local v2 = v1 and u1150[v1[1]]
    local IsLoaded = false

    if v2 ~= nil then
        IsLoaded = v2.IsLoaded and 0 < v2.TimeLength
    end

    return IsLoaded
end

function v1.ui(a1, a2, a3) -- Line: 285; upvalues: make (val), SoundService (val), Debris (val)
    local v1, v2 = make(a1, a2, a3)

    if not v1 then
        return nil
    end

    v1.Parent = SoundService
    v1:Play()
    Debris:AddItem(v1, v2 + 0.25)

    return v1
end

function v1.at(a1, a2, a3, a4) -- Line: 294; upvalues: u1110 (val), u1148 (val), make (val), Debris (val)
    if a2 == nil then
        return nil
    end

    local WorldPosition = not (typeof(a2) ~= "Vector3") and a2
        or a2:IsA("Attachment") and a2.WorldPosition or a2:IsA("BasePart") and a2.Position

    if not WorldPosition then
        return nil
    end

    local v1 = u1110[a1] or u1110[a1:match("^(%a+)_") or ""] or u1148
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local Magnitude = (CurrentCamera.CFrame.Position - WorldPosition).Magnitude

        if (v1.max or 100) < Magnitude then
            return nil
        end
    end

    local v2, v3 = make(a1, a3, a4)

    if not v2 then
        return nil
    end

    v2.RollOffMode = Enum.RollOffMode.InverseTapered
    v2.RollOffMinDistance = v1.min or 8
    v2.RollOffMaxDistance = v1.max or 100
    local v4 = a2

    if typeof(a2) == "Vector3" then
        v1 = Instance.new("Attachment")
        v1.Name = "RRSfxAt"
        v1.Parent = workspace.Terrain
        v1.WorldPosition = a2

        Debris:AddItem(v1, v3 + 0.3)

        v4 = v1
    end

    v2.Parent = v4
    v2:Play()
    Debris:AddItem(v2, v3 + 0.25)

    return v2
end

function v1.loopAsset(a1, a2, a3, a4) -- Line: 322; upvalues: u1110 (val), u1148 (val)
    if not a2 then
        return nil
    end

    local Sound = Instance.new("Sound")
    Sound.Name = "RRLoop"
    Sound.SoundId = a1
    Sound.Looped = true
    local v1 = u1110[a3] or u1110[a3:match("^(%a+)_") or ""] or u1148
    Sound.Volume = (a4 or 1) * v1.v
    Sound.RollOffMode = Enum.RollOffMode.InverseTapered
    Sound.RollOffMinDistance = v1.min or 8
    Sound.RollOffMaxDistance = v1.max or 100
    Sound.Parent = a2

    Sound:Play()

    return Sound, Sound.Volume
end

function v1.loop(a1, a2, a3) -- Line: 339; upvalues: u59 (val), u1150 (val), u1110 (val), u1148 (val)
    local v1 = u59[a1]

    if v1 and a2 then
        local v2 = v1[2][1]
        local v3 = u1150[v1[1]]:Clone()
        v3.Name = a1
        v3.PlaybackRegion = NumberRange.new(v2[1], v2[1] + v2[2])
        v3.LoopRegion = NumberRange.new(v2[1], v2[1] + v2[2])
        v3.Looped = true
        v2 = u1110[a1] or u1110[a1:match("^(%a+)_") or ""] or u1148
        v3.Volume = (a3 or 1) * v2.v
        v3.RollOffMode = Enum.RollOffMode.InverseTapered
        v3.RollOffMinDistance = v2.min or 8
        v3.RollOffMaxDistance = v2.max or 100
        v3.Parent = a2

        v3:Play()

        return v3, v3.Volume
    end

    return nil
end

local u1189 = RaycastParams.new()
u1189.FilterType = Enum.RaycastFilterType.Exclude
local u1191 = {
    [Enum.Material.Metal] = "metal",
    [Enum.Material.DiamondPlate] = "metal",
    [Enum.Material.CorrodedMetal] = "metal",
    [Enum.Material.Foil] = "metal",
    [Enum.Material.Wood] = "wood",
    [Enum.Material.WoodPlanks] = "wood",
    [Enum.Material.Glass] = "glass",
    [Enum.Material.Ice] = "glass",
    [Enum.Material.Grass] = "grass",
    [Enum.Material.LeafyGrass] = "grass",
    [Enum.Material.Ground] = "ground",
    [Enum.Material.Mud] = "ground",
    [Enum.Material.Snow] = "ground",
    [Enum.Material.Sand] = "sand",
    [Enum.Material.Water] = "water",
    [Enum.Material.Salt] = "sand",
}

function v1.surfaceBelow(a1, a2) -- Line: 368; upvalues: u1189 (val), u1191 (val)
    u1189.FilterDescendantsInstances = a2 or {}
    local v1 = workspace:Raycast(a1 + Vector3.new(0, 1, 0), Vector3.new(0, -12, 0), u1189)

    if not v1 then
        return "concrete", a1
    end

    local Attribute = v1.Instance:GetAttribute("RRSurface")

    if type(Attribute) == "string" then
        return (string.lower(Attribute)), v1.Position
    end

    return u1191[v1.Material] or "concrete", v1.Position
end

return v1