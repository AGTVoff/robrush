-- Instance: ReplicatedStorage.RR_TouchLayout
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_TouchLayout
-- Decompile time: 9.25 ms

local GuiService = game:GetService("GuiService")
local u5 = {order = {"Jump", "Fire", "Crouch", "Aim"}}
local round = math.round

function u5.reloadBox(a1, a2) -- Line: 9
    local v1, v2, v3, v4, v5
    v1, _, v2 = a1.dock(a2)
    _, v3, v4, v5 = a1.jumpSpot(a2)
    local v6 = math.min(136, v3 + v4 + v5 - 2)

    return {x = a2.X - v1 - v6, y = a2.Y - v1 - v2, w = v6, h = v2}
end

function u5.region(a1, a2) -- Line: 16; upvalues: GuiService (val), round (val), u5 (val)
    local X = a2.X
    local Y = a2.Y
    local v1 = math.max(0, (GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets)).Min.Y - (GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)).Min.Y)
    local v2, v3, v4, v5 = a1.jumpSpot(a2)
    local v6 = round(v2.X)
    local v7 = round(v2.Y)
    local v8 = round(v2.X - v3 * 0.5 - v4 - v5 * 0.5)
    local v9 = round(v2.Y - v3 - v4)
    local v10, v11, v12 = a1.dock(a2)
    local v13 = Y - v10 - 2 * v12 - v11
    v12 = u5.reloadBox(a1, a2)
    local v14 = math.clamp(round(X * 0.1) * 2 + 20, 146, 176)
    v14 = math.min(X - 165, X * 0.5 + math.min(X * 0.12, 128) + v14 * 0.5)

    local function point(a1, a2, a3) -- Line: 30
        return {
            s = 100,
            a = 100,
            x = a1,
            y = a2,
            d = a3,
        }
    end

    local v15 = {
        w = X,
        h = Y,
        top = v1,
        reload = v12,
        base = {
            Jump = {
                s = 100,
                a = 100,
                x = v6,
                y = v7,
                d = v3,
            },
            Fire = {
                s = 100,
                a = 100,
                x = v6,
                y = v9,
                d = v3,
            },
            Crouch = {
                s = 100,
                a = 100,
                x = v8,
                y = v7,
                d = v5,
            },
            Aim = {
                s = 100,
                a = 100,
                x = v8,
                y = v9,
                d = v5,
            },
        },
    }
    local v16 = {}
    local v17 = {0, 0, math.ceil(X * 0.4), Y}
    local v18 = {X - 170, 0, X, v1 + 93}
    local v19 = {v12.x, v12.y, X, Y}
    local v20 = {0, v13 - 15 - 77, v14, Y}
    local v21 = {}
    local v22 = math.floor(v2.X - v3 * 0.5 - v4 - v5) - v10
    v21[1] = 0
    v21[2] = v13
    v21[3] = v22
    v21[4] = Y
    v16[1] = v17
    v16[2] = v18
    v16[3] = v19
    v16[4] = v20
    v16[5] = v21
    v15.blocks = v16

    return v15
end

