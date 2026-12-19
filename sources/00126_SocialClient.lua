-- Instance: Players.NebulaHub_041.PlayerScripts.SocialClient
-- Class: LocalScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.SocialClient
-- Decompile time: 20.36 ms

local Face_2, v1, v2
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local AvatarEditorService = game:GetService("AvatarEditorService")
local GroupService = game:GetService("GroupService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local u50 = ReplicatedStorage:WaitForChild("RobRushSocial")
local RR_Pad = require(ReplicatedStorage:WaitForChild("RR_Pad"))
local Menus = require((ReplicatedStorage:WaitForChild("RobRushCharacter")):WaitForChild("Menus"))

local function money(a1) -- Line: 29
    local v1 = tostring((math.floor(a1))):reverse():gsub("(%d%d%d)", "%1."):reverse()

    if v1:sub(1, 1) == "." then
        v1 = v1:sub(2)
    end

    return v1 .. "$"
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local RewardPopup = PlayerGui:FindFirstChild("RewardPopup")

while not RewardPopup do
    task.wait(0.25)

    RewardPopup = PlayerGui:FindFirstChild("RewardPopup")
end

RewardPopup.Enabled = false
RewardPopup.DisplayOrder = math.max(RewardPopup.DisplayOrder, 121)
local Panel = RewardPopup:WaitForChild("Panel")

;((((Panel:WaitForChild("Scroll")):WaitForChild("Content")):WaitForChild("Later")):WaitForChild("Face")):WaitForChild("Label")

local function piece(a1) -- Line: 47; upvalues: Panel (val)
    local v1 = Panel:FindFirstChild(a1, true)
    assert(v1, "Missing reward popup element: " .. a1)

    return v1
end

local function configureImage(a1, a2) -- Line: 54; upvalues: Panel (val)
    local v1 = tostring(a2):match("^%d+$") or tostring(a2):match("^rbxassetid://(%d+)$")

    if v1 and v1:find("[1-9]") then
        local u27 = Panel:FindFirstChild(a1, true)

        if u27 and u27:IsA("ImageLabel") then
            local u38 = u27.Parent:FindFirstChild(a1 .. "Fallback")
            ;(u27:GetPropertyChangedSignal("IsLoaded")):Connect(function() -- Line: 60; upvalues: u38 (val), u27 (val)
                if u38 then
                    u38.Visible = not u27.IsLoaded
                end
            end)

            u27.Image = "rbxassetid://" .. v1
            u27.Visible = true

            if u38 then
                u38.Visible = not u27.IsLoaded
            end
        end
    end
end

local Assets = RewardPopup:FindFirstChild("Assets")
local success, err = pcall(function() -- Line: 70; upvalues: Assets (val)
    return Assets and require(Assets)
end)

if success and type(err) == "table" then
    for k, v in pairs(err) do
        configureImage(k, v)
    end
end

local u145 = {"Favourite", "Join", "Like", "Claim", "Later", "Close"}
local u152 = {}

for i, i2 in ipairs(u145) do
    v1 = Panel:FindFirstChild(i2, true)
    assert(v1, "Missing reward popup element: " .. i2)

    Face_2 = v1:WaitForChild("Face")
    v2 = {
        enabled = true,
        hovered = false,
        selected = false,
        pressedInside = false,
        releasing = false,
        generation = 0,
        hit = v1,
        face = Face_2,
        scale = Face_2:WaitForChild("VisualScale"),
        label = Face_2:WaitForChild("Label"),
        base = Face_2.BackgroundColor3,
    }
    u152[i2] = v2
    v1.AutoButtonColor = false
end

local base = u152.Favourite.base
local base_2 = u152.Join.base
local TextColor3 = u152.Favourite.label.TextColor3
local TextColor3_2 = u152.Join.label.TextColor3
local u176 = {}
local Segment1 = Panel:FindFirstChild("Segment1", true)

assert(Segment1, "Missing reward popup element: Segment1")

local Segment2 = Panel:FindFirstChild("Segment2", true)
assert(Segment2, "Missing reward popup element: Segment2")

local Segment3 = Panel:FindFirstChild("Segment3", true)
assert(Segment3, "Missing reward popup element: Segment3")

u176[1] = Segment1
u176[2] = Segment2
u176[3] = Segment3
local BackgroundColor3 = u176[1].BackgroundColor3
local BackgroundColor3_2 = u176[2].BackgroundColor3
local ProgressText = Panel:FindFirstChild("ProgressText", true)

assert(ProgressText, "Missing reward popup element: ProgressText")

local u223 = Panel:FindFirstChild("Amount", true)
assert(u223, "Missing reward popup element: Amount")

local u233 = Panel:FindFirstChild("RewardType", true)
assert(u233, "Missing reward popup element: RewardType")

local Subtitle = Panel:FindFirstChild("Subtitle", true)
assert(Subtitle, "Missing reward popup element: Subtitle")

local u252 = Panel:FindFirstChild("JoinGlyph", true)
assert(u252, "Missing reward popup element: JoinGlyph")

local ClaimGlyph = Panel:FindFirstChild("ClaimGlyph", true)
assert(ClaimGlyph, "Missing reward popup element: ClaimGlyph")

local u272 = UDim2.new(0.04, 0, 0.08, 0)
local u278 = UDim2.new(0.92, 0, 0.84, 0)
local Position = u152.Join.label.Position
local Size = u152.Join.label.Size
local Position_2 = u152.Claim.label.Position
local Size_2 = u152.Claim.label.Size

local function animate(a1, a2, a3, a4) -- Line: 103; upvalues: GuiService (val), TweenService (val)
    if a1.scaleTween then
        a1.scaleTween:Cancel()
        a1.colorTween:Cancel()
    end

    if not GuiService.ReducedMotionEnabled and a4 ~= 0 then
        local v1 = TweenInfo.new(a4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        a1.scaleTween = TweenService:Create(
            a1.scale,
            v1,
            {Scale = a2}
        )
        a1.colorTween = TweenService:Create(
            a1.face,
            v1,
            {BackgroundColor3 = a3}
        )

        a1.scaleTween:Play()
        a1.colorTween:Play()

        return
    end

    a1.scale.Scale = if not GuiService.ReducedMotionEnabled then a2 else 1
    a1.face.BackgroundColor3 = a3
end

local function rest(a1) -- Line: 119; upvalues: RewardPopup (ref), animate (val)
    local enabled = a1.enabled and RewardPopup.Enabled

    if enabled and a1.held and a1.pressedInside then
        animate(a1, 0.96, a1.base:Lerp(Color3.new(0, 0, 0), 0.08), 0.065)
        return
    end

    if not enabled then
        animate(a1, 1, a1.base, 0.11)
        return
    end

    if not a1.hovered and not a1.selected then
        animate(a1, 1, a1.base, 0.11)
        return
    end

    animate(a1, 1.05, a1.base:Lerp(Color3.new(1, 1, 1), 0.1), 0.11)
end

local function setState(a1, a2, a3)
    -- Line: 129
    -- upvalues: TextColor3 (val), TextColor3_2 (val), base (val), base_2 (val), rest (val)
    local enabled = a1.enabled
    a1.enabled = a2

    pcall(function() -- Line: 132; upvalues: a1 (val), a2 (val)
        a1.hit.Interactable = a2
    end)

    a1.hit.Active = a2
    a1.hit.Selectable = a2
    a1.label.Text = a3
    local v1 = a2 and TextColor3 or TextColor3_2
    a1.label.TextColor3 = v1
    a1.base = a2 and base or base_2

    if not a2 then
        a1.hovered = false
        a1.held = nil
        a1.pressedInside = false
    end

    if not a1.releasing then
        if enabled ~= a2 or a1.face.BackgroundColor3 ~= a1.base then
            rest(a1)
        end
    end
end

local function nextSelection() -- Line: 145; upvalues: u145 (val), u152 (val)
    for i, v in ipairs(u145) do
        if u152[v].enabled then
            return u152[v].hit
        end
    end
end

local u299 = nil
local u300 = false
local u301 = false
local u302 = "none"
local u303 = false
local u304 = false
local u305 = false
local u306 = false
local u307 = 0
local u308 = ""

local function refresh()
    -- Line: 162
    -- upvalues: money (val), u299 (ref), u223 (val), u233 (val), u308 (ref), u305 (ref), Subtitle (val), u302 (ref)
    -- upvalues: u300 (ref), u301 (ref), ProgressText (val), u176 (val), BackgroundColor3 (val)
    -- upvalues: BackgroundColor3_2 (val), GuiService (val), setState (val), u152 (val), u307 (ref), u306 (ref)
    -- upvalues: u252 (val), Position (val), u272 (val), Size (val), u278 (val), ClaimGlyph (val), Position_2 (val)
    -- upvalues: Size_2 (val), RewardPopup (ref), Panel (val), u145 (val)
    local v1
    local v2 = money(u299 and u299.reward or 10000)
    u223.Text = v2
    u233.Text = not (u308 == "") and u308
        or (if not u305 then "One-time reward" else "Thank you! The cash is yours.")
    Subtitle.Text = u299 and u299.groupName and u299.groupName or "Our Roblox group"
    local v3 = u302 == "done"
    local v4 = type(u302) == "number"
    local v5 = (if not u300 then 0 else 1) + (if not u301 then 0 else 1)
    local v6 = v5 + (if not v3 then 0 else 1)
    ProgressText.Text = if not u305 then ("%d of 3 complete"):format(v6) else "Claimed"

    for i, v in ipairs(u176) do
        v1 = if u305 then
            BackgroundColor3 or BackgroundColor3_2
        else
            i <= v6 and BackgroundColor3 or BackgroundColor3_2
        v.BackgroundColor3 = v1
    end

    local SelectedObject = GuiService.SelectedObject
    setState(u152.Favourite, not u300 and not u305, if not u300 then "Favourite" else "✓ Saved")
    setState(u152.Join, not u301 and not u305, if not u301 then "Join" else "Joined")

    local v7 = setState
    local Like = u152.Like
    local v8 = false

    if u302 == "none" then
        v8 = not u305
    end

    v7(Like, v8, if v3 then "✓ Liked" else v4 and "Wait " .. math.max(1, (math.ceil(u302 - (os.clock())))) or "I liked it")

    v4 = false

    if v6 == 3 then
        v4 = not u305

        if v4 then
            v7 = os.clock()
            v4 = u307 <= v7
        end
    end

    setState(u152.Claim, v4, if not u305 then if not u306 then "Claim " .. v2 else "Try again" else "✓ Claimed")

    u252.Visible = u301
    local label = u152.Join.label
    local label_2 = u152.Join.label
    label.Position = u301 and Position or u272
    label_2.Size = u301 and Size or u278
    v4 = false

    if v6 < 3 then
        v4 = not u305
    end

    ClaimGlyph.Visible = v4
    local label_3 = u152.Claim.label
    local label_4 = u152.Claim.label
    label_3.Position = v4 and Position_2 or u272
    label_4.Size = v4 and Size_2 or u278
    local v9 = if not u305 then "Dismiss" else "Close"
    u152.Later.label.Text = v9

    if RewardPopup.Enabled
        and SelectedObject
        and SelectedObject:IsDescendantOf(Panel)
        and not SelectedObject.Selectable then
        local hit

        for i2, i3 in ipairs(u145) do
            if u152[i3].enabled then
                hit = u152[i3].hit
                GuiService.SelectedObject = hit

                return
            end
        end

        v7.SelectedObject = nil
    end
end

local function setOpen(a1)
    -- Line: 191
    -- upvalues: u303 (ref), LocalPlayer (val), u308 (ref), refresh (val), RewardPopup (ref), Menus (val)
    if a1 == u303 then
        return false
    end

    if not a1 then
        u303 = a1

        if a1 then
            u308 = ""
            refresh()
        end

        RewardPopup.Enabled = a1
        Menus.set("social", a1)

        return a1 and RewardPopup.Enabled
    end

    if LocalPlayer:GetAttribute("RRMenuOpen") ~= true and LocalPlayer:GetAttribute("RRCityMapOpen") ~= true then
        u303 = a1

        if a1 then
            u308 = ""
            refresh()
        end

        RewardPopup.Enabled = a1
        Menus.set("social", a1)

        return a1 and RewardPopup.Enabled
    end

    return false
end

local u314 = false

local function onFavourite()
    -- Line: 206
    -- upvalues: u300 (ref), u314 (ref), u308 (ref), AvatarEditorService (val), refresh (val)
    if not u300 and not u314 then
        u314 = true
        u308 = ""

        if not pcall(function() -- Line: 210; upvalues: AvatarEditorService (upval)
            AvatarEditorService:PromptSetFavorite(134478737307892, Enum.AvatarItemType.Asset, true)
        end) then
            u314 = false
            u308 = "Add the game to your favourites on its page"
        end

        refresh()
    end
end

AvatarEditorService.PromptSetFavoriteCompleted:Connect(function(a1)
    -- Line: 217
    -- upvalues: u314 (ref), u308 (ref), refresh (val), u300 (ref), u50 (val)
    if not u314 then
        return
    end

    u314 = false

    if a1 == Enum.AvatarPromptResult.PermissionDenied then
        u308 = "The game was not added to your favourites"
        refresh()

        return
    end

    u300 = true
    u50:FireServer("favourite", true)
    refresh()
end)

local u323 = false

local function askGroup() -- Line: 231; upvalues: u299 (ref), u50 (val)
    task.spawn(function() -- Line: 232; upvalues: u299 (upval), u50 (upval)
        local v1, v2

        for i = 1, 3 do
            v1 = u299
            u50:FireServer("check")

            v2 = os.clock()

            while u299 == v1 do
                if not (os.clock() - v2 < 3) then
                    break
                end

                task.wait(0.2)
            end

            if u299 ~= v1 then
                return
            end
        end
    end)
end

local function onJoin()
    -- Line: 242
    -- upvalues: u301 (ref), u323 (ref), u308 (ref), refresh (val), GroupService (val), u299 (ref), u50 (val)
    if not u301 and not u323 then
        u323 = true
        u308 = ""

        refresh()

        task.spawn(function()
            -- Line: 247
            -- upvalues: GroupService (upval), u299 (upval), u323 (upval), u308 (upval), refresh (upval), u50 (upval)
            local success = pcall(function() -- Line: 248; upvalues: GroupService (upval), u299 (upval)
                return GroupService:PromptJoinAsync(u299 and u299.group or 0)
            end)
            u323 = false

            if not success then
                u308 = "Join the group on its page, then press Join"
                refresh()
            end

            task.wait(1)

            task.spawn(function() -- Line: 232; upvalues: u299 (upval), u50 (upval)
                local v1, v2

                for i = 1, 3 do
                    v1 = u299
                    u50:FireServer("check")

                    v2 = os.clock()

                    while u299 == v1 do
                        if not (os.clock() - v2 < 3) then
                            break
                        end

                        task.wait(0.2)
                    end

                    if u299 ~= v1 then
                        return
                    end
                end
            end)
        end)
    end
end

local function onLike() -- Line: 258; upvalues: u302 (ref), refresh (val)
    if u302 ~= "none" then
        return
    end

    u302 = os.clock() + 5
    refresh()

    task.spawn(function() -- Line: 262; upvalues: u302 (upval), refresh (upval)
        while true do
            if type(u302) ~= "number" or not (os.clock() < u302) then
                break
            end

            task.wait(0.25)
            refresh()
        end

        if type(u302) == "number" then
            u302 = "done"
        end

        refresh()
    end)
end

local function activate(a1)
    -- Line: 271
    -- upvalues: u303 (ref), RewardPopup (ref), Menus (val), u300 (ref), u314 (ref), u308 (ref)
    -- upvalues: AvatarEditorService (val), refresh (val), u301 (ref), u323 (ref), GroupService (val), u299 (ref)
    -- upvalues: u50 (val), u302 (ref)
    if a1 ~= "Close" and a1 ~= "Later" then
        if a1 == "Favourite" then
            if u300 or u314 then
                return
            end

            u314 = true
            u308 = ""

            if not pcall(function() -- Line: 210; upvalues: AvatarEditorService (upval)
                AvatarEditorService:PromptSetFavorite(134478737307892, Enum.AvatarItemType.Asset, true)
            end) then
                u314 = false
                u308 = "Add the game to your favourites on its page"
            end

            refresh()

            return
        end

        if a1 == "Join" then
            if u301 or u323 then
                return
            end

            u323 = true
            u308 = ""

            refresh()

            task.spawn(function()
                -- Line: 247
                -- upvalues: GroupService (upval), u299 (upval), u323 (upval), u308 (upval), refresh (upval)
                -- upvalues: u50 (upval)
                local success = pcall(function() -- Line: 248; upvalues: GroupService (upval), u299 (upval)
                    return GroupService:PromptJoinAsync(u299 and u299.group or 0)
                end)
                u323 = false

                if not success then
                    u308 = "Join the group on its page, then press Join"
                    refresh()
                end

                task.wait(1)

                task.spawn(function() -- Line: 232; upvalues: u299 (upval), u50 (upval)
                    local v1, v2

                    for i = 1, 3 do
                        v1 = u299
                        u50:FireServer("check")

                        v2 = os.clock()

                        while u299 == v1 do
                            if not (os.clock() - v2 < 3) then
                                break
                            end

                            task.wait(0.2)
                        end

                        if u299 ~= v1 then
                            return
                        end
                    end
                end)
            end)

            return
        end

        if a1 ~= "Like" then
            if a1 == "Claim" then
                u50:FireServer("claim")
            end

            return
        end

        if u302 ~= "none" then
            return
        end

        u302 = os.clock() + 5
        refresh()

        task.spawn(function() -- Line: 262; upvalues: u302 (upval), refresh (upval)
            while true do
                if type(u302) ~= "number" or not (os.clock() < u302) then
                    break
                end

                task.wait(0.25)
                refresh()
            end

            if type(u302) == "number" then
                u302 = "done"
            end

            refresh()
        end)

        return
    end

    if u303 == false then
        return
    end

    u303 = false
    RewardPopup.Enabled = false

    Menus.set("social", false)
end

local function release(a1, a2)
    -- Line: 281
    -- upvalues: RewardPopup (ref), activate (val), rest (val), GuiService (val), animate (val)
    if RewardPopup.Enabled and a1.enabled and not a1.releasing then
        a1.held = nil
        a1.pressedInside = false
        a1.releasing = true
        a1.generation = a1.generation + 1
        local generation = a1.generation

        local function finish()
            -- Line: 287
            -- upvalues: generation (val), a1 (val), RewardPopup (upval), activate (upval), a2 (val), rest (upval)
            if generation == a1.generation and RewardPopup.Enabled then
                a1.releasing = false
                activate(a2)

                if RewardPopup.Enabled then
                    rest(a1)
                end
            end
        end

        if not GuiService.ReducedMotionEnabled then
            animate(a1, 1.08, a1.base:Lerp(Color3.new(1, 1, 1), 0.1), 0.08)

            task.delay(
                0.08,
                function()
                    -- Line: 298
                    -- upvalues: generation (val), a1 (val), RewardPopup (upval), rest (upval), finish (val)
                    if generation == a1.generation and RewardPopup.Enabled then
                        rest(a1)
                        task.delay(0.11, finish)
                    end
                end
            )

            return
        end

        if generation == a1.generation then
            if not RewardPopup.Enabled then
                return
            end

            a1.releasing = false
            activate(a2)

            if RewardPopup.Enabled then
                rest(a1)
            end
        end
    end
end

local function startPress(a1, a2) -- Line: 304; upvalues: RewardPopup (ref), rest (val)
    if RewardPopup.Enabled and a1.enabled and not a1.held and not a1.releasing then
        a1.held = a2
        a1.pressedInside = true

        if a2.UserInputType == Enum.UserInputType.Touch then
            a1.hovered = false
        end

        rest(a1)
    end
end

for i3, j in ipairs(u145) do
    local u444 = u152[j]
    u444.hit.MouseEnter:Connect(function() -- Line: 312; upvalues: u444 (val), rest (val)
        if not u444.enabled then
            return
        end

        u444.hovered = true

        if u444.held then
            u444.pressedInside = true
        end

        if not u444.releasing then
            rest(u444)
        end
    end)

    u444.hit.MouseLeave:Connect(function() -- Line: 318; upvalues: u444 (val), rest (val)
        u444.hovered = false

        if u444.held and u444.held.UserInputType == Enum.UserInputType.MouseButton1 then
            u444.pressedInside = false
        end

        if not u444.releasing then
            rest(u444)
        end
    end)

    u444.hit.SelectionGained:Connect(function() -- Line: 323; upvalues: u444 (val), rest (val)
        u444.selected = true

        if not u444.releasing then
            rest(u444)
        end
    end)

    u444.hit.SelectionLost:Connect(function() -- Line: 327; upvalues: u444 (val), rest (val)
        u444.selected = false

        if u444.held and u444.held.KeyCode == Enum.KeyCode.ButtonA then
            u444.held = nil
        end

        if not u444.releasing then
            rest(u444)
        end
    end)

    u444.hit.InputBegan:Connect(function(a1) -- Line: 332; upvalues: u444 (val), RewardPopup (ref), rest (val)
        if a1.UserInputType ~= Enum.UserInputType.MouseButton1
            and a1.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local v1 = u444

        if RewardPopup.Enabled and v1.enabled and not v1.held then
            if v1.releasing then
                return
            end

            v1.held = a1
            v1.pressedInside = true

            if a1.UserInputType == Enum.UserInputType.Touch then
                v1.hovered = false
            end

            rest(v1)
        end
    end)

    u444.hit.Activated:Connect(function() -- Line: 338; upvalues: release (val), u444 (val), j (val)
        release(u444, j)
    end)
end

UserInputService.InputBegan:Connect(function(a1)
    -- Line: 340
    -- upvalues: u303 (ref), UserInputService (val), RewardPopup (ref), Menus (val), u152 (val), GuiService (val)
    -- upvalues: rest (val)
    if u303 and not UserInputService:GetFocusedTextBox() then
        if a1.KeyCode ~= Enum.KeyCode.Escape
            and a1.KeyCode ~= Enum.KeyCode.ButtonB then
            if a1.KeyCode ~= Enum.KeyCode.ButtonA then
                return
            end

            local v1 = a1

            for k, v in pairs(u152) do
                if v.hit == GuiService.SelectedObject
                    and RewardPopup.Enabled
                    and v.enabled
                    and not v.held
                    and not v.releasing then
                    v.held = v1
                    v.pressedInside = true

                    if v1.UserInputType == Enum.UserInputType.Touch then
                        v.hovered = false
                    end

                    rest(v)
                end
            end

            return
        end

        if u303 == false then
            return
        end

        u303 = false
        RewardPopup.Enabled = false

        Menus.set("social", false)
    end
end)

UserInputService.InputChanged:Connect(function(a1) -- Line: 348; upvalues: RewardPopup (ref), u152 (val), rest (val)
    if a1.UserInputType == Enum.UserInputType.Touch and RewardPopup.Enabled then
        local AbsolutePosition, AbsoluteSize, Position, v1
        local v2 = a1

        for k, v in pairs(u152) do
            if v.held == v2 then
                Position = v2.Position
                AbsolutePosition = v.hit.AbsolutePosition
                AbsoluteSize = v.hit.AbsoluteSize
                v1 = false

                if AbsolutePosition.X <= Position.X then
                    v1 = false

                    if Position.X <= AbsolutePosition.X + AbsoluteSize.X then
                        v1 = false

                        if AbsolutePosition.Y <= Position.Y then
                            v1 = Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                        end
                    end
                end

                if v1 ~= v.pressedInside then
                    v.pressedInside = v1
                    rest(v)
                end
            end
        end
    end
end)

UserInputService.InputEnded:Connect(function(a1) -- Line: 361; upvalues: u152 (val), rest (val)
    for k, v in pairs(u152) do
        if v.held == a1 then
            v.held = nil
            v.pressedInside = false

            if not v.releasing then
                rest(v)
            end
        end
    end
end)

local function resetMotion() -- Line: 369; upvalues: u152 (val), RewardPopup (ref), GuiService (val), animate (val)
    local Enabled

    for k, v in pairs(u152) do
        v.generation = v.generation + 1
        v.held = nil
        v.pressedInside = false
        v.hovered = false
        v.releasing = false
        Enabled = RewardPopup.Enabled and GuiService.SelectedObject == v.hit
        v.selected = Enabled

        animate(v, 1, v.base, 0)
    end
end

UserInputService.WindowFocusReleased:Connect(resetMotion)

;(RewardPopup:GetPropertyChangedSignal("Enabled")):Connect(function()
    -- Line: 378
    -- upvalues: resetMotion (val), RewardPopup (ref), GuiService (val), Panel (val), RR_Pad (val), u145 (val)
    -- upvalues: u152 (val)
    resetMotion()

    if not RewardPopup.Enabled then
        local SelectedObject = GuiService.SelectedObject

        if SelectedObject and SelectedObject:IsDescendantOf(Panel) then
            GuiService.SelectedObject = nil
            return
        end

        return
    end

    if RR_Pad.active() then
        local hit, v1

        for i, v in ipairs(u145) do
            if u152[v].enabled then
                hit = u152[v].hit
                GuiService.SelectedObject = hit

                return
            end
        end

        v1.SelectedObject = nil
    end
end)

refresh()

local u390 = HttpService:GenerateGUID(false)
local u391 = nil
local u392 = 0
local u393 = nil
local u394 = false
local u395 = false
local u396 = true

UserInputService.WindowFocused:Connect(function() -- Line: 394; upvalues: u396 (ref)
    u396 = true
end)

UserInputService.WindowFocusReleased:Connect(function() -- Line: 395; upvalues: u396 (ref), u393 (ref)
    u396 = false
    u393 = nil
end)

local u407 = {
    joining_public = true,
    joining_tutorial = true,
    travel_retry = true,
    preview_retry = true,
    preview_handoff_error = true,
    complete = true,
    public_welcome = true,
}

local function testEnabled() -- Line: 400; upvalues: RunService (val)
    return not RunService:IsStudio() or workspace:GetAttribute("RRSocialTest") == true
end

local function seen() -- Line: 403; upvalues: LocalPlayer (val)
    local Attribute = LocalPlayer:GetAttribute("RRSocialOfferSeen")
    local v1 = true

    if Attribute ~= true then
        v1 = Attribute == 1
    end

    return v1
end

local function presentable()
    -- Line: 407
    -- upvalues: u396 (ref), RunService (val), LocalPlayer (val), u407 (val), GuiService (val), UserInputService (val)
    -- upvalues: PlayerGui (val)
    if u396
        and (not RunService:IsStudio() or workspace:GetAttribute("RRSocialTest") == true)
        and LocalPlayer:GetAttribute("RRDataReady") then
        if not LocalPlayer:GetAttribute("RRHeadingHome")
            and not LocalPlayer:GetAttribute("RRTravelling")
            and not LocalPlayer:GetAttribute("RRTutorialReplaying") then
            if u407[LocalPlayer:GetAttribute("RRTutorialStep")] then
                return false
            end

            local Attribute = LocalPlayer:GetAttribute("RRTutorialPhase")

            if LocalPlayer:GetAttribute("RRTutorialSolo") then
                return false
            end

            if Attribute ~= nil and Attribute ~= "done" and Attribute ~= "legacy" then
                return false
            end

            if not LocalPlayer:GetAttribute("RRMenuOpen")
                and not LocalPlayer:GetAttribute("RRCityMapOpen")
                and not GuiService.MenuIsOpen
                and not UserInputService:GetFocusedTextBox() then
                local RobRushLoading = PlayerGui:FindFirstChild("RobRushLoading")

                if RobRushLoading and RobRushLoading.Enabled then
                    return false
                end

                local Character = LocalPlayer.Character
                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
                local v1 = false

                if Humanoid ~= nil then
                    v1 = false

                    if 0 < Humanoid.Health then
                        v1 = false

                        if Humanoid.SeatPart == nil then
                            v1 = false

                            if Character:GetAttribute("RRState") == nil then
                                v1 = Character:FindFirstChild("HumanoidRootPart") ~= nil
                            end
                        end
                    end
                end

                return v1
            end

            return false
        end

        return false
    end

    return false
end

local function due() -- Line: 422; upvalues: LocalPlayer (val)
    local Attribute = LocalPlayer:GetAttribute("RRSocialOfferDueAt")
    local v1 = false

    if type(Attribute) == "number" then
        v1 = Attribute <= workspace:GetServerTimeNow()
    end

    return v1
end

local function offerDecision(a1)
    -- Line: 428
    -- upvalues: u390 (val), u394 (ref), u304 (ref), u391 (ref), u392 (ref), u395 (ref), u299 (ref), u305 (ref)
    -- upvalues: LocalPlayer (val), presentable (val), setOpen (val), u50 (val)
    if type(a1) == "table" and a1.token == u390 then
        local status = a1.status

        if status ~= "seen" and status ~= "off" then
            if status ~= "grant" and status ~= "wait" then
                return
            end

            if u304 then
                return
            end

            local v1 = u391
            u391 = nil
            local v2 = os.clock()
            u392 = v2 + 6

            if status == "wait" then
                return
            end

            local v3 = v1 and v2 - v1 <= 6
            v2 = true

            if a1.expiresAt ~= nil then
                v2 = false

                if type(a1.expiresAt) == "number" then
                    local expiresAt_2 = a1.expiresAt
                    v2 = workspace:GetServerTimeNow() < expiresAt_2
                end
            end

            if v3 and v2 and u395 and u299 and not u299.claimed and not u305 then
                v1 = LocalPlayer:GetAttribute("RRSocialOfferSeen")
                local v4 = true

                if v1 ~= true then
                    v4 = v1 == 1
                end

                if not v4 and not u394 then
                    local Attribute = LocalPlayer:GetAttribute("RRSocialOfferDueAt")
                    v4 = false

                    if type(Attribute) == "number" then
                        v4 = Attribute <= workspace:GetServerTimeNow()
                    end

                    if v4 and presentable() and setOpen(true) then
                        u304 = true
                        u50:FireServer("offerShown", u390)

                        return
                    end
                end
            end

            u50:FireServer("offerCancel", u390)

            return
        end

        u394 = true
    end
end

u50.OnClientEvent:Connect(function(a1, a2)
    -- Line: 453
    -- upvalues: offerDecision (val), u299 (ref), u300 (ref), u301 (ref), u306 (ref), u307 (ref), u308 (ref), u303 (ref)
    -- upvalues: refresh (val), u305 (ref), RewardPopup (ref), Menus (val), u395 (ref)
    if a1 == "offerDecision" then
        offerDecision(a2)
        return
    end

    if type(a2) ~= "table" then
        if a1 ~= "paid" then
            return
        else
            a2 = {}
        end
    end

    local v1 = u299
    u299 = a2

    if v1 then
        local v2 = u299
        local groupName = u299.groupName or v1.groupName
        v2.groupName = groupName
    end

    if u299.favourite then
        u300 = true
    end

    if u299.inGroup ~= nil then
        u301 = u299.inGroup == true
    end

    u306 = a1 == "retry"

    if u306 then
        local gap_2 = not (type(u299.gap) ~= "number") and u299.gap or 3
        u307 = os.clock() + gap_2
        u308 = "Checked. Press Try again to finish"

        task.delay(
            gap_2 + 0.1,
            function() -- Line: 471; upvalues: u303 (upval), refresh (upval)
                if u303 then
                    refresh()
                end
            end
        )
    end

    if a1 ~= "paid" then
        if u303 then
            refresh()
        end

        if a1 == "offer" then
            u395 = true
        end

        return
    end

    u305 = true
    u308 = ""
    u299.claimed = true

    if u303 then
        refresh()

        task.delay(
            2.5,
            function() -- Line: 479; upvalues: u303 (upval), u305 (upval), RewardPopup (upval), Menus (upval)
                if u303 and u305 then
                    if u303 == false then
                        return
                    end

                    u303 = false
                    RewardPopup.Enabled = false

                    Menus.set("social", false)
                end
            end
        )
    end
end)

task.spawn(function()
    -- Line: 486
    -- upvalues: LocalPlayer (val), RewardPopup (ref), u394 (ref), u304 (ref), u392 (ref), u50 (val), u390 (val)
    -- upvalues: u305 (ref), u299 (ref), RunService (val), u395 (ref), presentable (val), u393 (ref), u391 (ref)
    local Attribute, Attribute_2, v1, v2
    local v3 = 0

    while LocalPlayer.Parent do
        if not RewardPopup.Parent or u394 then
            break
        end

        Attribute = LocalPlayer:GetAttribute("RRSocialOfferSeen")
        v1 = true

        if Attribute ~= true then
            v1 = Attribute == 1
        end

        if v1 then
            break
        end

        v1 = os.clock()

        if not u304 then
            if u305 then
                return
            end

            if u299 and u299.claimed then
                return
            end

            v2 = not RunService:IsStudio() or workspace:GetAttribute("RRSocialTest") == true

            if v2 then
                if not u395 and v3 <= v1 then
                    v3 = v1 + 12
                    u50:FireServer("hello")
                end

                if not u395 or not presentable() then
                    u393 = nil
                else
                    u393 = u393 or v1
                    v2 = v1 - u393

                    if v2 >= 1 then
                        Attribute_2 = LocalPlayer:GetAttribute("RRSocialOfferDueAt")
                        v2 = false

                        if type(Attribute_2) == "number" then
                            v2 = Attribute_2 <= workspace:GetServerTimeNow()
                        end

                        if v2 and u392 <= v1 then
                            v2 = v1 + 6
                            u391 = v1
                            u392 = v2

                            u50:FireServer("offerReady", u390)
                        end
                    end
                end
            end
        elseif u392 <= v1 then
            u392 = v1 + 6
            u50:FireServer("offerShown", u390)
        end

        task.wait(0.5)
    end
end)

local BindableEvent = Instance.new("BindableEvent")
BindableEvent.Name = "RRSocialOpen"

BindableEvent.Event:Connect(function()
    -- Line: 522
    -- upvalues: u305 (ref), u299 (ref), RunService (val), setOpen (val), u50 (val)
    if not u305 then
        if u299 and u299.claimed then
            return
        end

        if not RunService:IsStudio() or workspace:GetAttribute("RRSocialTest") == true then
            if setOpen(true) then
                task.spawn(function() -- Line: 232; upvalues: u299 (upval), u50 (upval)
                    local v1, v2

                    for i = 1, 3 do
                        v1 = u299
                        u50:FireServer("check")

                        v2 = os.clock()

                        while u299 == v1 do
                            if not (os.clock() - v2 < 3) then
                                break
                            end

                            task.wait(0.2)
                        end

                        if u299 ~= v1 then
                            return
                        end
                    end
                end)
            end
        end
    end
end)

BindableEvent.Parent = script