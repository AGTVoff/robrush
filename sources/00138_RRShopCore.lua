-- Instance: ReplicatedStorage.RRShopCore
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RRShopCore
-- Decompile time: 5.15 ms

local u0 = {VIP = {robux = 349, sell = 0.2, wash = 0.25}, OLD_VIP = {robux = 799, sell = 0.1, wash = 0.1}}

function u0.mode() -- Line: 15
    if workspace:GetAttribute("RRShopMode") == "old" then
        return "old"
    end

    return "new"
end

function u0.vipNow() -- Line: 16; upvalues: u0 (val)
    return not (u0.mode() ~= "old") and u0.OLD_VIP or u0.VIP
end

u0.BOOST = {robux = 149, seconds = 86400, mul = 2}
u0.CASH = {
    {key = "c20", robux = 49, cash = 20000},
    {key = "c50", robux = 99, cash = 50000},
    {key = "c100", robux = 179, cash = 100000},
}
u0.KITS = {
    {
        key = "street",
        name = "STREET KIT",
        title = "Street Kit",
        robux = 99,
        items = {
            {"kl545_m1", 1},
            {"rifle_ammo_1", 120},
            {"vest2_m1", 1},
            {"backpack_2", 1},
            {"belt_2", 1},
            {"afak_1", 3},
            {"armor_plate_1", 3},
            {"lockpick_1", 5},
        },
    },
    {
        key = "heist",
        name = "HEIST KIT",
        title = "Heist Kit",
        robux = 229,
        items = {
            {"starh_m1", 1},
            {"rifle_ammo_1", 240},
            {"vest3_m1", 1},
            {"backpack_3", 1},
            {"belt_3", 1},
            {"flash_grenade_1", 2},
            {"smoke_grenade_1", 2},
            {"afak_1", 3},
            {"armor_plate_1", 3},
            {"lockpick_1", 5},
        },
    },
}
u0.KIT = {}
u0.CASH_BY = {}

for i, j in u0.KITS do
    u0.KIT[j.key] = j
end

for k, n in u0.CASH do
    u0.CASH_BY[n.key] = n
end

u0.ITEMS = {"harris500_m1", "mc10_m1", "cb45_m1", "backpack_2", "vest1_m1", "afak_1", "armor_plate_1", "belt_1"}
u0.PRICE = {
    harris500_m1 = 29,
    mc10_m1 = 29,
    cb45_m1 = 29,
    backpack_2 = 29,
    vest1_m1 = 29,
    afak_1 = 9,
    armor_plate_1 = 9,
    belt_1 = 9,
}
u0.PACK = {
    robux = 79,
    items = {
        {"armor_plate_1", 3},
        {"afak_1", 3},
        {"rifle_ammo_1", 300},
        {"kl545_m2", 1},
        {"vest2_m1", 1},
        {"backpack_2", 1},
    },
}
u0.LADDER = {3, 9, 27, 81, 243, 729}
u0.DAILY = {
    10000,
    15000,
    20000,
    30000,
    45000,
    60000,
    100000,
    125000,
    150000,
    200000,
    250000,
    300000,
    400000,
    500000,
}
u0.PLAY = {
    {key = "m15", seconds = 900, cash = 10000, name = "15 MINUTES"},
    {key = "m60", seconds = 3600, cash = 50000, name = "1 HOUR"},
}
u0.IDS = {
    [10778875696] = {
        vip = 2116356646,
        vipOld = 2108865450,
        boost = 3742377413,
        cash = {c20 = 3742377464, c50 = 3742377470, c100 = 3742377474},
        kit = {street = 3742377513, heist = 3742377516},
        item = {
            harris500_m1 = 3742377520,
            mc10_m1 = 3742377588,
            cb45_m1 = 3742377592,
            backpack_2 = 3742377595,
            vest1_m1 = 3742377600,
            afak_1 = 3742377631,
            armor_plate_1 = 3742377633,
            belt_1 = 3742377637,
        },
        old = {
            pack = 3740910240,
            item = {
                harris500_m1 = {3740910414, 3740910422, 3740910427, 3740910643, 3740910650, 3740910656},
                mc10_m1 = {3740910661, 3740910671, 3740910675, 3740910681, 3740910686, 3740910694},
                cb45_m1 = {3740910944, 3740910948, 3740910960, 3740910966, 3740910970, 3740910975},
                afak_1 = {3740910982, 3740910987, 3740910991, 3740910997, 3740911001, 3740911009},
                armor_plate_1 = {3740911266, 3740911273, 3740911277, 3740911283, 3740911288, 3740911295},
                backpack_2 = {3740911297, 3740911306, 3740911308, 3740911317, 3740911320, 3740911329},
                belt_1 = {3740911574, 3740911581, 3740911585, 3740911594, 3740911603, 3740911611},
                vest1_m1 = {3740911615, 3740911623, 3740911627, 3740911631, 3740911634, 3740911642},
            },
        },
    },
    [10781851239] = {
        vip = 2117034623,
        vipOld = 0,
        boost = 3742382761,
        cash = {c20 = 3742382861, c50 = 3742382863, c100 = 3742382867},
        kit = {street = 3742382872, heist = 3742382876},
        item = {
            harris500_m1 = 3742382928,
            mc10_m1 = 3742382931,
            cb45_m1 = 3742382937,
            backpack_2 = 3742382939,
            vest1_m1 = 3742382999,
            afak_1 = 3742383002,
            armor_plate_1 = 3742383006,
            belt_1 = 3742383008,
        },
    },
}
local u217 = {
    vip = 0,
    vipOld = 0,
    boost = 0,
    cash = {},
    kit = {},
    item = {},
}

