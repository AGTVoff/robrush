-- Instance: ReplicatedStorage.RobRushWeapons.Config
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushWeapons.Config
-- Decompile time: 12.63 ms

local aimIn, aimOut, cast, pre, shells, shells_2, take, v1, v2, v3, v4, v5

local function cf(a1) -- Line: 7
    return CFrame.new(a1[1], a1[2], a1[3], a1[4], a1[5], a1[6], a1[7], a1[8], a1[9], a1[10], a1[11], a1[12])
end

local u1254 = {}
local v6 = {hold = "Man_Pistol_Idle", aim = "Man_Pistol_Idle_Aiming", swap = "Man_Pistol_Swap"}
local v7 = {-0.2135, 0.0886, 0.0286, 0.0268, -0.2263, -0.9737, 0.9671, -0.2407, 0.0825, -0.253, -0.9439, 0.2124}
v6.hand = CFrame.new(v7[1], v7[2], v7[3], v7[4], v7[5], v7[6], v7[7], v7[8], v7[9], v7[10], v7[11], v7[12])
u1254.pistol = v6
v6 = {hold = "Man_Rifle_Idle", aim = "Man_Rifle_Idle_Aiming", swap = "Man_Rifle_Swap"}
v7 = {-0.1722, 0.0865, 0.0199, 0.2101, -0.2888, -0.934, 0.9464, -0.1795, 0.2684, -0.2452, -0.9404, 0.2357}
v6.hand = CFrame.new(v7[1], v7[2], v7[3], v7[4], v7[5], v7[6], v7[7], v7[8], v7[9], v7[10], v7[11], v7[12])
u1254.rifle = v6
local rifle = u1254.rifle
local rifle_2 = u1254.rifle
local v8 = {-0.2515, 0.0789, -0.025, -0.1428, 0.0168, -0.9896, 0.9521, -0.2709, -0.142, -0.2705, -0.9625, 0.0227}
local v9 = CFrame.new(v8[1], v8[2], v8[3], v8[4], v8[5], v8[6], v8[7], v8[8], v8[9], v8[10], v8[11], v8[12])
rifle.sprint = "Rifle_Sprint_F"
rifle_2.handSprint = v9
local pistol = u1254.pistol
local pistol_2 = u1254.pistol
v8 = {-0.2622, 0.089, -0.0262, -0.1428, -0.2382, -0.9607, 0.9521, -0.2983, -0.0676, -0.2705, -0.9243, 0.2693}
v9 = CFrame.new(v8[1], v8[2], v8[3], v8[4], v8[5], v8[6], v8[7], v8[8], v8[9], v8[10], v8[11], v8[12])
pistol.sprint = "Pistol_Sprint_F"
pistol_2.handSprint = v9
local u1249 = {
    order = {"Fists"},
    Fists = {
        slot = 1,
        kind = "melee",
        name = "Fists",
        anims = {guard = "Punch_Idle"},
        punches = {
            {
                strike = "Man_Jab_Forward",
                finish = "Man_Jab_Forward_Finish",
                damage = 10,
                hitAt = 0.12,
                cooldown = 0.34,
                reach = 5.2,
            },
            {
                strike = "Man_Cross_Forward",
                finish = "Man_Cross_Forward_Finish",
                damage = 16,
                hitAt = 0.2,
                cooldown = 0.48,
                reach = 5.6,
            },
        },
    },
}

local function gun(a1, a2) -- Line: 29; upvalues: u1254 (val), u1249 (val)
    local v1 = u1254[if a2.class ~= "pistol" then "rifle" else "pistol"]
    a2.kind = "gun"
    a2.id = a1
    a2.icon = a1
    a2.anims = {hold = v1.hold, aim = v1.aim, swap = v1.swap, reload = a2.reload}
    a2.hand = v1.hand
    a2.handSprint = v1.handSprint
    a2.anims.sprint = v1.sprint
    local v2 = a2.spread.hip[1]
    local v3 = a2.spread.aim[1]
    a2.spreadHip = v2
    a2.spreadAim = v3
    a2.recoil = 1
    u1249[a1] = a2

    table.insert(u1249.order, a1)
end

gun(
    "rc556_m1",
    {
        name = "RC 5.56 Mk1",
        family = "rc556",
        tier = 1,
        class = "rifle",
        model = "Rc556_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 660,
        damage = 18,
        headshot = 2,
        mag = 30,
        range = 650,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Rc556_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.3328999876976013, -1.7818000316619873),
        eject = Vector3.new(0.057100001722574234, 0.3788999915122986, -0.4618000090122223),
        left = Vector3.new(-0.22499999403953552, 0.260699987411499, -0.9320999979972839),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.072,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.28,
            rollDisp = 0.07,
            attack = 0.05,
            decay = 0.05,
            fov = 0.25,
        },
    }
)

gun(
    "rc556_m2",
    {
        name = "RC 5.56 Mk2",
        family = "rc556",
        tier = 2,
        class = "rifle",
        model = "Rc556_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 660,
        damage = 18,
        headshot = 2,
        mag = 30,
        range = 650,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Rc556_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.3328999876976013, -1.7818000316619873),
        eject = Vector3.new(0.057100001722574234, 0.3788999915122986, -0.4618000090122223),
        left = Vector3.new(-0.14569999277591705, 0.000699999975040555, -0.7329000234603882),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.072,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.28,
            rollDisp = 0.07,
            attack = 0.05,
            decay = 0.05,
            fov = 0.25,
        },
    }
)