function u5.place(a1, a2, a3, a4, a5, a6, a7) -- Line: 50; upvalues: round (val), u5 (val)
    local v1 = not (a3 ~= "Sight") and math.clamp(round(a2.Aim.d * 0.72), 44, 54)
        or math.max(44, (round(a1.base[a3].d * a6 / 100)))
    local u32 = math.ceil(v1 / 2)
    local u33 = u32 + 6
    local u39 = math.floor(a1.w) - 6 - u32
    local u44 = math.ceil(a1.top) + 6 + u32
    local u49 = math.floor(a1.h) - 6 - u32

    if not (u39 < u33) and not (u49 < u44) then
        local v2, v3, v4, v5, v6, v7
        local v8 = math.clamp(round(a4), u33, u39)
        local v9 = math.clamp(round(a5), u44, u49)
        local u70 = {v8, u33, u39}
        local u193 = {v9, u44, u49}
        local u197 = {}

        local function block(a1, a2, a3, a4)
            -- Line: 60
            -- upvalues: u32 (val), u197 (val), u33 (val), u39 (val), u70 (val), u44 (val), u49 (val), u193 (val)
            local v1 = u32 + 5
            local v2 = math.floor(a1 - v1)
            local v3 = math.floor(a2 - v1)
            local v4 = math.ceil(a3 + v1)
            local v5 = math.ceil(a4 + v1)

            table.insert(
                u197,
                {v2, v3, v4, v5}
            )

            if u33 <= v2 and v2 <= u39 then
                table.insert(u70, v2)
            end

            if u33 <= v4 and v4 <= u39 then
                table.insert(u70, v4)
            end

            if u44 <= v3 and v3 <= u49 then
                table.insert(u193, v3)
            end

            if u44 <= v5 and v5 <= u49 then
                table.insert(u193, v5)
            end
        end

        for i, j in a1.blocks do
            block(table.unpack(j))
        end

        for k, n in u5.order do
            v3 = a2[n]

            if v3 and n ~= a3 then
                v4 = v3.d / 2
                block(v3.x - v4, v3.y - v4, v3.x + v4, v3.y + v4)
            end
        end

        local v10 = nil
        local v11 = (1 / 0)
        local v12 = nil
        local v13 = nil

        for m, i5 in u70, v12, v13 do
            v5 = nil
            v6 = nil

            for i6, i7 in u193, v5, v6 do
                v2 = (i5 - v8) ^ 2 + (i7 - v9) ^ 2

                if not (v11 <= v2) then
                    v7 = true

                    for i8, i9 in u197 do
                        if i9[1] < i5 and i5 < i9[3] and i9[2] < i7 and i7 < i9[4] then
                            v7 = false
                            break
                        end
                    end

                    if v7 then
                        v10 = {
                            x = i5,
                            y = i7,
                            d = v1,
                            s = a6,
                            a = a7,
                        }

                        if v2 == 0 then
                            return v10
                        end
                    end
                end
            end
        end

        return v10
    end
end

function u5.sight(a1, a2) -- Line: 98; upvalues: round (val), u5 (val)
    local Aim = a2.Aim
    return u5.place(a1, a2, "Sight", Aim.x - round((Aim.d + (math.clamp(round(Aim.d * 0.72), 44, 54))) * 0.5) - 8, Aim.y, 100, 100)
end

function u5.resolve(a1, a2) -- Line: 104; upvalues: u5 (val)
    local place, v1, v2, v3, v4
    local v5 = {}

    for i, j in u5.order do
        if not a2[j] then
            v5[j] = a1.base[j]
        end
    end

    local order_2 = u5.order
    local v6 = nil
    local v7 = nil
    local v8, v9 = a1, a2

    for k, n in order_2, v6, v7 do
        v4 = v9[n]

        if v4 then
            for m = v4[3], 80, -1 do
                place = u5.place
                v2 = v8.w * v4[1] / 10000
                v3 = v8.h * v4[2] / 10000
                v1 = place(v8, v5, n, v2, v3, m, v4[4])

                if v1 then
                    v5[n] = v1
                    break
                end
            end

            if not v5[n] then
                return table.clone(v8.base)
            end
        end
    end

    if not u5.sight(v8, v5) then
        return table.clone(v8.base)
    end

    return v5
end

function u5.pack(a1, a2) -- Line: 125; upvalues: u5 (val), round (val)
    local v1, v2, v3
    local v4 = {}
    local order = u5.order
    local v5 = nil
    local v6 = nil
    local v7, v8 = a2, a1

    for i, j in order, v5, v6 do
        v2 = v7[j]
        v3 = v8.base[j]

        if v2.x ~= v3.x
            or v2.y ~= v3.y
            or v2.s ~= 100
            or v2.a ~= 100 then
            v1 = {
                round(v2.x * 10000 / v8.w),
                round(v2.y * 10000 / v8.h),
                v2.s,
                v2.a,
            }
            v4[j] = v1
        end
    end

    return v4
end

