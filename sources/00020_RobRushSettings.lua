-- Instance: ReplicatedStorage.RobRushSettings
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushSettings
-- Decompile time: 16.99 ms

local err, err_2, err_3, id, id_2, id_3, success, success_2, success_3, v1, v2, v3
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u370 = {
    TABS = {"Controls", "Sound", "Other"},
    ITEMS = {
        {
            id = "Sensitivity",
            tab = "Controls",
            kind = "slider",
            default = 0.37,
            min = 0.1,
            max = 1,
            label = "Sensitivity",
            tip = "How fast you look around: the mouse, a controller's right stick or a finger.",
        },
        {
            id = "SensitivityAim",
            tab = "Controls",
            kind = "slider",
            default = 0.37,
            min = 0.02,
            max = 1,
            label = "Aim sensitivity",
            tip = "While aiming down the sights (on top of the scope's own slowdown). Lower it to slow the scope more.",
        },
        {
            id = "HoldSprint",
            tab = "Controls",
            kind = "toggle",
            default = true,
            dev = "keys",
            label = "Hold to sprint",
            tip = "Off: the sprint key switches sprinting on and off.",
        },
        {
            id = "HoldAim",
            tab = "Controls",
            kind = "toggle",
            default = true,
            dev = "aim",
            label = "Hold to aim",
            tip = "Off: the aim button switches aiming on and off.",
        },
        {
            id = "HoldCrouch",
            tab = "Controls",
            kind = "toggle",
            default = false,
            dev = "keys",
            label = "Hold to crouch",
            tip = "Off: the crouch key switches crouching on and off.",
        },
        {
            id = "MasterVolume",
            tab = "Sound",
            kind = "slider",
            default = 0.6,
            min = 0,
            max = 1,
            label = "Master volume",
            tip = "Every sound of the game.",
        },
        {
            id = "EffectsVolume",
            tab = "Sound",
            kind = "slider",
            default = 1,
            min = 0,
            max = 1,
            label = "Effects volume",
            tip = "Shots, engines, alarms, footsteps.",
        },
        {
            id = "ShowFps",
            tab = "Other",
            kind = "toggle",
            default = false,
            label = "Show FPS",
            tip = "Frames per second in the corner of the screen.",
        },
        {
            id = "ShowPing",
            tab = "Other",
            kind = "toggle",
            default = false,
            label = "Show ping",
            tip = "Your connection's delay in the corner of the screen.",
        },
    },
    ACTIONS = {
        {
            id = "Fire",
            label = "Fire",
            keys = false,
            fixed = "Left mouse",
            pad = "ButtonR2",
            padctx = "foot",
        },
        {
            id = "Aim",
            label = "Aim",
            keys = false,
            fixed = "Right mouse",
            pad = "ButtonL2",
            padctx = "foot",
        },
        {
            id = "Reload",
            label = "Reload",
            ctx = "foot",
            pad = "ButtonX",
            padctx = "foot",
            keys = {"R"},
        },
        {
            id = "NextWeapon",
            label = "Next weapon / item",
            keys = false,
            pad = "ButtonR1",
            padctx = "foot",
        },
        {
            id = "PrevWeapon",
            label = "Previous weapon / item",
            keys = false,
            pad = "ButtonL1",
            padctx = "foot",
        },
        {id = "Weapon1", label = "Primary weapon", ctx = "foot", keys = {"One"}},
        {id = "Weapon2", label = "Additional weapon", ctx = "foot", keys = {"Two"}},
        {
            id = "QuickSlot1",
            label = "Quick slot 1",
            pad = "DPadLeft",
            padctx = "foot",
            keys = {"Three"},
        },
        {
            id = "QuickSlot2",
            label = "Quick slot 2",
            pad = "DPadUp",
            padctx = "foot",
            keys = {"Four"},
        },
        {
            id = "QuickSlot3",
            label = "Quick slot 3",
            pad = "DPadRight",
            padctx = "foot",
            keys = {"Five"},
        },
        {
            id = "QuickSlot4",
            label = "Quick slot 4",
            pad = "DPadDown",
            padctx = "foot",
            keys = {"Six"},
        },
        {
            id = "Sprint",
            label = "Sprint",
            ctx = "foot",
            pad = "ButtonL3",
            padctx = "foot",
            keys = {"LeftShift"},
        },
        {
            id = "Crouch",
            label = "Crouch",
            ctx = "foot",
            pad = "ButtonB",
            padctx = "foot",
            keys = {"C", "LeftControl"},
        },
        {
            id = "Mask",
            label = "Become a Criminal",
            padlabel = "Mask up / Hands up",
            ctx = "foot",
            pad = "ButtonY",
            padctx = "foot",
            keys = {"G"},
        },
        {
            id = "Surrender",
            label = "Surrender",
            ctx = "foot",
            padnote = "same as above",
            keys = {"Q"},
        },
        {id = "EmoteWheel", label = "Emote wheel", keys = {"B"}},
        {id = "Inventory", label = "Inventory", keys = {"Tab"}},
        {id = "Party", label = "Party", keys = {"P"}},
        {id = "Clan", label = "Clan", keys = {"L"}},
        {id = "Notoriety", label = "Notoriety", keys = {"J"}},
        {id = "DropCargo", label = "Drop cargo", ctx = "foot", keys = {"F"}},
        {
            id = "Horn",
            label = "Horn",
            ctx = "car",
            pad = "ButtonL3",
            padctx = "car",
            keys = {"H"},
        },
        {
            id = "Siren",
            label = "Police siren",
            ctx = "car",
            pad = "ButtonR1",
            padctx = "car",
            keys = {"Q"},
        },
        {
            id = "Bollard",
            label = "Bollards",
            pad = "DPadUp",
            padctx = "car",
            keys = {"LeftAlt"},
        },
        {id = "Settings", label = "Settings", keys = {"U"}},
    },
    RESERVED = {
        W = true,
        A = true,
        S = true,
        D = true,
        Space = true,
        Escape = true,
        Slash = true,
        Return = true,
        Backspace = true,
        Delete = true,
        F9 = true,
        F10 = true,
        F11 = true,
        F12 = true,
        Up = true,
        Down = true,
        Left = true,
        Right = true,
        Unknown = true,
        None = true,
        I = true,
        O = true,
        E = true,
        F = true,
        T = true,
        M = true,
        N = true,
        K = true,
        Y = true,
        LeftSuper = true,
        RightSuper = true,
        LeftMeta = true,
        RightMeta = true,
        Print = true,
        CapsLock = true,
    },
}