gun(
    "rc556_m3",
    {
        name = "RC 5.56 Mk3",
        family = "rc556",
        tier = 3,
        class = "rifle",
        model = "Rc556_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 660,
        damage = 18,
        headshot = 2,
        mag = 40,
        range = 650,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Rc556_M3_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.31540000438690186, -2.142899990081787),
        eject = Vector3.new(0.057100001722574234, 0.3788999915122986, -0.4618000090122223),
        left = Vector3.new(-0.16179999709129333, -0.0017999999690800905, -0.7293000221252441),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.072,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.28,
            rollDisp = 0.07,
            attack = 0.05,
            decay = 0.05,
            fov = 0.25,
        },
    }
)

gun(
    "kl545_m1",
    {
        name = "KL-545 Mk1",
        family = "kl545",
        tier = 1,
        class = "rifle",
        model = "Kl545_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 600,
        damage = 20,
        headshot = 2,
        mag = 30,
        range = 650,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Kl545_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.29750001430511475, -2.3206000328063965),
        eject = Vector3.new(0.04179999977350235, 0.3853999972343445, -0.6218000054359436),
        left = Vector3.new(-0.24860000610351562, 0.25949999690055847, -1.0877000093460083),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.084,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.05,
            fov = 0.25,
        },
    }
)

gun(
    "kl545_m2",
    {
        name = "KL-545 Mk2",
        family = "kl545",
        tier = 2,
        class = "rifle",
        model = "Kl545_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 600,
        damage = 20,
        headshot = 2,
        mag = 30,
        range = 650,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Kl545_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.29750001430511475, -2.3206000328063965),
        eject = Vector3.new(0.04179999977350235, 0.3853999972343445, -0.6218000054359436),
        left = Vector3.new(-0.2678999900817871, 0.0071000000461936, -1.107100009918213),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.084,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.05,
            fov = 0.25,
        },
    }
)

gun(
    "kl545_m3",
    {
        name = "KL-545 Mk3",
        family = "kl545",
        tier = 3,
        class = "rifle",
        model = "Kl545_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 600,
        damage = 20,
        headshot = 2,
        mag = 60,
        range = 650,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Kl545_M3_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.29750001430511475, -2.776400089263916),
        eject = Vector3.new(0.04179999977350235, 0.3853999972343445, -0.6218000054359436),
        left = Vector3.new(-0.2678999900817871, 0.0071000000461936, -1.107100009918213),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.084,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.05,
            fov = 0.25,
        },
    }
)

gun(
    "starh_m1",
    {
        name = "STAR-H Mk1",
        family = "starh",
        tier = 1,
        class = "rifle",
        model = "StarH_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 540,
        damage = 24,
        headshot = 2,
        mag = 20,
        range = 700,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_StarH_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.3379000127315521, -1.6442999839782715),
        eject = Vector3.new(0.03460000082850456, 0.3149999976158142, -0.46000000834465027),
        left = Vector3.new(-0.16040000319480896, 0.16680000722408295, -0.9467999935150146),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.13,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.45,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.06,
            fov = 0.35,
        },
    }
)

gun(
    "starh_m2",
    {
        name = "STAR-H Mk2",
        family = "starh",
        tier = 2,
        class = "rifle",
        model = "StarH_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 540,
        damage = 24,
        headshot = 2,
        mag = 20,
        range = 700,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_StarH_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.310699999332428, -1.6749999523162842),
        eject = Vector3.new(0.03460000082850456, 0.3149999976158142, -0.46000000834465027),
        left = Vector3.new(-0.2475000023841858, -0.03359999880194664, -0.853600025177002),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.13,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.45,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.06,
            fov = 0.35,
        },
    }
)

gun(
    "starh_m3",
    {
        name = "STAR-H Mk3",
        family = "starh",
        tier = 3,
        class = "rifle",
        model = "StarH_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 540,
        damage = 24,
        headshot = 2,
        mag = 40,
        range = 700,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_StarH_M3_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.310699999332428, -2.2070999145507812),
        eject = Vector3.new(0.03460000082850456, 0.3149999976158142, -0.46000000834465027),
        left = Vector3.new(-0.2475000023841858, -0.03359999880194664, -0.853600025177002),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.13,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.45,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.06,
            fov = 0.35,
        },
    }
)

gun(
    "srreaper_m1",
    {
        name = "SR Reaper Mk1",
        family = "srreaper",
        tier = 1,
        class = "rifle",
        model = "SrReaper_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 720,
        damage = 19,
        headshot = 2,
        mag = 20,
        range = 550,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "SrReaper_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(-0.0071000000461936, 0.3314000070095062, -2.1914000511169434),
        eject = Vector3.new(0.06069999933242798, 0.3221000134944916, -0.646399974822998),
        left = Vector3.new(-0.17110000550746918, 0.28110000491142273, -0.5482000112533569),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.084,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.04,
            fov = 0.25,
        },
    }
)

gun(
    "srreaper_m2",
    {
        name = "SR Reaper Mk2",
        family = "srreaper",
        tier = 2,
        class = "rifle",
        model = "SrReaper_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 720,
        damage = 19,
        headshot = 2,
        mag = 20,
        range = 550,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "SrReaper_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(-0.0071000000461936, 0.3314000070095062, -2.1914000511169434),
        eject = Vector3.new(0.06069999933242798, 0.3221000134944916, -0.646399974822998),
        left = Vector3.new(-0.21930000185966492, -0.02500000037252903, -0.9399999976158142),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.084,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.04,
            fov = 0.25,
        },
    }
)

gun(
    "srreaper_m3",
    {
        name = "SR Reaper Mk3",
        family = "srreaper",
        tier = 3,
        class = "rifle",
        model = "SrReaper_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 720,
        damage = 19,
        headshot = 2,
        mag = 30,
        range = 550,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "SrReaper_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(-0.0071000000461936, 0.3314000070095062, -2.1914000511169434),
        eject = Vector3.new(0.06069999933242798, 0.3221000134944916, -0.646399974822998),
        left = Vector3.new(-0.21930000185966492, -0.02500000037252903, -0.9399999976158142),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.084,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {1.5, 2.5},
            aim = {0.5, 1.5},
            move = {2, 3},
            air = {4, 5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.04,
            fov = 0.25,
        },
    }
)

