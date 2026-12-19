-- Instance: Players.NebulaHub_041.PlayerScripts.CityMapClient.InkRenderer
-- Class: ModuleScript
-- Script path: game:GetService("Players").NebulaHub_041.PlayerScripts.CityMapClient.InkRenderer
-- Decompile time: 6.73 ms

local u0 = {}
u0.__index = u0
local u1 = {
    roof = 38,
    curb = 34,
    marking = 14,
    shore = 10,
    path = 8,
    pier = 5,
    waterline = 3,
    pitch = 3,
    setback = 13,
}

function u0.new(a1, a2, a3) -- Line: 10; upvalues: u0 (val)
    return (setmetatable(
        {
            parent = a1,
            dataModule = a2,
            rasterWidth = a3,
            active = {},
            pool = {},
        },
        u0
    ))
end

function u0:hide() -- Line: 20
    if self.layer then
        self.layer.Visible = false
    end
end

local function setGeometry(a1, a2, a3) -- Line: 24
    local fromScale, new, v1, v2
    local v3 = (#a2 - 1) / 2
    local v4 = false

    if v3 >= 4 then
        v4 = false

        if a2[2] == a2[#a2 - 1] then
            v4 = a2[3] == a2[#a2]
        end
    end

    if v4 then
        v3 = v3 - 1
    end

    local v5 = table.create(v3)

    for i = 1, v3 do
        new = Path2DControlPoint.new
        fromScale = UDim2.fromScale
        v1 = a2[i * 2] / a3.width
        v2 = a2[i * 2 + 1]
        v5[i] = (new(fromScale(v1, v2 / a3.height)))
    end

    a1.Closed = v4
    a1:SetControlPoints(v5)
end

local function intersects(a1, a2, a3, a4, a5) -- Line: 36
    local v1 = a1[2]
    local v2 = a1[2]
    local v3 = a1[3]
    local v4 = a1[3]
    local v5 = #a1 - 1

    for i = 4, v5, 2 do
        v1 = math.min(v1, a1[i])
        v2 = math.max(v2, a1[i])
        v3 = math.min(v3, a1[i + 1])
        v4 = math.max(v4, a1[i + 1])
    end

    v5 = false

    if a2 <= v2 then
        v5 = false

        if v1 <= a4 then
            v5 = false

            if a3 <= v4 then
                v5 = v3 <= a5
            end
        end
    end

    return v5
end

local function selectLines(a1, a2, a3, a4, a5) -- Line: 45; upvalues: intersects (val), u1 (val)
    local v1, v2, v3, v4, v5
    local v6 = {}
    local cell = a1.cell
    local v7 = math.max(0, (math.floor(a2 / cell)))
    local v8 = math.max(0, (math.floor(a3 / cell)))
    local v9 = math.min(a1.cols - 1, (math.floor(a4 / cell)))
    local v10 = math.min(a1.rows - 1, (math.floor(a5 / cell)))
    local v11 = (a2 + a4) / (2 * cell) - 0.5
    local v12 = (a3 + a5) / (2 * cell) - 0.5

    for i = v8, v10 do
        for j = v7, v9 do
            v2 = i * a1.cols + j + 1

            if a1.cells[v2] then
                v3 = false

                if a2 <= j * cell then
                    v3 = false

                    if (j + 1) * cell <= a4 then
                        v3 = false

                        if a3 <= i * cell then
                            v3 = (i + 1) * cell <= a5
                        end
                    end
                end

                table.insert(
                    v6,
                    {key = v2, inside = v3, distance = (j - v11) ^ 2 + (i - v12) ^ 2}
                )
            end
        end
    end

    table.sort(
        v6,
        function(a1, a2) -- Line: 60
            if a1.distance == a2.distance then
                return a1.key < a2.key
            end

            return a1.distance < a2.distance
        end
    )

    v12 = {}
    local v13 = #a1.styles

    for k = 1, v13 do
        v12[k] = {}
    end

    local v14 = nil
    local v15 = nil

    for n, m in v6, v14, v15 do
        v1 = a1.cells[m.key]
        v2 = nil
        v3 = nil

        for i5, i6 in v1, v2, v3 do
            if m.inside or intersects(i6, a2, a3, a4, a5) then
                table.insert(v12[i6[1]], i6)
            end
        end
    end

    v13 = {}
    v14 = {}
    v15 = 0
    local v16 = 0

    for i7 = 1, 2 do
        v4 = nil
        v5 = nil

        for i8, i9 in v12, v4, v5 do
            v11 = if i7 ~= 1 then
                #i9
            else
                math.min(#i9, u1[a1.styles[i8].name] or 0)

            for i10 = (v14[i8] or 0) + 1, v11 do
                v10 = i9[i10]
                v9 = (#v10 - 1) / 2

                if v9 >= 2 and v9 <= 50 and v15 + v9 <= 1800 then
                    v13[v10] = true
                    v15 = v15 + v9
                    v16 = v16 + 1

                    if v16 ~= 128 and not (1800 - v15 < 2) then
                        continue
                    end

                    return v13
                end
            end

            v14[i8] = v11
        end
    end

    return v13
end

function u0.update(a1, a2, a3, a4) -- Line: 95; upvalues: selectLines (val), setGeometry (val)
    local v1 = a2.X / a1.rasterWidth
    local layer = a1.layer and a1.layer.Visible

    if not (v1 < (if not layer then 0.94 else 0.83)) and not (a4.X <= 0) and not (a4.Y <= 0) then
        local v2, v3

        if not a1.layer then
            a1.data = require(a1.dataModule)
            local Frame = Instance.new("Frame")
            Frame.Name = "SurveyOutlines"
            Frame.Size = UDim2.fromScale(1, 1)
            Frame.BackgroundTransparency = 1
            Frame.BorderSizePixel = 0
            Frame.ZIndex = 2
            Frame.Visible = false
            Frame.Parent = a1.parent
            a1.layer = Frame
        end

        local data = a1.data
        local v4 = data.cell / 4
        local v5 = a2.X * v4 / data.width
        local v6 = a2.Y * v4 / data.height
        local v7 = math.max(0, (math.floor((-a3.X - 12) / v5)) * v4)
        local v8 = math.max(0, (math.floor((-a3.Y - 12) / v6)) * v4)
        local v9 = math.min(data.width, (math.ceil((a4.X - a3.X + 12) / v5)) * v4)
        v5 = math.min(data.height, (math.ceil((a4.Y - a3.Y + 12) / v6)) * v4)
        v6 = math.clamp(math.round(v1 * 12), 10, 72)
        v4 = true

        if v7 == a1.x0 then
            v4 = true

            if v9 == a1.x1 then
                v4 = true

                if v8 == a1.y0 then
                    v4 = v5 ~= a1.y1
                end
            end
        end

        if not v4 then
            v2 = a1
        else
            local Path2D
            a1.x0 = v7
            a1.x1 = v9
            a1.y0 = v8
            a1.y1 = v5
            v1 = selectLines(data, v7, v8, v9, v5)

            for i, j in a1.active do
                if not v1[i] then
                    a1.active[i] = nil
                    j.Visible = false

                    table.insert(a1.pool, j)
                end
            end

            local v10 = nil
            local v11 = nil
            v2 = a1

            for k in v1, v10, v11 do
                if not v2.active[k] then
                    Path2D = table.remove(v2.pool) or Instance.new("Path2D")
                    Path2D.Name = "SurveyStroke"
                    Path2D.Color3 = data.styles[k[1]].color

                    setGeometry(Path2D, k, data)

                    Path2D.ZIndex = 1
                    Path2D.Parent = v2.layer
                    Path2D.Visible = true
                    v2.active[k] = Path2D
                end
            end
        end

        if v4 then
            v2.step = v6
            v9 = v6 / 12 * v2.rasterWidth / data.width
            v8 = math.clamp((v6 / 12 - 0.78) / 0.5, 0, 1)

            for n, m in v2.active do
                v3 = data.styles[n[1]].width * v9
                m.Thickness = math.clamp(v3, 0.7, 2.1) * v8
            end
        elseif v6 ~= v2.step then
            v2.step = v6
            v9 = v6 / 12 * v2.rasterWidth / data.width
            v8 = math.clamp((v6 / 12 - 0.78) / 0.5, 0, 1)

            for i5, i6 in v2.active do
                v3 = data.styles[i5[1]].width * v9
                i6.Thickness = math.clamp(v3, 0.7, 2.1) * v8
            end
        end

        v2.layer.Visible = true

        return
    end

    a1:hide()
end

return u0