local function kc(a1) -- Line: 86
    if type(a1) == "string" and a1 ~= "" then
        local success, err = pcall(function() -- Line: 88; upvalues: a1 (val)
            return Enum.KeyCode[a1]
        end)
        return success and err or nil
    end

    return nil
end

u370.PAD_BUTTONS = {
    foot = {
        ButtonX = true,
        ButtonY = true,
        ButtonB = true,
        ButtonL1 = true,
        ButtonR1 = true,
        ButtonL2 = true,
        ButtonR2 = true,
        ButtonL3 = true,
        DPadLeft = true,
        DPadUp = true,
        DPadRight = true,
        DPadDown = true,
    },
    car = {
        ButtonR1 = true,
        ButtonL3 = true,
        ButtonB = true,
        DPadUp = true,
        DPadRight = true,
    },
}
local u382 = {}
local u394 = {}
local u398 = {}
local u410 = {}
local u414 = {}
local u312 = {}
local u332 = {}

for i, j in u370.ITEMS do
    u382[j.id] = j
    u410[j.id] = j.default
end

local v4 = nil
local v5 = nil

for k, n in u370.ACTIONS, v4, v5 do
    u394[n.id] = n
    id = n.id

    if not n.keys then
        v1 = {}
    else
        v1 = {}
        local u215 = n.keys[1]

        if type(u215) ~= "string" then
            v2 = nil
        elseif u215 ~= "" then
            success, err = pcall(function() -- Line: 88; upvalues: u215 (val)
                return Enum.KeyCode[u215]
            end)
            v2 = success and err or nil
        else
            v2 = nil
        end

        local u230 = n.keys[2]

        if type(u230) ~= "string" then
            v3 = nil
        elseif u230 ~= "" then
            success_2, err_2 = pcall(function() -- Line: 88; upvalues: u230 (val)
                return Enum.KeyCode[u230]
            end)
            v3 = success_2 and err_2 or nil
        else
            v3 = nil
        end

        v1[1] = v2
        v1[2] = v3

        if not v1 then
            v1 = {}
        end
    end

    u398[id] = v1
    id_2 = n.id
    v1 = {u398[n.id][1], u398[n.id][2]}
    u414[id_2] = v1

    if n.pad then
        id_3 = n.id
        local pad = n.pad

        if type(pad) ~= "string" then
            v1 = nil
        elseif pad ~= "" then
            success_3, err_3 = pcall(function() -- Line: 88; upvalues: pad (val)
                return Enum.KeyCode[pad]
            end)
            v1 = success_3 and err_3 or nil
        else
            v1 = nil
        end

        u312[id_3] = v1
        u332[n.id] = u312[n.id]
    end
