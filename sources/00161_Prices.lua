-- Instance: ReplicatedStorage.RobRushCharacter.Loot.Prices
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCharacter.Loot.Prices
-- Decompile time: 3.50 ms

local u0 = {
    ITEMS = {
        dp9_m1 = {p = 300, u = 0, lv = 0},
        dp9_m2 = {p = 300, u = 25000, lv = 1},
        lbr44_m1 = {p = 20000, u = 100000, lv = 2},
        lbr44_m2 = {p = 20000, u = 200000, lv = 2},
        vulture50_m1 = {p = 50000, u = 300000, lv = 3},
        vulture50_m2 = {p = 50000, u = 600000, lv = 3},
        harris500_m1 = {p = 3500, u = 15000, lv = 0},
        harris500_m2 = {p = 3500, u = 30000, lv = 1},
        harris500_m3 = {p = 3500, u = 60000, lv = 2},
        ordr12_m1 = {p = 28000, u = 160000, lv = 2},
        ordr12_m2 = {p = 28000, u = 320000, lv = 2},
        ordr12_m3 = {p = 28000, u = 640000, lv = 3},
        tag12k_m1 = {p = 110000, u = 400000, lv = 3},
        tag12k_m2 = {p = 110000, u = 800000, lv = 3},
        tag12k_m3 = {p = 110000, u = 1600000, lv = 3},
        mc10_m1 = {p = 3500, u = 15000, lv = 0},
        mc10_m2 = {p = 3500, u = 30000, lv = 1},
        mc10_m3 = {p = 3500, u = 60000, lv = 2},
        cb45_m1 = {p = 3780, u = 15000, lv = 1},
        cb45_m2 = {p = 3780, u = 30000, lv = 1},
        cb45_m3 = {p = 3780, u = 60000, lv = 2},
        jp7_m1 = {p = 29000, u = 160000, lv = 2},
        jp7_m2 = {p = 29000, u = 320000, lv = 2},
        jp7_m3 = {p = 29000, u = 640000, lv = 3},
        apscalar_m1 = {p = 115000, u = 400000, lv = 3},
        apscalar_m2 = {p = 115000, u = 800000, lv = 3},
        apscalar_m3 = {p = 115000, u = 1600000, lv = 3},
        pdw90_m1 = {p = 30800, u = 160000, lv = 2, est = true},
        pdw90_m2 = {p = 30800, u = 320000, lv = 2, est = true},
        pdw90_m3 = {p = 30800, u = 640000, lv = 3, est = true},
        kl545_m1 = {p = 6000, u = 25000, lv = 1},
        kl545_m2 = {p = 6000, u = 50000, lv = 1},
        kl545_m3 = {p = 6000, u = 100000, lv = 2},
        starh_m1 = {p = 27500, u = 100000, lv = 2},
        starh_m2 = {p = 27500, u = 200000, lv = 2},
        starh_m3 = {p = 27500, u = 400000, lv = 3},
        rc556_m1 = {p = 32000, u = 200000, lv = 2},
        rc556_m2 = {p = 32000, u = 400000, lv = 2},
        rc556_m3 = {p = 32000, u = 800000, lv = 3},
        drm14_m1 = {p = 103500, u = 200000, lv = 3},
        drm14_m2 = {p = 103500, u = 400000, lv = 3},
        drm14_m3 = {p = 103500, u = 800000, lv = 3},
        srreaper_m1 = {p = 120000, u = 400000, lv = 3},
        srreaper_m2 = {p = 120000, u = 800000, lv = 3},
        srreaper_m3 = {p = 120000, u = 1600000, lv = 3},
        lmg_m2 = {p = 209600, u = 1600000, lv = 3, est = true},
        rifle_ammo_1 = {p = 180, lv = 0},
        mp_ammo_1 = {p = 150, lv = 0},
        shotgun_ammo_1 = {p = 40, lv = 0},
        pistol_ammo_1 = {p = 30, lv = 0},
        flash_grenade_1 = {p = 4000, u = 25000, lv = 1},
        smoke_grenade_1 = {p = 5040, u = 50000, lv = 2},
        frag_grenade_1 = {p = 14960, u = 75000, lv = 2},
        gas_grenade_1 = {p = 75460, u = 150000, lv = 3, est = true},
        armor_plate_1 = {p = 1000, u = 5000, lv = 0},
        armor_plate_2 = {p = 5000, u = 100000, lv = 3},
        afak_1 = {p = 500, u = 5000, lv = 1},
        vest1_m1 = {p = 4000, u = 5000, lv = 0},
        vest2_m1 = {p = 15000, u = 15000, lv = 1},
        vest3_m1 = {p = 70000, u = 250000, lv = 2},
        vest4_m1 = {p = 140000, u = 500000, lv = 3},
        vest5_m1 = {p = 350000, u = 1000000, lv = 3, est = true},
        belt_1 = {p = 250, u = 5000, lv = 0},
        belt_2 = {p = 1200, u = 10000, lv = 1},
        belt_3 = {p = 2700, u = 25000, lv = 2},
        belt_4 = {p = 12000, u = 50000, lv = 3},
        backpack_2 = {p = 5000, u = 5000, lv = 0},
        backpack_3 = {p = 15000, u = 35000, lv = 2},
        backpack_4 = {p = 40000, u = 150000, lv = 3},
        lockpick_1 = {p = 99, u = 5000, lv = 0},
        drill_1 = {p = 82000, u = 100000, lv = 2, est = true},
        mini_drill_1 = {p = 18000, u = 100000, lv = 2},
        action_camera_1_cumulative = {p = 15000, u = 5000, lv = 0},
        action_camera_2_cumulative = {p = 30000, u = 25000, lv = 2, est = true},
        action_camera_3_cumulative = {p = 50000, u = 100000, lv = 3, est = true},
        tablet_1_cumulative = {p = 20000, u = 25000, lv = 2},
        usb_1_cumulative = {p = 50000, u = 50000, lv = 2},
        deposit_box_1_cumulative = {p = 100000, u = 100000, lv = 3},
        police_badge_1 = {p = 8000, u = 30000, lv = 1, sell = 0.1},
        police_badge_2 = {p = 40000, u = 200000, lv = 2, sell = 0.1},
        police_badge_3 = {p = 100000, u = 500000, lv = 3, sell = 0.1},
        car_suspension_1 = {p = 11500, lv = 0},
        car_suspension_2 = {p = 61500, u = 100000, lv = 2},
        car_ecu_1 = {p = 14000, u = 30000, lv = 1},
        car_ecu_2 = {p = 75000, u = 160000, lv = 2},
        car_ecu_3 = {p = 330000, u = 260000, lv = 3},
        car_engine_cooling_1 = {p = 72000, u = 120000, lv = 2},
        car_engine_cooling_2 = {p = 270000, u = 200000, lv = 3},
        car_steering_rack_1 = {p = 68000, u = 100000, lv = 2},
        car_steering_rack_2 = {p = 270000, u = 220000, lv = 3},
        car_turbocharger_1 = {p = 79500, u = 110000, lv = 2},
        car_turbocharger_2 = {p = 238000, u = 210000, lv = 3},
        helicopter_key_romanov = {p = 10000000, u = 2000000, lv = 3, sell = 0.4},
    },
    CARS = {
        Spark = {p = 0, r = 1},
        Tensa = {p = 200000, u = 50000, lv = 1, r = 2},
        Van = {p = 180000, u = 50000, lv = 1, r = 2},
        RoyalE = {p = 1000000, u = 200000, lv = 2, r = 4},
        Titan = {p = 900000, u = 200000, lv = 2, r = 4},
        RoyalJ = {p = 4000000, u = 500000, lv = 3, r = 5},
        Wild = {p = 4500000, u = 500000, lv = 3, r = 5},
        Buletti = {p = 10000000, u = 2000000, lv = 3, r = 6},
    },
    HOME = {
        house_plan_2 = {p = 600000, u = 200000, lv = 1, r = 4},
        house_plan_3 = {
            p = 1500000,
            u = 500000,
            lv = 2,
            r = 5,
            est = true,
        },
        money_workbench_speedup_1 = {p = 30000, u = 10000, lv = 1, r = 2},
        money_workbench_speedup_2 = {p = 65000, u = 50000, lv = 2, r = 4},
        money_workbench_speedup_3 = {p = 150000, u = 150000, lv = 3, r = 5},
        collection_upgrade_1 = {p = 34000, u = 25000, lv = 1, r = 2},
        collection_upgrade_2 = {p = 100000, u = 50000, lv = 2, r = 4},
        collection_upgrade_3 = {p = 250000, u = 100000, lv = 3, r = 5},
        plan_car_garage_0 = {p = 25000, u = 10000, lv = 1, r = 2},
        plan_car_garage_1 = {p = 70000, u = 40000, lv = 2, r = 4},
        plan_helicopter_garage_0 = {p = 500000, u = 200000, lv = 2, r = 5},
        plan_storage_1 = {p = 100000, u = 130000, lv = 1, r = 4},
        plan_workshop_1 = {p = 75000, u = 125000, lv = 1, r = 4},
        plan_compound_wall_0 = {p = 600, lv = 0, r = 1},
        plan_compound_wall_1 = {p = 15000, u = 25000, lv = 1, r = 2},
        plan_compound_wall_2 = {p = 50000, u = 100000, lv = 2, r = 4},
        plan_compound_wall_3 = {p = 500000, u = 200000, lv = 3, r = 5},
    },
}