gun(
    "drm14_m1",
    {
        name = "DRM-14 Mk1",
        family = "drm14",
        tier = 1,
        class = "rifle",
        model = "Drm14_M1",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 300,
        damage = 42,
        headshot = 2,
        mag = 10,
        range = 900,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Drm14_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.40070000290870667, -2.4296000003814697),
        eject = Vector3.new(0.02539999969303608, 0.34389999508857727, -0.5507000088691711),
        left = Vector3.new(-0.19709999859333038, 0.3628999888896942, -1.1354000568389893),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.34,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.4,
            rollDisp = 0.08,
            attack = 0.05,
            decay = 0.06,
            fov = 0.3,
        },
    }
)

gun(
    "drm14_m2",
    {
        name = "DRM-14 Mk2",
        family = "drm14",
        tier = 2,
        class = "rifle",
        model = "Drm14_M2",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 300,
        damage = 42,
        headshot = 2,
        mag = 10,
        range = 900,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Drm14_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.39820000529289246, -2.4131999015808105),
        eject = Vector3.new(0.02539999969303608, 0.34389999508857727, -0.5507000088691711),
        left = Vector3.new(-0.2071000039577484, -0.06040000170469284, -1.1361000537872314),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.34,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.4,
            rollDisp = 0.08,
            attack = 0.05,
            decay = 0.06,
            fov = 0.3,
        },
    }
)

gun(
    "drm14_m3",
    {
        name = "DRM-14 Mk3",
        family = "drm14",
        tier = 3,
        class = "rifle",
        model = "Drm14_M3",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 300,
        damage = 42,
        headshot = 2,
        mag = 20,
        range = 900,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Drm14_M3_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.4000000059604645, -3.0095999240875244),
        eject = Vector3.new(0.02539999969303608, 0.34389999508857727, -0.5507000088691711),
        left = Vector3.new(-0.2071000039577484, -0.06040000170469284, -1.1361000537872314),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.34,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.4,
            rollDisp = 0.08,
            attack = 0.05,
            decay = 0.06,
            fov = 0.3,
        },
    }
)

gun(
    "lmg_m2",
    {
        name = "LM 249 Mk2",
        family = "lmg",
        tier = 2,
        class = "rifle",
        model = "Lmg_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 700,
        damage = 20,
        headshot = 2,
        mag = 100,
        range = 700,
        pellets = 1,
        ammo = "rifle_ammo_1",
        reload = "Man_Lmg_Reload",
        reloadTime = 3,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.3961000144481659, -2.093600034713745),
        eject = Vector3.new(0.013899999670684338, 0.2581999897956848, -0.5439000129699707),
        left = Vector3.new(-0.18790000677108765, 0.21709999442100525, -0.9617999792098999),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.04,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.28,
            rollDisp = 0.07,
            attack = 0.05,
            decay = 0.05,
            fov = 0.22,
        },
    }
)

gun(
    "jp7_m1",
    {
        name = "JP-7 Mk1",
        family = "jp7",
        tier = 1,
        class = "smg",
        model = "Jp7_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 850,
        damage = 13,
        headshot = 2,
        mag = 20,
        range = 400,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Jp7_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.24889999628067017, -0.9075000286102295),
        eject = Vector3.new(0.06040000170469284, 0.25429999828338623, 0.02500000037252903),
        left = Vector3.new(-0.18569999933242798, 0.11069999635219574, -0.3928999900817871),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.063,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "jp7_m2",
    {
        name = "JP-7 Mk2",
        family = "jp7",
        tier = 2,
        class = "smg",
        model = "Jp7_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 850,
        damage = 13,
        headshot = 2,
        mag = 20,
        range = 400,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Jp7_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.24889999628067017, -0.9075000286102295),
        eject = Vector3.new(0.06040000170469284, 0.25429999828338623, 0.02500000037252903),
        left = Vector3.new(-0.2199999988079071, -0.04500000178813934, -0.40209999680519104),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.063,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "jp7_m3",
    {
        name = "JP-7 Mk3",
        family = "jp7",
        tier = 3,
        class = "smg",
        model = "Jp7_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 850,
        damage = 13,
        headshot = 2,
        mag = 40,
        range = 400,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Jp7_M3_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.24889999628067017, -1.506100058555603),
        eject = Vector3.new(0.06040000170469284, 0.25429999828338623, 0.02500000037252903),
        left = Vector3.new(-0.2199999988079071, -0.04500000178813934, -0.40209999680519104),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.063,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "cb45_m1",
    {
        name = "CB45 Mk1",
        family = "cb45",
        tier = 1,
        class = "smg",
        model = "Cb45_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 600,
        damage = 17,
        headshot = 2,
        mag = 25,
        range = 420,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Cb45_Reload",
        reloadTime = 3.333,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.30959999561309814, -1.3507000207901),
        eject = Vector3.new(0.07680000364780426, 0.3260999917984009, -0.489300012588501),
        left = Vector3.new(-0.23929999768733978, 0.2888999879360199, -0.7560999989509583),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Pistol",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.1,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.07,
            attack = 0.04,
            decay = 0.04,
            fov = 0.2,
        },
    }
)

