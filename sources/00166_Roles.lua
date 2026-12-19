-- Instance: ReplicatedStorage.RobRushCharacter.Roles
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RobRushCharacter.Roles
-- Decompile time: 0.42 ms

local u0 = {
    CIVILIAN = "Civilian",
    CRIMINAL = "Criminal",
    POLICE = "Police",
    MASK_TIME = 3,
    SURRENDER_COOLDOWN = 10,
    ORDER_COOLDOWN = 2.5,
    ORDER_RANGE = 43,
    ORDER_TIME = 6,
    ARREST_HOLD = 2.5,
    RELEASE_HOLD = 3.5,
    RELEASE_WINDOW = 180,
    FORCE_ARREST_HOLD = 7,
    DETAIN_TIME = 60,
    ROLE_CHANGE_COOLDOWN = 5,
    TEXT = {
        mask = "Become a Criminal",
        masking = "Equipping...",
        surrenderNotice = "Don't make any sudden movements, and the Police will be able to handcuff you!",
        cooldown = "Action unavailable, please wait",
        mustCriminal = "You must become a Criminal",
        mustCivilian = "You must be a Civilian",
        mustCop = "Available on Police duty, speak with the officer",
        arrestTitle = "ARREST",
        arrestDesc = "You have been arrested by a Police Officer. Bag contents have been confiscated.",
        releaseIn = "Can be released within:",
        surrender = "SURRENDER",
        you_are = {Civilian = "Civilian", Criminal = "Criminal", Police = "Police"},
        tip = {
            Civilian = "You cannot use weapons when you are a Civilian.",
            Police = "You uphold <font color=\"#3EE9FD\">law and order</font>.",
        },
    },
}

function u0.of(a1) -- Line: 43; upvalues: u0 (val)
    return not (typeof(a1) ~= "Instance") and a1:GetAttribute("RRRole") or u0.CIVILIAN
end

function u0.canUseWeapons(a1) -- Line: 46; upvalues: u0 (val)
    return (u0.of(a1)) ~= u0.CIVILIAN
end

local BindableEvent = Instance.new("BindableEvent")
u0.tipped = BindableEvent.Event

function u0.tip(a1) -- Line: 53; upvalues: BindableEvent (val)
    BindableEvent:Fire(a1)
end

return u0