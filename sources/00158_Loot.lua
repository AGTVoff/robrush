-- Instance: ReplicatedStorage.RobRushCharacter.Loot
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCharacter.Loot
-- Decompile time: 15.48 ms

local ITEMS, ITEMS_2, group, group_2, group_3, v1, v2, v3, v4, v5, v6, v7, v8
local u1424 = {
    ICONS = (require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushUI")):WaitForChild("SandsStyle"))).loot,
    COLUMNS = 6,
    SLOTS = 30,
    CASH_CAPACITY = 50000,
    CASH_STACK = 25000,
    REFILL = 180,
}
u1424.RARITY_COLORS = {
    Color3.fromRGB(154, 152, 148),
    Color3.fromRGB(103, 248, 53),
    Color3.fromRGB(0, 166, 236),
    Color3.fromRGB(227, 117, 255),
    Color3.fromRGB(255, 213, 0),
    (Color3.fromRGB(217, 63, 63)),
}
u1424.RARITY_WEIGHT = {10, 5, 2, 0.7, 0.3, 0.1}
u1424.ITEMS = {
    ring_1 = {
        name = "ALON GIA Ring",
        desc = "A simple silver ring with a green stone. Subtle yet easily turned into cash.",
        value = 645,
        rarity = 2,
        group = "ring",
        rect = {13, 10, 86, 91},
    },
    ring_2 = {
        name = "AMINA Ring",
        desc = "A boring ring. It's the kind you usually take off during a divorce proceeding or a robbery.",
        value = 860,
        rarity = 2,
        group = "ring",
        rect = {127, 15, 82, 82},
    },
    ring_3 = {
        name = "GUDDI Ring",
        desc = "A massive ring. Could knock someone's teeth out with it. The stone looks expensive.",
        value = 12070,
        rarity = 4,
        group = "ring",
        rect = {243, 13, 74, 85},
    },
    ring_4 = {
        name = "SUGI Ring",
        desc = "A chain for your finger. Looks strange, but it's golden and weighs quite a bit.",
        value = 995,
        rarity = 2,
        group = "ring",
        rect = {350, 13, 83, 85},
    },
    ring_5 = {
        name = "MAFFI Ring",
        desc = "An animalistic grin made of gold. For those who want to appear dangerous.",
        value = 12695,
        rarity = 4,
        group = "ring",
        rect = {465, 12, 78, 88},
    },
    ring_6 = {
        name = "PRIDE Ring",
        desc = "The stone shimmers with a pink hue like expensive champagne. It costs so much that I'm afraid to hold it in my hands.",
        value = 87190,
        rarity = 5,
        group = "ring",
        rect = {575, 9, 81, 93},
    },
    ring_7 = {
        name = "WISH Ring",
        desc = "You don't see a ring like this every day. It's hard to even imagine how much people will pay for it.",
        value = 801540,
        rarity = 6,
        group = "ring",
        rect = {690, 12, 76, 87},
    },
    earrings_1 = {
        name = "GUDDI Earrings",
        desc = "Vintage gold. They look like something your grandmother would leave you as an inheritance. Weigh quite a bit too.",
        value = 690,
        rarity = 2,
        group = "earrings",
        rect = {789, 2, 101, 108},
    },
    earrings_2 = {
        name = "AMINA Earrings",
        desc = "These stones are worth more than my life. Let's hope I'll make it to the fence alive.",
        value = 84600,
        rarity = 5,
        group = "earrings",
        rect = {902, 11, 100, 90},
    },
    earrings_3 = {
        name = "SUGI Earrings",
        desc = "Sharp angles and geometry. Fashionable, and most importantly, the gold is of good quality.",
        value = 975,
        rarity = 2,
        group = "earrings",
        rect = {2, 126, 108, 83},
    },
    earrings_4 = {
        name = "MAFFI Earrings",
        desc = "Exquisite craftsmanship. The design makes them expensive to buy at the store, but I will have to sell them by scrap weight. What a shame.",
        value = 995,
        rarity = 2,
        group = "earrings",
        rect = {114, 115, 108, 105},
    },
    earrings_5 = {
        name = "CHIPARDI Earrings",
        desc = "Look like hairpins, but they're, in fact, platinum. The white stones are cold to the touch.",
        value = 15500,
        rarity = 4,
        group = "earrings",
        rect = {226, 122, 108, 91},
    },
    earrings_6 = {
        name = "MEKASSI Earrings",
        desc = "Two white sparks at the tips. Not crown jewels, but worth a pretty penny.",
        value = 14475,
        rarity = 4,
        group = "earrings",
        rect = {341, 129, 102, 78},
    },
    necklace_1 = {
        name = "ALON GIA Necklace",
        desc = "A silver thread with pearls on it. Fragile. The pearls scratch easily, so handle with care.",
        value = 1055,
        rarity = 2,
        group = "necklace",
        rect = {450, 115, 108, 106},
    },
    necklace_2 = {
        name = "GUDDI Necklace",
        desc = "Has a Greek ornament on it. Heavy. Looks like a museum piece. Hope it's not costume jewelry.",
        value = 855,
        rarity = 2,
        group = "necklace",
        rect = {562, 115, 108, 106},
    },
    necklace_3 = {
        name = "MAFFI Necklace",
        desc = "A niche item, but it will quickly find its buyer.",
        value = 11550,
        rarity = 4,
        group = "necklace",
        rect = {674, 122, 108, 91},
    },
    necklace_4 = {
        name = "REFIER Necklace",
        desc = "The stones are actually very small, but if you don't look too closely, it will pass for a treasure.",
        value = 12950,
        rarity = 4,
        group = "necklace",
        rect = {786, 114, 108, 108},
    },
    necklace_5 = {
        name = "CHIPARDI Necklace",
        desc = "A blue noose. It has so many sapphires it will weigh down your neck.",
        value = 765,
        rarity = 2,
        group = "necklace",
        rect = {898, 114, 108, 108},
    },
    necklace_6 = {
        name = "PENARAI Necklace",
        desc = "The diamonds are dazzling. I could buy half the city with a necklace like this.",
        value = 75335,
        rarity = 5,
        group = "necklace",
        rect = {2, 226, 108, 108},
    },
    watch_1 = {
        name = "PEGIUET Watch",
        desc = "Simple strap, reliable mechanism. Swiss precision for those who value their time.",
        value = 880,
        rarity = 2,
        group = "watch",
        rect = {114, 233, 108, 94},
    },
    watch_2 = {
        name = "CONSTERAN Watch",
        desc = "A steel brick for your wrist. If the watch breaks, you can use it as a blunt weapon.",
        value = 690,
        rarity = 2,
        group = "watch",
        rect = {226, 231, 108, 98},
    },
    watch_3 = {
        name = "PARDIN Watch",
        desc = "Made of some curious alloy. Lightweight, feels kind of strange. Lovers of the exotic will appreciate it.",
        value = 915,
        rarity = 2,
        group = "watch",
        rect = {338, 231, 108, 98},
    },
    watch_4 = {
        name = "NURDAN Watch",
        desc = "An expensive skeleton watch. All the gears are visible. It's mesmerizing to watch them spin.",
        value = 14220,
        rarity = 4,
        group = "watch",
        rect = {450, 233, 108, 94},
    },
    watch_5 = {
        name = "POLEX Watch",
        desc = "You can't just buy a watch like this, they are passed down through generations... or stolen from someone too careless.",
        value = 82105,
        rarity = 5,
        group = "watch",
        rect = {562, 232, 108, 95},
    },
    watch_6 = {
        name = "PENARAI Watch",
        desc = "Rose gold. Looks flashy. Weighs a lot, though. Fences love this sort of thing.",
        value = 13080,
        rarity = 4,
        group = "watch",
        rect = {674, 233, 108, 94},
    },
    gemstone_1 = {
        name = "Diamond in Case",
        desc = "When I look at it, I don't see the refraction of light, but my comfortable life on a tropical island.",
        value = 500000,
        rarity = 6,
        group = "gemstone",
        rect = {791, 226, 97, 108},
    },
    gemstone_2 = {
        name = "Topaz in Case",
        desc = "Icy blue. Not as expensive as a diamond, but costs enough to last a lifetime.",
        value = 52000,
        rarity = 5,
        group = "gemstone",
        rect = {903, 226, 97, 108},
    },
    gemstone_3 = {
        name = "Ruby in Case",
        desc = "A blood-red stone. Looks sinister, but the price is nice.",
        value = 50000,
        rarity = 5,
        group = "gemstone",
        rect = {7, 338, 97, 108},
    },
    gemstone_4 = {
        name = "Emerald in Case",
        desc = "Green like dollars. My favorite color.",
        value = 45000,
        rarity = 5,
        group = "gemstone",
        rect = {119, 338, 97, 108},
    },
    gemstone_5 = {
        name = "Amethyst in Case",
        desc = "A purple stone. I could use it, but I'd rather sell it.",
        value = 47000,
        rarity = 5,
        group = "gemstone",
        rect = {234, 338, 92, 108},
    },
    laptop_1 = {
        name = "AIR-P Laptop",
        desc = "Thin and lightweight. The most popular laptop in coffee shops. Will be easy to sell.",
        value = 950,
        rarity = 2,
        group = "laptop",
        rect = {338, 366, 108, 51},
    },
    laptop_2 = {
        name = "UTAB Laptop",
        desc = "A tablet that desperately wants to be a laptop. A fragile toy for office clerks.",
        value = 950,
        rarity = 2,
        group = "laptop",
        rect = {450, 357, 108, 69},
    },
    laptop_3 = {
        name = "HUBRID Laptop",
        desc = "Can't tell whether it's a tablet or a laptop. A weird hybrid, but the screen looks nice.",
        value = 16090,
        rarity = 4,
        group = "laptop",
        rect = {562, 357, 108, 70},
    },
    laptop_4 = {
        name = "PD STATION Laptop",
        desc = "Heavy, armored, encrypted. Can be sold, but not hacked.",
        value = 73890,
        rarity = 5,
        group = "laptop",
        rect = {674, 364, 108, 56},
    },
    laptop_5 = {
        name = "MSR PRO Laptop",
        desc = "Glows like a Christmas tree. Powerful, heavy, expensive.",
        value = 510640,
        rarity = 6,
        group = "laptop",
        rect = {786, 367, 108, 50},
    },
    laptop_6 = {
        name = "SUS VILO Laptop",
        desc = "Has a stylish case. Looks powerful and fast. Hope the data can be erased quickly too.",
        value = 17240,
        rarity = 4,
        group = "laptop",
        rect = {898, 354, 108, 76},
    },
    phone_1 = {
        name = "G-FLOW Smartphone",
        desc = "A trendy brick phone for so-called creatives. The camera's good, but the battery's a piece of junk.",
        value = 390,
        rarity = 2,
        group = "phone",
        rect = {2, 450, 108, 108},
    },
    phone_3 = {
        name = "P-Verse Smartphone",
        desc = "A real workhorse. The battery holds a charge for so long, it'll probably wait for me to get out of jail.",
        value = 8715,
        rarity = 4,
        group = "phone",
        rect = {114, 450, 108, 108},
    },
    phone_4 = {
        name = "Flip Ring Smartphone",
        desc = "Bends in half. Gimmicky technology for the sake of flexing. The screen will crack if you look at it wrong.",
        value = 6740,
        rarity = 4,
        group = "phone",
        rect = {226, 453, 108, 101},
    },
    phone_5 = {
        name = "Tuver Phone",
        desc = "A fusion of high-quality metal and ambition. A phone for those who only receive calls and don't make them themselves.",
        value = 53475,
        rarity = 5,
        group = "phone",
        rect = {338, 450, 108, 108},
    },
    console_1 = {
        name = "Key-Ten-Do Console",
        desc = "A portable time killer. Great for staying awake during a long stakeout.",
        value = 1175,
        rarity = 2,
        group = "console",
        rect = {450, 473, 108, 61},
    },
    console_4 = {
        name = "G-Cube Console",
        desc = "Limited edition. A gold mine for scalpers.",
        value = 24890,
        rarity = 4,
        group = "console",
        rect = {562, 453, 108, 102},
    },
    console_5 = {
        name = "X-STATION VR Console",
        desc = "A virtual reality headset. People put it on but forget to lock their doors. Which is convenient.",
        value = 70875,
        rarity = 5,
        group = "console",
        rect = {674, 466, 108, 76},
    },
    headphones_1 = {
        name = "AIRHEADS Headphones",
        desc = "Earbuds from a popular brand. The sound isn't great, but the logo is visible from a distance.",
        value = 575,
        rarity = 2,
        group = "headphones",
        rect = {786, 454, 108, 99},
    },
    headphones_2 = {
        name = "MS MIC Headphones",
        desc = "A microphone, LED, a cheap plastic body. Some people like it.",
        value = 865,
        rarity = 2,
        group = "headphones",
        rect = {898, 469, 108, 70},
    },
    headphones_3 = {
        name = "DS MAX Headphones",
        desc = "A huge headset. Cancels the noise of the police siren. Looks expensive.",
        value = 17290,
        rarity = 4,
        group = "headphones",
        rect = {2, 581, 108, 70},
    },
    headphones_4 = {
        name = "OMEGA Headphones",
        desc = "They fit so comfortably, I don't even want to take them off and sell them... but I have to.",
        value = 15660,
        rarity = 4,
        group = "headphones",
        rect = {114, 577, 108, 77},
    },
    headphones_5 = {
        name = "Beat Head Headphones",
        desc = "A premium class device. The leather is softer than our officer’s temper.",
        value = 86790,
        rarity = 5,
        group = "headphones",
        rect = {226, 583, 108, 65},
    },
    camera_1 = {
        name = "EOS 900 Camera",
        desc = "Takes worse pictures than an old phone. It's only good as a beer coaster.",
        value = 390,
        rarity = 2,
        group = "camera",
        rect = {338, 568, 108, 96},
    },
    camera_2 = {
        name = "ISE S770 Camera",
        desc = "A regular point-and-shoot. Made of cheap plastic, but it'll do for blackmailing.",
        value = 525,
        rarity = 2,
        group = "camera",
        rect = {450, 572, 107, 88},
    },
    camera_3 = {
        name = "CIRCUM 360 Camera",
        desc = "Sees everything. Perfect for filming your arrest in 4K.",
        value = 6240,
        rarity = 4,
        group = "camera",
        rect = {575, 562, 81, 108},
    },
    baseball_card_1 = {
        name = "Eason McKinley Card",
        desc = "The Holy Grail. Don't breathe on it and don't bend the corners. This is my retirement plan right here.",
        value = 56390,
        rarity = 5,
        group = "baseball_card",
        rect = {674, 565, 108, 102},
    },
    baseball_card_2 = {
        name = "Damon Strickland Card",
        desc = "The rookie of the season. Worth mere pennies for now, but who knows?",
        value = 525,
        rarity = 2,
        group = "baseball_card",
        rect = {786, 565, 108, 102},
    },
    baseball_card_3 = {
        name = "Maxwell Rivers Card",
        desc = "A perfectly average player. Nothing special, but the fans will buy it anyway.",
        value = 540,
        rarity = 2,
        group = "baseball_card",
        rect = {898, 565, 108, 102},
    },
    baseball_card_4 = {
        name = "Trent Carver Card",
        desc = "I remember the scandal involving this guy. A dirty reputation always raises the price.",
        value = 7800,
        rarity = 4,
        group = "baseball_card",
        rect = {2, 677, 108, 102},
    },
    baseball_card_5 = {
        name = "Bradley Sanderson Card",
        desc = "You can buy a used car for the same price as this piece of cardboard.",
        value = 8440,
        rarity = 4,
        group = "baseball_card",
        rect = {114, 677, 108, 102},
    },
    baseball_card_6 = {
        name = "Harley Wanger Card",
        desc = "Just junk to me, but a fortune to a collector.",
        value = 543300,
        rarity = 6,
        group = "baseball_card",
        rect = {226, 676, 108, 103},
    },
    comics_1 = {
        name = "HELGRIM Comic Book",
        desc = "Pictures of wussies in tights. Kind of lame, but the first edition costs serious money.",
        value = 875,
        rarity = 2,
        group = "comics",
        rect = {338, 693, 108, 69},
    },
    comics_2 = {
        name = "TADASHI Comic Book",
        desc = "A ninja comic book. Geeks' favorite pulp fiction.",
        value = 1165,
        rarity = 2,
        group = "comics",
        rect = {450, 693, 108, 69},
    },
    comics_3 = {
        name = "DIGITAL SOUL Comic Book",
        desc = "A story about robots with souls. Now that I think about it, I've met ATMs more humane than some people.",
        value = 12765,
        rarity = 4,
        group = "comics",
        rect = {562, 693, 108, 69},
    },
    comics_4 = {
        name = "KAIRO Comic Book",
        desc = "A social drama in the form of a comic book. Depressing, but collectors pay good money for that.",
        value = 16725,
        rarity = 4,
        group = "comics",
        rect = {674, 693, 108, 69},
    },
    comics_5 = {
        name = "MASK Comic Book",
        desc = "A rare issue. Still sealed. If I open it to read, the price will drop by half.",
        value = 75450,
        rarity = 5,
        group = "comics",
        rect = {786, 694, 108, 68},
    },
    journal_3 = {
        name = "MONOLITH Magazine",
        desc = "They say black clothes are stylish. For me, black clothes are a work uniform.",
        value = 14890,
        rarity = 4,
        group = "journal",
        rect = {898, 697, 108, 62},
    },
    journal_5 = {
        name = "OPALINE Magazine",
        desc = "Collectors buy this rare issue just to leave it on the table and make their guests turn green. Easy money.",
        value = 80565,
        rarity = 5,
        group = "journal",
        rect = {2, 809, 108, 62},
    },
    toy_4 = {
        name = "CollectiToy #4 Figure",
        desc = "A kid in a cap. Limited edition. Geeks would kill for this plastic toy.",
        value = 10490,
        rarity = 4,
        group = "toy",
        rect = {145, 786, 46, 108},
    },
    toy_5 = {
        name = "CollectiToy x TA",
        desc = "Made in collaboration with a fashion designer. He just slapped his name on it, and the price skyrocketed.",
        value = 84740,
        rarity = 5,
        group = "toy",
        rect = {251, 786, 57, 108},
    },
    antique_1 = {
        name = "Deity Statue",
        desc = "Looks quite friendly. I hope it'll bring me luck in the form of cash.",
        value = 10750,
        rarity = 4,
        group = "antique",
        rect = {359, 786, 65, 108},
    },
    antique_2 = {
        name = "Golden Cat Statue",
        desc = "Heavy, tasteless, and made entirely of gold. My favorite cat breed.",
        value = 11665,
        rarity = 4,
        group = "antique",
        rect = {469, 786, 69, 108},
    },
    antique_3 = {
        name = "Wooden Figure",
        desc = "Looks like art, burns like firewood. I won't get much money for it.",
        value = 715,
        rarity = 2,
        group = "antique",
        rect = {585, 786, 61, 108},
    },
    antique_4 = {
        name = "Stone Maiden Statue",
        desc = "The face is ugly, but it's got some nice embellishments. Antique collectors would kill for this.",
        value = 68550,
        rarity = 5,
        group = "antique",
        rect = {701, 786, 54, 108},
    },
    antique_5 = {
        name = "Wooden Totem",
        desc = "A cheap copy for tourists. The only scary thing about it is its poor quality.",
        value = 865,
        rarity = 2,
        group = "antique",
        rect = {815, 786, 50, 108},
    },
    antique_6 = {
        name = "Copper Pitcher",
        desc = "A fake antique. It's buried underground for a week to be foisted on experts.",
        value = 800,
        rarity = 2,
        group = "antique",
        rect = {924, 786, 56, 108},
    },
    antique_set_1 = {
        name = "Cheap Antiques",
        desc = "Someone tried to fix this junk with instant glue. Collectors will just laugh at me if I show up with something like this.",
        value = 125,
        rarity = 1,
        group = "antique_set",
        rect = {2, 908, 108, 88},
    },
    perfume_1 = {
        name = "INFINITY Perfume",
        desc = "The smell of money and parties. Awfully long-lasting. I'll suffocate if it breaks in my bag.",
        value = 5890,
        rarity = 4,
        group = "perfume",
        rect = {128, 898, 79, 108},
    },
    perfume_3 = {
        name = "TRIO Perfume",
        desc = "A classic fragrance. This is what the bankers I usually rob smell like.",
        value = 500,
        rarity = 2,
        group = "perfume",
        rect = {245, 898, 70, 108},
    },
    perfume_5 = {
        name = "DUCHEE Perfume",
        desc = "An elegant bottle. Contains alcohol and aromatic compounds on the inside and an aura of luxury on the outside.",
        value = 50565,
        rarity = 5,
        group = "perfume",
        rect = {344, 898, 96, 108},
    },
    cash_1 = {
        name = "Cash",
        desc = "Spend dirty cash on the Black Market or on developing Shipments. Additionally, you can load it onto the Money Cleaning Desk to transfer it to your bank account.",
        value = 1,
        rarity = 2,
        group = "cash",
        rect = {450, 906, 108, 92},
    },
}
u1424.TAKE_TIME = 0.75
u1424.SEARCH_TIME = 1.5
u1424.STEPS = {3, 3}
u1424.PER_STEP = {1, 2}
u1424.NOTORIETY = {
    {need = 200000, sell = 0, cargo = 0},
    {need = 300000, sell = 0.1, cargo = 0.05},
    {need = 500000, sell = 0.2, cargo = 0.1},
    {need = 800000, sell = 0.35, cargo = 0.15},
    {sell = 0.5, cargo = 0.25},
}
u1424.NOTORIETY_START = {4, 2, 1}
u1424.NODES = {
    death_bag = {
        name = "Bag",
        action = "Open",
        container = "furniture_loot",
        hold = 0,
        noCrime = true,
    },
    vehicle_loot = {
        name = "Trunk",
        action = "Open",
        container = "furniture_loot",
        hold = 0,
        noCrime = true,
    },
    jewelry_01 = {
        name = "Jewelry",
        action = "Steal",
        hold = 3.5,
        rolls = {2, 3},
        groups = {
            ring = 3,
            earrings = 3,
            necklace = 2,
            watch = 2,
            gemstone = 1,
        },
    },
    jewelry_02 = {
        name = "Jewelry",
        action = "Steal",
        hold = 3.5,
        rolls = {2, 3},
        groups = {
            ring = 2,
            earrings = 2,
            necklace = 3,
            watch = 3,
            gemstone = 1,
        },
    },
    jewelry_03 = {
        name = "Jewelry",
        action = "Steal",
        hold = 3.5,
        rolls = {2, 4},
        groups = {necklace = 2, watch = 2, gemstone = 2},
    },
    rings = {
        name = "Jewelry",
        action = "Steal",
        hold = 2.5,
        small = true,
        rolls = {1, 2},
        groups = {ring = 1},
    },
    earrings = {
        name = "Jewelry",
        action = "Steal",
        hold = 2.5,
        small = true,
        rolls = {1, 2},
        groups = {earrings = 1},
    },
    watches = {
        name = "Jewelry",
        action = "Steal",
        hold = 2.5,
        small = true,
        rolls = {1, 2},
        groups = {watch = 1},
    },
    necklace = {
        name = "Jewelry",
        action = "Steal",
        hold = 2.5,
        small = true,
        rolls = {1, 2},
        groups = {necklace = 1},
    },
    crate_jewelry = {
        name = "Jewelry",
        action = "Steal",
        hold = 4,
        rolls = {3, 4},
        groups = {
            ring = 2,
            earrings = 2,
            necklace = 2,
            watch = 2,
            gemstone = 1,
        },
    },
    shelving_electronics = {
        name = "Electronics Rack",
        action = "Steal",
        container = "shelving",
        hold = 4,
        rolls = {2, 3},
        groups = {
            laptop = 2,
            phone = 3,
            console = 2,
            headphones = 3,
            camera = 2,
        },
    },
    electronics_01 = {
        name = "Electronics Display",
        action = "Steal",
        hold = 3,
        rolls = {1, 2},
        groups = {phone = 3, headphones = 2, camera = 1},
    },
    electronics_02 = {
        name = "Electronics Table",
        action = "Steal",
        hold = 3,
        rolls = {1, 2},
        groups = {laptop = 3, console = 2},
    },
    crate_electronics = {
        name = "Packed Electronics",
        action = "Steal",
        hold = 4,
        rolls = {2, 4},
        groups = {
            laptop = 2,
            phone = 2,
            console = 2,
            headphones = 1,
            camera = 1,
        },
    },
    cash_register = {
        name = "Cashbox",
        action = "Steal",
        hold = 3,
        small = true,
        locked = true,
        unlockTime = 3,
        cash = {300, 1200},
    },
    crate_cash = {name = "Cash Stacks", action = "Steal", hold = 4, cash = {150, 300}},
    bank_cash = {
        name = "Cash Pile",
        action = "Steal",
        hold = 4,
        steps = {7, 12},
        cash = {10000, 10000},
    },
    bank_cash_1 = {
        name = "Cash Pile",
        action = "Steal",
        hold = 4,
        steps = {4, 8},
        cash = {10000, 10000},
    },
    atm = {
        name = "ATM",
        action = "Break",
        hold = 7,
        take = 7,
        unlockAnim = true,
        steps = {1, 1},
        cash = {300, 900},
    },
    trash = {
        name = "Trash Can",
        action = "Search",
        container = "loot",
        hold = 2,
        anyone = true,
        noCrime = true,
        rolls = {0, 1},
        groups = {comics = 2, journal = 2, toy = 2, baseball_card = 1},
    },
    vase = {
        name = "Vase",
        action = "Break",
        hold = 1.2,
        small = true,
        locked = true,
        breakLoot = true,
        breakDrop = "Bundle",
        steps = {1, 1},
        per = {1, 1},
        rolls = {1, 1},
        groups = {antique = 3, antique_set = 1, gemstone = 1},
    },
    shipping_box = {
        name = "Box",
        action = "Break",
        hold = 3,
        locked = true,
        breakLoot = true,
        breakDrop = "none",
        steps = {2, 3},
        per = {1, 1},
        rolls = {1, 2},
        groups = {
            phone = 2,
            headphones = 2,
            camera = 2,
            toy = 2,
            perfume = 1,
        },
    },
    safe = {
        name = "Safe",
        action = "Search",
        hold = 3,
        container = "furniture_loot",
        cash = {300, 800},
    },
    bank_cell = {
        name = "Deposit Box",
        action = "Search",
        hold = 4,
        container = "furniture_loot",
        cash = {850, 2000},
    },
    table_statues = {
        name = "Figurines",
        action = "Steal",
        hold = 3,
        rolls = {1, 2},
        groups = {antique = 3, toy = 2, antique_set = 2},
    },
    furniture = {
        name = "Furniture",
        action = "Search",
        container = "furniture_loot",
        hold = 3,
        rolls = {1, 2},
        groups = {
            perfume = 3,
            baseball_card = 3,
            comics = 3,
            journal = 2,
            toy = 1,
            watch = 1,
            phone = 1,
            headphones = 2,
            camera = 1,
            laptop = 1,
            ring = 1,
        },
    },
    dumpster = {
        name = "Dumpster",
        action = "Search",
        hold = 3,
        anyone = true,
        noCrime = true,
        steps = {9, 9},
        per = {0, 1},
        rolls = {1, 1},
        groups = {
            comics = 2,
            journal = 3,
            antique_set = 2,
            baseball_card = 1,
            headphones = 1,
        },
    },
    equipment = {
        name = "Equipment",
        action = "Steal",
        hold = 3,
        rolls = {1, 2},
        items = {
            vest1_m1 = 4,
            vest2_m1 = 3,
            vest3_m1 = 2,
            armor_plate_1 = 4,
            armor_plate_2 = 2,
            belt_1 = 3,
            belt_2 = 2,
            backpack_2 = 2,
            backpack_3 = 1,
        },
    },
    ammo = {
        name = "Ammo",
        action = "Steal",
        hold = 2.5,
        rolls = {1, 2},
        items = {rifle_ammo_1 = 3, mp_ammo_1 = 3, pistol_ammo_1 = 4, shotgun_ammo_1 = 2},
    },
    grenades = {
        name = "Grenades",
        action = "Steal",
        hold = 2.5,
        rolls = {1, 2},
        items = {frag_grenade_1 = 2, gas_grenade_1 = 1, smoke_grenade_1 = 2, flash_grenade_1 = 2},
    },
    weapon_case = {
        name = "Weapon Case",
        action = "Search",
        container = "loot",
        hold = 3,
        rolls = {1, 3},
        items = {
            pistol_ammo_1 = 3,
            mp_ammo_1 = 2,
            dp9_m1 = 1,
            lbr44_m1 = 1,
            armor_plate_1 = 2,
        },
    },
    shelving_carparts = {
        name = "Car Parts",
        action = "Steal",
        hold = 3.5,
        rolls = {1, 2},
        items = {
            car_ecu_1 = 3,
            car_turbocharger_1 = 2,
            car_engine_cooling_1 = 3,
            car_suspension_1 = 3,
            car_steering_rack_1 = 3,
            car_ecu_2 = 1,
            car_suspension_2 = 1,
        },
    },
    crate_carparts = {
        name = "Packed Car Parts",
        action = "Steal",
        hold = 4,
        rolls = {2, 3},
        items = {
            car_ecu_1 = 2,
            car_ecu_2 = 2,
            car_turbocharger_1 = 2,
            car_turbocharger_2 = 1,
            car_engine_cooling_2 = 1,
            car_suspension_2 = 1,
            car_steering_rack_2 = 1,
        },
    },
    bank_gold = {
        name = "Gold",
        action = "Steal",
        hold = 4,
        steps = {6, 6},
        cash = {500, 1100},
    },
    lootobj_antique = {
        name = "Antique",
        action = "Steal",
        hold = 2,
        small = true,
        take = 0,
        steps = {1, 1},
        per = {1, 1},
        rolls = {1, 1},
        groups = {antique = 3, antique_set = 1},
    },
    lootobj_picture = {
        name = "Painting",
        action = "Steal",
        unlockAnim = true,
        hold = 3,
        take = 2,
        steps = {1, 1},
        per = {1, 1},
        rolls = {1, 1},
        groups = {antique_set = 2, antique = 1},
    },
    lootobj_gold = {
        name = "Gold Bar",
        action = "Steal",
        hold = 2,
        small = true,
        take = 1.5,
        steps = {1, 1},
        cash = {500, 900},
    },
    museum_exhibit = {
        name = "Exhibit",
        action = "Steal",
        hold = 6,
        take = 3,
        steps = {2, 2},
        per = {1, 1},
        rolls = {1, 2},
        groups = {gemstone = 2, antique_set = 2},
    },
}

require(script:WaitForChild("Valuables")).apply(u1424)

local u1415 = {}
local v9 = nil
local v10 = nil

for i, j in u1424.ITEMS, v9, v10 do
    group_3 = j.group
    v8 = u1415[j.group] or {}
    u1415[group_3] = v8

    table.insert(u1415[j.group], i)
end

for k, n in u1415 do
    table.sort(n)
end

local function pick(a1, a2) -- Line: 194
    local v1 = 0

    for i, j in a1 do
        v1 = v1 + j
    end

    local v2 = a2:NextNumber() * v1

    for k, n in a1 do
        v2 = v2 - n

        if v2 <= 0 then
            return k
        end
    end

    return next(a1)
end

function u1424.roll(a1, a2, a3) -- Line: 205; upvalues: u1424 (val), pick (val), u1415 (val)
    local v1, v2
    local v3 = u1424.NODES[a1]

    if not v3 then
        return {}
    end

    if not v3.groups and not v3.items then
        return {}
    end

    local v4 = a2 or Random.new()
    local v5 = {}
    local v6 = v4:NextInteger(v3.rolls[1], v3.rolls[2])

    if a3 then
        v6 = math.max(1, (math.floor(v6 * a3 + 0.5)))
    end

    for i = 1, v6 do
        if not v3.items then
            v1 = u1415[(pick(v3.groups, v4))]

            if v1 then
                v2 = {}

                for j, k in v1 do
                    v2[k] = u1424.RARITY_WEIGHT[u1424.ITEMS[k].rarity] or 1
                end

                table.insert(v5, (pick(v2, v4)))
            end
        else
            table.insert(v5, (pick(v3.items, v4)))
        end
    end

    return v5
end

function u1424.rollStep(a1, a2) -- Line: 225; upvalues: u1424 (val), pick (val), u1415 (val)
    local v1 = u1424.NODES[a1]

    if not v1 then
        return {}
    end

    if not v1.groups and not v1.items then
        return {}
    end

    local v2 = a2 or Random.new()
    local per = v1.per or u1424.PER_STEP
    local v3 = {}
    local v4 = v2:NextInteger(per[1], per[2])

    if not v1.items then
        local v5, v6

        for i = 1, v4 do
            v6 = u1415[pick(v1.groups, v2)]

            if v6 then
                v5 = {}

                for j, k in v6 do
                    v5[k] = u1424.RARITY_WEIGHT[u1424.ITEMS[k].rarity] or 1
                end

                table.insert(v3, (pick(v5, v2)))
            end
        end

        return v3
    end

    local v7 = pick(v1.items, v2)
    local v8 = u1424.ITEMS[v7]

    if not v8 or v8.rarity ~= 1 then
        v4 = math.min(v4, 1)
    end

    for n = 1, v4 do
        table.insert(v3, v7)
    end

    return v3
end

function u1424.rollCash(a1, a2, a3) -- Line: 250; upvalues: u1424 (val)
    local v1 = u1424.NODES[a1]

    if v1 and v1.cash then
        return (math.max(10, (math.floor(((a2 or Random.new()):NextInteger(v1.cash[1], v1.cash[2])) * (a3 or 1) / 10 + 0.5)) * 10))
    end

    return 0
end

function u1424.lotOf(a1) -- Line: 257; upvalues: u1424 (val)
    local v1 = u1424.ITEMS[a1]

    if v1 and v1.stack then
        local lot = v1.lot

        if not lot then
            return 1
        end

        return lot
    end

    return nil
end

function u1424.number(a1) -- Line: 262
    local v1, v2
    local v3 = tostring((math.floor((math.abs(a1)) + 0.5)))

    repeat
        v1, v2 = v3:gsub("^(%d+)(%d%d%d)", "%1.%2")
        v3 = v1
    until v2 == 0

    return (if not (a1 < 0) then "" else "-") .. v3
end

function u1424.money(a1) -- Line: 271; upvalues: u1424 (val)
    return "$" .. u1424.number(a1)
end

function u1424.decode(a1) -- Line: 275
    local v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = 0

    for i in ((tostring(a1 or "")) .. ","):gmatch("([^,]*),") do
        v5 = v5 + 1

        if i ~= "" then
            v2, v1 = i:match("^(.-)%*(%d+)$")
            v3[v5] = v2 or i
            v4[v5] = (tonumber(v1))
        end
    end

    return v3, v5, v4
end

function u1424.encode(a1, a2, a3) -- Line: 288
    local v1, v2
    local v3 = table.create(a2)
    local v4, v5 = a1, a3

    for i = 1, a2 do
        v1 = v4[i]
        v2 = if not v1 then "" else v5 and v5[i] and v1 .. "*" .. v5[i] or v1 or ""
        v3[i] = v2
    end

    return table.concat(v3, ",")
end

for m, i5 in require(script:WaitForChild("Gear")) do
    group_2 = i5.group or "gear"
    i5.group = group_2
    u1424.ITEMS[m] = i5
end

for i6, i7 in require(script:WaitForChild("CarParts")) do
    group = i7.group or "gear"
    i7.group = group
    u1424.ITEMS[i6] = i7
end

require(script:WaitForChild("Prices")).apply(u1424)

u1424.SHOPS = {
    weapons = {
        name = "Gun Shop",
        title = "Seller",
        masked = "No talking in masks at the gun counter. A stray word makes fingers twitch.",
        buy = 3,
        items = {},
    },
    equipment = {
        name = "Equipment Shop",
        title = "Seller",
        masked = "I don't serve people in masks.",
        buy = 3,
        items = {},
    },
    parts = {
        name = "Auto Parts",
        title = "Seller",
        masked = "I don't serve people in masks.",
        buy = 3,
        items = {},
    },
}
local u919 = {
    weapon = 1,
    ammo = 2,
    vest = 3,
    backpack = 4,
    belt = 5,
    medicine = 6,
    plate = 7,
    grenade = 8,
    tool = 8.5,
    carpart = 9,
    helikey = 10,
}
local v11 = {
    weapons = {
        "pistol_ammo_1",
        "shotgun_ammo_1",
        "mp_ammo_1",
        "rifle_ammo_1",
        "blade_1",
        "gun_grease_1",
        "gunpowder_1",
        "weapon_cleaning_1",
        "dp9_m1",
        "harris500_m1",
        "kl545_m1",
        "mc10_m1",
        "flash_grenade_1",
        "lbr44_m1",
        "ordr12_m1",
        "jp7_m1",
        "rc556_m1",
        "vulture50_m1",
        "srreaper_m1",
        "apscalar_m1",
        "tag12k_m1",
    },
    equipment = {
        "vest1_m1",
        "vest2_m1",
        "vest3_m1",
        "vest4_m1",
        "backpack_2",
        "backpack_3",
        "backpack_4",
        "belt_1",
        "belt_2",
        "belt_3",
        "belt_4",
        "lockpick_1",
        "armor_plate_1",
        "armor_plate_2",
        "equipment_4",
        "equipment_2",
        "equipment_1",
        "equip_carbine_2",
        "burner_1",
        "lighter_1",
        "lighter_2",
    },
    parts = {
        "car_parts_2",
        "car_parts_4",
        "car_ecu_1",
        "car_ecu_2",
        "car_inventory_1",
        "car_inventory_2",
        "car_steering_rack_1",
        "car_steering_rack_2",
        "car_engine_cooling_1",
        "car_engine_cooling_2",
        "car_turbocharger_1",
        "car_turbocharger_2",
        "car_cargo_1",
        "car_cargo_2",
    },
}
local v12 = nil
local v13 = nil

for i8, i9 in v11, v12, v13 do
    v1 = {}

    for i10, i11 in i9 do
        v5 = u1424.ITEMS[i11]

        if v5 and v5.price then
            table.insert(v1, i11)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 346; upvalues: u1424 (val), u919 (val)
            local v1 = u1424.ITEMS[a1]
            local v2 = u1424.ITEMS[a2]

            if u919[v1.kind] ~= u919[v2.kind] then
                return (u919[v1.kind] or 99) < (u919[v2.kind] or 99)
            end

            if (v1.type or "") ~= (v2.type or "") then
                return (v1.type or "") < (v2.type or "")
            end

            if v1.price ~= v2.price then
                return v1.price < v2.price
            end

            return a1 < a2
        end
    )

    u1424.SHOPS[i8].items = v1
