-- Instance: ReplicatedStorage.RRWipeCore
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RRWipeCore
-- Decompile time: 12.74 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Loot = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Loot"))
local LS_HomeData = require(ReplicatedStorage:WaitForChild("LS_HomeData"))
local u26 = {
    RATES = {
        ASSETS_PER_POINT = 1000000,
        SECONDS_PER_POINT = 0,
        MAX_POINTS = 30,
        MAX_PER_SKILL = 10,
        ITEMS_AT_PRICE = true,
    },
    SKILLS = {
        {
            key = "pay",
            attr = "RRSkillPay",
            name = "PAYDAY",
            per = 0.01,
            text = "more money from every Fence sale",
        },
        {
            key = "eye",
            attr = "RRSkillEye",
            name = "SHARP EYE",
            per = 0.014,
            text = "more Epic, Legendary and Exotic finds in stands and containers you start",
        },
        {
            key = "wash",
            attr = "RRSkillWash",
            name = "QUICK WASH",
            per = 0.01,
            text = "faster Money Cleaning Desk, also while you are away",
        },
    },
    COUNTDOWN = 600,
    COOLDOWN = 1800,
    GIFT = 15000,
    PROMISE = 1814400,
    ANNOUNCE = 86400,
    ANNOUNCE_MIN = 600,
    ANNOUNCE_MAX = 86400,
    ANNOUNCE_PICKS = {1800, 3600, 10800, 21600, 43200, 86400},
    ADMINS = {[8958656548] = true, [4464232200] = true},
    NEW = {"RRCycle", "RRPlaySec", "RRSkillPts", "RRSkillPay", "RRSkillEye", "RRSkillWash"},
    KEEP = {
        RRBody = true,
        RRMaskSkin = true,
        RRPassTitle = true,
        RRCommanderUniform = true,
        RRFirstScoreGranted = true,
        RRCommanderGranted = true,
        RRSyndicateGranted = true,
        RRSocialReward = true,
        RRSocialLiked = true,
        RRSocialLikeLow = true,
        RRSocialLikeAt = true,
        RRACStrikes = true,
        RRACStage = true,
        RRACAt = true,
        RRAutoCrim = true,
        RRShopRcpt = true,
        RRShopOwed = true,
        RRShopBoost = true,
        RRShopBoostTimes = true,
        RRVipFrom = true,
        RRDailyDay = true,
        RRDailyAt = true,
        RRPlayDate = true,
        RRPlayToday = true,
        RRPlayGot = true,
        RRTutorialPhase = true,
    },
    BY = {},
}

for i, j in u26.SKILLS do
    u26.BY[j.key] = j
end

function u26.off() -- Line: 50
    return workspace:GetAttribute("RRWipeOff") == true
end

function u26.pct(a1) -- Line: 51
    return (string.format("%.1f", a1):gsub("%.0$", ""))
end

function u26.bonusPct(a1, a2) -- Line: 56; upvalues: u26 (val)
    return u26.BY[a1].per * 100 * a2
end

local u74 = {
    "RRPockets",
    "RRStore",
    "LSStore",
    "LSStore2",
    "LSStore3",
    "LSStore4",
    "LSStore5",
    "LSStore6",
    "LSStore7",
    "LSWare1",
    "LSWare2",
    "LSWare3",
    "LSWare4",
    "LSRack1",
    "LSRack2",
    "LSBench",
    "LSStash",
    "LSGarSafe",
    "RRTrunk",
    "RREq_weapon_0",
    "RREq_weapon_1",
    "RREq_vest",
    "RREq_backpack",
    "RREq_belt",
}

local function each(a1, a2, a3) -- Line: 61
    if type(a1) ~= "string" then
        return
    end

    for i in string.gmatch(a1, "[^" .. a2 .. "]+") do
        a3(i)
    end
end

local function price(a1, a2) -- Line: 65
    local v1 = not (type(a1) ~= "table") and a1[a2] or nil
    return type(v1) == "table" and tonumber(v1.price) or 0
end

