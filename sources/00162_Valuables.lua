-- Instance: ReplicatedStorage.RobRushCharacter.Loot.Valuables
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCharacter.Loot.Valuables
-- Decompile time: 7.81 ms

local u0 = {
    SHEET = "rbxassetid://128271402921096",
    PPU = 1.3,
    ITEMS = {
        toaster_1 = {
            name = "Goodhouse Toaster",
            desc = "Made of cheap plastic. The toast pops out prematurely. Dirt cheap.",
            value = 495,
            rarity = 1,
            group = "appliance",
            stack = 50,
            rect = {529, 3, 93, 89},
        },
        electronics_box_1 = {
            name = "Electronics",
            desc = "Just a bundle of wires and circuitry. I could scrap it for copper when I'm in a real pinch.",
            value = 125,
            rarity = 1,
            group = "appliance",
            stack = 50,
            rect = {601, 189, 73, 62},
        },
        blade_1 = {
            name = "Imperial Collectible Knife",
            desc = "D2 steel. Cuts perfectly. So beautiful I don't even want to use it.",
            value = 1260,
            rarity = 2,
            group = "blade",
            stack = 10,
            rect = {644, 447, 99, 47},
        },
        blade_2 = {
            name = "Aeron Collectible Knife",
            desc = "Titanium and swag. Too clean for my work, better to sell it.",
            value = 1475,
            rarity = 2,
            group = "blade",
            stack = 10,
            rect = {3, 447, 100, 53},
        },
        blade_3 = {
            name = "Streamline Collectible Knife",
            desc = "Nothing but the essentials. Easy to hide in a boot. A valuable item for sale.",
            value = 12520,
            rarity = 4,
            group = "blade",
            stack = 3,
            rect = {296, 447, 107, 50},
        },
        blade_4 = {
            name = "Cyber Collectible Knife",
            desc = "Has a carbon blade. Looks like a prop from a sci-fi movie.",
            value = 13120,
            rarity = 4,
            group = "blade",
            stack = 3,
            rect = {734, 384, 113, 56},
        },
        blade_5 = {
            name = "Nightfall Collectible Knife",
            desc = "It's not just a weapon, but a piece of art. I'll hit the jackpot if I don't ruin the packaging.",
            value = 69460,
            rarity = 5,
            group = "blade",
            rect = {406, 447, 116, 50},
        },
        blade_6 = {
            name = "Shade Collectible Knife",
            desc = "You can tell right away that it's handmade. A knife like this is valued for more than just its sharpness.",
            value = 499460,
            rarity = 6,
            group = "blade",
            rect = {743, 122, 111, 62},
        },
        car_device_1 = {
            name = "Affordable Dashcam",
            desc = "A simple dashcam. It's not the best, but it's definitely worth the money.",
            value = 700,
            rarity = 2,
            group = "car_device",
            stack = 10,
            rect = {857, 122, 48, 62},
        },
        car_device_2 = {
            name = "Cheap Car Stereo",
            desc = "Just a regular car stereo. I'm sure there's someone out there who could use one.",
            value = 10200,
            rarity = 4,
            group = "car_device",
            stack = 3,
            rect = {850, 384, 105, 56},
        },
        car_device_3 = {
            name = "Dashcam",
            desc = "Looks pretty good. Could get a decent amount of money for one like this.",
            value = 1100,
            rarity = 2,
            group = "car_device",
            stack = 10,
            rect = {908, 122, 62, 62},
        },
        car_device_4 = {
            name = "Car Stereo",
            desc = "A pretty good car stereo. A popular model like this is always in demand.",
            value = 53200,
            rarity = 5,
            group = "car_device",
            rect = {3, 189, 95, 62},
        },
        car_device_5 = {
            name = "Premium Dashcam",
            desc = "Pricey. People don't buy these if they're trying to save money",
            value = 8800,
            rarity = 4,
            group = "car_device",
            stack = 3,
            rect = {101, 189, 62, 62},
        },
        car_device_6 = {
            name = "Premium Car Stereo",
            desc = "A high-quality car stereo. People are willing to pay for good sound.",
            value = 64200,
            rarity = 5,
            group = "car_device",
            rect = {233, 319, 115, 61},
        },
        car_parts_1 = {
            name = "Royal Motors Emblem",
            desc = "I often see cars of this brand in the city, but none have this emblem.",
            value = 42690,
            rarity = 5,
            group = "car_part",
            rect = {235, 447, 58, 51},
        },
        car_spare_parts_1 = {
            name = "Car Parts",
            desc = "A pile of oily metal. Weighs a ton but is worth very little.",
            value = 125,
            rarity = 1,
            group = "car_part",
            stack = 50,
            rect = {430, 384, 62, 57},
        },
        car_parts_2 = {
            name = "Car Headlight",
            desc = "Blindingly bright. Better sell it.",
            value = 825,
            rarity = 2,
            group = "car_part",
            stack = 10,
            rect = {166, 189, 80, 62},
        },
        car_parts_3 = {
            name = "Jack",
            desc = "A heavy piece of metal. Can lift a car, but I prefer to use car lifts.",
            value = 11875,
            rarity = 4,
            group = "car_part",
            stack = 3,
            rect = {249, 189, 116, 62},
        },
        car_parts_5 = {
            name = "Steering Wheel",
            desc = "Hopefully, the airbag is intact. The thing wasn't easy to remove, but the demand for those is insane.",
            value = 13400,
            rarity = 4,
            group = "car_part",
            stack = 3,
            rect = {368, 3, 62, 93},
        },
        car_parts_6 = {
            name = "Spark Plugs",
            desc = "They might seem small, but you won't get very far without them. It certainly can't hurt to have a spare one.",
            value = 700,
            rarity = 2,
            group = "car_part",
            stack = 10,
            rect = {525, 447, 64, 50},
        },
        car_parts_7 = {
            name = "Car Compressor",
            desc = "A well-built air compressor. A useful thing all around. Won't be hard to find a buyer for it.",
            value = 12400,
            rarity = 4,
            group = "car_part",
            stack = 3,
            rect = {689, 3, 101, 64},
        },
        car_parts_8 = {
            name = "Premium Car Compressor",
            desc = "An expensive model. People usually buy one of those just once, and it lasts a long time.",
            value = 74400,
            rarity = 5,
            group = "car_part",
            rect = {793, 3, 109, 64},
        },
        car_trinket_1 = {
            name = "Hanging Dice",
            desc = "A common car accessory. It doesn't cost much, but it does have character.",
            value = 400,
            rarity = 2,
            group = "car_trinket",
            stack = 10,
            rect = {785, 319, 62, 60},
        },
        car_trinket_3 = {
            name = "Car Perfume",
            desc = "It's a small thing, but nice scents are always in demand.",
            value = 6400,
            rarity = 4,
            group = "car_trinket",
            stack = 3,
            rect = {368, 189, 42, 62},
        },
        car_trinket_4 = {
            name = "Racer Keychain",
            desc = "Just a trinket, but car enthusiasts have their own opinions on things like this.",
            value = 5500,
            rarity = 4,
            group = "car_trinket",
            stack = 3,
            rect = {413, 189, 62, 62},
        },
        car_trinket_5 = {
            name = "Pit Bull Bobblehead",
            desc = "A funny-looking figurine. I'm sure I can find someone who'd want to put it on their dash.",
            value = 50400,
            rarity = 5,
            group = "car_trinket",
            rect = {478, 189, 55, 62},
        },
        car_trinket_6 = {
            name = "Plush Car Charm",
            desc = "Some people like decorating their car interior with plushies like this. Who am I to judge?",
            value = 480400,
            rarity = 6,
            group = "car_trinket",
            rect = {536, 189, 62, 62},
        },
        equip_carbine_1 = {
            name = "Carabiner Set",
            desc = "Made of cheap aluminum. I wouldn't go climbing with these for sure. Might make an okay keychain, though.",
            value = 125,
            rarity = 1,
            group = "carabiner",
            stack = 50,
            rect = {677, 189, 62, 62},
        },
        equip_carbine_2 = {
            name = "Steel Carabiner",
            desc = "Heavy and worn. Not worth much, but always in demand.",
            value = 1025,
            rarity = 2,
            group = "carabiner",
            stack = 10,
            rect = {742, 189, 58, 62},
        },
        equip_carbine_3 = {
            name = "Reinforced Carabiner",
            desc = "Secure hold, great price. Sells faster than the gate snaps shut.",
            value = 10950,
            rarity = 4,
            group = "carabiner",
            stack = 3,
            rect = {905, 3, 62, 64},
        },
        equip_carbine_4 = {
            name = "Tactical Carabiner",
            desc = "Military standard. Can withstand a tank's weight. Gear fences would pay insane money for this.",
            value = 58000,
            rarity = 5,
            group = "carabiner",
            rect = {3, 122, 64, 64},
        },
        jewelry_pouch_1 = {
            name = "Costume Jewelry",
            desc = "Shiny glass bits. Seem like the real deal at first glance, but turn out to be a cheap imitation if you look closer.",
            value = 375,
            rarity = 1,
            group = "costume",
            stack = 50,
            rect = {505, 319, 62, 61},
        },
        vinyl_1 = {
            name = "Platinum Disc",
            desc = "Someone worked like a dog their whole life for this disc, and all I needed to do to get it was some lighthearted B&E. Life's unfair, isn't it?",
            value = 92340,
            rarity = 5,
            group = "disc",
            rect = {619, 319, 98, 61},
        },
        vinyl_2 = {
            name = "Golden Disc",
            desc = "Someone's ego, framed under glass. No point in hanging it on the wall. Better find a collector with cash to spare and sell it to them.",
            value = 795450,
            rarity = 6,
            group = "disc",
            rect = {3, 319, 98, 62},
        },
        egg_faberge_1 = {
            name = "BIG EGG #53",
            desc = "A legendary and one-of-a-kind jeweled masterpiece!",
            value = 1375000,
            rarity = 6,
            group = "egg",
            rect = {3, 3, 56, 116},
        },
        police_evidence_1 = {
            name = "Evidence",
            desc = "A sealed evidence bag from the police station. Someone will pay to make it disappear.",
            value = 10000,
            rarity = 4,
            group = "evidence",
            stack = 3,
            rect = {314, 384, 113, 58},
        },
        wallet_1 = {
            name = "Lost Wallet",
            desc = "Just an ordinary wallet. A little cash and a few cards. Sells for loose change.",
            value = 100,
            rarity = 2,
            group = "find",
            stack = 10,
            rect = {106, 447, 62, 53},
        },
        package_1 = {
            name = "Parcel",
            desc = "A tightly sealed delivery package. Whatever is inside, the fence pays for it unopened.",
            value = 600,
            rarity = 2,
            group = "find",
            stack = 10,
            rect = {118, 384, 116, 60},
        },
        gold_bar_1 = {
            name = "Gold Bar",
            desc = "The measurement standard for weight and greed. Heavy, yellow, beautiful.",
            value = 130000,
            rarity = 5,
            group = "gold",
            rect = {90, 254, 93, 62},
        },
        garbage_1 = {
            name = "Trash",
            desc = "Just some junk. Takes up space in my pocket but isn't worth any money.",
            value = 25,
            rarity = 1,
            group = "junk",
            stack = 50,
            rect = {351, 319, 116, 61},
        },
        garbage_2 = {
            name = "Broken Camera",
            desc = "A camera that's no longer usable, nothing of value.",
            value = 120,
            rarity = 1,
            group = "junk",
            stack = 50,
            rect = {746, 447, 54, 44},
        },
        garbage_3 = {
            name = "Broken Laptop",
            desc = "The screen is cracked. If the hard drive is dead too, then it's just a paperweight.",
            value = 210,
            rarity = 1,
            group = "junk",
            stack = 50,
            rect = {560, 384, 116, 57},
        },
        garbage_4 = {
            name = "Broken Toaster",
            desc = "Something's rattling inside. It doesn't toast bread and is basically worthless. Scrap metal.",
            value = 300,
            rarity = 1,
            group = "junk",
            stack = 50,
            rect = {433, 3, 93, 89},
        },
        pharma_tools_1 = {
            name = "Thermometer",
            desc = "They used to put mercury in these.",
            value = 615,
            rarity = 2,
            group = "medical",
            stack = 10,
            rect = {693, 254, 52, 62},
        },
        pharma_tools_2 = {
            name = "Microscope",
            desc = "Lab-grade optics. Far too precise for anything I do.",
            value = 486550,
            rarity = 6,
            group = "medical",
            rect = {62, 3, 62, 116},
        },
        pharma_tools_3 = {
            name = "Glucometer",
            desc = "Prick your finger and check your blood sugar. Simple as.",
            value = 9540,
            rarity = 4,
            group = "medical",
            stack = 3,
            rect = {237, 384, 52, 60},
        },
        pharma_tools_4 = {
            name = "Blood Pressure Monitor",
            desc = "Painfully squeezes the arm. Reminds me of how I got cuffed by the cops last month.",
            value = 12940,
            rarity = 4,
            group = "medical",
            stack = 3,
            rect = {748, 254, 108, 62},
        },
        pharma_tools_5 = {
            name = "Dental Loupes",
            desc = "Optics for dentists. Or for watching store security.",
            value = 76550,
            rarity = 5,
            group = "medical",
            rect = {70, 122, 64, 64},
        },
        pharma_tools_6 = {
            name = "Ophthalmoscope",
            desc = "Some kind of medical device. It probably isn't cheap if it looks so professional.",
            value = 515,
            rarity = 2,
            group = "medical",
            stack = 10,
            rect = {679, 384, 52, 57},
        },
        graphics_card_1 = {
            name = "HD X900 Graphics Card",
            desc = "Buzzes like a helicopter and costs an arm and a leg. Gamers will jump at it.",
            value = 1475,
            rarity = 2,
            group = "pc_part",
            stack = 10,
            rect = {186, 254, 109, 62},
        },
        graphics_card_2 = {
            name = "RG 7700 Graphics Card",
            desc = "Looks like a starship part. A gamer's dream, stolen by me.",
            value = 17775,
            rarity = 4,
            group = "pc_part",
            stack = 3,
            rect = {298, 254, 113, 62},
        },
        perfume_2 = {
            name = "FLERS Perfume",
            desc = "Has a very strong scent. The trail is so long-lasting you could track down the owner from a mile away.",
            value = 525,
            rarity = 2,
            group = "perfume",
            stack = 10,
            rect = {570, 319, 46, 61},
        },
        perfume_4 = {
            name = "LACROCAS Perfume",
            desc = "Flowery water for people with delicate sensibilities. It's expensive, and the bottle is heavy.",
            value = 8290,
            rarity = 4,
            group = "perfume",
            stack = 3,
            rect = {646, 254, 44, 62},
        },
        phone_2 = {
            name = "D-MAX Smartphone",
            desc = "Every other person has a phone like this. A stolen one would be dirt cheap.",
            value = 475,
            rarity = 2,
            group = "phone",
            stack = 10,
            rect = {859, 254, 62, 62},
        },
        burner_1 = {
            name = "Camping Stove",
            desc = "It hisses and smokes half of the time. A heavy piece of junk that will bring me some loose change at best.",
            value = 870,
            rarity = 2,
            group = "stove",
            stack = 10,
            rect = {625, 3, 61, 80},
        },
        burner_2 = {
            name = "Field Stove",
            desc = "Steady flame. I've warmed up my food already, and this thing is easy to turn into quick cash.",
            value = 13050,
            rarity = 4,
            group = "stove",
            stack = 3,
            rect = {304, 3, 61, 95},
        },
        burner_3 = {
            name = "High-precision Stove",
            desc = "Fine flame adjustment. Clog the delicate nozzle and you'll lose a ton of money. Better sell it to the experts right away.",
            value = 82260,
            rarity = 5,
            group = "stove",
            rect = {239, 3, 62, 98},
        },
        equipment_1 = {
            name = "Laser Rangefinder",
            desc = "Measures distance with a laser. I won't even bother figuring out how to use it and just sell it.",
            value = 1075,
            rarity = 2,
            group = "tactical",
            stack = 10,
            rect = {850, 319, 59, 60},
        },
        equipment_2 = {
            name = "Binoculars",
            desc = "Optics for seeing far away. But I rely on my own eyesight and intuition.",
            value = 1175,
            rarity = 2,
            group = "tactical",
            stack = 10,
            rect = {171, 447, 61, 52},
        },
        equipment_3 = {
            name = "Thermal Imager",
            desc = "Allows you to see heat through walls. Worth the money, but too complex for me to handle.",
            value = 8400,
            rarity = 4,
            group = "tactical",
            stack = 3,
            rect = {949, 189, 59, 62},
        },
        equipment_4 = {
            name = "Field Ration",
            desc = "Food wrapped in plastic. Tastes like cardboard but doesn't spoil for years.",
            value = 1790,
            rarity = 2,
            group = "tactical",
            stack = 10,
            rect = {3, 384, 112, 60},
        },
        equipment_5 = {
            name = "Powerful Flashlight",
            desc = "Has a heavy metal body. Too bad the batteries are dead.",
            value = 10040,
            rarity = 4,
            group = "tactical",
            stack = 3,
            rect = {3, 254, 84, 62},
        },
        equipment_6 = {
            name = "K9 Body Armor",
            desc = "Armor for man's best friend. Even dogs need protection in Looty Bay.",
            value = 130390,
            rarity = 5,
            group = "tactical",
            rect = {127, 3, 109, 109},
        },
        equipment_7 = {
            name = "Modern Tactical Binoculars",
            desc = "Elite tactical optics. Useless in combat, but fences will gladly transform this into cash.",
            value = 66275,
            rarity = 5,
            group = "tactical",
            rect = {495, 384, 62, 57},
        },
        equipment_8 = {
            name = "Tactical Binoculars",
            desc = "Solid lenses. My future isn't bright enough to warrant these, but mercenaries consistently pay good money for them.",
            value = 8850,
            rarity = 4,
            group = "tactical",
            stack = 3,
            rect = {958, 384, 62, 55},
        },
        equipment_9 = {
            name = "Tactical Multitool",
            desc = "Reliable steel. I've got enough tools already, but some extra cash wouldn't hurt. Sell it.",
            value = 1600,
            rarity = 2,
            group = "tactical",
            stack = 10,
            rect = {566, 122, 64, 63},
        },
        equipment_10 = {
            name = "Premium Multitool",
            desc = "Perfect build. Too expensive for dirty work, but can be sold at an excellent price.",
            value = 6600,
            rarity = 4,
            group = "tactical",
            stack = 3,
            rect = {499, 122, 64, 63},
        },
        equipment_11 = {
            name = "Collectible Multitool",
            desc = "A custom piece. If I break one part, I'll lose a fortune. Needs to be sold to a connoisseur, and fast.",
            value = 76000,
            rarity = 5,
            group = "tactical",
            rect = {803, 189, 64, 62},
        },
        equipment_12 = {
            name = "Portable EW System",
            desc = "I don't want to know what this thing is capable of. The main thing is that it costs an arm and a leg.",
            value = 510650,
            rarity = 6,
            group = "tactical",
            rect = {870, 189, 76, 62},
        },
        weapon_cleaning_1 = {
            name = "Gun Cleaning Kit",
            desc = "A cleaning rod and some gun grease. Cleaning the barrel is tedious, but life is more important than being lazy.",
            value = 925,
            rarity = 2,
            group = "weapon_care",
            stack = 10,
            rect = {633, 122, 107, 63},
        },
        gun_grease_1 = {
            name = "Gun Grease",
            desc = "Keep the barrel well-oiled, or it'll jam at the worst possible moment. That's the law of the streets.",
            value = 925,
            rarity = 2,
            group = "weapon_care",
            stack = 10,
            rect = {292, 384, 19, 58},
        },
        gunpowder_1 = {
            name = "Basic Gunpowder Kit",
            desc = "Gets damp if you look at it wrong and fouls the barrel. Cheap gunpowder for those who couldn't care less if their gun misfires or not.",
            value = 825,
            rarity = 2,
            group = "weapon_care",
            stack = 10,
            rect = {450, 254, 62, 62},
        },
        weaponparts_box_1 = {
            name = "Weapon Parts",
            desc = "Pins and springs. Small parts that are always getting lost.",
            value = 125,
            rarity = 1,
            group = "weapon_care",
            stack = 50,
            rect = {720, 319, 62, 61},
        },
        weapon_cleaning_2 = {
            name = "Professional Gun Cleaning Kit",
            desc = "A whole suitcase full of tools. For those who love their gun more than their mother.",
            value = 7375,
            rarity = 4,
            group = "weapon_care",
            stack = 3,
            rect = {137, 122, 77, 64},
        },
        gun_grease_2 = {
            name = "Professional Gun Grease",
            desc = "My gun can do without it, and a sealed can is easily turned into cash.",
            value = 8970,
            rarity = 4,
            group = "weapon_care",
            stack = 3,
            rect = {470, 319, 32, 61},
        },
        gunpowder_2 = {
            name = "Standard Gunpowder Kit",
            desc = "Makes for a smooth shot with no surprises. Gunsmiths always pay well for it.",
            value = 9000,
            rarity = 4,
            group = "weapon_care",
            stack = 3,
            rect = {515, 254, 63, 62},
        },
        weapon_cleaning_3 = {
            name = "Tactical Gun Cleaning Kit",
            desc = "Professional chemicals and brushes. If I break the seal, it will lose its value. Better sell it as is.",
            value = 87060,
            rarity = 5,
            group = "weapon_care",
            rect = {217, 122, 83, 64},
        },
        gun_grease_3 = {
            name = "Synthetic Gun Grease",
            desc = "Top-grade composition. It'd be a crying shame to waste on my own gun. Better sell it to some artisan for a hefty sum.",
            value = 66110,
            rarity = 5,
            group = "weapon_care",
            rect = {414, 254, 33, 62},
        },
        gunpowder_3 = {
            name = "Refined Gunpowder Kit",
            desc = "A chemical wonder in its purest form. Better sell it for a huge score before it gets me into trouble.",
            value = 50000,
            rarity = 5,
            group = "weapon_care",
            rect = {581, 254, 62, 62},
        },
        weapon_trinket_1 = {
            name = "Gyroscope",
            desc = "I have no idea what it's for. But it looks too expensive to be useless.",
            value = 1025,
            rarity = 2,
            group = "weapon_trinket",
            stack = 10,
            rect = {592, 447, 49, 49},
        },
        weapon_trinket_2 = {
            name = "Ballistic Chronograph",
            desc = "A toy for professional gunsmiths. I have no use for measuring bullet velocity, but the fence will pay generously for it.",
            value = 8915,
            rarity = 4,
            group = "weapon_trinket",
            stack = 3,
            rect = {303, 122, 63, 64},
        },
        weapon_trinket_3 = {
            name = "Drone Controller",
            desc = "An encrypted remote control for an elite drone. Useless without the drone itself, but someone will pay a fortune for it.",
            value = 62225,
            rarity = 5,
            group = "weapon_trinket",
            rect = {369, 122, 64, 64},
        },
        weapon_trinket_4 = {
            name = "Modern Compass",
            desc = "With something like this, you definitely won't get lost. And I'm sure there'll be a buyer for it.",
            value = 1225,
            rarity = 2,
            group = "weapon_trinket",
            stack = 10,
            rect = {436, 122, 60, 64},
        },
        weapon_trinket_5 = {
            name = "Tactical Sensor",
            desc = "Looks like military equipment. Things like that are rarely cheap.",
            value = 13225,
            rarity = 4,
            group = "weapon_trinket",
            stack = 3,
            rect = {104, 319, 62, 62},
        },
        weapon_trinket_6 = {
            name = "Chronograph",
            desc = "Beautiful watches never go out of style. Especially ones like this.",
            value = 1065,
            rarity = 2,
            group = "weapon_trinket",
            stack = 10,
            rect = {169, 319, 61, 62},
        },
    },
    LADDER = {[2] = 86.07, [4] = 13.4, [5] = 0.5, [6] = 0.03},
}