end

function u370.isButton(a1) -- Line: 108
    local Name = a1.Name
    local v1 = true

    if Name:sub(1, 6) ~= "Button" then
        v1 = Name:sub(1, 4) == "DPad"
    end

    return v1
end

local u164 = {}

local function fire(a1) -- Line: 114; upvalues: u164 (val)
    for i, j in u164 do
        task.spawn(j, a1)
    end
end

function u370.onChange(a1) -- Line: 115; upvalues: u164 (val)
    table.insert(u164, a1)
end

local function fit(a1, a2) -- Line: 117
    if a1.kind == "toggle" then
        if type(a2) ~= "boolean" then
            return nil
        end

        return a2
    end

    if type(a2) == "number" and a2 == a2 then
        return (math.clamp(math.floor(a2 * 100 + 0.5) / 100, a1.min, a1.max))
    end

    return nil
end

function u370.get(a1) -- Line: 125; upvalues: u410 (val)
    return u410[a1]
end

function u370.set(a1, a2) -- Line: 126; upvalues: u382 (val), u410 (val), u164 (val)
    local v1 = u382[a1]

    if not v1 then
        return
    end

    local v2 = a2
    local v3 = if v1.kind == "toggle" then
        if type(v2) == "boolean" then v2 else nil
    else
        if type(v2) ~= "number" then
            nil
        else
            if v2 == v2 then
                math.clamp(math.floor(v2 * 100 + 0.5) / 100, v1.min, v1.max)
            else
                nil

    if v3 ~= nil and u410[a1] ~= v3 then
        u410[a1] = v3

        for i, j in u164 do
            task.spawn(j, a1)
        end
    end
end

u370.SCOPE = 0.85
local u173 = 1
local u174 = 0
local u175 = 0

function u370.look(a1, a2) -- Line: 143; upvalues: u173 (ref), u174 (ref), u175 (ref)
    local v1 = math.clamp(a1, 0.05, 1)
    local v2 = math.clamp(a2, 0, 1)
    local v3 = os.clock()
    u173 = v1
    u174 = v2
    u175 = v3
end

function u370.lookMul() -- Line: 146; upvalues: u175 (ref), u370 (val), u410 (val), u173 (ref), u174 (ref)
    if os.clock() - u175 > 0.5 then
        return 1
    end

    local v1 = u370.SCOPE * u410.SensitivityAim / math.max(u410.Sensitivity, 0.01)

    return u173 * (1 - u174 * (1 - v1))
end

function u370.keys(a1) -- Line: 151; upvalues: u414 (val)
    return u414[a1]
end

function u370.code(a1) -- Line: 152; upvalues: u414 (val)
    local v1 = u414[a1]
    return if not v1 then
        Enum.KeyCode.Unknown
    else
        v1[1] or v1[2] or Enum.KeyCode.Unknown
end

function u370.defaultCode(a1) -- Line: 153; upvalues: u398 (val)
    local v1 = u398[a1]
    return v1 and v1[1] or Enum.KeyCode.Unknown
end