end

function u1424.shopPrice(a1, a2) -- Line: 357; upvalues: u1424 (val)
    local v1 = u1424.ITEMS[a1]

    if v1 and v1.price then
        local v2 = a2 and u1424.SHOPS[a2]
        return (math.floor(v1.price * (v2 and v2.buy or 1) + 0.5))
    end

    return nil
end

u1424.SELL_MOD = {common = 0.4, keys = 0.1, gas_grenades = 0.2, cash = 1}

local function sellMod(a1, a2) -- Line: 371; upvalues: u1424 (val)
    if a1 == "cash_1" then
        return u1424.SELL_MOD.cash
    end

    if a2.sellMod then
        return a2.sellMod
    end

    if a2.kind ~= "helikey" and a2.kind ~= "key" then
        if a1 == "gas_grenade_1" then
            return u1424.SELL_MOD.gas_grenades
        end

        return u1424.SELL_MOD.common
    end

    return u1424.SELL_MOD.keys
end

local function roundEven(a1) -- Line: 378
    local v1 = math.floor(a1)
    local v2 = a1 - v1

    if v2 > 0.5 then
        return v1 + 1
    end

    if v2 < 0.5 then
        return v1
    end

    return not (v1 % 2 ~= 0) and v1 or v1 + 1
end

function u1424.sellPrice(a1) -- Line: 385; upvalues: u1424 (val)
    local v1 = u1424.ITEMS[a1]

    if v1 and v1.value then
        local value = v1.value
        local cash = if a1 ~= "cash_1" then
            if not v1.sellMod then
                if v1.kind == "helikey" then
                    u1424.SELL_MOD.keys
                else
                    if v1.kind ~= "key" then
                        if a1 ~= "gas_grenade_1" then
                            u1424.SELL_MOD.common
                        else
                            u1424.SELL_MOD.gas_grenades
                    else
                        u1424.SELL_MOD.keys
            else
                v1.sellMod
        else
            u1424.SELL_MOD.cash
        local v2 = value * cash
        local v3 = math.floor(v2)
        local v4 = v2 - v3

        if v4 > 0.5 then
            return v3 + 1
        end

        if v4 < 0.5 then
            return v3
        end

        return not (v3 % 2 ~= 0) and v3 or v3 + 1
    end

    return 0