function u5.hint(a1, a2, a3, a4, a5, a6, a7, a8) -- Line: 138; upvalues: round (val), u5 (val)
    local w = a1.w
    local h = a1.h
    local v1 = 8
    local u12 = w - a5 - 8
    local u14 = a1.top + 5
    local u16 = h - a4 - a6

    if not (u12 < v1) and not (u16 < u14) then
        local v2, v3, v4, v5, v6
        local v7 = math.clamp(round(a7), v1, u12)
        local v8 = math.clamp(round(a8), u14, u16)
        local u455 = {v7, u12}
        local u458 = {v8, u14, u16}
        local u460 = {}

        local function mask(a1, a2, a3, a4)
            -- Line: 146
            -- upvalues: a5 (val), a6 (val), u460 (val), u12 (val), u455 (val), u14 (val), u16 (val), u458 (val)
            local v1 = math.floor(a1 - a5 - 5)
            local v2 = math.floor(a2 - a6 - 5)
            local v3 = math.ceil(a3 + 5)
            local v4 = math.ceil(a4 + 5)

            table.insert(
                u460,
                {v1, v2, v3, v4}
            )

            if v1 >= 8 and v1 <= u12 then
                table.insert(u455, v1)
            end

            if v3 >= 8 and v3 <= u12 then
                table.insert(u455, v3)
            end

            if u14 <= v2 and v2 <= u16 then
                table.insert(u458, v2)
            end

            if u14 <= v4 and v4 <= u16 then
                table.insert(u458, v4)
            end
        end

        mask(0, 0, math.clamp(w * 0.185, 120, 156) + 8, a1.top + 100)
        mask(0, math.min(h * 0.415, h / 3 + 37), w * 0.4, h)
        mask(w - 170, 0, w, a1.top + 93)

        local v9 = w * 0.5 + math.min(w * 0.12, 128)
        mask(v9 - 56, h - a4 - math.clamp(h / 420, 0.88, 1) * 77, v9 + 56, h)
        mask(v9 - 88, h - a4 - 44, v9 + 88, h)

        local function control(a1) -- Line: 162; upvalues: mask (val)
            if a1 then
                mask(a1.x - a1.d / 2, a1.y - a1.d / 2, a1.x + a1.d / 2, a1.y + a1.d / 2)
            end
        end

        for i, j in u5.order do
            v2 = a2[j]

            if v2 then
                mask(v2.x - v2.d / 2, v2.y - v2.d / 2, v2.x + v2.d / 2, v2.y + v2.d / 2)
            end
        end

        if a3 then
            mask(a3.x - a3.d / 2, a3.y - a3.d / 2, a3.x + a3.d / 2, a3.y + a3.d / 2)
        end

        v9 = math.floor(h * 0.45 - a6 - 6)
        local v10 = math.ceil(w * 0.5 + 28)

        if u14 <= v9 and v9 <= u16 then
            table.insert(u458, v9)
        end

        if v1 <= v10 and v10 <= u12 then
            table.insert(u455, v10)
        end

        local v11 = v7
        local v12 = v8
        local v13 = (1 / 0)
        local v14 = nil
        v2 = nil
        local v15 = a1

        for k, n in u455, v14, v2 do
            v3 = nil
            v4 = nil

            for m, i5 in u458, v3, v4 do
                v5 = (n - v7) ^ 2 + (i5 - v8) ^ 2

                if v9 < i5 and n < v10 then
                    v6 = n + a5

                    if w * 0.45 - 28 < v6 then
                        v5 = v5 + w * w
                    end
                end

                if not (v13 <= v5) then
                    v6 = true

                    for i6, i7 in u460 do
                        if i7[1] < n and n < i7[3] and i7[2] < i5 and i5 < i7[4] then
                            v6 = false
                            break
                        end
                    end

                    if v6 then
                        if v5 == 0 then
                            return n, i5
                        end

                        v11 = n
                        v12 = i5
                        v13 = v5
                    end
                end
            end
        end

        if v13 == (1 / 0) then
            local v16, v17
            table.insert(u455, 8)
            mask(w - 56, v15.top, w, v15.top + 48)

            v9 = {8, 64, 4, 1, 1}
            v14 = nil
            v2 = nil

            for i8, i9 in u455, v14, v2 do
                v3 = nil
                v4 = nil

                for i10, i11 in u458, v3, v4 do
                    v10 = (i9 - v7) ^ 2 + (i11 - v8) ^ 2

                    for i12, i13 in u460 do
                        v16 = math.min(i9 - i13[1], i13[3] - i9) - 5
                        v17 = math.min(i11 - i13[2], i13[4] - i11) - 5

                        if v16 > 0 and v17 > 0 then
                            if not v9[i12] then
                                v10 = (1 / 0)
                                break
                            end

                            v10 = v10 + w * w * v9[i12] * v16 * v17
                        end
                    end

                    if v10 < v13 then
                        v11 = i9
                        v12 = i11
                        v13 = v10
                    end
                end
            end
        end

        return v11, v12
    end

    return 8, u14
end

return u5