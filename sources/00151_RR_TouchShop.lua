-- Instance: ReplicatedStorage.RR_TouchShop
-- Class: ModuleScript
-- Script path: game:GetService("ReplicatedStorage").RR_TouchShop
-- Decompile time: 20.10 ms

local UserInputService = game:GetService("UserInputService")
local fromOffset = UDim2.fromOffset

local function frames(a1) -- Line: 6
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("Frame") then
            table.insert(v1, j)
        end
    end

    return v1
end

return function(a1, a2, a3, a4, a5) -- Line: 14; upvalues: frames (val), fromOffset (val), UserInputService (val)
    local Daily = a2.Daily
    local Playtime = a2.Playtime
    local Gear = a2.Gear
    local VIP = a2.VIP
    local u13 = a2:FindFirstChild("Pack")
    local u18 = a2:FindFirstChild("Boost")
    local Cash = a2:FindFirstChild("Cash")
    local Season = a2.Season
    local Note = a2.Note
    local KitPanel = a2:FindFirstChild("KitPanel")
    local u31 = frames(Gear)
    local u32 = {}

    for i, j in a3[2].parts do
        if j:FindFirstChild("Eye") then
            table.insert(u32, j)
        end
    end

    local ScrollingFrame = Instance.new("ScrollingFrame")
    ScrollingFrame.Name = "TouchPages"
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.BorderSizePixel = 0
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    local TextColor3 = a2.Title.TextColor3
    ScrollingFrame.ScrollBarThickness = 5
    ScrollingFrame.ScrollBarImageColor3 = TextColor3
    ScrollingFrame.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    ScrollingFrame.Visible = false
    ScrollingFrame.Parent = a2
    local u57 = {}

    local function put(a1, a2, a3) -- Line: 31; upvalues: u57 (val)
        if not u57[a1] then
            u57[a1] = {}
        end

        if u57[a1][a2] == nil then
            local v1 = u57[a1]
            v1[a2] = a1[a2]
        end

        if a1[a2] ~= a3 then
            a1[a2] = a3
        end
    end

    local function rect(a1, a2, a3, a4, a5) -- Line: 36; upvalues: fromOffset (upval), u57 (val)
        local v1
        local v2 = fromOffset(a2, a3)

        if not u57[a1] then
            u57[a1] = {}
        end

        if u57[a1].Position == nil then
            v1 = u57[a1]
            v1.Position = a1.Position
        end

        if a1.Position ~= v2 then
            a1.Position = v2
        end

        v2 = fromOffset(a4, a5)

        if not u57[a1] then
            u57[a1] = {}
        end

        if u57[a1].Size == nil then
            v1 = u57[a1]
            v1.Size = a1.Size
        end

        if a1.Size ~= v2 then
            a1.Size = v2
        end
    end

    local function rewards(a1)
        -- Line: 40
        -- upvalues: frames (upval), Daily (val), fromOffset (upval), u57 (val), Playtime (val)
        local Cash, Mark, N, v1, v2, v3, v4, v5, v6, v7
        local v8 = if not (a1 >= 875) then 7 else 14
        local v9 = (a1 - 16) / v8
        local v10 = math.ceil(#(frames(Daily)) / v8) * 57 + 105
        local v11 = Daily
        local v12 = fromOffset(3, 3)

        if not u57[v11] then
            u57[v11] = {}
        end

        if u57[v11].Position == nil then
            v6 = u57[v11]
            v6.Position = v11.Position
        end

        if v11.Position ~= v12 then
            v11.Position = v12
        end

        v12 = fromOffset(a1, v10)

        if not u57[v11] then
            u57[v11] = {}
        end

        if u57[v11].Size == nil then
            v6 = u57[v11]
            v6.Size = v11.Size
        end

        if v11.Size ~= v12 then
            v11.Size = v12
        end

        local v13 = a1

        for i, j in frames(Daily) do
            v1 = 9 + (i - 1) % v8 * v9
            v2 = math.floor((i - 1) / v8) * 57 + 49
            v3 = v9 - 4
            v4 = fromOffset(v1, v2)

            if not u57[j] then
                u57[j] = {}
            end

            if u57[j].Position == nil then
                v5 = u57[j]
                v5.Position = j.Position
            end

            if j.Position ~= v4 then
                j.Position = v4
            end

            v4 = fromOffset(v3, 53)

            if not u57[j] then
                u57[j] = {}
            end

            if u57[j].Size == nil then
                v5 = u57[j]
                v5.Size = j.Size
            end

            if j.Size ~= v4 then
                j.Size = v4
            end

            N = j.N
            v2 = v9 - 4
            v3 = fromOffset(0, 2)

            if not u57[N] then
                u57[N] = {}
            end

            if u57[N].Position == nil then
                v4 = u57[N]
                v4.Position = N.Position
            end

            if N.Position ~= v3 then
                N.Position = v3
            end

            v3 = fromOffset(v2, 13)

            if not u57[N] then
                u57[N] = {}
            end

            if u57[N].Size == nil then
                v4 = u57[N]
                v4.Size = N.Size
            end

            if N.Size ~= v3 then
                N.Size = v3
            end

            Cash = j.Cash
            v2 = v9 - 4
            v3 = fromOffset(0, 15)

            if not u57[Cash] then
                u57[Cash] = {}
            end

            if u57[Cash].Position == nil then
                v4 = u57[Cash]
                v4.Position = Cash.Position
            end

            if Cash.Position ~= v3 then
                Cash.Position = v3
            end

            v3 = fromOffset(v2, 20)

            if not u57[Cash] then
                u57[Cash] = {}
            end

            if u57[Cash].Size == nil then
                v4 = u57[Cash]
                v4.Size = Cash.Size
            end

            if Cash.Size ~= v3 then
                Cash.Size = v3
            end

            Mark = j.Mark
            v2 = v9 - 4
            v3 = fromOffset(0, 35)

            if not u57[Mark] then
                u57[Mark] = {}
            end

            if u57[Mark].Position == nil then
                v4 = u57[Mark]
                v4.Position = Mark.Position
            end

            if Mark.Position ~= v3 then
                Mark.Position = v3
            end

            v3 = fromOffset(v2, 15)

            if not u57[Mark] then
                u57[Mark] = {}
            end

            if u57[Mark].Size == nil then
                v4 = u57[Mark]
                v4.Size = Mark.Size
            end

            if Mark.Size ~= v3 then
                Mark.Size = v3
            end
        end

        local Claim = Daily.Claim
        v12 = v10 - 52
        v6 = v13 - 20
        local v14 = fromOffset(10, v12)

        if not u57[Claim] then
            u57[Claim] = {}
        end

        if u57[Claim].Position == nil then
            v7 = u57[Claim]
            v7.Position = Claim.Position
        end

        if Claim.Position ~= v14 then
            Claim.Position = v14
        end

        v14 = fromOffset(v6, 44)

        if not u57[Claim] then
            u57[Claim] = {}
        end

        if u57[Claim].Size == nil then
            v7 = u57[Claim]
            v7.Size = Claim.Size
        end

        if Claim.Size ~= v14 then
            Claim.Size = v14
        end

        local v15 = v10 + 12
        v10 = 51

        for k, n in Playtime:GetChildren() do
            if n:IsA("TextButton") then
                v9 = n.Name:gsub("Claim$", "")
                v1 = Playtime[v9]
                v2 = v10 + 3
                v3 = v13 - 175
                v4 = fromOffset(12, v2)

                if not u57[v1] then
                    u57[v1] = {}
                end

                if u57[v1].Position == nil then
                    v5 = u57[v1]
                    v5.Position = v1.Position
                end

                if v1.Position ~= v4 then
                    v1.Position = v4
                end

                v4 = fromOffset(v3, 19)

                if not u57[v1] then
                    u57[v1] = {}
                end

                if u57[v1].Size == nil then
                    v5 = u57[v1]
                    v5.Size = v1.Size
                end

                if v1.Size ~= v4 then
                    v1.Size = v4
                end

                v1 = Playtime[v9 .. "Bar"]
                v2 = v10 + 28
                v3 = v13 - 175
                v4 = fromOffset(12, v2)

                if not u57[v1] then
                    u57[v1] = {}
                end

                if u57[v1].Position == nil then
                    v5 = u57[v1]
                    v5.Position = v1.Position
                end

                if v1.Position ~= v4 then
                    v1.Position = v4
                end

                v4 = fromOffset(v3, 8)

                if not u57[v1] then
                    u57[v1] = {}
                end

                if u57[v1].Size == nil then
                    v5 = u57[v1]
                    v5.Size = v1.Size
                end

                if v1.Size ~= v4 then
                    v1.Size = v4
                end

                v1 = v13 - 148
                v3 = fromOffset(v1, v10)

                if not u57[n] then
                    u57[n] = {}
                end

                if u57[n].Position == nil then
                    v4 = u57[n]
                    v4.Position = n.Position
                end

                if n.Position ~= v3 then
                    n.Position = v3
                end

                v3 = fromOffset(136, 44)

                if not u57[n] then
                    u57[n] = {}
                end

                if u57[n].Size == nil then
                    v4 = u57[n]
                    v4.Size = n.Size
                end

                if n.Size ~= v3 then
                    n.Size = v3
                end

                v10 = v10 + 50
            end
        end

        v11 = Playtime
        v12 = v10 + 4
        v6 = fromOffset(3, v15)

        if not u57[v11] then
            u57[v11] = {}
        end

        if u57[v11].Position == nil then
            v14 = u57[v11]
            v14.Position = v11.Position
        end

        if v11.Position ~= v6 then
            v11.Position = v6
        end

        v6 = fromOffset(v13, v12)

        if not u57[v11] then
            u57[v11] = {}
        end

        if u57[v11].Size == nil then
            v14 = u57[v11]
            v14.Size = v11.Size
        end

        if v11.Size ~= v6 then
            v11.Size = v6
        end

        return v15 + v10 + 8
    end

    local function shop(a1)
        -- Line: 67
        -- upvalues: fromOffset (upval), u57 (val), VIP (val), u13 (val), u18 (val), Cash (val), frames (upval)
        -- upvalues: u32 (val), u31 (val), Gear (val), Season (val), Note (val)
        local Buy_5, Name, v1, v2, v3, v4, v5, v6, v7, v8
        local v9 = math.floor((a1 - 8) / 2)

        local function offer(a1, a2, a3, a4, a5) -- Line: 69; upvalues: fromOffset (upval), u57 (upval)
            local v1, v2
            local v3 = fromOffset(a2, a3)

            if not u57[a1] then
                u57[a1] = {}
            end

            if u57[a1].Position == nil then
                v1 = u57[a1]
                v1.Position = a1.Position
            end

            if a1.Position ~= v3 then
                a1.Position = v3
            end

            v3 = fromOffset(a4, a5)

            if not u57[a1] then
                u57[a1] = {}
            end

            if u57[a1].Size == nil then
                v1 = u57[a1]
                v1.Size = a1.Size
            end

            if a1.Size ~= v3 then
                a1.Size = v3
            end

            local Buy = a1.Buy
            v1 = a5 - 52
            local v4 = a4 - 20
            local v5 = fromOffset(10, v1)

            if not u57[Buy] then
                u57[Buy] = {}
            end

            if u57[Buy].Position == nil then
                v2 = u57[Buy]
                v2.Position = Buy.Position
            end

            if Buy.Position ~= v5 then
                Buy.Position = v5
            end

            v5 = fromOffset(v4, 44)

            if not u57[Buy] then
                u57[Buy] = {}
            end

            if u57[Buy].Size == nil then
                v2 = u57[Buy]
                v2.Size = Buy.Size
            end

            if Buy.Size ~= v5 then
                Buy.Size = v5
            end
        end

        local v10 = 3
        local v11 = VIP
        local v12 = fromOffset(3, v10)

        if not u57[v11] then
            u57[v11] = {}
        end

        if u57[v11].Position == nil then
            v7 = u57[v11]
            v7.Position = v11.Position
        end

        if v11.Position ~= v12 then
            v11.Position = v12
        end

        v12 = fromOffset(v9, 164)

        if not u57[v11] then
            u57[v11] = {}
        end

        if u57[v11].Size == nil then
            v7 = u57[v11]
            v7.Size = v11.Size
        end

        if v11.Size ~= v12 then
            v11.Size = v12
        end

        local Buy = v11.Buy
        v7 = v9 - 20
        local v13 = fromOffset(10, 112)

        if not u57[Buy] then
            u57[Buy] = {}
        end

        if u57[Buy].Position == nil then
            v8 = u57[Buy]
            v8.Position = Buy.Position
        end

        if Buy.Position ~= v13 then
            Buy.Position = v13
        end

        v13 = fromOffset(v7, 44)

        if not u57[Buy] then
            u57[Buy] = {}
        end

        if u57[Buy].Size == nil then
            v8 = u57[Buy]
            v8.Size = Buy.Size
        end

        if Buy.Size ~= v13 then
            Buy.Size = v13
        end

        v11 = u13 or u18
        local v14 = v9 + 11
        v7 = fromOffset(v14, v10)

        if not u57[v11] then
            u57[v11] = {}
        end

        if u57[v11].Position == nil then
            v13 = u57[v11]
            v13.Position = v11.Position
        end

        if v11.Position ~= v7 then
            v11.Position = v7
        end

        v7 = fromOffset(v9, 164)

        if not u57[v11] then
            u57[v11] = {}
        end

        if u57[v11].Size == nil then
            v13 = u57[v11]
            v13.Size = v11.Size
        end

        if v11.Size ~= v7 then
            v11.Size = v7
        end

        local Buy_2 = v11.Buy
        v13 = v9 - 20
        v8 = fromOffset(10, 112)

        if not u57[Buy_2] then
            u57[Buy_2] = {}
        end

        if u57[Buy_2].Position == nil then
            v2 = u57[Buy_2]
            v2.Position = Buy_2.Position
        end

        if Buy_2.Position ~= v8 then
            Buy_2.Position = v8
        end

        v8 = fromOffset(v13, 44)

        if not u57[Buy_2] then
            u57[Buy_2] = {}
        end

        if u57[Buy_2].Size == nil then
            v2 = u57[Buy_2]
            v2.Size = Buy_2.Size
        end

        if Buy_2.Size ~= v8 then
            Buy_2.Size = v8
        end

        v10 = v10 + 172

        if not Cash then
            v1 = a1
        else
            local Buy_3, Buy_4, Eye, Info, Tap, v15, v16, v17
            v11 = Cash
            v12 = fromOffset(3, v10)

            if not u57[v11] then
                u57[v11] = {}
            end

            if u57[v11].Position == nil then
                v7 = u57[v11]
                v7.Position = v11.Position
            end

            if v11.Position ~= v12 then
                v11.Position = v12
            end

            v12 = fromOffset(a1, 132)

            if not u57[v11] then
                u57[v11] = {}
            end

            if u57[v11].Size == nil then
                v7 = u57[v11]
                v7.Size = v11.Size
            end

            if v11.Size ~= v12 then
                v11.Size = v12
            end

            v11 = frames(Cash)
            v14 = (a1 - 16) / math.max(1, #v11)
            v7 = nil
            v13 = nil
            v1 = a1

            for i, j in v11, v7, v13 do
                v3 = 10 + (i - 1) * v14
                v4 = v14 - 5
                v5 = fromOffset(v3, 34)

                if not u57[j] then
                    u57[j] = {}
                end

                if u57[j].Position == nil then
                    v6 = u57[j]
                    v6.Position = j.Position
                end

                if j.Position ~= v5 then
                    j.Position = v5
                end

                v5 = fromOffset(v4, 90)

                if not u57[j] then
                    u57[j] = {}
                end

                if u57[j].Size == nil then
                    v6 = u57[j]
                    v6.Size = j.Size
                end

                if j.Size ~= v5 then
                    j.Size = v5
                end

                Buy_4 = j.Buy
                v4 = v14 - 17
                v5 = fromOffset(6, 40)

                if not u57[Buy_4] then
                    u57[Buy_4] = {}
                end

                if u57[Buy_4].Position == nil then
                    v6 = u57[Buy_4]
                    v6.Position = Buy_4.Position
                end

                if Buy_4.Position ~= v5 then
                    Buy_4.Position = v5
                end

                v5 = fromOffset(v4, 44)

                if not u57[Buy_4] then
                    u57[Buy_4] = {}
                end

                if u57[Buy_4].Size == nil then
                    v6 = u57[Buy_4]
                    v6.Size = Buy_4.Size
                end

                if Buy_4.Size ~= v5 then
                    Buy_4.Size = v5
                end
            end

            v10 = v10 + 140
            v7 = nil
            v13 = nil

            for k, n in u32, v7, v13 do
                v3 = 3 + (k - 1) * (v9 + 8)
                v5 = fromOffset(v3, v10)

                if not u57[n] then
                    u57[n] = {}
                end

                if u57[n].Position == nil then
                    v6 = u57[n]
                    v6.Position = n.Position
                end

                if n.Position ~= v5 then
                    n.Position = v5
                end

                v5 = fromOffset(v9, 194)

                if not u57[n] then
                    u57[n] = {}
                end

                if u57[n].Size == nil then
                    v6 = u57[n]
                    v6.Size = n.Size
                end

                if n.Size ~= v5 then
                    n.Size = v5
                end

                Buy_3 = n.Buy
                v6 = v9 - 20
                v15 = fromOffset(10, 142)

                if not u57[Buy_3] then
                    u57[Buy_3] = {}
                end

                if u57[Buy_3].Position == nil then
                    v16 = u57[Buy_3]
                    v16.Position = Buy_3.Position
                end

                if Buy_3.Position ~= v15 then
                    Buy_3.Position = v15
                end

                v15 = fromOffset(v6, 44)

                if not u57[Buy_3] then
                    u57[Buy_3] = {}
                end

                if u57[Buy_3].Size == nil then
                    v16 = u57[Buy_3]
                    v16.Size = Buy_3.Size
                end

                if Buy_3.Size ~= v15 then
                    Buy_3.Size = v15
                end

                Eye = n.Eye
                v4 = v9 - 8
                v5 = fromOffset(v4, 6)

                if not u57[Eye] then
                    u57[Eye] = {}
                end

                if u57[Eye].Position == nil then
                    v6 = u57[Eye]
                    v6.Position = Eye.Position
                end

                if Eye.Position ~= v5 then
                    Eye.Position = v5
                end

                v5 = fromOffset(60, 44)

                if not u57[Eye] then
                    u57[Eye] = {}
                end

                if u57[Eye].Size == nil then
                    v6 = u57[Eye]
                    v6.Size = Eye.Size
                end

                if Eye.Size ~= v5 then
                    Eye.Size = v5
                end

                Tap = n.Tap
                v4 = v9 - 16
                v5 = fromOffset(8, 51)

                if not u57[Tap] then
                    u57[Tap] = {}
                end

                if u57[Tap].Position == nil then
                    v6 = u57[Tap]
                    v6.Position = Tap.Position
                end

                if Tap.Position ~= v5 then
                    Tap.Position = v5
                end

                v5 = fromOffset(v4, 88)

                if not u57[Tap] then
                    u57[Tap] = {}
                end

                if u57[Tap].Size == nil then
                    v6 = u57[Tap]
                    v6.Size = Tap.Size
                end

                if Tap.Size ~= v5 then
                    Tap.Size = v5
                end

                Info = n.Info
                v4 = v9 - 24
                v5 = fromOffset(12, 94)

                if not u57[Info] then
                    u57[Info] = {}
                end

                if u57[Info].Position == nil then
                    v6 = u57[Info]
                    v6.Position = Info.Position
                end

                if Info.Position ~= v5 then
                    Info.Position = v5
                end

                v5 = fromOffset(v4, 43)

                if not u57[Info] then
                    u57[Info] = {}
                end

                if u57[Info].Size == nil then
                    v6 = u57[Info]
                    v6.Size = Info.Size
                end

                if Info.Size ~= v5 then
                    Info.Size = v5
                end

                for m, i5 in n:GetChildren() do
                    if i5:IsA("ImageLabel") then
                        v16 = fromOffset(i5.Position.X.Offset, 51)

                        if not u57[i5] then
                            u57[i5] = {}
                        end

                        if u57[i5].Position == nil then
                            v17 = u57[i5]
                            v17.Position = i5.Position
                        end

                        if i5.Position ~= v16 then
                            i5.Position = v16
                        end
                    end
                end
            end

            v10 = v10 + 202
        end

        local v18 = if not (v1 >= 480) then 3 else 4
        v9 = (v1 - 16) / v18
        v11 = math.ceil(#u31 / v18) * 116 + 56
        v14 = Gear
        v7 = fromOffset(3, v10)

        if not u57[v14] then
            u57[v14] = {}
        end

        if u57[v14].Position == nil then
            v13 = u57[v14]
            v13.Position = v14.Position
        end

        if v14.Position ~= v7 then
            v14.Position = v7
        end

        v7 = fromOffset(v1, v11)

        if not u57[v14] then
            u57[v14] = {}
        end

        if u57[v14].Size == nil then
            v13 = u57[v14]
            v13.Size = v14.Size
        end

        if v14.Size ~= v7 then
            v14.Size = v7
        end

        local Info_2 = Gear.Info
        v12 = v1 - 24
        v7 = fromOffset(12, 27)

        if not u57[Info_2] then
            u57[Info_2] = {}
        end

        if u57[Info_2].Position == nil then
            v13 = u57[Info_2]
            v13.Position = Info_2.Position
        end

        if Info_2.Position ~= v7 then
            Info_2.Position = v7
        end

        v7 = fromOffset(v12, 22)

        if not u57[Info_2] then
            u57[Info_2] = {}
        end

        if u57[Info_2].Size == nil then
            v13 = u57[Info_2]
            v13.Size = Info_2.Size
        end

        if Info_2.Size ~= v7 then
            Info_2.Size = v7
        end

        local Info_3 = Gear.Info
        local Left = Enum.TextXAlignment.Left

        if not u57[Info_3] then
            u57[Info_3] = {}
        end

        if u57[Info_3].TextXAlignment == nil then
            v7 = u57[Info_3]
            v7.TextXAlignment = Info_3.TextXAlignment
        end

        if Info_3.TextXAlignment ~= Left then
            Info_3.TextXAlignment = Left
        end

        v12 = nil
        v7 = nil

        for i6, i7 in u31, v12, v7 do
            v2 = 10 + (i6 - 1) % v18 * v9
            v3 = math.floor((i6 - 1) / v18) * 116 + 52
            v4 = v9 - 5
            v5 = fromOffset(v2, v3)

            if not u57[i7] then
                u57[i7] = {}
            end

            if u57[i7].Position == nil then
                v6 = u57[i7]
                v6.Position = i7.Position
            end

            if i7.Position ~= v5 then
                i7.Position = v5
            end

            v5 = fromOffset(v4, 110)

            if not u57[i7] then
                u57[i7] = {}
            end

            if u57[i7].Size == nil then
                v6 = u57[i7]
                v6.Size = i7.Size
            end

            if i7.Size ~= v5 then
                i7.Size = v5
            end

            Name = i7:FindFirstChild("Name")
            v3 = v9 - 13
            v4 = fromOffset(4, 35)

            if not u57[Name] then
                u57[Name] = {}
            end

            if u57[Name].Position == nil then
                v5 = u57[Name]
                v5.Position = Name.Position
            end

            if Name.Position ~= v4 then
                Name.Position = v4
            end

            v4 = fromOffset(v3, 23)

            if not u57[Name] then
                u57[Name] = {}
            end

            if u57[Name].Size == nil then
                v5 = u57[Name]
                v5.Size = Name.Size
            end

            if Name.Size ~= v4 then
                Name.Size = v4
            end

            Buy_5 = i7.Buy
            v3 = v9 - 17
            v4 = fromOffset(6, 60)

            if not u57[Buy_5] then
                u57[Buy_5] = {}
            end

            if u57[Buy_5].Position == nil then
                v5 = u57[Buy_5]
                v5.Position = Buy_5.Position
            end

            if Buy_5.Position ~= v4 then
                Buy_5.Position = v4
            end

            v4 = fromOffset(v3, 44)

            if not u57[Buy_5] then
                u57[Buy_5] = {}
            end

            if u57[Buy_5].Size == nil then
                v5 = u57[Buy_5]
                v5.Size = Buy_5.Size
            end

            if Buy_5.Size ~= v4 then
                Buy_5.Size = v4
            end
        end

        v14 = Season
        v12 = v10 + v11 + 8
        v7 = fromOffset(3, v12)

        if not u57[v14] then
            u57[v14] = {}
        end

        if u57[v14].Position == nil then
            v13 = u57[v14]
            v13.Position = v14.Position
        end

        if v14.Position ~= v7 then
            v14.Position = v7
        end

        v7 = fromOffset(v1, 36)

        if not u57[v14] then
            u57[v14] = {}
        end

        if u57[v14].Size == nil then
            v13 = u57[v14]
            v13.Size = v14.Size
        end

        if v14.Size ~= v7 then
            v14.Size = v7
        end

        v14 = Note
        v12 = v10 + v11 + 47
        v7 = v1 - 12
        v13 = fromOffset(6, v12)

        if not u57[v14] then
            u57[v14] = {}
        end

        if u57[v14].Position == nil then
            v8 = u57[v14]
            v8.Position = v14.Position
        end

        if v14.Position ~= v13 then
            v14.Position = v13
        end

        v13 = fromOffset(v7, 42)

        if not u57[v14] then
            u57[v14] = {}
        end

        if u57[v14].Size == nil then
            v8 = u57[v14]
            v8.Size = v14.Size
        end

        if v14.Size ~= v13 then
            v14.Size = v13
        end

        return v10 + v11 + 92
    end

    local u73 = nil

    return function()
        -- Line: 113
        -- upvalues: UserInputService (upval), u73 (ref), u57 (val), a4 (val), ScrollingFrame (val), a1 (val), a5 (val)
        -- upvalues: a2 (val), fromOffset (upval), a3 (val), rewards (val), shop (val), KitPanel (val)
        local v1, v2

        if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
            if u73 then
                v1 = nil
                v2 = nil

                for i5, i6 in u57, v1, v2 do
                    for i7, i8 in i6 do
                        i5[i7] = i8
                    end
                end

                table.clear(u57)

                if a4 then
                    a4.layout(20, 108, 920, 364)
                end

                u73 = nil
                ScrollingFrame.Visible = false
            end

            return false
        end

        local AbsoluteSize = a1.AbsoluteSize

        if not (AbsoluteSize.X < 1) and not (AbsoluteSize.Y < 1) then
            local v3, v4, v5, v6, v7, v8
            v1 = math.min(960, AbsoluteSize.X - 16)
            v2 = math.min(540, AbsoluteSize.Y - 14)
            local v9 = a5()
            local v10 = a2
            local v11 = fromOffset(v1, v2)

            if not u57[v10] then
                u57[v10] = {}
            end

            if u57[v10].Size == nil then
                v6 = u57[v10]
                v6.Size = v10.Size
            end

            if v10.Size ~= v11 then
                v10.Size = v11
            end

            local Sub = a2.Sub

            if not u57[Sub] then
                u57[Sub] = {}
            end

            if u57[Sub].Visible == nil then
                v11 = u57[Sub]
                v11.Visible = Sub.Visible
            end

            if Sub.Visible ~= false then
                Sub.Visible = false
            end

            local Title = a2.Title
            v11 = v1 >= 590

            if not u57[Title] then
                u57[Title] = {}
            end

            if u57[Title].Visible == nil then
                v6 = u57[Title]
                v6.Visible = Title.Visible
            end

            if Title.Visible ~= v11 then
                Title.Visible = v11
            end

            local Title_2 = a2.Title

            if not u57[Title_2] then
                u57[Title_2] = {}
            end

            if u57[Title_2].TextSize == nil then
                v11 = u57[Title_2]
                v11.TextSize = Title_2.TextSize
            end

            if Title_2.TextSize ~= 18 then
                Title_2.TextSize = 18
            end

            local Title_3 = a2.Title
            v11 = fromOffset(12, 10)

            if not u57[Title_3] then
                u57[Title_3] = {}
            end

            if u57[Title_3].Position == nil then
                v6 = u57[Title_3]
                v6.Position = Title_3.Position
            end

            if Title_3.Position ~= v11 then
                Title_3.Position = v11
            end

            v11 = fromOffset(126, 34)

            if not u57[Title_3] then
                u57[Title_3] = {}
            end

            if u57[Title_3].Size == nil then
                v6 = u57[Title_3]
                v6.Size = Title_3.Size
            end

            if Title_3.Size ~= v11 then
                Title_3.Size = v11
            end

            v11 = (v1 - (if not (v1 >= 590) then 8 else 140) - 58) / 3
            local Tabs = a2.Tabs
            local v12 = v11 * 3
            local v13 = fromOffset(v10, 6)

            if not u57[Tabs] then
                u57[Tabs] = {}
            end

            if u57[Tabs].Position == nil then
                v7 = u57[Tabs]
                v7.Position = Tabs.Position
            end

            if Tabs.Position ~= v13 then
                Tabs.Position = v13
            end

            v13 = fromOffset(v12, 44)

            if not u57[Tabs] then
                u57[Tabs] = {}
            end

            if u57[Tabs].Size == nil then
                v7 = u57[Tabs]
                v7.Size = Tabs.Size
            end

            if Tabs.Size ~= v13 then
                Tabs.Size = v13
            end

            for i = 1, 3 do
                v10 = a2.Tabs["Tab" .. i]
                v7 = (i - 1) * v11
                v8 = v11 - 5
                v3 = fromOffset(v7, 0)

                if not u57[v10] then
                    u57[v10] = {}
                end

                if u57[v10].Position == nil then
                    v4 = u57[v10]
                    v4.Position = v10.Position
                end

                if v10.Position ~= v3 then
                    v10.Position = v3
                end

                v3 = fromOffset(v8, 44)

                if not u57[v10] then
                    u57[v10] = {}
                end

                if u57[v10].Size == nil then
                    v4 = u57[v10]
                    v4.Size = v10.Size
                end

                if v10.Size ~= v3 then
                    v10.Size = v3
                end

                v7 = if not (v11 >= 150) then 13 else 15

                if not u57[v10] then
                    u57[v10] = {}
                end

                if u57[v10].TextSize == nil then
                    v8 = u57[v10]
                    v8.TextSize = v10.TextSize
                end

                if v10.TextSize ~= v7 then
                    v10.TextSize = v7
                end
            end

            local Close = a2.Close
            v12 = v1 - 7
            v13 = fromOffset(v12, 6)

            if not u57[Close] then
                u57[Close] = {}
            end

            if u57[Close].Position == nil then
                v7 = u57[Close]
                v7.Position = Close.Position
            end

            if Close.Position ~= v13 then
                Close.Position = v13
            end

            v13 = fromOffset(44, 44)

            if not u57[Close] then
                u57[Close] = {}
            end

            if u57[Close].Size == nil then
                v7 = u57[Close]
                v7.Size = Close.Size
            end

            if Close.Size ~= v13 then
                Close.Size = v13
            end

            v11 = if not a2.Collect.Visible then
                if a2.Answer.Text == "" then 0 else 38
            else
                51
            v6 = a2.Collect.Visible and math.floor(v1 * 0.49) or 0
            local Collect = a2.Collect
            v13 = v2 - 50
            v7 = math.floor(v1 * 0.49) - 12
            v8 = fromOffset(10, v13)

            if not u57[Collect] then
                u57[Collect] = {}
            end

            if u57[Collect].Position == nil then
                v3 = u57[Collect]
                v3.Position = Collect.Position
            end

            if Collect.Position ~= v8 then
                Collect.Position = v8
            end

            v8 = fromOffset(v7, 44)

            if not u57[Collect] then
                u57[Collect] = {}
            end

            if u57[Collect].Size == nil then
                v3 = u57[Collect]
                v3.Size = Collect.Size
            end

            if Collect.Size ~= v8 then
                Collect.Size = v8
            end

            local Answer = a2.Answer
            v13 = v6 + 8
            v7 = v2 - math.max(38, v11)
            v8 = v1 - v6 - 18
            v3 = math.max(30, v11 - 4)
            v4 = fromOffset(v13, v7)

            if not u57[Answer] then
                u57[Answer] = {}
            end

            if u57[Answer].Position == nil then
                v5 = u57[Answer]
                v5.Position = Answer.Position
            end

            if Answer.Position ~= v4 then
                Answer.Position = v4
            end

            v4 = fromOffset(v8, v3)

            if not u57[Answer] then
                u57[Answer] = {}
            end

            if u57[Answer].Size == nil then
                v5 = u57[Answer]
                v5.Size = Answer.Size
            end

            if Answer.Size ~= v4 then
                Answer.Size = v4
            end

            v6 = math.max(60, v2 - 64 - v11)

            if not u73 then
                local v14, v15, v16
                v13 = nil
                v7 = nil

                for j, k in a3, v13, v7 do
                    v5 = nil
                    v14 = nil

                    for n, m in k.parts, v5, v14 do
                        v15 = ScrollingFrame

                        if not u57[m] then
                            u57[m] = {}
                        end

                        if u57[m].Parent == nil then
                            v16 = u57[m]
                            v16.Parent = m.Parent
                        end

                        if m.Parent ~= v15 then
                            m.Parent = v15
                        end
                    end
                end
            end

            ScrollingFrame.Visible = v9 ~= 3
            v7 = fromOffset(6, 56)
            v8 = fromOffset(v1 - 12, v6)
            ScrollingFrame.Position = v7
            ScrollingFrame.Size = v8

            if u73 ~= v9 then
                ScrollingFrame.CanvasPosition = Vector2.zero
            end

            u73 = v9

            if v9 ~= 3 then
                v11 = (not (v9 ~= 1) and rewards or shop)(v1 - 23)
                ScrollingFrame.CanvasSize = fromOffset(0, v11)
            elseif a4 then
                a4.layout(10, 58, v1 - 20, v6)
            end

            if KitPanel then
                v6 = math.min(1, (v2 - 6) / 372, (v1 - 8) / 620)
                v9 = KitPanel:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", KitPanel)

                if not u57[v9] then
                    u57[v9] = {}
                end

                if u57[v9].Scale == nil then
                    v12 = u57[v9]
                    v12.Scale = v9.Scale
                end

                if v9.Scale ~= v6 then
                    v9.Scale = v6
                end

                v9 = math.ceil(44 / v6)
                local Close_2 = KitPanel.Close
                v13 = fromOffset(612, 6)

                if not u57[Close_2] then
                    u57[Close_2] = {}
                end

                if u57[Close_2].Position == nil then
                    v7 = u57[Close_2]
                    v7.Position = Close_2.Position
                end

                if Close_2.Position ~= v13 then
                    Close_2.Position = v13
                end

                v13 = fromOffset(v9, v9)

                if not u57[Close_2] then
                    u57[Close_2] = {}
                end

                if u57[Close_2].Size == nil then
                    v7 = u57[Close_2]
                    v7.Size = Close_2.Size
                end

                if Close_2.Size ~= v13 then
                    Close_2.Size = v13
                end

                local Buy = KitPanel.Buy
                v13 = 366 - v9
                v7 = fromOffset(18, v13)

                if not u57[Buy] then
                    u57[Buy] = {}
                end

                if u57[Buy].Position == nil then
                    v8 = u57[Buy]
                    v8.Position = Buy.Position
                end

                if Buy.Position ~= v7 then
                    Buy.Position = v7
                end

                v7 = fromOffset(584, v9)

                if not u57[Buy] then
                    u57[Buy] = {}
                end

                if u57[Buy].Size == nil then
                    v8 = u57[Buy]
                    v8.Size = Buy.Size
                end

                if Buy.Size ~= v7 then
                    Buy.Size = v7
                end

                local UIScale = KitPanel.Grid:FindFirstChildOfClass("UIScale")
                    or Instance.new("UIScale", KitPanel.Grid)
                v12 = math.min(1, (292 - v9) / 236)

                if not u57[UIScale] then
                    u57[UIScale] = {}
                end

                if u57[UIScale].Scale == nil then
                    v13 = u57[UIScale]
                    v13.Scale = UIScale.Scale
                end

                if UIScale.Scale ~= v12 then
                    UIScale.Scale = v12
                end

                local Grid = KitPanel.Grid
                v7 = fromOffset((1 - v12) * 292 + 18, 66)

                if not u57[Grid] then
                    u57[Grid] = {}
                end

                if u57[Grid].Position == nil then
                    v8 = u57[Grid]
                    v8.Position = Grid.Position
                end

                if Grid.Position ~= v7 then
                    Grid.Position = v7
                end
            end

            return true
        end

        return false
    end
end