function u0.ids() -- Line: 66; upvalues: u0 (val), u217 (val)
    return u0.IDS[game.GameId] or u217
end

function u0.productOf(a1, a2) -- Line: 68; upvalues: u0 (val)
    local v1 = u0.ids()

    if a1 == "boost" then
        return tonumber(v1.boost) or 0
    end

    local v2 = v1[a1]

    return type(v2) == "table" and tonumber(v2[a2]) or 0
end

function u0.oldProductOf(a1, a2) -- Line: 75; upvalues: u0 (val)
    local old = u0.ids().old

    if not old then
        return 0
    end

    if a1 == "pack" then
        return tonumber(old.pack) or 0
    end

    local item = old.item and old.item[a1]

    return item and tonumber(item[a2]) or 0
end

function u0.whatIs(a1) -- Line: 83; upvalues: u0 (val)
    local v1 = u0.ids()

    if type(a1) == "number" and a1 ~= 0 then
        if a1 == v1.boost then
            return "boost"
        end

        local v2 = {"cash", "kit", "item"}
        local v3 = nil
        local v4 = nil
        local v5 = a1

        for i, j in v2, v3, v4 do
            for k, n in v1[j] or {} do
                if n == v5 then
                    return j, k
                end
            end
        end

        local old = v1.old

        if old then
            if v5 == old.pack then
                return "oldpack"
            end

            local item = old.item or {}
            v4 = nil
            local v6 = nil

            for m, i5 in item, v4, v6 do
                for i6, i7 in i5 do
                    if i7 == v5 then
                        return "olditem", m, i6
                    end
                end
            end
        end

        return nil
    end

    return nil
end

function u0.dayOf(a1) -- Line: 105
    return (math.floor(a1 / 86400))
end

function u0.readLadder(a1) -- Line: 107
    local v1 = {}

    if type(a1) == "string" then
        for i, j in string.gmatch(a1, "([%w_]+):(%d+)") do
            v1[i] = (tonumber(j))
        end
    end

    return v1
end

function u0.writeLadder(a1) -- Line: 114; upvalues: u0 (val)
    local v1
    local v2 = {}

    for i, j in u0.ITEMS do
        if 0 < (a1[j] or 0) then
            v1 = a1[j]
            table.insert(v2, j .. ":" .. v1)
        end
    end

    return #v2 > 0 and table.concat(v2, ",") or nil
end