local function ladder(a1) -- Line: 115; upvalues: u0 (val)
    local v1 = {a1}

    for i, j in u0.LADDER do
        v1[i] = (100 - a1) * j / 100
    end

    return v1
end

local v1 = {60}

for i, j in u0.LADDER do
    v1[i] = 40 * j / 100
end

u0.TIERS = v1
v1 = {36}

for k, n in u0.LADDER do
    v1[k] = 64 * n / 100
end

u0.JEWELRY_TIERS = v1
u0.RARITY_WEIGHT = {10, 5, 2, 0.78, 0.03, 0.002}
u0.GUN_RARITY = {8, 6, 3, 1, 0.25, 0.05}
u0.GUN_MARK = {m1 = 1, m2 = 0.35, m3 = 0.12}
v1 = {28}

for m, i5 in u0.LADDER do
    v1[m] = 72 * i5 / 100
end

local v2 = {72}

for i6, i7 in u0.LADDER do
    v2[i6] = 28 * i7 / 100
end

local v3 = {
    junk = 6,
    baseball_card = 2,
    comics = 2,
    journal = 2,
    toy = 1,
    antique_set = 1,
    headphones = 1,
    find = 1,
}
local v4 = {
    appliance = 3,
    laptop = 2,
    console = 2,
    phone = 2,
    camera = 1,
    headphones = 1,
    pc_part = 1,
}
local v5 = {
    jewelry_01 = {
        groups = {
            costume = 1,
            ring = 3,
            earrings = 3,
            necklace = 2,
            watch = 2,
            blade = 1,
            gemstone = 1,
        },
    },
    jewelry_02 = {
        groups = {
            costume = 1,
            necklace = 3,
            watch = 3,
            ring = 2,
            earrings = 2,
            blade = 1,
            gemstone = 1,
        },
    },
    jewelry_03 = {
        groups = {
            costume = 1,
            necklace = 2,
            watch = 2,
            blade = 2,
            gemstone = 2,
            ring = 1,
            earrings = 1,
        },
    },
    crate_jewelry = {
        groups = {
            costume = 1,
            ring = 2,
            earrings = 2,
            necklace = 2,
            watch = 2,
            blade = 1,
            gemstone = 1,
        },
    },
    earrings = {groups = {costume = 1, earrings = 1}},
    necklace = {groups = {costume = 1, necklace = 1}},
    rings = {groups = {costume = 1, ring = 1}},
    watches = {groups = {costume = 1, watch = 1}},
    electronics_01 = {
        groups = {
            appliance = 3,
            phone = 3,
            headphones = 2,
            camera = 2,
            pc_part = 1,
        },
    },
    electronics_02 = {
        groups = {
            appliance = 3,
            laptop = 3,
            console = 2,
            pc_part = 2,
            headphones = 1,
        },
    },
    crate_electronics = {groups = v4},
    shelving_electronics = {groups = v4},
    table_statues = {groups = {antique_set = 3, antique = 4, toy = 1, disc = 1}},
}
local v6 = {groups = {antique = 3, antique_set = 1}}
local v7 = {25}
local v8 = nil

