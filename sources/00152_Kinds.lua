-- Instance: ReplicatedStorage.RobRushCargo.Kinds
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCargo.Kinds
-- Decompile time: 4.11 ms

local u0 = {}
local v1 = Color3.fromRGB(255, 196, 64)

local function box(a1, a2) -- Line: 12
    return {{kit = "Cargo_Crate", scale = a1 or 0.72, tint = a2}}
end

local function case(a1) -- Line: 13
    return {{kit = "Cargo_Case", scale = 0.8, tint = a1}}
end

u0.LIST = {
    cash_bag = {
        name = "Closed Money Bag",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "hands",
        hit = Vector3.new(1.600000023841858, 1.399999976158142, 1.600000023841858),
        model = {{kit = "Cargo_CashBag_01", scale = 1}},
    },
    suitcase_1 = {
        name = "White Suitcase",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "right",
        hit = Vector3.new(1.600000023841858, 1.600000023841858, 2),
        model = {{kit = "Cargo_Case", scale = 0.8, tint = Color3.fromRGB(235, 235, 235)}},
    },
    suitcase_2 = {
        name = "Blue Suitcase",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "right",
        hit = Vector3.new(1.600000023841858, 1.600000023841858, 2),
        model = {{kit = "Cargo_Case", scale = 0.8, tint = Color3.fromRGB(70, 120, 220)}},
    },
    suitcase_3 = {
        name = "Red Suitcase",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "right",
        hit = Vector3.new(1.600000023841858, 1.600000023841858, 2),
        model = {{kit = "Cargo_Case", scale = 0.8, tint = Color3.fromRGB(215, 60, 55)}},
    },
    electronics_common = {
        name = "Electronics Crate",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.5999999046325684, 1.399999976158142, 2),
        model = {{kit = "Cargo_Crate", scale = 0.72}},
    },
    electronics = {
        name = "Electronics Crate",
        rarity = 4,
        exchange = 40000,
        arrest = 10000,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.5999999046325684, 1.399999976158142, 2),
        model = {{kit = "Cargo_Crate", scale = 0.72}},
    },
    equip_common = {
        name = "Equipment Crate",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.5999999046325684, 1.399999976158142, 2),
        model = {{kit = "Cargo_Crate", scale = 0.72}},
    },
    equip = {
        name = "Equipment Crate",
        rarity = 4,
        exchange = 40000,
        arrest = 10000,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.5999999046325684, 1.399999976158142, 2),
        model = {{kit = "Cargo_Crate", scale = 0.72}},
    },
    jewelry_common = {
        name = "Jewelry Box",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2, 1.2000000476837158, 1.600000023841858),
        model = {{kit = "Cargo_Crate", scale = 0.5}},
    },
    jewelry = {
        name = "Jewelry Box",
        rarity = 4,
        exchange = 40000,
        arrest = 10000,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2, 1.2000000476837158, 1.600000023841858),
        model = {{kit = "Cargo_Crate", scale = 0.5}},
    },
    carparts_common = {
        name = "Spare Parts Crate",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.5999999046325684, 1.399999976158142, 2),
        model = {{kit = "Cargo_Crate", scale = 0.72}},
    },
    carparts = {
        name = "Spare Parts Crate",
        rarity = 4,
        exchange = 40000,
        arrest = 10000,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.5999999046325684, 1.399999976158142, 2),
        model = {{kit = "Cargo_Crate", scale = 0.72}},
    },
    ammo_common = {
        name = "Weapon Parts Box",
        rarity = 2,
        exchange = 25000,
        arrest = 6250,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.4000000953674316, 1.2999999523162842, 1.600000023841858),
        model = {
            {
                kit = "Cargo_MetalBox",
                scale = Vector3.new(1, 2.200000047683716, 1.100000023841858),
            },
        },
    },
    ammo = {
        name = "Weapon Parts Box",
        rarity = 4,
        exchange = 40000,
        arrest = 10000,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.4000000953674316, 1.2999999523162842, 1.600000023841858),
        model = {
            {
                kit = "Cargo_MetalBox",
                scale = Vector3.new(1, 2.200000047683716, 1.100000023841858),
            },
        },
    },
    weapon_box = {
        name = "Weapon Parts Box",
        rarity = 5,
        exchange = 120000,
        arrest = 30000,
        open = 1800,
        carry = "front",
        hit = Vector3.new(2.5999999046325684, 1.5, 1.7999999523162842),
        model = {
            {
                kit = "Cargo_MetalBox",
                scale = Vector3.new(1.149999976158142, 2.5999999046325684, 1.25),
            },
        },
    },
    safe = {
        name = "Portable Safe",
        rarity = 5,
        exchange = 100000,
        arrest = 25000,
        open = 3600,
        carry = "front",
        hit = Vector3.new(1.7999999523162842, 2, 1.600000023841858),
        model = {{kit = "Cargo_Safe", scale = 0.42}, {kit = "Cargo_SafeDoor", scale = 0.42, rel = true}},
    },
    safe_legendary = {
        name = "Expensive Safe",
        rarity = 6,
        exchange = 200000,
        arrest = 50000,
        open = 3600,
        carry = "front",
        hit = Vector3.new(2, 2.299999952316284, 1.7999999523162842),
        model = {
            {kit = "Cargo_Safe", scale = 0.5, tint = v1},
            {kit = "Cargo_SafeDoor", scale = 0.5, rel = true, tint = v1},
        },
    },
    statue = {
        name = "Golden Statue",
        rarity = 5,
        exchange = 250000,
        arrest = 62500,
        carry = "front",
        hit = Vector3.new(2, 2.5999999046325684, 2),
        model = {{kit = "Cargo_Statue", scale = 1.9, tint = v1}},
    },
    valuable = {
        name = "Valuable Cargo",
        rarity = 5,
        exchange = 150000,
        arrest = 25000,
        open = 1800,
        carry = "front",
        hit = Vector3.new(3, 1.5, 2.200000047683716),
        model = {{kit = "Cargo_Crate", scale = 0.85, tint = v1}},
    },
}

