-- Instance: ReplicatedStorage.LS_HomeData
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").LS_HomeData
-- Decompile time: 6.21 ms

local HOME_ITEMS, HOME_ITEMS_2, v1
local Loot = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCharacter")):WaitForChild("Loot"))
local u15 = {
    TIERS = {
        {
            id = "home_1",
            name = "Trailer",
            desc = "A basic trailer for temporary accommodation.",
            store = 54,
            storeAll = 162,
            desk = 5000000,
            slots = 1,
        },
        {
            id = "home_2",
            name = "Small House",
            desc = "A regular modest house with basic protection.",
            store = 54,
            storeAll = 486,
            desk = 50000000,
            slots = 3,
            plan = "house_plan_2",
        },
        {
            id = "home_3",
            name = "Mansion",
            desc = "A spacious luxury mansion with a high level of security.",
            store = 54,
            storeAll = 486,
            desk = 100000000,
            slots = 6,
            plan = "house_plan_3",
        },
    },
    CONTAINERS = {
        {key = "LSStore", name = "Storage", cells = 54, tip = "The cupboard counter in the kitchen."},
        {
            key = "LSStore2",
            name = "Wardrobe",
            cells = 54,
            cells2 = 108,
            tip = "The wardrobe in the bedroom.",
        },
        {
            key = "LSStore3",
            name = "Bed Drawers",
            name2 = "Drawers",
            cells = 54,
            tip = "The drawers in the bedroom.",
        },
        {
            key = "LSStore4",
            name = "Closet",
            cells = 54,
            tier = 2,
            tip = "The closet by the bathroom.",
        },
        {
            key = "LSStore5",
            name = "Bath Cabinet",
            cells = 54,
            tier = 2,
            tip = "The cabinet in the bathroom.",
        },
        {
            key = "LSStore6",
            name = "Bedside Table",
            cells = 54,
            tier = 2,
            tip = "The small table in the bedroom.",
        },
        {
            key = "LSStore7",
            name = "Bedroom Table",
            name3 = "Fridge",
            cells = 108,
            tier = 2,
            tip = "The big table in the bedroom (the fridge in the Mansion).",
        },
    },
}