local function worth(a1, a2) -- Line: 69; upvalues: u26 (val), Loot (val)
    if type(a1) == "string" and a1 ~= "" then
        if u26.RATES.ITEMS_AT_PRICE and a1 ~= "cash_1" then
            local v1 = Loot.ITEMS[a1]
            local v2 = type(v1) == "table" and tonumber(v1.value) or 0

            if v2 <= 0 then
                return 0
            end

            return (math.floor(v2 * (if v1.kind == "ammo" then (math.max(0, (tonumber(a2)) or 1)) / math.max(1, (tonumber(v1.lot)) or 1) or 1 else v1.stack and (math.max(0, (tonumber(a2)) or 1)) / math.max(1, (tonumber(v1.lot)) or 1) or 1)))
        end

        local success, err = pcall(Loot.worth, a1, a2)

        return success and tonumber(err) or 0
    end

    return 0
end

local function itemsValue(a1, a2) -- Line: 81; upvalues: Loot (val), worth (val)
    if type(a1) == "string" and a1 ~= "" then
        local success, err, v1, v2 = pcall(Loot.decode, a1)

        if success and type(err) == "table" then
            local v3 = not (type(v2) ~= "table") and v2
                or not (type(v1) ~= "table") and v1 or {}
            v2 = 0
            local v4 = nil
            local v5 = nil

            for i, j in err, v4, v5 do
                if not a2 or j ~= "cash_1" then
                    v2 = v2 + worth(j, v3[i])
                end
            end

            return v2
        end

        return 0
    end

    return 0
end