function u0.stepOf(a1) -- Line: 119; upvalues: u0 (val)
    return (math.clamp((a1 or 0) + 1, 1, #u0.LADDER))
end

function u0.readOwed(a1) -- Line: 121
    local v1 = {}

    if type(a1) == "string" then
        for i, j in string.gmatch(a1, "([%w_]+)%*(%d+)") do
            table.insert(
                v1,
                {i, (tonumber(j))}
            )
        end
    end

    return v1
end

function u0.writeOwed(a1) -- Line: 128
    local v1 = {}

    for i, j in a1 do
        if 0 < j[2] then
            table.insert(v1, j[1] .. "*" .. j[2])
        end
    end

    return #v1 > 0 and table.concat(v1, ",") or nil
end

function u0.daily(a1, a2, a3) -- Line: 135; upvalues: u0 (val)
    local v1 = math.floor((tonumber(a1)) or 0)
    local v2 = math.floor((tonumber(a2)) or -10)
    local v3 = #u0.DAILY

    if not (v1 < 1) and not (v3 < v1) then
        if v2 == a3 then
            return v1 % v3 + 1, false
        end

        if v2 == a3 - 1 then
            return v1 % v3 + 1, true
        end

        return 1, true
    end

    return 1, true
end

function u0.hasKey(a1, a2) -- Line: 143
    if type(a1) ~= "string" then
        return false
    end

    for i in string.gmatch(a1, "[^,]+") do
        if i == a2 then
            return true
        end
    end

    return false
end

function u0.selfTest() -- Line: 148; upvalues: u0 (val)
    local v1
    local u0_2 = {}

    local function check(a1, a2) -- Line: 150; upvalues: u0_2 (val)
        if not a2 then
            table.insert(u0_2, a1)
        end
    end

    local v2, v3 = u0.daily(nil, nil, 100)
    local v4 = false

    if v2 == 1 then
        v4 = v3
    end

    if not v4 then
        table.insert(u0_2, "first day")
    end

    v4, v1 = u0.daily(1, 100, 100)
    v2 = v4
    v4 = false

    if v2 == 2 then
        v4 = not v1
    end

    if not v4 then
        table.insert(u0_2, "claimed today")
    end

    v4, v1 = u0.daily(1, 100, 101)
    v2 = v4
    v4 = false

    if v2 == 2 then
        v4 = v1
    end

    if not v4 then
        table.insert(u0_2, "next day")
    end

    v4, v1 = u0.daily(5, 100, 102)
    v2 = v4
    v4 = false

    if v2 == 1 then
        v4 = v1
    end

    if not v4 then
        table.insert(u0_2, "missed a day")
    end

    v4, v1 = u0.daily(14, 100, 101)
    v2 = v4
    v4 = false

    if v2 == 1 then
        v4 = v1
    end

    if not v4 then
        table.insert(u0_2, "after day 14")
    end

    v4, v1 = u0.daily(14, 100, 100)
    v2 = v4
    v4 = false

    if v2 == 1 then
        v4 = not v1
    end

    if not v4 then
        table.insert(u0_2, "day 14 today")
    end

    v4 = false

    if u0.stepOf(0) == 1 then
        v4 = false

        if u0.stepOf(1) == 2 then
            v4 = false

            if u0.stepOf(5) == 6 then
                v4 = u0.stepOf(40) == 6
            end
        end
    end

    if not v4 then
        table.insert(u0_2, "ladder")
    end

    v3 = u0.readLadder("afak_1:2,belt_1:7")
    v4 = false

    if v3.afak_1 == 2 then
        v4 = false

        if v3.belt_1 == 7 then
            v4 = false

            if u0.writeLadder(v3) == "afak_1:2,belt_1:7" then
                v4 = u0.writeLadder({}) == nil
            end
        end
    end

    if not v4 then
        table.insert(u0_2, "ladder text")
    end

    v3 = u0.readOwed("afak_1*3,kl545_m2*1")
    v4 = false

    if #v3 == 2 then
        v4 = false

        if v3[1][1] == "afak_1" then
            v4 = false

            if v3[1][2] == 3 then
                v4 = u0.writeOwed(v3) == "afak_1*3,kl545_m2*1"
            end
        end
    end

    if not v4 then
        table.insert(u0_2, "owed text")
    end

    v4 = u0.hasKey("m15,m60", "m60")
        and not u0.hasKey("m15", "m60") and not u0.hasKey(nil, "m15")

    if not v4 then
        table.insert(u0_2, "keys")
    end

    v4 = false

    if #u0.DAILY == 14 then
        v4 = false

        if u0.DAILY[1] == 10000 then
            v4 = false

            if u0.DAILY[7] == 100000 then
                v4 = u0.DAILY[14] == 500000
            end
        end
    end

    if not v4 then
        table.insert(u0_2, "daily table")
    end

    return #u0_2 == 0, u0_2
end

return u0