for i8, i9 in u0.LADDER, nil, v8 do
    v7[i8] = 75 * i9 / 100
end

v6.tiers = v7
v5.lootobj_antique = v6
v5.museum_exhibit = {
    groups = {
        antique = 4,
        gemstone = 3,
        blade = 1,
        disc = 1,
        egg = 2,
    },
    tiers = {[2] = 30, [4] = 45, [5] = 22, [6] = 3},
}
v5.dumpster = {groups = v3, tiers = v2}
v5.trash = {groups = v3, tiers = v2}
v5.furniture = {
    tiers = v1,
    groups = {
        perfume = 3,
        find = 3,
        journal = 2,
        comics = 2,
        baseball_card = 2,
        headphones = 2,
        stove = 2,
        medical = 2,
        appliance = 2,
        antique_set = 1,
        toy = 1,
        camera = 1,
        phone = 1,
        laptop = 1,
        watch = 1,
        ring = 1,
        tactical = 1,
        disc = 1,
        costume = 1,
        carabiner = 1,
    },
}
v5.ammo = {groups = {weapon_care = 3, weapon_trinket = 1}, extra = {share = 0.5, keep = true}}
v5.weapon_case = {
    guns = 0.22,
    groups = {weapon_care = 2, weapon_trinket = 1, evidence = 1},
    extra = {
        share = 0.4,
        items = {
            pistol_ammo_1 = 3,
            mp_ammo_1 = 2,
            rifle_ammo_1 = 2,
            shotgun_ammo_1 = 1,
            armor_plate_1 = 2,
        },
    },
}
v5.equipment = {groups = {carabiner = 3, tactical = 2}}
v5.crate_carparts = {groups = {car_part = 4, car_device = 2, car_trinket = 2}}
v5.shelving_carparts = {groups = {car_part = 4, car_device = 2, car_trinket = 2}}
v5.bank_gold = {fixed = "gold_bar_1", set = {steps = {9, 9}, per = {1, 1}, rolls = {1, 1}}, clear = {"cash"}}
v5.lootobj_gold = {fixed = "gold_bar_1", set = {per = {1, 1}, rolls = {1, 1}}, clear = {"cash"}}
u0.NODES = v5