for i, j in u0.LIST do
    j.takeTime = 0.5
end

u0.RANDOM = {
    period = 600,
    chance = 0.15,
    near = 150,
    better = 0.2,
    where = {
        {"gallery", {cash_bag = 85, statue = 15}},
        {"jewelry", {jewelry = 100}},
        {"elec", {electronics = 100}},
        {"pharm_elec", {electronics = 100}},
        {"equipshop", {equip = 100}},
        {"weaponshop", {ammo = 100}},
        {"police", {ammo = 100}},
        {"gas", {carparts = 100}},
        {"minimarket", {cash_bag = 100}},
        {"cafe", {cash_bag = 100}},
        {"pier", {cash_bag = 100}},
        {"heist", {cash_bag = 100}},
        {"hotel", {suitcase_1 = 34, suitcase_2 = 33, suitcase_3 = 33}},
        {
            "resort",
            {
                suitcase_1 = 29,
                suitcase_2 = 28,
                suitcase_3 = 28,
                safe = 13,
                safe_legendary = 2,
            },
        },
        {
            "villas",
            {
                suitcase_1 = 17,
                suitcase_2 = 17,
                suitcase_3 = 16,
                jewelry = 30,
                safe = 18,
                safe_legendary = 2,
            },
        },
    },
}

function u0.pick(a1, a2) -- Line: 74; upvalues: u0 (val)
    local v1 = nil

    for i, j in u0.RANDOM.where do
        if (a1:sub(1, #j[1])) == j[1] then
            v1 = j[2]
            break
        end
    end

    if not v1 then
        return nil
    end

    local v2 = 0

    for k, n in v1 do
        v2 = v2 + n
    end

    local v3 = a2:NextNumber() * v2
    local v4 = nil
    v2 = {}

    for m in v1 do
        table.insert(v2, m)
    end

    table.sort(v2)

    for i5, i6 in v2 do
        v3 = v3 - v1[i6]

        if v3 <= 0 then
            v4 = i6
            break
        end
    end

    v4 = v4 or v2[#v2]

    if u0.LIST[v4 .. "_common"] and u0.RANDOM.better <= (a2:NextNumber()) then
        v4 = v4 .. "_common"
    end

    return v4
end

local function sized(a1, a2, a3) -- Line: 98
    local v1 = not (type(a2) ~= "number") and Vector3.new(a2, a2, a2)
        or a2 or Vector3.new(1, 1, 1)
    return a1.Size * v1 * (a3 or 1), v1 * (a3 or 1)
end

function u0.build(a1, a2, a3, a4, a5) -- Line: 102
    local Attribute, Attribute_2, scale, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = nil
    local v9 = nil
    local v10 = nil
    local v11 = nil
    local v12, v13, v14, v15 = a1, a5, a3, a4

    for i, j in a2, v10, v11 do
        v1 = v12:FindFirstChild(j.kit)

        if v1 then
            v2 = v1:Clone()
            v2.Name = "mesh"
            scale = j.scale
            v5 = not (type(scale) ~= "number") and Vector3.new(scale, scale, scale)
                or scale or Vector3.new(1, 1, 1)
            v3 = v1.Size * v5 * (v13 or 1)
            v4 = v5 * (v13 or 1)
            v2.Size = v3
            Attribute = v1:GetAttribute("Rot") or CFrame.identity

            if not j.rel or not v8 then
                v5 = (math.abs(Attribute.XVector.Y)) * v3.X
                    + (math.abs(Attribute.YVector.Y)) * v3.Y
                    + (math.abs(Attribute.ZVector.Y)) * v3.Z
                v6 = j.off or Vector3.new(0, 0, 0)
                v2.CFrame = v14 * CFrame.new(v6.X, v5 / 2 + v6.Y, v6.Z)
                    * CFrame.Angles(0, math.rad(j.yaw or 0), 0)
                    * Attribute
                v8 = v2
                v9 = v4
            else
                Attribute_2 = v1:GetAttribute("Rel") or CFrame.identity
                v2.CFrame = v8.CFrame
                    * ((CFrame.new(Attribute_2.Position * v9)) * Attribute_2.Rotation)
            end

            if j.tint then
                local SurfaceAppearance = v2:FindFirstChildOfClass("SurfaceAppearance")

                if not SurfaceAppearance then
                    v2.Color = j.tint
                else
                    pcall(function() -- Line: 124; upvalues: SurfaceAppearance (val), j (val)
                        SurfaceAppearance.Color = j.tint
                    end)
                end
            end

            v2.Anchored = true
            v2.CanCollide = false
            v2.CanTouch = false
            v2.CanQuery = false
            v2.Parent = v15

            table.insert(v7, v2)
        end
    end

    return v7
end

return u0