end

u1424.WEAR_MAX = 3
u1424.WEAR_PACK = 1000

function u1424.wears(a1) -- Line: 402; upvalues: u1424 (val)
    local v1 = u1424.ITEMS[a1]
    local v2 = false

    if v1 ~= nil then
        v2 = true

        if v1.kind ~= "weapon" then
            v2 = v1.kind == "vest"
        end
    end

    return v2
end

function u1424.wearOf(a1, a2) -- Line: 407; upvalues: u1424 (val)
    if type(a2) == "number" and a2 == a2 and u1424.wears(a1) then
        return a2 % u1424.WEAR_PACK, (math.clamp(a2 // u1424.WEAR_PACK, 0, u1424.WEAR_MAX))
    end

    return a2, 0
end

function u1424.wearPack(a1, a2, a3) -- Line: 411; upvalues: u1424 (val)
    if type(a3) == "number" and not (a3 <= 0) and u1424.wears(a1) then
        return (a2 or 0) % u1424.WEAR_PACK
            + u1424.WEAR_PACK * math.min(math.floor(a3), u1424.WEAR_MAX)
    end

    return a2
end

function u1424.worth(a1, a2) -- Line: 415; upvalues: u1424 (val)
    local v1 = u1424.ITEMS[a1]

    if not v1 then
        return 0
    end

    if a1 == "cash_1" then
        return a2 or 1
    end

    if v1.kind == "ammo" then
        return (math.floor((u1424.sellPrice(a1)) * (a2 or 1) / (v1.lot or 1)))
    end

    local v2 = u1424.sellPrice(a1)

    if u1424.wears(a1) then
        local v3
        _, v3 = u1424.wearOf(a1, a2)

        return v2 * (u1424.WEAR_MAX - v3) // u1424.WEAR_MAX
    end

    return v1.stack and math.floor(v2 * (a2 or 1) / (v1.lot or 1)) or v2
end

u1424.EQUIP_SLOTS = {"weapon_0", "weapon_1", "vest", "backpack", "belt"}
u1424.POCKETS = 4
u1424.BASE_POCKETS = 1

function u1424.pockets(a1) -- Line: 430; upvalues: u1424 (val)
    local v1 = u1424.ITEMS[a1:GetAttribute("RREq_belt") or ""]
    return v1 and v1.pockets or u1424.BASE_POCKETS
end

function u1424.countOf(a1, a2) -- Line: 435; upvalues: u1424 (val)
    local v1, v2, v3 = u1424.decode(a1:GetAttribute("RRInv"))
    local v4 = 0

    for i = 1, v2 do
        if v1[i] == a2 then
            v4 = v4 + (v3[i] or 1)
        end
    end

    return v4
end

for i12, i13 in {
    antique_1 = 3,
    antique_2 = 3,
    antique_3 = 10,
    antique_5 = 10,
    antique_6 = 10,
    antique_set_1 = 50,
    baseball_card_2 = 10,
    baseball_card_3 = 10,
    baseball_card_4 = 3,
    baseball_card_5 = 3,
    camera_1 = 10,
    camera_2 = 10,
    camera_3 = 3,
    comics_1 = 10,
    comics_2 = 10,
    comics_3 = 3,
    comics_4 = 3,
    console_1 = 10,
    console_4 = 3,
    earrings_1 = 10,
    earrings_3 = 10,
    earrings_4 = 10,
    earrings_5 = 3,
    earrings_6 = 3,
    headphones_1 = 10,
    headphones_2 = 10,
    headphones_3 = 3,
    headphones_4 = 3,
    journal_3 = 3,
    laptop_1 = 10,
    laptop_2 = 10,
    laptop_3 = 3,
    laptop_6 = 3,
    necklace_1 = 10,
    necklace_2 = 10,
    necklace_3 = 3,
    necklace_4 = 3,
    necklace_5 = 10,
    perfume_1 = 3,
    perfume_3 = 10,
    phone_1 = 10,
    phone_3 = 3,
    phone_4 = 3,
    ring_1 = 10,
    ring_2 = 10,
    ring_3 = 3,
    ring_4 = 10,
    ring_5 = 3,
    toy_4 = 3,
    watch_1 = 10,
    watch_2 = 10,
    watch_3 = 10,
    watch_4 = 3,
    watch_6 = 3,
} do
    v2 = u1424.ITEMS[i12]

    if v2 and not v2.stack then
        v2.stack = i13
    end
end

u1424.FILL_DEFAULT = 1
u1424.FILL = {
    bank_cash = 1,
    bank_cell = 1,
    bank_gold = 1,
    lootobj_gold = 1,
    lootobj_picture = 1,
    museum_exhibit = 1,
    safe = 1,
    atm = 1,
    dumpster = 1,
    trash = 1,
    death_bag = 1,
    vehicle_loot = 1,
}

function u1424.fillChance(a1) -- Line: 459; upvalues: u1424 (val)
    if game.PrivateServerId ~= "" and game.PrivateServerOwnerId == 0 then
        return 1
    end

    if game:GetService("RunService"):IsStudio() and workspace:GetAttribute("RRTutorialPreview") then
        return 1
    end

    if a1:GetAttribute("RRDeathBag") then
        return 1
    end

    local Attribute = a1:GetAttribute("RRFill")

    if type(Attribute) == "number" then
        return Attribute
    end

    return u1424.FILL[a1:GetAttribute("Node")] or u1424.FILL_DEFAULT
end

if not u1424.PRICES then
    ITEMS = {}
else
    ITEMS = u1424.PRICES.ITEMS

    if not ITEMS then
        ITEMS = {}
    end
end

local function badge(a1, a2, a3, a4, a5, a6) -- Line: 480; upvalues: ITEMS (val), u1424 (val)
    local v1 = ITEMS[a1] or {}
    u1424.ITEMS[a1] = {
        type = "Badge",
        kind = "badge",
        group = "gear",
        name = a2,
        desc = "Allows you to select the " .. a3 .. "'s equipment one time while on Police duty.",
        rarity = a4,
        stack = a5,
        value = v1.p or a6,
        price = v1.p or a6,
        unlock = v1.u,
        sellMod = v1.sell or 0.1,
    }
end

badge("police_badge_1", "Sergeant's Badge", "Sergeant", 2, 10, 8000)
badge("police_badge_2", "Lieutenant's Badge", "Lieutenant", 4, 5, 40000)
badge("police_badge_3", "Captain's Badge", "Captain", 5, 3, 100000)

u1424.BADGE_CHANCE = {
    police_badge_1 = {chance = 0.014, nodes = {"equipment", "weapon_case"}},
    police_badge_2 = {chance = 0.004, nodes = {"equipment", "weapon_case"}},
    police_badge_3 = {chance = 0.001, nodes = {"weapon_case"}},
}
v12 = {}
v8 = nil
local v14 = nil

for i14, i15 in u1424.BADGE_CHANCE, v8, v14 do
    v3 = nil
    v4 = nil

    for i16, i17 in i15.nodes, v3, v4 do
        v6 = u1424.NODES[i17]

        if v6 and type(v6.items) == "table" then
            if not v12[i17] then
                v7 = 0

                for i18, i19 in v6.items do
                    v7 = v7 + i19
                end

                v12[i17] = v7
            end

            v6.items[i14] = v12[i17] * i15.chance
        end
    end
end

local function key(a1, a2, a3, a4, a5) -- Line: 518; upvalues: u1424 (val)
    u1424.ITEMS[a1] = {
        type = "Key",
        kind = "key",
        group = "gear",
        name = a2,
        desc = "Opens " .. a3 .. ".",
        rarity = a4,
        value = a5,
    }
end

u1424.ITEMS.room_key_1 = {
    name = "Room Key",
    desc = "Opens the locked room in the Gun Shop in Sunny Beach.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 22500,
}
u1424.ITEMS.room_key_2 = {
    name = "Room Key",
    desc = "Opens the locked room in the Equipment Store in Sunny Beach.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 21000,
}
u1424.ITEMS.room_key_3 = {
    name = "Room Key",
    desc = "Opens the locked room in the Gun Shop in Downtown.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 26500,
}
u1424.ITEMS.room_key_4 = {
    name = "Room Key",
    desc = "Opens the locked room in the Equipment Store in Downtown.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 22500,
}
u1424.ITEMS.room_key_5 = {
    name = "Room Key",
    desc = "Opens the left hidden room in the Gas Station in Downtown.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 27000,
}
u1424.ITEMS.room_key_6 = {
    name = "Room Key",
    desc = "Opens the right hidden room in the Gas Station in Downtown.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 5,
    value = 58200,
}
u1424.ITEMS.room_key_7 = {
    name = "Room Key",
    desc = "Opens the locked room in one of the Cottages in Loraine Hills.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 23400,
}
u1424.ITEMS.room_key_8 = {
    name = "Room Key",
    desc = "Opens the locked room in the Pharmacy in Downtown.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 24500,
}
u1424.ITEMS.room_key_9 = {
    name = "Room Key",
    desc = "Opens the locked room in the Pharmacy in Sunny Beach.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 25700,
}
u1424.ITEMS.room_key_10 = {
    name = "Room Key",
    desc = "Opens the locked room in the Convenience Store in Downtown.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 23500,
}
u1424.ITEMS.room_key_11 = {
    name = "Room Key",
    desc = "Opens the locked room in the Convenience Store in Sunny Beach.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 28800,
}
u1424.ITEMS.room_key_12 = {
    name = "Room Key",
    desc = "Opens the locked room in one of the Hotels in Sunny Beach.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 4,
    value = 23700,
}
u1424.ITEMS.vip_key_1 = {
    name = "Keycard",
    desc = "Opens the secret warehouse in the Grand Hotel in Sunny Beach.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 5,
    value = 56200,
}
u1424.ITEMS.vip_key_3 = {
    name = "Keycard",
    desc = "Opens the locked room in one of the Cottages in Loraine Hills.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 5,
    value = 51000,
}
u1424.ITEMS.vip_key_4 = {
    name = "Keycard",
    desc = "Opens the armory in the Police Station.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 6,
    value = 72000,
}
u1424.ITEMS.vip_key_6 = {
    name = "Keycard",
    desc = "Opens the vault in the Gallery.",
    type = "Key",
    kind = "key",
    group = "gear",
    rarity = 5,
    value = 43200,
}
u1424.KEY_CHANCE = 0.005
v12 = {
    room_key_1 = 1,
    room_key_2 = 1,
    room_key_3 = 1,
    room_key_4 = 1,
    room_key_5 = 1,
    room_key_6 = 0.5,
    room_key_7 = 1,
    room_key_8 = 1,
    room_key_9 = 1,
    room_key_10 = 1,
    room_key_11 = 1,
    room_key_12 = 1,
    vip_key_1 = 0.5,
    vip_key_3 = 0.5,
    vip_key_6 = 0.5,
}
local furniture = u1424.NODES.furniture

if furniture and type(furniture.items) == "table" then
    v8 = 0
    v14 = 0

    for i20, i21 in furniture.items do
        v8 = v8 + i21
    end

    for i22, i23 in v12 do
        v14 = v14 + i23
    end

    for i24, i25 in v12 do
        furniture.items[i24] = v8 * u1424.KEY_CHANCE * i25 / v14
    end
end

if not u1424.PRICES then
    ITEMS_2 = {}
else
    ITEMS_2 = u1424.PRICES.ITEMS

    if not ITEMS_2 then
        ITEMS_2 = {}
    end
end

local function tool(a1, a2, a3, a4, a5) -- Line: 558; upvalues: ITEMS_2 (val), u1424 (val)
    local v1 = ITEMS_2[a1] or {}
    u1424.ITEMS[a1] = {
        type = "Tool",
        kind = "tool",
        name = a2,
        desc = a3,
        rarity = a4,
        value = a5,
        price = v1.p or a5,
        unlock = v1.u,
    }
end

tool("mini_drill_1", "Mini Drill", "Compact and precise. Quickly cracks safe locks.", 4, 18000)
tool("glass_cutter_1", "Glass Cutter", "Makes a clean cut on glass of any strength. Enables you to steal the exhibit in the Art Gallery.", 5, 50000)
tool("auto_flipper_1", "Jammer", "A compact, calibrated lockpicking tool. Allows stealing the exhibit at the Grand Hotel. Works silently and quickly.", 6, 160000)

if not u1424.ITEMS.vip_key_5 then
    u1424.ITEMS.vip_key_5 = {
        name = "Keycard",
        desc = "Opens the gold vault in the Bank.",
        type = "Key",
        kind = "key",
        group = "gear",
        rarity = 6,
        value = 82000,
    }
end

u1424.ITEMS.car_key_titan = {
    name = "Longhorn Titan",
    desc = "The exhibition truck of the Grand Hotel. Bring it home in your bag to add it to your vehicles.",
    type = "Car Key",
    kind = "carkey",
    car = "Titan",
    rarity = 4,
    value = 900000,
}
u1424.FILL_ITEMS = {}

local function fill(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11) -- Line: 574; upvalues: ITEMS_2 (val), u1424 (val)
    local ITEMS, v1
    local v2 = a2 .. "_cumulative"
    local v3 = a2 .. "_full"
    local u19 = ITEMS_2[v2]

    if not u19 then
        u19 = {}
    end

    local function entry(a1_2)
        -- Line: 577
        -- upvalues: a3 (val), a4 (val), a6 (val), a7 (val), a8 (val), u19 (val), a1 (val)
        local v1 = {
            type = "Cumulative",
            kind = "fill",
            name = a3,
            desc = a4 .. "\nProgress: " .. a1_2 .. "/" .. a6,
            rarity = a7,
            value = a8,
        }
        local p = u19.p or a8
        v1.price = p
        v1.unlock = u19.u
        v1.fill = a1
        v1.points = a1_2
        v1.max = a6

        return v1
    end

    u1424.ITEMS[v2] = (entry(0))
    local v4 = a6 - 1

    for i = 1, v4 do
        ITEMS = u1424.ITEMS
        v1 = v2 .. "_p" .. i
        ITEMS[v1] = (entry(i))
    end

    u1424.ITEMS[v3] = {
        type = "Cumulative",
        kind = "fill",
        full = true,
        name = a3,
        desc = a5 .. "\nProgress: " .. a6 .. "/" .. a6,
        rarity = a9,
        value = a10,
        price = a10,
        fill = a1,
        points = a6,
        max = a6,
    }
    local FILL_ITEMS = u1424.FILL_ITEMS
    local v5 = u1424.FILL_ITEMS[a1] or {}
    FILL_ITEMS[a1] = v5

    table.insert(
        u1424.FILL_ITEMS[a1],
        {base = v2, full = v3, max = a6, level = a11}
    )
end

fill("tablet", "tablet_1", "Code Tablet", "Filled by cracking safes in Looty Bay. When full, can be bartered or sold for a good price.", "Can be sold for a good price or bartered for a glass cutter to steal the exhibit from the Art Gallery.", 4, 4, 20000, 4, 187500)
fill("usb", "usb_1", "USB Hacking Tool", "Filled by hacking computers in locked rooms. When full, can be bartered or sold for a good price.", "Can be sold for a good price or bartered for a drill that cracks open the bank.", 5, 5, 50000, 5, 500000)
fill("keys", "deposit_box_1", "Deposit Box Keys", "Filled by cracking deposit boxes. When full, can be bartered for the bank's gold vault's ID Card or sold for a good price.", "Can be bartered for an ID card that opens the bank's gold vault.", 60, 5, 100000, 5, 200000)
fill("camera", "action_camera_1", "Action Camera", "Filled by performing certain criminal activities at Notoriety Level 2. When full, can be sold for a good price.", "Can be sold for a good price.", 40, 2, 15000, 2, 125000, 2)
fill("camera", "action_camera_2", "Action Camera", "Filled by performing certain criminal activities at Notoriety Level 3. When full, can be bartered or sold for a good price.", "Can be sold for a good price or bartered.", 70, 4, 30000, 4, 250000, 3)
fill("camera", "action_camera_3", "Action Camera", "Filled by performing certain criminal activities at Notoriety Level 4. When full, can be sold for a good price.", "Can be sold for a good price.", 100, 5, 50000, 5, 500000, 4)

return u1424