gun(
    "cb45_m2",
    {
        name = "CB45 Mk2",
        family = "cb45",
        tier = 2,
        class = "smg",
        model = "Cb45_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 600,
        damage = 17,
        headshot = 2,
        mag = 25,
        range = 420,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Cb45_Reload",
        reloadTime = 3.333,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.30959999561309814, -1.3507000207901),
        eject = Vector3.new(0.07680000364780426, 0.3260999917984009, -0.489300012588501),
        left = Vector3.new(-0.17069999873638153, -0.01360000018030405, -0.8335999846458435),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Pistol",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.1,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.07,
            attack = 0.04,
            decay = 0.04,
            fov = 0.2,
        },
    }
)

gun(
    "cb45_m3",
    {
        name = "CB45 Mk3",
        family = "cb45",
        tier = 3,
        class = "smg",
        model = "Cb45_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 600,
        damage = 17,
        headshot = 2,
        mag = 50,
        range = 420,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Cb45_M3_Reload",
        reloadTime = 3.333,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.3118000030517578, -1.9686000347137451),
        eject = Vector3.new(0.07680000364780426, 0.3260999917984009, -0.489300012588501),
        left = Vector3.new(-0.20350000262260437, -0.0357000008225441, -0.878600001335144),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Pistol",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.1,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.07,
            attack = 0.04,
            decay = 0.04,
            fov = 0.2,
        },
    }
)

gun(
    "pdw90_m1",
    {
        name = "PDW90 Mk1",
        family = "pdw90",
        tier = 1,
        class = "smg",
        model = "Pdw90_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 900,
        damage = 12,
        headshot = 2,
        mag = 50,
        range = 420,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "P90_Reload",
        reloadTime = 3.333,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.13570000231266022, -0.7839000225067139),
        eject = Vector3.new(-0.003599999938160181, -0.1388999968767166, 0.45820000767707825),
        left = Vector3.new(-0.13210000097751617, -0.10540000349283218, -0.21359999477863312),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.05,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "pdw90_m2",
    {
        name = "PDW90 Mk2",
        family = "pdw90",
        tier = 2,
        class = "smg",
        model = "Pdw90_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 900,
        damage = 12,
        headshot = 2,
        mag = 50,
        range = 420,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "P90_Reload",
        reloadTime = 3.333,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.13570000231266022, -0.7839000225067139),
        eject = Vector3.new(-0.003599999938160181, -0.1388999968767166, 0.45820000767707825),
        left = Vector3.new(-0.25679999589920044, -0.16179999709129333, -0.20890000462532043),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.05,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "pdw90_m3",
    {
        name = "PDW90 Mk3",
        family = "pdw90",
        tier = 3,
        class = "smg",
        model = "Pdw90_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 900,
        damage = 12,
        headshot = 2,
        mag = 50,
        range = 420,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "P90_Reload",
        reloadTime = 3.333,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.14710000157356262, -1.3538999557495117),
        eject = Vector3.new(-0.003599999938160181, -0.1388999968767166, 0.45820000767707825),
        left = Vector3.new(-0.25679999589920044, -0.16179999709129333, -0.20890000462532043),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Rifle",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.05,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "apscalar_m1",
    {
        name = "AP Scalar Mk1",
        family = "apscalar",
        tier = 1,
        class = "smg",
        model = "ApScalar_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 1000,
        damage = 12,
        headshot = 2,
        mag = 25,
        range = 380,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_ApScalar_Reload",
        reloadTime = 3.333,
        aimFov = 50,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.11140000075101852, -1.2935999631881714),
        eject = Vector3.new(0.0835999995470047, 0.2054000049829483, -0.6870999932289124),
        left = Vector3.new(-0.21359999477863312, 0.16110000014305115, -0.5685999989509583),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Pistol",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.056,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "apscalar_m2",
    {
        name = "AP Scalar Mk2",
        family = "apscalar",
        tier = 2,
        class = "smg",
        model = "ApScalar_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 1000,
        damage = 12,
        headshot = 2,
        mag = 25,
        range = 380,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_ApScalar_Reload",
        reloadTime = 3.333,
        aimFov = 50,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.11680000275373459, -1.284999966621399),
        eject = Vector3.new(0.0835999995470047, 0.2054000049829483, -0.6236000061035156),
        left = Vector3.new(-0.1995999962091446, -0.30570000410079956, -0.8242999911308289),
        vfx = "Rifle",
        flash = "Rifle",
        shell = "Pistol",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.056,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "apscalar_m3",
    {
        name = "AP Scalar Mk3",
        family = "apscalar",
        tier = 3,
        class = "smg",
        model = "ApScalar_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 1000,
        damage = 12,
        headshot = 2,
        mag = 40,
        range = 380,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_ApScalar_M3_Reload",
        reloadTime = 3.333,
        aimFov = 50,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.10429999977350235, -1.9464000463485718),
        eject = Vector3.new(0.0835999995470047, 0.2054000049829483, -0.6236000061035156),
        left = Vector3.new(-0.1995999962091446, -0.30570000410079956, -0.8242999911308289),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Pistol",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 0.056,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.25,
            rollDisp = 0.05,
            attack = 0.05,
            decay = 0.03,
            fov = 0.25,
        },
    }
)

gun(
    "mc10_m1",
    {
        name = "MC-10 Mk1",
        family = "mc10",
        tier = 1,
        class = "smg",
        model = "Mc10_M1",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 950,
        damage = 14,
        headshot = 2,
        mag = 30,
        range = 320,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Mc10_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.18930000066757202, -0.6392999887466431),
        eject = Vector3.new(0.03709999844431877, 0.2092999964952469, 0.007899999618530273),
        left = Vector3.new(-0.18569999933242798, 0.11069999635219574, -0.3928999900817871),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.067,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.05,
            fov = 0.22,
        },
    }
)