function u0.info(a1) -- Line: 110; upvalues: u0 (val)
    local v1, v2 = string.match(a1, "^(%a+):(.+)$")

    if v1 == "car" then
        return u0.CARS[v2]
    end

    if v1 == "home" then
        return u0.HOME[v2]
    end

    return u0.ITEMS[a1]
end

function u0.apply(a1) -- Line: 118; upvalues: u0 (val)
    local v1

    for i, j in u0.ITEMS do
        v1 = a1.ITEMS[i]

        if v1 then
            v1.price = j.p
            v1.value = j.p
            v1.unlock = j.u

            if j.sell then
                v1.sellMod = j.sell
            end
        end
    end

    a1.PRICES = u0
end

function u0.home(a1) -- Line: 132; upvalues: u0 (val)
    local r, r_2, r_3, v1, v2, v3, v4, v5, v6, v7
    local v8 = nil
    local v9 = nil

    for i, j in u0.HOME, v8, v9 do
        v5 = a1.HOME_ITEMS[i]

        if v5 then
            v5.price = j.p
            r_2 = j.r or v5.rarity
            v5.rarity = r_2
        end

        v5 = string.match(i, "^plan_(.+)$")
        v6 = v5 and (a1.STRUCTURES[v5] or a1.WALLS[v5])

        if v6 then
            v6.price = j.p

            if j.lv then
                v6.level = j.lv
            end

            r_3 = j.r or v6.rarity
            v6.rarity = r_3
        end
    end

    v8 = nil
    v9 = nil

    for k, n in u0.CARS, v8, v9 do
        v5 = a1.CARS[k]

        if v5 then
            v5.price = n.p
            r = n.r or v5.rarity
            v5.rarity = r
        end
    end

    v8 = nil
    v9 = nil

    for m, i5 in a1.TABS, v8, v9 do
        v6 = nil
        v7 = nil

        for i6, i7 in i5.sides, v6, v7 do
            local u106 = {}
            v1 = nil
            v2 = nil

            for i8, i9 in i7.items, v1, v2 do
                u106[i9] = i8
                v3 = u0.info(i9[1])

                if v3 then
                    if v3.lv then
                        i9[2] = v3.lv
                    end

                    v4 = (v3.u or 0) == 0
                    i9[3] = v4
                end
            end

            table.sort(
                i7.items,
                function(a1, a2) -- Line: 165; upvalues: u106 (val)
                    if a1[2] ~= a2[2] then
                        return a1[2] < a2[2]
                    end

                    return u106[a1] < u106[a2]
                end
            )
        end
    end

    function a1.unlockCost(a1_2, a2) -- Line: 172; upvalues: u0 (upval), a1 (val)
        local v1 = u0.info(a1_2)

        if v1 then
            return v1.u or 0
        end

        local v2 = a2 or a1.entry(a1_2)

        return (math.max(1000, (math.floor((v2 and v2.price or 0) * a1.UNLOCK_FACTOR))))
    end

    a1.PRICES = u0
end

return u0