function u370.down(a1) -- Line: 154; upvalues: u414 (val), UserInputService (val)
    local v1 = u414[a1]

    if v1 and not UserInputService:GetFocusedTextBox() then
        local v2

        if v1[1] == nil then
            v2 = false

            if v1[2] ~= nil then
                v2 = UserInputService:IsKeyDown(v1[2])
            end
        else
            v2 = UserInputService:IsKeyDown(v1[1])

            if not v2 then
                v2 = false

                if v1[2] ~= nil then
                    v2 = UserInputService:IsKeyDown(v1[2])
                end
            end
        end

        return v2
    end

    return false
end

u370.RESERVED_CAR = {R = true, LeftShift = true, LeftControl = true}

local function allowed(a1, a2) -- Line: 161; upvalues: u394 (val), u398 (val), u370 (val)
    if u394[a1].keys then
        local Name = a2.Name
        local v1 = true

        if Name:sub(1, 6) ~= "Button" then
            v1 = Name:sub(1, 4) == "DPad"
        end

        if not v1 then
            local v2
            v1 = u398[a1]

            if v1 == nil then
                if u370.RESERVED[a2.Name] then
                    return false
                end

                v2 = false

                if u394[a1].ctx == "car" then
                    v2 = u370.RESERVED_CAR[a2.Name]
                end

                return not v2
            end

            if v1[1] ~= a2 and v1[2] ~= a2 then
                if u370.RESERVED[a2.Name] then
                    return false
                end

                v2 = false

                if u394[a1].ctx == "car" then
                    v2 = u370.RESERVED_CAR[a2.Name]
                end

                return not v2
            end

            return true
        end
    end

    return false
end

local function clash(a1, a2) -- Line: 168; upvalues: u394 (val)
    local v1
    local ctx = u394[a1].ctx
    local ctx_2 = u394[a2].ctx

    if ctx ~= "foot" then
        v1 = false

        if ctx == "car" then
            v1 = ctx_2 == "foot"
        end
    else
        v1 = true

        if ctx_2 ~= "car" then
            v1 = false

            if ctx == "car" then
                v1 = ctx_2 == "foot"
            end
        end
    end

    return not v1
end

function u370.bind(a1, a2, a3) -- Line: 174; upvalues: u414 (val), allowed (val), u394 (val), u164 (val)
    local v1, v2
    local v3 = u414[a1]

    if not v3 then
        return nil
    end

    if a2 ~= 1 and a2 ~= 2 then
        return nil
    end

    local label = nil

    if not a3 then
        v2, v1 = a3, a2
    else
        local ctx, ctx_2, v4, v5

        if not allowed(a1, a3) then
            return nil, "reserved"
        end

        local v6 = nil
        local v7 = nil
        v4, v1, v2 = a1, a2, a3

        for i, j in u414, v6, v7 do
            for k = 1, 2 do
                if j[k] == v2 then
                    if i ~= v4 or k ~= v1 then
                        if i == v4 then
                            j[k] = nil

                            if i ~= v4 then
                                label = u394[i].label
                            end
                        else
                            ctx = u394[i].ctx
                            ctx_2 = u394[v4].ctx

                            if ctx ~= "foot" then
                                v5 = false

                                if ctx == "car" then
                                    v5 = ctx_2 == "foot"
                                end
                            else
                                v5 = true

                                if ctx_2 ~= "car" then
                                    v5 = false

                                    if ctx == "car" then
                                        v5 = ctx_2 == "foot"
                                    end
                                end
                            end

                            if not v5 then
                                j[k] = nil

                                if i ~= v4 then
                                    label = u394[i].label
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    v3[v1] = v2

    for n, m in u164 do
        task.spawn(m, "keys")
    end

    return label
end

function u370.resetKeys() -- Line: 193; upvalues: u398 (val), u414 (val), u164 (val)
    local v1

    for i, j in u398 do
        v1 = {j[1], j[2]}
        u414[i] = v1
    end

    for k, n in u164 do
        task.spawn(n, "keys")
    end
end

function u370.padButton(a1) -- Line: 198; upvalues: u332 (val)
    return u332[a1]
end

function u370.padDefault(a1) -- Line: 199; upvalues: u312 (val)
    return u312[a1]
end