gun(
    "mc10_m2",
    {
        name = "MC-10 Mk2",
        family = "mc10",
        tier = 2,
        class = "smg",
        model = "Mc10_M2",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 950,
        damage = 14,
        headshot = 2,
        mag = 30,
        range = 320,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Mc10_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.18930000066757202, -0.6392999887466431),
        eject = Vector3.new(0.03709999844431877, 0.2092999964952469, 0.007899999618530273),
        left = Vector3.new(-0.2199999988079071, -0.04500000178813934, -0.40209999680519104),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.067,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.05,
            fov = 0.22,
        },
    }
)

gun(
    "mc10_m3",
    {
        name = "MC-10 Mk3",
        family = "mc10",
        tier = 3,
        class = "smg",
        model = "Mc10_M3",
        slotKind = "weapon_0",
        mode = "auto",
        rpm = 950,
        damage = 14,
        headshot = 2,
        mag = 50,
        range = 320,
        pellets = 1,
        ammo = "mp_ammo_1",
        reload = "Man_Mc10_M3_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.18930000066757202, -1.485700011253357),
        eject = Vector3.new(0.03709999844431877, 0.2092999964952469, 0.007899999618530273),
        left = Vector3.new(-0.2199999988079071, -0.04500000178813934, -0.40209999680519104),
        vfx = "Rifle",
        flash = "Pistol",
        shell = "Rifle",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 0.067,
            attack = 0.075,
            decay = 0.06,
            delay = 0,
            hip = {2, 3},
            aim = {0.75, 2},
            move = {2.5, 3.5},
            air = {4.5, 5.5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.05,
            fov = 0.22,
        },
    }
)

gun(
    "harris500_m1",
    {
        name = "Harris 500 Mk1",
        family = "harris500",
        tier = 1,
        class = "shotgun",
        model = "Harris500_M1",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 70,
        damage = 11,
        headshot = 1.5,
        mag = 5,
        range = 220,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_Harris500_Reload_Cast",
        reloadTime = 0.917,
        aimFov = 50,
        shellDelay = 0.18,
        muzzle = Vector3.new(0, 0.15710000693798065, -2.278599977493286),
        eject = Vector3.new(0.03929999843239784, 0.16290000081062317, -0.4068000018596649),
        left = Vector3.new(-0.14640000462532043, 0.017899999395012856, -1),
        vfx = "Rifle",
        flash = "Shotgun",
        shell = "Shotgun",
        silenced = false,
        sfx = "rc556",
        shells = {
            pre = "Man_Harris500_Reload_Precast",
            cast = "Man_Harris500_Reload_Cast",
            post = "Man_Harris500_Reload_Postcast",
            preTime = 0.917,
            castTime = 0.917,
            postTime = 0.417,
        },
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.5,
            rollDisp = 0.12,
            attack = 0.05,
            decay = 0.09,
            fov = 0.4,
        },
    }
)

gun(
    "harris500_m2",
    {
        name = "Harris 500 Mk2",
        family = "harris500",
        tier = 2,
        class = "shotgun",
        model = "Harris500_M2",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 70,
        damage = 11,
        headshot = 1.5,
        mag = 5,
        range = 220,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_Harris500_Reload_Cast",
        reloadTime = 0.917,
        aimFov = 50,
        shellDelay = 0.18,
        muzzle = Vector3.new(0, 0.15710000693798065, -2.282099962234497),
        eject = Vector3.new(0.04639999940991402, 0.16290000081062317, -0.4068000018596649),
        left = Vector3.new(-0.14640000462532043, 0.017899999395012856, -1),
        vfx = "Rifle",
        flash = "Shotgun",
        shell = "Shotgun",
        silenced = false,
        sfx = "rc556",
        shells = {
            pre = "Man_Harris500_Reload_Precast",
            cast = "Man_Harris500_Reload_Cast",
            post = "Man_Harris500_Reload_Postcast",
            preTime = 0.917,
            castTime = 0.917,
            postTime = 0.417,
        },
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.5,
            rollDisp = 0.12,
            attack = 0.05,
            decay = 0.09,
            fov = 0.4,
        },
    }
)

gun(
    "harris500_m3",
    {
        name = "Harris 500 Mk3",
        family = "harris500",
        tier = 3,
        class = "shotgun",
        model = "Harris500_M3",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 70,
        damage = 11,
        headshot = 1.5,
        mag = 8,
        range = 220,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_Harris500_Reload_Cast",
        reloadTime = 0.917,
        aimFov = 50,
        shellDelay = 0.18,
        muzzle = Vector3.new(0, 0.15710000693798065, -3.0713999271392822),
        eject = Vector3.new(0.03929999843239784, 0.16290000081062317, -0.4068000018596649),
        left = Vector3.new(-0.14640000462532043, 0.017899999395012856, -1),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Shotgun",
        silenced = true,
        sfx = "rc556",
        shells = {
            pre = "Man_Harris500_Reload_Precast",
            cast = "Man_Harris500_Reload_Cast",
            post = "Man_Harris500_Reload_Postcast",
            preTime = 0.917,
            castTime = 0.917,
            postTime = 0.417,
        },
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.5,
            rollDisp = 0.12,
            attack = 0.05,
            decay = 0.09,
            fov = 0.4,
        },
    }
)

