-- Instance: ReplicatedStorage.RR_StoreCatalog
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_StoreCatalog
-- Decompile time: 1.24 ms

local u0 = {
    order = {},
    by = {},
    extra = {
        first = true,
        quick = true,
        big = true,
        c250 = true,
        commander = true,
        syndicate = true,
        sergeant = true,
        lieutenant = true,
        captain = true,
    },
}
local u13 = false

if game.GameId == 10778875696 then
    u13 = true

    if game.PlaceId ~= 134478737307892 then
        u13 = game.PlaceId == 106029229464386
    end
end

local u27 = false

if game.PlaceId == 0 then
    u27 = false

    if game.GameId == 0 then
        u27 = game:GetService("RunService"):IsStudio()
    end
end

function u0.active() -- Line: 6; upvalues: u13 (val), u27 (val)
    return if u13 then
        workspace:GetAttribute("RRStoreActive") == true
    else
        u27 and workspace:GetAttribute("RRStoreActive") == true
end

function u0.enabled(a1) -- Line: 9; upvalues: u0 (val)
    local v1 = u0.by[a1]

    if not v1 then
        return false
    end

    local Attribute = workspace:GetAttribute("RRStore_" .. a1)

    if Attribute == nil then
        return v1.default
    end

    return Attribute == true
end

local function add(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 16; upvalues: u0 (val), u13 (val), u27 (val)
    assert(not u0.by[a1])

    local by_2 = u0.by
    local v1 = {
        id = if u13 then a2 or 0 else u27 and a2 or 0,
        price = a3,
        default = a4,
        title = a5,
        tag = a6,
        summary = a7,
        detail = a8,
        attr = a9,
    }
    v1.pass = a9 ~= nil
    v1.color = Color3.fromHex(a10)
    by_2[a1] = v1

    table.insert(u0.order, a1)
end

add("first", 2120654244, 49, true, "First Score", "WELCOME PACK", "$20K + Bag Mk2", "Keep the First Score title forever. Get $20,000 and a Bag Mk2 once per account.", "RRFirstScore", "B4EF33")
add("vip", 2116356646, 349, true, "VIP", "LIFETIME", "+20% Fence · +25% cleaning", "Permanent VIP title, 20% more on Fence sales and 25% faster money cleaning. Select your title in Wardrobe.", "RRVip", "FFD153")
add("sergeant", 3746203265, 79, true, "5 Sergeant Badges", "POLICE", "5 single-use badges", "Five in-game badges for the Sergeant kit. You still need to meet the normal police requirements.", nil, "68B9FF")
add("commander", 2120750107, 199, true, "Commander", "POLICE PASS", "Uniform, title + 5 badges", "Keep the Commander title and police uniform style. Includes five Sergeant badges once per account. Normal kit requirements apply.", "RRCommander", "74B6FF")
add("syndicate", 2120966186, 149, true, "Syndicate", "CREW PASS", "Mask, title + $50K", "Keep the Syndicate mask and title. Receive $50,000 once per account.", "RRSyndicate", "C691FF")
add("quick", 3746203227, 39, true, "Quick Start", "SUPPLIES", "Bag Mk2 + supplies", "One Bag Mk2, three AFAKs and three lockpicks. Buy again whenever you need supplies.", nil, "42DDCB")
add("boost", 3742377413, 149, true, "2× Cleaning", "24 HOURS", "Double cleaning speed", "Double your money cleaning speed for 24 real hours. Another purchase adds 24 hours to your timer. Time runs while offline.", nil, "72CBFF")
add("c20", 3742377464, 49, true, "$20,000", "CASH", "$20K clean cash", "$20,000 in clean in-game cash, added directly to your account.", nil, "B6F058")
add("c50", 3742377470, 99, true, "$50,000", "CASH", "$50K clean cash", "$50,000 in clean in-game cash, added directly to your account.", nil, "B6F058")
add("c100", 3742377474, 179, true, "$100,000", "CASH", "$100K clean cash", "$100,000 in clean in-game cash, added directly to your account.", nil, "B6F058")
add("c250", 3746203252, 419, true, "$250,000", "CASH", "$250K clean cash", "$250,000 in clean in-game cash, added directly to your account.", nil, "B6F058")
add("street", 3742377513, 99, true, "Street Kit", "ONCE PER CYCLE", "8 types of equipment", "One Street Kit. Uses the Street allowance and rules out Big Score this cycle.", nil, "B9DB69")
add("heist", 3742377516, 229, true, "Heist Kit", "ONCE PER CYCLE", "10 types of equipment", "One Heist Kit. Uses the Heist allowance and rules out Big Score this cycle.", nil, "FFAB52")
add("big", 3746203240, 449, true, "Big Score", "ONCE PER CYCLE", "Both kits + $100K", "Street Kit, Heist Kit and $100,000. Uses both kit allowances. Only available before buying either kit this cycle.", nil, "FFD35A")
add("lieutenant", 3746203293, 199, false, "3 Lieutenant Badges", "POLICE", "3 single-use badges", "Three in-game Lieutenant badges. Normal police requirements still apply.", nil, "74B6FF")
add("captain", 3746203300, 499, false, "3 Captain Badges", "POLICE", "3 single-use badges", "Three in-game Captain badges. Normal police requirements still apply.", nil, "FFD35A")
add("harris500_m1", 3742377520, 29, true, "Harris 500 Mk1", "GEAR", "One item", "One Harris 500 Mk1 for your personal inventory. This does not unlock any permanent equipment.", nil, "B6F058")
add("mc10_m1", 3742377588, 29, true, "MC-10 Mk1", "GEAR", "One item", "One MC-10 Mk1 for your personal inventory. This does not unlock any permanent equipment.", nil, "B6F058")
add("cb45_m1", 3742377592, 29, true, "CB45 Mk1", "GEAR", "One item", "One CB45 Mk1 for your personal inventory. This does not unlock any permanent equipment.", nil, "B6F058")
add("backpack_2", 3742377595, 29, true, "Bag Mk2", "GEAR", "One item", "One Bag Mk2 for your personal inventory. This does not unlock any permanent equipment.", nil, "B6F058")
add("vest1_m1", 3742377600, 29, true, "Light Body Armor", "GEAR", "One item", "One Light Body Armor for your personal inventory. This does not unlock any permanent equipment.", nil, "B6F058")
add("afak_1", 3742377631, 9, true, "AFAK", "GEAR", "One item", "One AFAK for your personal inventory. This does not unlock any permanent equipment.", nil, "B6F058")
add("armor_plate_1", 3742377633, 9, true, "Steel Plate", "GEAR", "One item", "One Steel Plate for your personal inventory. This does not unlock any permanent equipment.", nil, "B6F058")
add("belt_1", 3742377637, 9, true, "Belt Mk1", "GEAR", "One item", "One Belt Mk1 for your personal inventory. This does not unlock any permanent equipment.", nil, "B6F058")

return u0