function u370.padBind(a1, a2) -- Line: 201; upvalues: u394 (val), u370 (val), u332 (val), u164 (val)
    local v1 = u394[a1]

    if v1 and v1.pad and a2 then
        if not u370.PAD_BUTTONS[v1.padctx][a2.Name] then
            return nil, "fixed"
        end

        local label = nil

        for i, j in u332 do
            if i ~= a1 and j == a2 and u394[i].padctx == v1.padctx then
                u332[i] = u332[a1]
                label = u394[i].label
            end
        end

        u332[a1] = a2

        for k, n in u164 do
            task.spawn(n, "pad")
        end

        return label
    end

    return nil, "fixed"
end

function u370.resetPad() -- Line: 216; upvalues: u312 (val), u332 (val), u164 (val)
    for i, j in u312 do
        u332[i] = j
    end

    for k, n in u164 do
        task.spawn(n, "pad")
    end
end

function u370.padLogical(a1, a2) -- Line: 222; upvalues: u332 (val), u394 (val), u312 (val)
    local v1 = false

    for i, j in u332 do
        if u394[i].padctx == a2 then
            if j == a1 then
                return u312[i]
            end

            if u312[i] == a1 then
                v1 = true
            end
        end
    end

    if v1 then
        return nil
    end

    return a1
end

function u370.resetTab(a1) -- Line: 233; upvalues: u370 (val)
    for i, j in u370.ITEMS do
        if j.tab == a1 then
            u370.set(j.id, j.default)
        end
    end

    if a1 == "Controls" then
        u370.resetKeys()
        u370.resetPad()
    end
end

function u370.remap(a1, ...) -- Line: 240; upvalues: u414 (val), u398 (val)
    local KeyCode = a1.KeyCode

    if a1.UserInputType == Enum.UserInputType.Keyboard then
        local Name = KeyCode.Name
        local v1 = true

        if Name:sub(1, 6) ~= "Button" then
            v1 = Name:sub(1, 4) == "DPad"
        end

        if not v1 then
            local v2, v3
            v1 = select("#", ...)

            for i = 1, v1 do
                v2 = select(i, ...)
                v3 = u414[v2]

                if v3 then
                    if KeyCode ~= v3[1] and KeyCode ~= v3[2] then
                        continue
                    end

                    return u398[v2][1]
                end
            end

            for j = 1, v1 do
                v2 = u398[select(j, ...)]

                if v2 then
                    if KeyCode ~= v2[1] and KeyCode ~= v2[2] then
                        continue
                    end

                    return Enum.KeyCode.Unknown
                end
            end

            return KeyCode
        end
    end

    return KeyCode
end

local u200 = nil

function u370.wrap(a1, ...) -- Line: 256; upvalues: u370 (val), u200 (ref), ReplicatedStorage (val)
    if a1.UserInputType == Enum.UserInputType.Keyboard then
        local Name = a1.KeyCode.Name
        local v1 = true

        if Name:sub(1, 6) ~= "Button" then
            v1 = Name:sub(1, 4) == "DPad"
        end

        if not v1 then
            return {
                KeyCode = u370.remap(a1, ...),
                UserInputType = a1.UserInputType,
                UserInputState = a1.UserInputState,
            }
        end
    end

    if u200 == nil then
        local success, err = pcall(function() -- Line: 261; upvalues: ReplicatedStorage (upval)
            return require(ReplicatedStorage:WaitForChild("RR_Pad"))
        end)
        u200 = success and err or false
    end

    return u200 and u200.wrap(a1) or a1
end

local u203 = {}