gun(
    "ordr12_m1",
    {
        name = "ORDR-12 Mk1",
        family = "ordr12",
        tier = 1,
        class = "shotgun",
        model = "Ordr12_M1",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 150,
        damage = 10,
        headshot = 1.5,
        mag = 8,
        range = 220,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_SPAS_Reload_Cast",
        reloadTime = 0.917,
        aimFov = 55,
        shellDelay = 0.05,
        muzzle = Vector3.new(0, 0.3571000099182129, -2.396399974822998),
        eject = Vector3.new(0.07320000231266022, 0.3711000084877014, -0.6107000112533569),
        left = Vector3.new(-0.16859999299049377, 0.09179999679327011, -1.1639000177383423),
        vfx = "Rifle",
        flash = "Shotgun",
        shell = "Shotgun",
        silenced = false,
        sfx = "rc556",
        shells = {
            pre = "Man_SPAS_Reload_Precast",
            cast = "Man_SPAS_Reload_Cast",
            post = "Man_SPAS_Reload_Postcast",
            preTime = 0.917,
            castTime = 0.917,
            postTime = 0.417,
        },
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.5,
            rollDisp = 0.12,
            attack = 0.05,
            decay = 0.09,
            fov = 0.4,
        },
    }
)

gun(
    "ordr12_m2",
    {
        name = "ORDR-12 Mk2",
        family = "ordr12",
        tier = 2,
        class = "shotgun",
        model = "Ordr12_M2",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 150,
        damage = 10,
        headshot = 1.5,
        mag = 8,
        range = 220,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_SPAS_Reload_Cast",
        reloadTime = 0.917,
        aimFov = 55,
        shellDelay = 0.05,
        muzzle = Vector3.new(0, 0.3571000099182129, -2.396399974822998),
        eject = Vector3.new(0.07320000231266022, 0.3711000084877014, -0.6107000112533569),
        left = Vector3.new(-0.15889999270439148, -0.04569999873638153, -1.1174999475479126),
        vfx = "Rifle",
        flash = "Shotgun",
        shell = "Shotgun",
        silenced = false,
        sfx = "rc556",
        shells = {
            pre = "Man_SPAS_Reload_Precast",
            cast = "Man_SPAS_Reload_Cast",
            post = "Man_SPAS_Reload_Postcast",
            preTime = 0.917,
            castTime = 0.917,
            postTime = 0.417,
        },
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.5,
            rollDisp = 0.12,
            attack = 0.05,
            decay = 0.09,
            fov = 0.4,
        },
    }
)

gun(
    "ordr12_m3",
    {
        name = "ORDR-12 Mk3",
        family = "ordr12",
        tier = 3,
        class = "shotgun",
        model = "Ordr12_M3",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 150,
        damage = 10,
        headshot = 1.5,
        mag = 8,
        range = 220,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_SPAS_Reload_Cast",
        reloadTime = 0.917,
        aimFov = 55,
        shellDelay = 0.05,
        muzzle = Vector3.new(0, 0.3743000030517578, -3.142899990081787),
        eject = Vector3.new(0.07320000231266022, 0.3711000084877014, -0.6107000112533569),
        left = Vector3.new(-0.15889999270439148, -0.04569999873638153, -1.1174999475479126),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Shotgun",
        silenced = true,
        sfx = "rc556",
        shells = {
            pre = "Man_SPAS_Reload_Precast",
            cast = "Man_SPAS_Reload_Cast",
            post = "Man_SPAS_Reload_Postcast",
            preTime = 0.917,
            castTime = 0.917,
            postTime = 0.417,
        },
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.5,
            rollDisp = 0.12,
            attack = 0.05,
            decay = 0.09,
            fov = 0.4,
        },
    }
)

gun(
    "tag12k_m1",
    {
        name = "TAG-12K Mk1",
        family = "tag12k",
        tier = 1,
        class = "shotgun",
        model = "Tag12k_M1",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 300,
        damage = 8,
        headshot = 1.5,
        mag = 8,
        range = 200,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_Tag12K_Reload",
        reloadTime = 2.467,
        aimFov = 50,
        shellDelay = 0.08,
        muzzle = Vector3.new(0, 0.305400013923645, -1.9254000186920166),
        eject = Vector3.new(0.02539999969303608, 0.34389999508857727, -0.5231999754905701),
        left = Vector3.new(-0.19539999961853027, 0.20069999992847443, -1.0354000329971313),
        vfx = "Rifle",
        flash = "Shotgun",
        shell = "Shotgun",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.35,
            rollDisp = 0.07,
            attack = 0.05,
            decay = 0.09,
            fov = 0.3,
        },
    }
)

gun(
    "tag12k_m2",
    {
        name = "TAG-12K Mk2",
        family = "tag12k",
        tier = 2,
        class = "shotgun",
        model = "Tag12k_M2",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 300,
        damage = 8,
        headshot = 1.5,
        mag = 8,
        range = 200,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_Tag12K_Reload",
        reloadTime = 2.467,
        aimFov = 50,
        shellDelay = 0.08,
        muzzle = Vector3.new(0, 0.305400013923645, -1.9254000186920166),
        eject = Vector3.new(0.02539999969303608, 0.34389999508857727, -0.5231999754905701),
        left = Vector3.new(-0.21789999306201935, -0.07959999889135361, -0.926800012588501),
        vfx = "Rifle",
        flash = "Shotgun",
        shell = "Shotgun",
        silenced = false,
        sfx = "rc556",
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.35,
            rollDisp = 0.07,
            attack = 0.05,
            decay = 0.09,
            fov = 0.3,
        },
    }
)

gun(
    "tag12k_m3",
    {
        name = "TAG-12K Mk3",
        family = "tag12k",
        tier = 3,
        class = "shotgun",
        model = "Tag12k_M3",
        slotKind = "weapon_0",
        mode = "semi",
        rpm = 300,
        damage = 8,
        headshot = 1.5,
        mag = 20,
        range = 200,
        pellets = 8,
        ammo = "shotgun_ammo_1",
        reload = "Man_Tag12K_M3_Reload",
        reloadTime = 2.467,
        aimFov = 50,
        shellDelay = 0.08,
        muzzle = Vector3.new(0, 0.305400013923645, -2.4286000728607178),
        eject = Vector3.new(0.02539999969303608, 0.34389999508857727, -0.5231999754905701),
        left = Vector3.new(-0.21789999306201935, -0.07959999889135361, -0.926800012588501),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Shotgun",
        silenced = true,
        sfx = "rc556",
        spread = {
            perShot = 1,
            attack = 0.025,
            decay = 0.04,
            delay = 0,
            hip = {2, 2.5},
            aim = {1.5, 2.5},
            move = {2.5, 3},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.35,
            rollDisp = 0.07,
            attack = 0.05,
            decay = 0.09,
            fov = 0.3,
        },
    }
)