function u15.cellsOf(a1, a2) -- Line: 38; upvalues: u15 (val)
    return 2 <= (a2 or 1) and a1.cells2
        or a1.cells or u15.TIERS[math.clamp(a2 or 1, 1, #u15.TIERS)].store
end

u15.TIER_MODELS = {[2] = "LS_SmallHouse", [3] = "LS_Mansion"}
u15.STRUCTURES = {
    car_garage_0 = {
        name = "Car Garage",
        model = "LS_CarGarage",
        price = 150000,
        level = 1,
        rarity = 3,
        icon = "ImageCarsNodes",
        desc = "A small garage with a parking place. Additional storage items can be placed here.",
    },
    car_garage_1 = {
        name = "Large Car Garage",
        model = "LS_LargeCarGarage",
        price = 400000,
        level = 2,
        rarity = 4,
        icon = "ImageCarsNodes",
        desc = "A large garage with two parking spaces. Additional storage items can be placed here.",
    },
    helicopter_garage_0 = {
        name = "Helipad",
        model = "LS_Helipad",
        price = 600000,
        level = 3,
        rarity = 5,
        icon = "ImageDefenceNodes",
        desc = "A helicopter landing platform. Summon your helicopter here (you need a Helicopter Key).",
    },
    storage_1 = {
        name = "Warehouse",
        model = "LS_Warehouse",
        price = 250000,
        level = 1,
        rarity = 3,
        icon = "ImageFurnitureNodes",
        desc = "An outbuilding for accommodating a large number of additional storage items.",
    },
    workshop_1 = {
        name = "Workshop",
        model = "LS_Workshop",
        price = 300000,
        level = 2,
        rarity = 4,
        icon = "ImageGadjetsNodes",
        desc = "An outbuilding for accommodating a large number of additional workbenches. Has the Collection Table and a First Aid Cabinet.",
    },
}
u15.STRUCTURE_ORDER = {"car_garage_0", "car_garage_1", "helicopter_garage_0", "storage_1", "workshop_1"}
u15.WALLS = {
    compound_wall_0 = {
        name = "Farm Fence",
        model = "Wall_1",
        price = 20000,
        level = 0,
        rarity = 2,
        desc = "A low fence to mark the boundaries of the territory.",
    },
    compound_wall_1 = {
        name = "Mesh Fence",
        model = "Wall_2",
        price = 60000,
        level = 1,
        rarity = 3,
        desc = "A cheap fence made of construction mesh.",
    },
    compound_wall_2 = {
        name = "Metal Fence",
        model = "Wall_3",
        price = 150000,
        level = 2,
        rarity = 4,
        desc = "A regular fence made of metal sheets.",
    },
    compound_wall_3 = {
        name = "Concrete Fence",
        model = "Wall_4",
        price = 400000,
        level = 3,
        rarity = 5,
        desc = "A sturdy fence made of concrete and stone.",
    },
}
u15.WALL_ORDER = {"compound_wall_0", "compound_wall_1", "compound_wall_2", "compound_wall_3"}
u15.STRUCT_STORES = {
    {key = "LSGarSafe", name = "Safe", cells = 108, tip = "The safe in your garage (either garage)."},
    {key = "LSWare1", name = "Large Rack", cells = 48, tip = "A rack in the Warehouse."},
    {key = "LSWare2", name = "Large Rack", cells = 48, tip = "A rack in the Warehouse."},
    {key = "LSWare3", name = "Large Safe", cells = 162, tip = "A safe in the Warehouse."},
    {key = "LSWare4", name = "Large Safe", cells = 162, tip = "A safe in the Warehouse."},
}
u15.COLL_TIERS = {[0] = "Basic", "Uncommon", "Special", "Unique"}
u15.COLL_MODULES = {"collection_upgrade_1", "collection_upgrade_2", "collection_upgrade_3"}
u15.COLL_BONUS = 1.5
u15.COLLECTIONS = {
    {id = "watches", name = "Watches", tier = 0, items = {"watch_1", "watch_2", "watch_3"}},
    {
        id = "gold_earrings",
        name = "Gold Earrings",
        tier = 0,
        items = {"earrings_1", "earrings_3", "earrings_4"},
    },
    {id = "rings", name = "Rings", tier = 0, items = {"ring_1", "ring_2", "ring_4"}},
    {id = "necklaces", name = "Necklaces", tier = 0, items = {"necklace_1", "necklace_2", "necklace_5"}},
    {
        id = "cheap_antiques",
        name = "Cheap Antiques",
        tier = 0,
        items = {"antique_3", "antique_5", "antique_6"},
    },
    {id = "gadgets", name = "Gadgets", tier = 0, items = {"camera_1", "camera_2", "phone_1"}},
    {id = "laptops", name = "Laptops", tier = 0, items = {"laptop_1", "laptop_2", "console_1"}},
    {
        id = "paper",
        name = "Comics and Cards",
        tier = 0,
        items = {"comics_1", "comics_2", "baseball_card_2", "baseball_card_3"},
    },
    {id = "statues", name = "Statues", tier = 1, items = {"antique_1", "antique_2"}},
    {id = "star_cards", name = "Star Cards", tier = 1, items = {"baseball_card_4", "baseball_card_5"}},
    {
        id = "graphic_novels",
        name = "Graphic Novels",
        tier = 1,
        items = {"comics_3", "comics_4", "journal_3"},
    },
    {id = "fine_earrings", name = "Fine Earrings", tier = 1, items = {"earrings_5", "earrings_6"}},
    {
        id = "fine_jewelry",
        name = "Fine Jewelry",
        tier = 1,
        items = {"necklace_3", "necklace_4", "ring_3", "ring_5"},
    },
    {id = "fine_watches", name = "Fine Watches", tier = 1, items = {"watch_4", "watch_6"}},
    {id = "tech", name = "Tech", tier = 1, items = {"laptop_3", "laptop_6", "phone_3", "phone_4"}},
    {
        id = "hifi",
        name = "Sound and Vision",
        tier = 1,
        items = {"headphones_3", "headphones_4", "camera_3", "console_4"},
    },
    {
        id = "gemstones",
        name = "Gemstones",
        tier = 2,
        items = {"gemstone_2", "gemstone_3", "gemstone_4", "gemstone_5"},
    },
    {
        id = "luxury_jewelry",
        name = "Luxury Jewelry",
        tier = 2,
        items = {"earrings_2", "necklace_6", "ring_6"},
    },
    {
        id = "rare_collectibles",
        name = "Rare Collectibles",
        tier = 2,
        items = {"comics_5", "toy_5", "journal_5", "toy_4"},
    },
    {
        id = "premium_tech",
        name = "Premium Tech",
        tier = 2,
        items = {"laptop_4", "phone_5", "console_5", "headphones_5"},
    },
    {id = "luxury", name = "Luxury", tier = 2, items = {"watch_5", "perfume_5", "antique_4"}},
    {id = "treasures", name = "Treasures", tier = 3, items = {"gemstone_1", "ring_7"}},
    {id = "holy_grails", name = "Holy Grails", tier = 3, items = {"baseball_card_6", "laptop_5"}},
}
u15.COLLECTION_BY_ID = {}

for i, j in u15.COLLECTIONS do
    u15.COLLECTION_BY_ID[j.id] = j
end

function u15.collectionValue(a1) -- Line: 113; upvalues: Loot (val), u15 (val)
    local v1 = 0

    for i, j in a1.items do
        v1 = v1 + Loot.sellPrice(j)
    end

    return (math.floor(v1 * u15.COLL_BONUS))
end

u15.DESK_RATE = 60
u15.MODULES = {money_workbench_speedup_1 = 0.15, money_workbench_speedup_2 = 0.2, money_workbench_speedup_3 = 0.3}

function u15.modList(a1) -- Line: 127; upvalues: u15 (val)
    local v1 = {}

    for i in string.gmatch(a1 or "", "[^,]+") do
        if u15.MODULES[i] then
            table.insert(v1, i)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 130; upvalues: u15 (upval)
            if u15.MODULES[a1] == u15.MODULES[a2] then
                return a1 < a2
            end

            local v1 = u15.MODULES[a1]

            return u15.MODULES[a2] < v1
        end
    )

    return v1
end

function u15.modBonus(a1, a2) -- Line: 133; upvalues: u15 (val)
    local v1 = 0

    for i, j in u15.modList(a1) do
        if i <= a2 then
            v1 = v1 + u15.MODULES[j]
        end
    end

    return v1
end

function u15.modAdd(a1, a2, a3) -- Line: 140; upvalues: u15 (val)
    local v1

    if not u15.MODULES[a2] then
        return nil, "This purchase is unavailable."
    end

    local v2 = u15.modList(a1)

    while a3 < #v2 do
        table.remove(v2)
    end

    if not (a3 <= #v2) then
        table.insert(v2, a2)
        return (table.concat(u15.modList(table.concat(v2, ",")), ",")), nil
    end

    local v3 = v2[#v2]

    if v3 then
        v1 = u15.MODULES[v3]

        if not (u15.MODULES[a2] <= v1) then
            local v4 = table.remove(v2)
            table.insert(v2, a2)

            return (table.concat(u15.modList(table.concat(v2, ",")), ",")), v4
        end
    end

    v1 = nil

    if a3 < u15.TIERS[#u15.TIERS].slots then
        return v1, "Upgrade your home for another counter slot."
    end

    return v1, "Every counter slot is full."
end

u15.HOME_ITEMS = {
    house_plan_2 = {
        name = "House Plan [Small House]",
        desc = "Builds a regular modest house on your plot: more storage, a bigger cleaning desk.",
        price = 250000,
        rarity = 4,
        icon = "ImageDefenceNodes",
    },
    house_plan_3 = {
        name = "House Plan [Mansion]",
        desc = "Builds a spacious mansion on your plot: the most storage and the biggest cleaning desk.",
        price = 1500000,
        rarity = 5,
        icon = "ImageDefenceNodes",
    },
    money_workbench_speedup_1 = {
        name = "Banknote Counter",
        desc = "A banknote counting machine. Can be placed on the Money Cleaning Desk. Cleaning speed +15%.",
        price = 15000,
        rarity = 2,
        icon = "Icon_MoneyAdd",
    },
    money_workbench_speedup_2 = {
        name = "Banknote Counter Mk2",
        desc = "A faster counting machine for the Money Cleaning Desk. Cleaning speed +20%.",
        price = 60000,
        rarity = 4,
        icon = "Icon_MoneyAdd",
    },
    money_workbench_speedup_3 = {
        name = "Banknote Counter Mk3",
        desc = "The best counting machine for the Money Cleaning Desk. Cleaning speed +30%.",
        price = 200000,
        rarity = 5,
        icon = "Icon_MoneyAdd",
    },
    collection_upgrade_1 = {
        name = "Additional Collection",
        desc = "A document with a list of additional items for the Collection Table.",
        price = 50000,
        rarity = 3,
        icon = "ImageDocumentsNodes",
    },
    collection_upgrade_2 = {
        name = "Special Collection",
        desc = "A document with a list of special items for the Collection Table.",
        price = 200000,
        rarity = 4,
        icon = "ImageDocumentsNodes",
    },
    collection_upgrade_3 = {
        name = "Unique Collection",
        desc = "A folder with a list of unique items for the Collection Table.",
        price = 800000,
        rarity = 5,
        icon = "ImageDocumentsNodes",
    },
}

for k, n in u15.STRUCTURES do
    HOME_ITEMS_2 = u15.HOME_ITEMS
    v1 = "plan_" .. k
    HOME_ITEMS_2[v1] = {
        name = "Structure Plan [" .. n.name .. "]",
        desc = n.desc .. " Build it at the Land Plot board.",
        price = n.price,
        rarity = n.rarity,
        icon = n.icon or "ImageDefenceNodes",
    }
end

for m, i5 in u15.WALLS do
    HOME_ITEMS = u15.HOME_ITEMS
    v1 = "plan_" .. m
    HOME_ITEMS[v1] = {
        icon = "ImageDefenceNodes",
        name = i5.name,
        desc = i5.desc .. " Build it at the Land Plot board.",
        price = i5.price,
        rarity = i5.rarity,
    }
end

u15.CARS = {
    Spark = {name = "Spark", price = 0, rarity = 1},
    Van = {name = "Longhorn Van", price = 25000, rarity = 2},
    Wild = {name = "Longhorn Wild", price = 60000, rarity = 2},
    Titan = {name = "Longhorn Titan", price = 120000, rarity = 4},
    Tensa = {name = "Tensa", price = 90000, rarity = 4},
    RoyalE = {name = "Royal E", price = 180000, rarity = 4},
    RoyalJ = {name = "Royal J", price = 260000, rarity = 5},
    Buletti = {name = "Buletti Soltempra", price = 450000, rarity = 5},
}
u15.TABS = {
    {
        name = "Gear",
        sides = {
            {
                name = "Weapons",
                items = {
                    {"dp9_m1", 0, true},
                    {"harris500_m1", 0, true},
                    {"mc10_m1", 0, true},
                    {"kl545_m1", 0, true},
                    {"lbr44_m1", 1},
                    {"cb45_m1", 1},
                    {"jp7_m1", 1},
                    {"ordr12_m1", 1},
                    {"rc556_m1", 1},
                    {"pdw90_m1", 1},
                    {"vulture50_m1", 1},
                    {"dp9_m2", 1},
                    {"harris500_m2", 1},
                    {"mc10_m2", 1},
                    {"kl545_m2", 1},
                    {"starh_m1", 2},
                    {"tag12k_m1", 2},
                    {"apscalar_m1", 2},
                    {"srreaper_m1", 2},
                    {"drm14_m1", 2},
                    {"lbr44_m2", 2},
                    {"cb45_m2", 2},
                    {"jp7_m2", 2},
                    {"ordr12_m2", 2},
                    {"rc556_m2", 2},
                    {"pdw90_m2", 2},
                    {"vulture50_m2", 2},
                    {"harris500_m3", 2},
                    {"mc10_m3", 2},
                    {"kl545_m3", 2},
                    {"cb45_m3", 2},
                    {"starh_m2", 3},
                    {"tag12k_m2", 3},
                    {"apscalar_m2", 3},
                    {"srreaper_m2", 3},
                    {"drm14_m2", 3},
                    {"jp7_m3", 3},
                    {"ordr12_m3", 3},
                    {"rc556_m3", 3},
                    {"pdw90_m3", 3},
                    {"starh_m3", 3},
                    {"tag12k_m3", 3},
                    {"apscalar_m3", 3},
                    {"srreaper_m3", 3},
                    {"drm14_m3", 3},
                    {"lmg_m2", 3},
                },
            },
            {
                name = "Supplies",
                items = {
                    {"pistol_ammo_1", 0, true},
                    {"mp_ammo_1", 0, true},
                    {"shotgun_ammo_1", 0, true},
                    {"rifle_ammo_1", 0, true},
                    {"afak_1", 0, true},
                    {"armor_plate_1", 0, true},
                    {"smoke_grenade_1", 1},
                    {"flash_grenade_1", 1},
                    {"armor_plate_2", 2},
                    {"frag_grenade_1", 2},
                    {"gas_grenade_1", 3},
                    {"police_badge_1", 1},
                    {"police_badge_2", 2},
                    {"police_badge_3", 3},
                },
            },
            {
                name = "Equipment",
                items = {
                    {"vest1_m1", 0, true},
                    {"belt_1", 0, true},
                    {"backpack_2", 1},
                    {"belt_2", 1},
                    {"vest2_m1", 1},
                    {"backpack_3", 2},
                    {"belt_3", 2},
                    {"vest3_m1", 2},
                    {"backpack_4", 3},
                    {"belt_4", 3},
                    {"vest4_m1", 3},
                    {"vest5_m1", 3},
                },
            },
            {
                name = "Tools",
                items = {
                    {"lockpick_1", 0, true},
                    {"action_camera_1_cumulative", 0},
                    {"mini_drill_1", 2},
                    {"tablet_1_cumulative", 2},
                    {"usb_1_cumulative", 2},
                    {"action_camera_2_cumulative", 2},
                    {"deposit_box_1_cumulative", 3},
                    {"action_camera_3_cumulative", 3},
                },
            },
        },
    },
    {
        name = "Vehicles",
        sides = {
            {
                name = "Vehicles",
                items = {
                    {"car:Van", 0, true},
                    {"car:Wild", 1},
                    {"car:Tensa", 1},
                    {"car:Titan", 2},
                    {"car:RoyalE", 2},
                    {"car:RoyalJ", 3},
                    {"car:Buletti", 3},
                    {"helicopter_key_romanov", 3},
                },
            },
            {
                name = "Car Upgrades",
                items = {
                    {"car_ecu_1", 0, true},
                    {"car_suspension_1", 0, true},
                    {"car_steering_rack_1", 1},
                    {"car_engine_cooling_1", 1},
                    {"car_turbocharger_1", 1},
                    {"car_ecu_2", 2},
                    {"car_suspension_2", 2},
                    {"car_steering_rack_2", 2},
                    {"car_engine_cooling_2", 3},
                    {"car_turbocharger_2", 3},
                    {"car_ecu_3", 3},
                },
            },
        },
    },
    {
        name = "Construction",
        sides = {
            {name = "House Plans", items = {{"home:house_plan_2", 1}, {"home:house_plan_3", 2}}},
            {
                name = "Upgrades",
                items = {
                    {"home:money_workbench_speedup_1", 0, true},
                    {"home:money_workbench_speedup_2", 1},
                    {"home:money_workbench_speedup_3", 2},
                    {"home:collection_upgrade_1", 1, true},
                    {"home:collection_upgrade_2", 2, true},
                    {"home:collection_upgrade_3", 3, true},
                },
            },
            {
                name = "Structures",
                items = {
                    {"home:plan_car_garage_0", 1, true},
                    {"home:plan_storage_1", 1, true},
                    {"home:plan_car_garage_1", 2, true},
                    {"home:plan_workshop_1", 2, true},
                    {"home:plan_helicopter_garage_0", 3, true},
                },
            },
            {
                name = "Compound Walls",
                items = {
                    {"home:plan_compound_wall_0", 0, true},
                    {"home:plan_compound_wall_1", 1, true},
                    {"home:plan_compound_wall_2", 2, true},
                    {"home:plan_compound_wall_3", 3, true},
                },
            },
        },
    },
    {
        name = "Barter",
        sides = {
            {
                name = "Barter",
                title = "TRADE FILLED ITEMS FOR HEIST TOOLS",
                items = {
                    {"barter:drill_1", 0, true},
                    {"barter:glass_cutter_1", 0, true},
                    {"barter:vip_key_4", 0, true},
                    {"barter:vip_key_5", 0, true},
                },
            },
        },
    },
}
u15.TIER_TITLES = {[0] = "BASIC GOODS", "LEVEL 1 ITEMS", "LEVEL 2 ITEMS", "LEVEL 3 ITEMS"}
u15.UNLOCK_FACTOR = 2
u15.BARTER = {
    drill_1 = {
        cash = 50000,
        label = "1 Camera, 2 USB, $50.000",
        needs = {{"action_camera_2_full", 1}, {"usb_1_full", 2}},
    },
    glass_cutter_1 = {label = "3 Code Tablets", needs = {{"tablet_1_full", 3}}},
    vip_key_4 = {label = "20 Evidence", name = "Armory Keycard", needs = {{"police_evidence_1", 20}}},
    vip_key_5 = {label = "1 Deposit Box Keys", name = "Gold Vault Keycard", needs = {{"deposit_box_1_full", 1}}},
}

function u15.entry(a1) -- Line: 258; upvalues: u15 (val), Loot (val)
    local v1
    local v2, v3 = a1:match("^(%a+):(.+)$")

    if v2 ~= "barter" then
        if v2 == "car" then
            v1 = u15.CARS[v3]
            return v1
                and {
                    kind = "car",
                    id = v3,
                    name = v1.name,
                    desc = "Your own " .. v1.name .. ". Retrieve it at the key box at home.",
                    price = v1.price,
                    rarity = v1.rarity,
                }
        end

        if v2 == "home" then
            v1 = u15.HOME_ITEMS[v3]
            return v1
                and {
                    kind = "home",
                    id = v3,
                    name = v1.name,
                    desc = v1.desc,
                    price = v1.price,
                    rarity = v1.rarity,
                    icon = v1.icon,
                }
        end

        v3 = Loot.ITEMS[a1]
        v1 = v3

        if v1 then
            v1 = {kind = "item", id = a1, name = v3.name, desc = v3.desc}
            local price = v3.price or v3.value or 0
            v1.price = price
            v1.rarity = v3.rarity or 1
        end

        return v1
    end

    v1 = u15.BARTER[v3]
    local v4 = Loot.ITEMS[v3]

    if v1 and v4 then
        local v5
        local v6 = {}
        local v7 = nil
        local v8 = nil

        for i, j in v1.needs, v7, v8 do
            v5 = Loot.ITEMS[j[1]]
            table.insert(v6, j[2] .. " x " .. (v5 and v5.name or j[1]) .. (if not v5 then "" else if not v5.full then "" else " (full)"))
        end

        if v1.cash then
            table.insert(v6, (Loot.money(v1.cash)))
        end

        local v9 = {kind = "item", id = v3}
        local name = v1.name or v4.name
        v9.name = name
        v9.desc = "Barter: " .. (table.concat(v6, ", ")) .. ".\n" .. v4.desc
        v9.price = v1.cash or 0
        v9.rarity = v4.rarity or 1
        v9.barter = v1
        v9.label = v1.label
        v9.give = table.concat(v6, ", ")

        return v9
    end

    return nil
end

function u15.find(a1) -- Line: 282; upvalues: u15 (val)
    local v1, v2, v3
    local v4 = nil
    local v5 = nil

    for i, j in u15.TABS, v4, v5 do
        v2 = nil
        v3 = nil

        for k, n in j.sides, v2, v3 do
            for m, i5 in n.items do
                if i5[1] == a1 then
                    v1 = i5[2]
                    return v1, i5[3] == true
                end
            end
        end
    end

    return nil
end

require((((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCharacter")):WaitForChild("Loot")):WaitForChild("Prices")).home(u15)

return u15