function u26.assets(a1)
    -- Line: 94
    -- upvalues: HttpService (val), itemsValue (val), u74 (val), worth (val), LS_HomeData (val)
    local HOME_ITEMS, home, plan, v1, v2, v3
    local u546 = {
        cash = 0,
        bag = 0,
        desk = 0,
        items = 0,
        cars = 0,
        home = 0,
        unlocks = 0,
    }
    u546.cash = math.max(0, (tonumber(a1.RRCash)) or 0)
    u546.bag = math.max(0, (tonumber(a1.RRDirtyCash)) or 0)
    local success, err = pcall(HttpService.JSONDecode, HttpService, a1.LSDesk)

    if success and type(err) == "table" then
        u546.desk = math.max(0, (tonumber(err.d) or 0) + ((tonumber(err.c)) or 0))
    end

    u546.items = itemsValue(a1.RRInv, true)

    for i, j in u74 do
        u546.items = u546.items + itemsValue(a1[j])
    end

    local RRTrunkCargo = a1.RRTrunkCargo

    local function v4(a1) -- Line: 102; upvalues: u546 (val), worth (upval)
        u546.items = u546.items + worth(a1, 1)
    end

    if type(RRTrunkCargo) == "string" then
        for k in string.gmatch(RRTrunkCargo, "[^,]+") do
            u546.items = u546.items + worth(k, 1)
        end
    end

    local LSCars = a1.LSCars

    function v4(a1) -- Line: 103; upvalues: u546 (val), LS_HomeData (upval)
        local v1 = u546
        local cars = v1.cars
        local CARS = LS_HomeData.CARS
        local v2 = not (type(CARS) ~= "table") and CARS[a1] or nil
        v1.cars = cars + (type(v2) == "table" and tonumber(v2.price) or 0)
    end

    if type(LSCars) == "string" then
        local CARS, cars, v5
        v1 = a1

        for n in string.gmatch(LSCars, "[^,]+") do
            cars = u546.cars
            CARS = LS_HomeData.CARS
            v5 = not (type(CARS) ~= "table") and CARS[n] or nil
            u546.cars = cars + (type(v5) == "table" and tonumber(v5.price) or 0)
        end
    else
        v1 = a1
    end

    for m = 2, (math.clamp(math.floor((tonumber(v1.LSTier)) or 1), 1, #LS_HomeData.TIERS)) do
        home = u546.home
        HOME_ITEMS = LS_HomeData.HOME_ITEMS
        plan = LS_HomeData.TIERS[m].plan
        v2 = not (type(HOME_ITEMS) ~= "table") and HOME_ITEMS[plan] or nil
        u546.home = home + (type(v2) == "table" and tonumber(v2.price) or 0)
    end

    local LSPlans = v1.LSPlans

    function v4(a1) -- Line: 106; upvalues: u546 (val), LS_HomeData (upval)
        local v1 = u546
        local home = v1.home
        local HOME_ITEMS = LS_HomeData.HOME_ITEMS
        local v2 = not (type(HOME_ITEMS) ~= "table") and HOME_ITEMS[a1] or nil
        v1.home = home + (type(v2) == "table" and tonumber(v2.price) or 0)
    end

    if type(LSPlans) == "string" then
        local HOME_ITEMS_4, home_6, v6

        for i5 in string.gmatch(LSPlans, "[^,]+") do
            home_6 = u546.home
            HOME_ITEMS_4 = LS_HomeData.HOME_ITEMS
            v6 = not (type(HOME_ITEMS_4) ~= "table") and HOME_ITEMS_4[i5] or nil
            u546.home = home_6 + (type(v6) == "table" and tonumber(v6.price) or 0)
        end
    end

    local LSStructs = v1.LSStructs

    function v4(a1) -- Line: 107; upvalues: u546 (val), LS_HomeData (upval)
        local v1 = u546
        local home = v1.home
        local STRUCTURES = LS_HomeData.STRUCTURES
        local v2 = not (type(STRUCTURES) ~= "table") and STRUCTURES[a1] or nil
        v1.home = home + (type(v2) == "table" and tonumber(v2.price) or 0)
    end

    if type(LSStructs) == "string" then
        local STRUCTURES, home_5

        for i6 in string.gmatch(LSStructs, "[^|]+") do
            home_5 = u546.home
            STRUCTURES = LS_HomeData.STRUCTURES
            v3 = not (type(STRUCTURES) ~= "table") and STRUCTURES[i6] or nil
            u546.home = home_5 + (type(v3) == "table" and tonumber(v3.price) or 0)
        end
    end

    if type(v1.LSWall) == "string" then
        local home_2 = u546.home
        local WALLS = LS_HomeData.WALLS
        local LSWall_2 = v1.LSWall
        local v7 = not (type(WALLS) ~= "table") and WALLS[LSWall_2] or nil
        u546.home = home_2 + (type(v7) == "table" and tonumber(v7.price) or 0)
    end

    local LSMods = v1.LSMods

    function v4(a1) -- Line: 109; upvalues: u546 (val), LS_HomeData (upval)
        local v1 = u546
        local home = v1.home
        local HOME_ITEMS = LS_HomeData.HOME_ITEMS
        local v2 = not (type(HOME_ITEMS) ~= "table") and HOME_ITEMS[a1] or nil
        v1.home = home + (type(v2) == "table" and tonumber(v2.price) or 0)
    end

    if type(LSMods) == "string" then
        local HOME_ITEMS_3, home_4

        for i7 in string.gmatch(LSMods, "[^,]+") do
            home_4 = u546.home
            HOME_ITEMS_3 = LS_HomeData.HOME_ITEMS
            v3 = not (type(HOME_ITEMS_3) ~= "table") and HOME_ITEMS_3[i7] or nil
            u546.home = home_4 + (type(v3) == "table" and tonumber(v3.price) or 0)
        end
    end

    local LSCollMods = v1.LSCollMods

    function v4(a1) -- Line: 110; upvalues: u546 (val), LS_HomeData (upval)
        local v1 = u546
        local home = v1.home
        local HOME_ITEMS = LS_HomeData.HOME_ITEMS
        local v2 = not (type(HOME_ITEMS) ~= "table") and HOME_ITEMS[a1] or nil
        v1.home = home + (type(v2) == "table" and tonumber(v2.price) or 0)
    end

    if type(LSCollMods) == "string" then
        local HOME_ITEMS_2, home_3

        for i8 in string.gmatch(LSCollMods, "[^,]+") do
            home_3 = u546.home
            HOME_ITEMS_2 = LS_HomeData.HOME_ITEMS
            v3 = not (type(HOME_ITEMS_2) ~= "table") and HOME_ITEMS_2[i8] or nil
            u546.home = home_3 + (type(v3) == "table" and tonumber(v3.price) or 0)
        end
    end

    local LSUnlocks = v1.LSUnlocks

    function v4(a1) -- Line: 111; upvalues: LS_HomeData (upval), u546 (val)
        local success, err = pcall(function() -- Line: 112; upvalues: LS_HomeData (upval), a1 (val)
            return LS_HomeData.unlockCost(a1, LS_HomeData.entry(a1))
        end)

        if success and tonumber(err) then
            u546.unlocks = u546.unlocks + math.max(0, (tonumber(err)))
        end
    end

    if type(LSUnlocks) == "string" then
        local err_2, success_2

        for i9 in string.gmatch(LSUnlocks, "[^,]+") do
            success_2, err_2 = pcall(function() -- Line: 112; upvalues: LS_HomeData (upval), i9 (val)
                return LS_HomeData.unlockCost(i9, LS_HomeData.entry(i9))
            end)

            if success_2 and tonumber(err_2) then
                u546.unlocks = u546.unlocks + math.max(0, (tonumber(err_2)))
            end
        end
    end

    local v8 = 0

    for i10, i11 in u546 do
        v8 = v8 + i11
    end

    if v8 ~= v8 or v8 == (1 / 0) then
        v8 = 0
    end

    return (math.floor(v8)), u546
end

function u26.points(a1) -- Line: 121; upvalues: u26 (val)
    local RATES = u26.RATES
    local v1 = u26.assets(a1)
    local v2 = math.floor(v1 / RATES.ASSETS_PER_POINT)
    local v3 = 0 < RATES.SECONDS_PER_POINT
        and math.floor((math.max(0, (tonumber(a1.RRPlaySec)) or 0)) / RATES.SECONDS_PER_POINT)
        or 0

    return (math.clamp(v2 + v3, 0, RATES.MAX_POINTS)), v2, v3, v1
end

function u26.wipe(a1, a2, a3, a4) -- Line: 134; upvalues: u26 (val)
    local v1 = type(a1) == "table" and tonumber(a1.RRCycle) or 0

    if type(a1) == "table" and type(a4) == "table" and not (a2 <= v1) then
        local v2 = table.clone(a1)
        local v3 = v2._saved ~= nil

        if not v3 then
            for i, j in a4 do
                if v2[j] ~= nil then
                    v3 = true
                    break
                end
            end
        end

        if not v3 then
            v2.RRCycle = a2
            v2.RRTutorialPhase = "home"

            return v2, {new = true, cycle = a2}
        end

        local v4, v5, v6, v7 = u26.points(v2)

        if v1 < a2 - 1 then
            v4 = 0
        end

        v3 = {}

        for k, n in a4 do
            v3[n] = v2[n]
        end

        v3._cycle = v1
        v3._at = a3
        local RRTutorialPhase = v2.RRTutorialPhase

        for m, i5 in a4 do
            if not u26.KEEP[i5] then
                v2[i5] = nil
            end
        end

        if RRTutorialPhase ~= nil and RRTutorialPhase ~= "done" and RRTutorialPhase ~= "legacy" then
            v2.RRTutorialPhase = "home"
        end

        v2.RRCycle = a2
        v2.RRPlaySec = 0
        v2.RRSkillPts = v4
        local GIFT = a2 - 1 <= v1 and not (v2.RRTutorialPhase == "home") and u26.GIFT or 0

        if GIFT > 0 then
            v2.RRCash = GIFT
        end

        v2._wipeBackup = v3
        v2._wipe = {
            seen = false,
            cycle = a2,
            from = v1,
            at = a3,
            points = v4,
            wealth = v5,
            time = v6,
            assets = v7,
            gift = GIFT,
            played = math.max(0, (tonumber(v3.RRPlaySec)) or 0),
            clan = v3.RRClan,
        }

        return v2, v2._wipe
    end

    return a1, nil
end

function u26.older(a1, a2) -- Line: 167
    local v1 = tonumber(a1.RRCycle) or 0
    return (tonumber(a2.RRCycle) or 0) < v1
end

function u26.reweigh(a1, a2) -- Line: 174; upvalues: u26 (val), Loot (val)
    local rarity_2, v1, v2
    local v3 = 1 + u26.BY.eye.per * a2

    local function cls(a1) -- Line: 176; upvalues: Loot (upval)
        local v1 = Loot.ITEMS[a1]
        local rarity = v1 and v1.rarity or 2

        if rarity == 3 then
            return 4
        end

        return rarity
    end

    local v4 = 0
    local v5 = 0
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a1, v6, v7 do
        v2 = Loot.ITEMS[i]
        rarity_2 = v2 and v2.rarity or 2
        v1 = if rarity_2 ~= 3 then rarity_2 else 4

        if v1 == 2 then
            v4 = v4 + j
        elseif v1 >= 4 then
            v5 = v5 + j
        end
    end

    local v9 = v5 * (v3 - 1)

    if not (v4 <= 0) and not (v9 <= 0) then
        local rarity
        v5 = math.max(0, (v4 - v9) / v4)
        v9 = {}
        v7 = nil
        local v10 = nil

        for k, n in v8, v7, v10 do
            v2 = Loot.ITEMS[k]
            rarity = v2 and v2.rarity or 2
            v4 = if rarity ~= 3 then rarity else 4
            v2 = v4 >= 4 and n * v3 or not (v4 ~= 2) and n * v5 or n
            v9[k] = v2
        end

        return v9
    end

    return v8
end

function u26.selfTest(a1) -- Line: 198; upvalues: u26 (val), worth (val), HttpService (val), LS_HomeData (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local u1 = {}
    local u288 = true

    local function row(a1, a2, a3) -- Line: 200; upvalues: u288 (ref), u1 (val)
        if not a2 then
            u288 = false
        end

        table.insert(
            u1,
            {name = a1, ok = a2, detail = a3}
        )
    end

    local RATES = u26.RATES
    local v11 = worth("gold_bar_1", 1)

    local function tpts(a1) -- Line: 206; upvalues: RATES (val)
        return 0 < RATES.SECONDS_PER_POINT and math.floor(a1 / RATES.SECONDS_PER_POINT)
            or 0
    end

    local v12 = {
        _saved = 1,
        RRCycle = 2,
        RRCash = 1200000,
        RRDirtyCash = 46000,
        RRInv = "gold_bar_1,gold_bar_1,cash_1,,",
        RRSlots = 30,
        LSCars = "RoyalE,Spark",
        LSTier = 2,
        LSStructs = "car_garage_0|",
        RRPlaySec = 32400,
        RRBody = "b",
        RRMaskSkin = "m",
        RRFirstScoreGranted = true,
        RRCommanderGranted = true,
        RRSyndicateGranted = true,
        RRPassTitle = "RRFirstScore",
        RRCommanderUniform = false,
        RRACStrikes = 2,
        RRSocialReward = 1,
        RRAutoCrim = true,
        RRTutorialPhase = "done",
        RRClan = "abc",
        RRSkillPay = 4,
        RRSkillPts = 6,
        LSDesk = HttpService:JSONEncode({d = 10000, c = 5000, on = true, t = 0}),
    }
    v12._socialOfferV1 = {seen = true}
    local v13 = 1246000 + 2 * v11
    local CARS = LS_HomeData.CARS
    local RoyalE = not (type(CARS) ~= "table") and CARS.RoyalE or nil
    local v14 = v13 + (type(RoyalE) == "table" and tonumber(RoyalE.price) or 0)
    local HOME_ITEMS = LS_HomeData.HOME_ITEMS
    local plan = LS_HomeData.TIERS[2].plan
    local v15 = not (type(HOME_ITEMS) ~= "table") and HOME_ITEMS[plan] or nil
    local v16 = v14 + (type(v15) == "table" and tonumber(v15.price) or 0)
    local STRUCTURES = LS_HomeData.STRUCTURES
    local car_garage_0 = not (type(STRUCTURES) ~= "table") and STRUCTURES.car_garage_0 or nil
    local v17 = v16 + (type(car_garage_0) == "table" and tonumber(car_garage_0.price) or 0)
        + 15000
    v11 = math.clamp((math.floor(v17 / RATES.ASSETS_PER_POINT)) + (0 < RATES.SECONDS_PER_POINT and math.floor(32400 / RATES.SECONDS_PER_POINT) or 0), 0, RATES.MAX_POINTS)
    v10, v16 = u26.wipe(v12, 3, 100, a1)
    v14 = false

    if v10.RRBody == "b" then
        v14 = false

        if v10.RRMaskSkin == "m" then
            v14 = false

            if v10.RRACStrikes == 2 then
                v14 = false

                if v10.RRSocialReward == 1 then
                    v14 = false

                    if v10.RRAutoCrim == true then
                        v14 = false

                        if v10.RRTutorialPhase == "done" then
                            v14 = false

                            if type(v10._socialOfferV1) == "table" then
                                v14 = false

                                if v10.RRFirstScoreGranted == true then
                                    v14 = false

                                    if v10.RRCommanderGranted == true then
                                        v14 = false

                                        if v10.RRSyndicateGranted == true then
                                            v14 = false

                                            if v10.RRPassTitle == "RRFirstScore" then
                                                v14 = v10.RRCommanderUniform == false
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    v13 = true

    for i, j in a1 do
        if not u26.KEEP[j]
            and j ~= "RRCycle"
            and j ~= "RRPlaySec"
            and j ~= "RRSkillPts"
            and j ~= "RRCash"
            and v10[j] ~= nil then
            v13 = false
        end
    end

    local v18 = false

    if v16 ~= nil then
        v18 = false

        if v16.assets == v17 then
            v18 = false

            if v16.points == v11 then
                v18 = false

                if v10.RRSkillPts == v11 then
                    v18 = false

                    if v10.RRCycle == 3 then
                        v18 = false

                        if v10.RRPlaySec == 0 then
                            v18 = v14

                            if v18 then
                                v18 = v13

                                if v18 then
                                    v18 = false

                                    if v10._wipeBackup.RRCash == 1200000 then
                                        v18 = false

                                        if v10._wipeBackup._cycle == 2 then
                                            v18 = false

                                            if v10.RRCash == u26.GIFT then
                                                v18 = false

                                                if v16.gift == u26.GIFT then
                                                    v18 = false

                                                    if v16.clan == "abc" then
                                                        v18 = v12.RRCash == 1200000
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    if not v18 then
        u288 = false
    end

    table.insert(
        u1,
        {
            name = "rich player",
            ok = v18,
            detail = "assets "
                .. (tostring(v16 and v16.assets))
                    .. " (expected "
                        .. v17
                            .. "), points "
                                .. (tostring(v16 and v16.points))
                                    .. " (expected "
                                        .. v11
                                            .. "), kept "
                                                .. (tostring(v14)) .. ", rest removed " .. tostring(v13),
        }
    )

    v18, v1 = u26.wipe(
        {
            _saved = 1,
            RRCycle = 2,
            RRCash = 120000,
            RRInv = ",,,",
            RRPlaySec = 23400,
            RRTutorialPhase = "bag",
            RRTutorialOwed = 500,
        },
        3,
        100,
        a1
    )
    v13 = math.clamp((math.floor(120000 / RATES.ASSETS_PER_POINT)) + (0 < RATES.SECONDS_PER_POINT and math.floor(23400 / RATES.SECONDS_PER_POINT) or 0), 0, RATES.MAX_POINTS)
    v15 = false

    if v1 ~= nil then
        v15 = false

        if v1.points == v13 then
            v15 = false

            if v18.RRCash == nil then
                v15 = false

                if v1.gift == 0 then
                    v15 = false

                    if v18.RRTutorialPhase == "home" then
                        v15 = v18.RRTutorialOwed == nil
                    end
                end
            end
        end
    end

    if not v15 then
        u288 = false
    end

    table.insert(
        u1,
        {
            name = "poor player, mid-tutorial",
            ok = v15,
            detail = "points "
                .. (tostring(v1 and v1.points))
                    .. " (expected " .. v13 .. "), tutorial " .. tostring(v18.RRTutorialPhase),
        }
    )

    v15, v2 = u26.wipe(
        {_session = {job = "x", t = 1}},
        3,
        100,
        a1
    )
    local v19 = false

    if v2 ~= nil then
        v19 = false

        if v2.new == true then
            v19 = false

            if v15.RRCycle == 3 then
                v19 = false

                if v15._wipe == nil then
                    v19 = false

                    if v15._wipeBackup == nil then
                        v19 = false

                        if v15.RRSkillPts == nil then
                            v19 = v15.RRTutorialPhase == "home"
                        end
                    end
                end
            end
        end
    end

    if not v19 then
        u288 = false
    end

    table.insert(
        u1,
        {
            name = "new player",
            ok = v19,
            detail = "stamped cycle " .. (tostring(v15.RRCycle)) .. ", no receipt",
        }
    )

    v2 = {_saved = 1, RRCycle = 3, RRCash = 999}
    v19, v3 = u26.wipe(v2, 3, 100, a1)
    local v20 = false

    if v3 == nil then
        v20 = false

        if v19 == v2 then
            v20 = v19.RRCash == 999
        end
    end

    if not v20 then
        u288 = false
    end

    table.insert(
        u1,
        {name = "already wiped", detail = "untouched", ok = v20}
    )

    v20, v4 = u26.wipe(
        {_saved = 1, RRCycle = 1, RRCash = 9000000, RRPlaySec = 180000},
        3,
        100,
        a1
    )
    local v21 = false

    if v4 ~= nil then
        v21 = false

        if v4.points == 0 then
            v21 = false

            if v20.RRSkillPts == 0 then
                v21 = false

                if v20.RRCash == nil then
                    v21 = false

                    if v20.RRCycle == 3 then
                        v21 = v20._wipeBackup.RRCash == 9000000
                    end
                end
            end
        end
    end

    if not v21 then
        u288 = false
    end

    table.insert(
        u1,
        {
            name = "two cycles ago",
            ok = v21,
            detail = "wiped, points " .. tostring(v4 and v4.points),
        }
    )

    v21, v5 = u26.wipe(
        {_saved = 1, RRCash = 600000},
        1,
        100,
        a1
    )
    local v22 = false

    if v5 ~= nil then
        v22 = false

        if v5.time == 0 then
            v22 = false

            if v5.points
                == math.clamp(math.floor(600000 / RATES.ASSETS_PER_POINT), 0, RATES.MAX_POINTS) then
                v22 = false

                if v21.RRCycle == 1 then
                    v22 = v21.RRCash == u26.GIFT
                end
            end
        end
    end

    if not v22 then
        u288 = false
    end

    table.insert(
        u1,
        {
            name = "first wipe, no playtime on record",
            ok = v22,
            detail = "points " .. (tostring(v5 and v5.points)) .. " from wealth only",
        }
    )

    v5 = worth("helicopter_key_romanov", 1)
    v21 = u26.assets({RRCash = 250000, LSStore = "helicopter_key_romanov,,"})
    _, v6 = u26.wipe(
        {
            _saved = 1,
            RRCycle = 2,
            RRCash = 250000,
            LSStore = "helicopter_key_romanov,,",
            RRPlaySec = 324000,
        },
        3,
        100,
        a1
    )
    local v23 = false

    if v5 > 0 then
        v23 = false

        if v21 == 250000 + v5 then
            v23 = false

            if v6 ~= nil then
                local points_6 = v6.points
                v9 = math.floor((250000 + v5) / RATES.ASSETS_PER_POINT)
                local v24 = 0 < RATES.SECONDS_PER_POINT
                    and math.floor(324000 / RATES.SECONDS_PER_POINT)
                    or 0
                v23 = points_6 == math.clamp(v9 + v24, 0, RATES.MAX_POINTS)
            end
        end
    end

    if not v23 then
        u288 = false
    end

    table.insert(
        u1,
        {
            name = "net worth: a stored helicopter key",
            ok = v23,
            detail = "key "
                .. v5 .. ", net worth " .. v21 .. ", points " .. tostring(v6 and v6.points),
        }
    )

    _, v7 = u26.wipe(
        {
            _saved = 1,
            RRCycle = 2,
            RRCash = RATES.ASSETS_PER_POINT * (RATES.MAX_POINTS + 15),
        },
        3,
        100,
        a1
    )
    _, v8 = u26.wipe(
        {
            _saved = 1,
            RRCycle = 2,
            RRCash = RATES.ASSETS_PER_POINT * RATES.MAX_POINTS - 1,
        },
        3,
        100,
        a1
    )
    v9 = false

    if v7 ~= nil then
        v9 = false

        if v7.points == RATES.MAX_POINTS then
            v9 = false

            if v8 ~= nil then
                v9 = v8.points == RATES.MAX_POINTS - 1
            end
        end
    end

    if not v9 then
        u288 = false
    end

    table.insert(
        u1,
        {
            name = "the cap",
            ok = v9,
            detail = "over the top "
                .. (tostring(v7 and v7.points))
                    .. ", one dollar short " .. tostring(v8 and v8.points),
        }
    )

    v9 = u26.older(
        {RRCycle = 3},
        {RRCycle = 2}
    )
        and not u26.older(
            {RRCycle = 3},
            {RRCycle = 3}
        )
            and not u26.older(
                {},
                {}
            ) and not u26.older(
                {RRCycle = 2},
                {RRCycle = 3}
            )

    if not v9 then
        u288 = false
    end

    table.insert(
        u1,
        {name = "save guard", detail = "older refused, same cycle and new saves pass", ok = v9}
    )

    v9 = u288

    return v9, u1
end

return u26