local function cleanHUD(a1) -- Line: 271
    local v1, v2, v3
    local v4 = {}

    if type(a1) ~= "table" then
        return v4
    end

    local function integer(a1, a2, a3) -- Line: 274
        local v1 = false

        if type(a1) == "number" then
            v1 = false

            if a2 <= a1 then
                v1 = false

                if a1 <= a3 then
                    v1 = a1 % 1 == 0
                end
            end
        end

        return v1
    end

    local v5 = {"Jump", "Crouch", "Aim", "Fire"}
    local v6 = nil
    local v7 = nil

    for i, j in v5, v6, v7 do
        v2 = a1[j]

        if type(v2) == "table" then
            v1 = v2[1]
            v3 = false

            if type(v1) == "number" then
                v3 = false

                if v1 >= 0 then
                    v3 = false

                    if v1 <= 10000 then
                        v3 = v1 % 1 == 0
                    end
                end
            end

            if v3 then
                v1 = v2[2]
                v3 = false

                if type(v1) == "number" then
                    v3 = false

                    if v1 >= 0 then
                        v3 = false

                        if v1 <= 10000 then
                            v3 = v1 % 1 == 0
                        end
                    end
                end

                if v3 then
                    v1 = v2[3]
                    v3 = false

                    if type(v1) == "number" then
                        v3 = false

                        if v1 >= 80 then
                            v3 = false

                            if v1 <= 140 then
                                v3 = v1 % 1 == 0
                            end
                        end
                    end

                    if v3 then
                        v1 = v2[4]
                        v3 = false

                        if type(v1) == "number" then
                            v3 = false

                            if v1 >= 30 then
                                v3 = false

                                if v1 <= 100 then
                                    v3 = v1 % 1 == 0
                                end
                            end
                        end

                        if v3 then
                            v3 = {v2[1], v2[2], v2[3], v2[4]}
                            v4[j] = v3
                        end
                    end
                end
            end
        end
    end

    return v4
end

function u370.getHUD() -- Line: 286; upvalues: cleanHUD (val), u203 (ref)
    return (cleanHUD(u203))
end

function u370.setHUD(a1) -- Line: 287; upvalues: u203 (ref), cleanHUD (val), u164 (val)
    u203 = cleanHUD(a1)

    for i, j in u164 do
        task.spawn(j, "hud")
    end
end

function u370.export()
    -- Line: 291
    -- upvalues: u203 (ref), cleanHUD (val), u332 (val), u312 (val), u410 (val), u382 (val), u414 (val), u398 (val)
    local k, v1, v2
    local v3 = {v = {}, k = {}, p = {}}

    if next(u203) then
        v3.h = cleanHUD(u203)
    end

    for i, j in u332 do
        if j ~= u312[i] then
            v3.p[i] = j.Name
        end
    end

    for k2, n in u410 do
        if n ~= u382[k2].default then
            v3.v[k2] = n
        end
    end

    local v4 = nil
    local v5 = nil

    for m, i5 in u414, v4, v5 do
        v1 = u398[m]

        if i5[1] ~= v1[1] or i5[2] ~= v1[2] then
            k = v3.k
            v2 = {i5[1] and i5[1].Name or "", i5[2] and i5[2].Name or ""}
            k[m] = v2
        end
    end

    return v3
end