gun(
    "dp9_m1",
    {
        name = "DP-9 Mk1",
        family = "dp9",
        tier = 1,
        class = "pistol",
        model = "Dp9_M1",
        slotKind = "weapon_1",
        mode = "semi",
        rpm = 400,
        damage = 25,
        headshot = 2,
        mag = 15,
        range = 450,
        pellets = 1,
        ammo = "pistol_ammo_1",
        reload = "Man_Dp9_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.28360000252723694, -0.5910999774932861),
        eject = Vector3.new(0, 0.28110000491142273, -0.23999999463558197),
        left = Vector3.new(-0.1720999926328659, -0.20569999516010284, 0.13359999656677246),
        vfx = "Pistol",
        flash = "Pistol",
        shell = "Pistol",
        silenced = false,
        sfx = "dp9",
        spread = {
            perShot = 0.25,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.06,
            attack = 0.05,
            decay = 0.06,
            fov = 0.25,
        },
    }
)

gun(
    "dp9_m2",
    {
        name = "DP-9 Mk2",
        family = "dp9",
        tier = 2,
        class = "pistol",
        model = "Dp9_M2",
        slotKind = "weapon_1",
        mode = "semi",
        rpm = 400,
        damage = 25,
        headshot = 2,
        mag = 17,
        range = 450,
        pellets = 1,
        ammo = "pistol_ammo_1",
        reload = "Man_Dp9_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0.006399999838322401, 0.305400013923645, -1.2968000173568726),
        eject = Vector3.new(0, 0.28110000491142273, -0.23999999463558197),
        left = Vector3.new(-0.1720999926328659, -0.20569999516010284, 0.13359999656677246),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Pistol",
        silenced = true,
        sfx = "dp9",
        spread = {
            perShot = 0.25,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.3,
            rollDisp = 0.06,
            attack = 0.05,
            decay = 0.06,
            fov = 0.25,
        },
    }
)

gun(
    "lbr44_m1",
    {
        name = "LBR-44 Mk1",
        family = "lbr44",
        tier = 1,
        class = "pistol",
        model = "Lbr44_M1",
        slotKind = "weapon_1",
        mode = "semi",
        rpm = 150,
        damage = 55,
        headshot = 2,
        mag = 6,
        range = 500,
        pellets = 1,
        ammo = "pistol_ammo_1",
        reload = "Magnum_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(-0.00139999995008111, 0.3028999865055084, -1.068600058555603),
        eject = Vector3.new(-0.006800000090152025, 0.28110000491142273, -0.3285999894142151),
        left = Vector3.new(-0.19930000603199005, -0.13179999589920044, 0.21570000052452087),
        vfx = "Pistol",
        flash = "Pistol",
        shell = "None",
        silenced = false,
        sfx = "dp9",
        spread = {
            perShot = 0.5,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.55,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.08,
            fov = 0.4,
        },
    }
)

gun(
    "lbr44_m2",
    {
        name = "LBR-44 Mk2",
        family = "lbr44",
        tier = 2,
        class = "pistol",
        model = "Lbr44_M2",
        slotKind = "weapon_1",
        mode = "semi",
        rpm = 150,
        damage = 55,
        headshot = 2,
        mag = 6,
        range = 500,
        pellets = 1,
        ammo = "pistol_ammo_1",
        reload = "Magnum_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(-0.00139999995008111, 0.2842999994754791, -1.7021000385284424),
        eject = Vector3.new(-0.006800000090152025, 0.28110000491142273, -0.3285999894142151),
        left = Vector3.new(-0.19930000603199005, -0.13179999589920044, 0.21570000052452087),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "None",
        silenced = true,
        sfx = "dp9",
        spread = {
            perShot = 0.5,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.55,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.08,
            fov = 0.4,
        },
    }
)

gun(
    "vulture50_m1",
    {
        name = "Vulture 50 Mk1",
        family = "vulture50",
        tier = 1,
        class = "pistol",
        model = "Vulture50_M1",
        slotKind = "weapon_1",
        mode = "semi",
        rpm = 220,
        damage = 45,
        headshot = 2,
        mag = 7,
        range = 500,
        pellets = 1,
        ammo = "pistol_ammo_1",
        reload = "Man_Vulture50_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.28360000252723694, -0.7717999815940857),
        eject = Vector3.new(0, 0.28110000491142273, -0.15639999508857727),
        left = Vector3.new(-0.16429999470710754, -0.01360000018030405, 0.09210000187158585),
        vfx = "Pistol",
        flash = "Pistol",
        shell = "Pistol",
        silenced = false,
        sfx = "dp9",
        spread = {
            perShot = 0.5,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.6,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.08,
            fov = 0.4,
        },
    }
)