for i10, i11 in {"jewelry_01", "jewelry_02", "jewelry_03", "crate_jewelry", "earrings", "necklace", "rings", "watches"} do
    v8 = u0.NODES[i11]
    v8.tiers = u0.JEWELRY_TIERS
end

local function total(a1) -- Line: 178
    local v1 = 0

    for i, j in a1 do
        v1 = v1 + j
    end

    return v1
end

function u0.apply(a1) -- Line: 179; upvalues: u0 (val)
    local clear, group, groups, items, items_2, share, tiers, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13,
        v14, v15, v16, v17, v18, v19

    for i, j in u0.ITEMS do
        j.sheet = u0.SHEET
        j.ppu = u0.PPU
        a1.ITEMS[i] = j
    end

    a1.RARITY_WEIGHT = u0.RARITY_WEIGHT
    a1.TIERS = u0.TIERS
    local v20 = {}
    local Gear = script.Parent:FindFirstChild("Gear")

    if Gear then
        for k, n in require(Gear) do
            if n.kind == "weapon" then
                v19 = u0.GUN_RARITY[n.rarity] or 1
                v20[k] = v19 * (u0.GUN_MARK[string.match(k, "_(m%d)$") or "m1"] or 1)
            end
        end
    end

    local v21 = {}
    local v22 = nil
    local v23 = nil
    local v24 = a1

    for m, i5 in a1.ITEMS, v22, v23 do
        if i5.group then
            group = i5.group
            v19 = v21[i5.group] or {}
            v21[group] = v19

            table.insert(v21[i5.group], m)
        end
    end

    v22 = nil
    v23 = nil

    for i6, i7 in u0.NODES, v22, v23 do
        v18 = v24.NODES[i6]

        if v18 then
            items = v18.items

            for i8, i9 in i7.set or {} do
                v18[i8] = i9
            end

            clear = i7.clear or {}
            v2 = nil

            for i10, i11 in clear, nil, v2 do
                v18[i11] = nil
            end

            v1 = {}

            if not i7.fixed then
                share = i7.extra and i7.extra.share or 0
                v2 = i7.guns or 0
                items_2 = if not i7.extra then
                    nil
                else
                    i7.extra.keep and items or i7.extra.items or nil

                if not items_2 or not next(items_2) then
                    share = 0
                end

                if not next(v20) then
                    v2 = 0
                end

                tiers = i7.tiers or u0.TIERS
                v3 = {}
                groups = i7.groups or {}
                v5 = nil
                v6 = nil

                for i12, i13 in groups, v5, v6 do
                    v9 = v21[i12] or {}
                    v10 = nil
                    v11 = nil

                    for i14, i15 in v9, v10, v11 do
                        v14 = v24.ITEMS[i15].rarity or 2

                        if v14 == 3 then
                            v14 = 4
                        end

                        if tiers[v14] then
                            v15 = v3[v14] or {}
                            v3[v14] = v15
                            v15 = v3[v14]
                            v16 = v3[v14][i12]

                            if not v16 then
                                v16 = {weight = i13}
                                v16.ids = {}
                            end

                            v15[i12] = v16
                            table.insert(v3[v14][i12].ids, i15)
                        end
                    end
                end

                v4 = 0

                for i16 in v3 do
                    v4 = v4 + tiers[i16]
                end

                v5 = 1 - share - v2
                v7 = nil
                v8 = nil

                for i17, i18 in v3, v7, v8 do
                    v11 = 0

                    for i19, i20 in i18 do
                        v11 = v11 + i20.weight
                    end

                    v13 = nil
                    v14 = nil

                    for i21, i22 in i18, v13, v14 do
                        v17 = v5 * (tiers[i17] / v4) * (i22.weight / v11) / #i22.ids

                        for i23, i24 in i22.ids do
                            v1[i24] = (v1[i24] or 0) + v17
                        end
                    end
                end

                if share > 0 then
                    v5 = 0

                    for i25, i26 in items_2 do
                        v5 = v5 + i26
                    end

                    for i27, i28 in items_2 do
                        v12 = v1[i27] or 0
                        v1[i27] = v12 + share * i28 / v5
                    end
                end

                if v2 > 0 then
                    v4 = 0

                    for i29, i30 in v20 do
                        v4 = v4 + i30
                    end

                    for i31, i32 in v20 do
                        v12 = v1[i31] or 0
                        v1[i31] = v12 + v2 * i32 / v4
                    end
                end
            else
                v1[i7.fixed] = 1
            end

            if next(v1) then
                v18.items = v1

                if i7.groups then
                    v18.groups = i7.groups
                end
            end
        end
    end
end

function u0.odds(a1, a2) -- Line: 259
    local v1 = a1.NODES[a2]
    local v2 = {}

    if v1 and v1.items then
        local v3 = 0

        for i, j in v1.items do
            v3 = v3 + j
        end

        for k, n in v1.items do
            table.insert(
                v2,
                {id = k, pct = n / v3 * 100}
            )
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 265
                if a1.pct == a2.pct then
                    return a1.id < a2.id
                end

                return a2.pct < a1.pct
            end
        )

        return v2
    end

    return v2
end

return u0