function u370.clean(a1)
    -- Line: 303
    -- upvalues: cleanHUD (val), u312 (val), u394 (val), u370 (val), u382 (val), allowed (val)
    local v1, v2, v3, v4, v5, v6
    local v7 = {v = {}, k = {}, p = {}}

    if type(a1) ~= "table" then
        return v7
    end

    local v8 = cleanHUD(a1.h)

    if next(v8) then
        v7.h = v8
    end

    if type(a1.p) ~= "table" then
        v1 = a1
    else
        local err, success, v9
        local v10 = {}
        v3 = true

        for i, j in u312 do
            v10[i] = j
        end

        local v11 = nil
        local v12 = nil
        v1 = a1

        for k2, n in a1.p, v11, v12 do
            v8 = false

            if type(k2) == "string" then
                v8 = u394[k2]
            end

            if type(n) ~= "string" then
                v9 = nil
            elseif n ~= "" then
                success, err = pcall(function() -- Line: 88; upvalues: n (val)
                    return Enum.KeyCode[n]
                end)
                v9 = success and err or nil
            else
                v9 = nil
            end

            if not v8
                or not v8.pad
                or not v9
                or not u370.PAD_BUTTONS[v8.padctx][v9.Name] then
                v3 = false
            else
                v10[k2] = v9
            end
        end

        v4 = {}
        v12 = nil
        v5 = nil

        for m, i5 in v10, v12, v5 do
            v2 = u394[m].padctx .. i5.Name

            if v4[v2] then
                v3 = false
            end

            v4[v2] = true
        end

        if v3 then
            for i6, i7 in v10 do
                if i7 ~= u312[i6] then
                    v7.p[i6] = i7.Name
                end
            end
        end
    end

    if type(v1.v) == "table" then
        v3 = nil
        v4 = nil

        for i8, i9 in v1.v, v3, v4 do
            v5 = false

            if type(i8) == "string" then
                v5 = u382[i8]
            end

            if v5 then
                v6 = if v5.kind == "toggle" then
                    if type(i9) == "boolean" then i9 else nil
                else
                    if type(i9) ~= "number" then
                        nil
                    else
                        if i9 == i9 then
                            math.clamp(math.floor(i9 * 100 + 0.5) / 100, v5.min, v5.max)
                        else
                            nil

                if v6 ~= nil then
                    v7.v[i8] = v6
                end
            end
        end
    end

    if type(v1.k) == "table" then
        local err_2, err_3, k_3, success_2, success_3
        v3 = nil
        v4 = nil

        for i10, i11 in v1.k, v3, v4 do
            if type(i10) == "string"
                and u394[i10]
                and u394[i10].keys
                and type(i11) == "table" then
                local u255 = i11[1]

                if type(u255) ~= "string" then
                    v5 = nil
                elseif u255 ~= "" then
                    success_2, err_2 = pcall(function() -- Line: 88; upvalues: u255 (val)
                        return Enum.KeyCode[u255]
                    end)
                    v5 = success_2 and err_2 or nil
                else
                    v5 = nil
                end

                local u269 = i11[2]

                if type(u269) ~= "string" then
                    v6 = nil
                elseif u269 ~= "" then
                    success_3, err_3 = pcall(function() -- Line: 88; upvalues: u269 (val)
                        return Enum.KeyCode[u269]
                    end)
                    v6 = success_3 and err_3 or nil
                else
                    v6 = nil
                end

                if v5 and not allowed(i10, v5) then
                    v5 = nil
                end

                if v6 and not allowed(i10, v6) then
                    v6 = nil
                end

                k_3 = v7.k
                v2 = {v5 and v5.Name or "", v6 and v6.Name or ""}
                k_3[i10] = v2
            end
        end
    end

    return v7
end

function u370.import(a1)
    -- Line: 348
    -- upvalues: u370 (val), u203 (ref), u410 (val), u398 (val), u414 (val), u312 (val), u332 (val), u164 (val)
    local default, err, err_2, err_3, id, success, success_2, success_3, v1, v2, v3, v4
    local v5 = u370.clean(a1)
    u203 = v5.h or {}
    local v6 = nil
    local v7 = nil

    for i, j in u370.ITEMS, v6, v7 do
        id = j.id
        default = if v5.v[j.id] == nil then j.default else v5.v[j.id]
        u410[id] = default
    end

    v6 = nil
    v7 = nil

    for k, n in u398, v6, v7 do
        v2 = v5.k[k]

        if not v2 then
            v3 = {n[1], n[2]}
        else
            v3 = {}
            local u96 = v2[1]

            if type(u96) ~= "string" then
                v4 = nil
            elseif u96 ~= "" then
                success_2, err_2 = pcall(function() -- Line: 88; upvalues: u96 (val)
                    return Enum.KeyCode[u96]
                end)
                v4 = success_2 and err_2 or nil
            else
                v4 = nil
            end

            local u110 = v2[2]

            if type(u110) ~= "string" then
                v1 = nil
            elseif u110 ~= "" then
                success_3, err_3 = pcall(function() -- Line: 88; upvalues: u110 (val)
                    return Enum.KeyCode[u110]
                end)
                v1 = success_3 and err_3 or nil
            else
                v1 = nil
            end

            v3[1] = v4
            v3[2] = v1

            if not v3 then
                v3 = {n[1], n[2]}
            end
        end

        u414[k] = v3
    end

    v6 = nil
    v7 = nil

    for m, i5 in u312, v6, v7 do
        local u57 = v5.p[m]

        if type(u57) ~= "string" then
            v3 = nil
        elseif u57 ~= "" then
            success, err = pcall(function() -- Line: 88; upvalues: u57 (val)
                return Enum.KeyCode[u57]
            end)
            v3 = success and err or nil
        else
            v3 = nil
        end

        u332[m] = v3 or i5
    end

    for i6, i7 in u164 do
        task.spawn(i7, "all")
    end
end

return u370