gun(
    "vulture50_m2",
    {
        name = "Vulture 50 Mk2",
        family = "vulture50",
        tier = 2,
        class = "pistol",
        model = "Vulture50_M2",
        slotKind = "weapon_1",
        mode = "semi",
        rpm = 220,
        damage = 45,
        headshot = 2,
        mag = 9,
        range = 500,
        pellets = 1,
        ammo = "pistol_ammo_1",
        reload = "Man_Vulture50_Reload",
        reloadTime = 2.467,
        aimFov = 55,
        shellDelay = 0,
        muzzle = Vector3.new(0, 0.28360000252723694, -1.5146000385284424),
        eject = Vector3.new(0, 0.28110000491142273, -0.15639999508857727),
        left = Vector3.new(-0.16429999470710754, -0.01360000018030405, 0.09210000187158585),
        vfx = "Pistol",
        flash = "Silenced",
        shell = "Pistol",
        silenced = true,
        sfx = "dp9",
        spread = {
            perShot = 0.5,
            attack = 0.025,
            decay = 0.06,
            delay = 0,
            hip = {2.5, 5.5},
            aim = {0.5, 1.5},
            move = {3.5, 7},
            air = {5, 8.5},
        },
        cam = {
            roll = 0.6,
            rollDisp = 0.1,
            attack = 0.05,
            decay = 0.08,
            fov = 0.4,
        },
    }
)

v6 = {
    rc556 = "rifle_rc556",
    kl545 = "rifle_kl545",
    starh = "rifle_star_h",
    srreaper = "rifle_sr_reaper",
    drm14 = "rifle_drm14",
    lmg = "lmgM2",
    jp7 = "smg_jp7",
    cb45 = "smg_cb45",
    pdw90 = "smg_pdw90",
    apscalar = "smg_ap_scalar",
    mc10 = "smg_mac10",
    harris500 = "shotgun_harris500",
    ordr12 = "shotgun_ordr12",
    tag12k = "shotgun_tag12k",
    dp9 = "handgun_dp9",
    lbr44 = "handgun_lbr44",
    vulture50 = "handgun_valture50",
}
local v10 = {srreaper = true, lmg = true}
local v11 = nil
v8 = nil

for i, j in u1249, v11, v8 do
    if type(j) == "table" and j.kind == "gun" then
        v5 = 0
        v1 = #j.family

        for k = 1, v1 do
            v5 = (v5 * 31 + j.family:byte(k)) % 997
        end

        v4 = v5 % 13
        j.standPitch = 0.94 + v4 / 100
        v2 = v6[j.family] or "rifle_rc556"
        v3 = if not j.silenced then "" else if v10[j.family] then "" else "_silenced"
        j.shot = v2 .. v3
    end
end

local WORLD = require(((game:GetService("ReplicatedStorage")):WaitForChild("RobRushCharacter")):WaitForChild("Rig")).WORLD

for n, m in u1254 do
    m.hand = m.hand.Rotation + m.hand.Position * WORLD
end

v11 = nil
v8 = nil

for i5, i6 in u1249, v11, v8 do
    if type(i6) ~= "table" then
        if type(i6) == "table" and i6.punches then
            for i7, i8 in i6.punches do
                i8.reach = i8.reach * WORLD
            end
        end
    elseif i6.kind == "gun" then
        v1 = if i6.class ~= "pistol" then "rifle" else "pistol"
        i6.hand = u1254[v1].hand

        for i11, i12 in {"muzzle", "eject", "left"} do
            if i6[i12] then
                i6[i12] = i6[i12] * WORLD
            end
        end

        i6.range = i6.range * WORLD
    elseif type(i6) == "table" and i6.punches then
        for i9, i10 in i6.punches do
            i10.reach = i10.reach * WORLD
        end
    end
end

u1249.SCALE = WORLD
local RRData = require(script.Parent:WaitForChild("RRData"))
v7 = u1249.SCALE / 0.28
v8 = nil
v9 = nil

for i13, i14 in u1249, v8, v9 do
    v1 = false

    if type(i14) == "table" then
        v1 = false

        if i14.kind == "gun" then
            v1 = RRData[i13]
        end
    end

    if v1 then
        i14.rr = v1
        i14.rpm = 60 / v1.cd
        i14.mag = v1.mag
        i14.damage = v1.dmg.max
        i14.headshot = v1.head
        i14.range = v1.dmg.range * v7
        i14.pellets = #RRData.PATTERNS[v1.hipPattern]
        v2 = if not v1.auto then "semi" else "auto"
        i14.mode = v2
        i14.aimFov = v1.aimFov
        take = v1.take
        aimIn = v1.aimIn
        aimOut = v1.aimOut
        i14.take = take
        i14.aimIn = aimIn
        i14.aimOut = aimOut

        if not i14.shells then
            i14.reloadTime = v1.pre + v1.cast
        else
            shells = i14.shells
            shells_2 = i14.shells
            pre = v1.pre
            cast = v1.cast
            shells.preTime = pre
            shells_2.castTime = cast
            i14.reloadTime = v1.cast
        end

        i14.shellDelay = v1.view.shellDelay
    end
end

function u1249.damageAt(a1, a2) -- Line: 425; upvalues: u1249 (val)
    local v1, v2, v3, v4
    local rr = a1 and a1.rr

    if not rr then
        return a1 and a1.damage or 0
    end

    local dmg = rr.dmg
    local v5 = a2 / (u1249.SCALE / 0.28)

    if v5 <= dmg.far then
        return dmg.max
    end

    if dmg.range <= v5 then
        return dmg.iv[#dmg.iv][2]
    end

    local far = dmg.far
    local max = dmg.max

    for i, j in dmg.iv do
        v4 = far + j[1]

        if v5 <= v4 then
            v1 = (1 - (v5 - far) / (v4 - far)) * (max - j[2])
            v2 = j[2]
            v3 = v1 >= 0 and math.floor(v1) or math.ceil(v1)

            return v2 + v3
        end

        far = v4
        max = j[2]
    end

    return dmg.iv[#dmg.iv][2]
end

u1249.Dp9 = u1249.dp9_m1
u1249.Rc556 = u1249.rc556_m1

return u1249