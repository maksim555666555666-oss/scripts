--[[
    BH + Levi | Delta Executor
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    Aim = { Enabled = true, Key = Enum.KeyCode.E, FOV = 250, Smooth = 0.18, TeamCheck = true, WallCheck = true, Prediction = 0.15, Part = "Head" },
    ESP = { Enabled = true, Box = true, Name = true, Health = true, Distance = true, Tracer = true, Levi = true, TeamCheck = true },
    Misc = { Fly = false, Speed = false, SpeedValue = 50, Noclip = false, InfJump = false, AntiAFK = true, Fullbright = true, Hitbox = true, HitboxSize = 6 },
    Levi = { Priority = true, Name = "levi" }
}

-- ============================================================
--  GUI
-- ============================================================

local function createGUI()
    local gui = Instance.new("ScreenGui")
    gui.Name = "BH_Levi_Hub"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = game.CoreGui

    local main = Instance.new("Frame")
    main.Name = "Main"
    main.Size = UDim2.new(0, 520, 0, 360)
    main.Position = UDim2.new(0.5, -260, 0.5, -180)
    main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    main.BorderSizePixel = 0
    main.Active = true
    main.Draggable = true
    main.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = main

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 60, 60)
    stroke.Thickness = 2
    stroke.Parent = main

    -- Заголовок
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 40)
    title.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    title.BorderSizePixel = 0
    title.Text = "  BH + LEVI  |  Delta"
    title.TextColor3 = Color3.fromRGB(255, 60, 60)
    title.TextSize = 16
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = main

    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 10)
    titleCorner.Parent = title

    -- Кнопка закрытия
    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 30, 0, 30)
    close.Position = UDim2.new(1, -35, 0, 5)
    close.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    close.Text = "X"
    close.TextColor3 = Color3.fromRGB(255, 255, 255)
    close.TextSize = 14
    close.Font = Enum.Font.GothamBold
    close.Parent = main

    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 6)
    closeCorner.Parent = close

    -- Вкладки
    local tabFrame = Instance.new("Frame")
    tabFrame.Size = UDim2.new(0, 120, 1, -40)
    tabFrame.Position = UDim2.new(0, 0, 0, 40)
    tabFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    tabFrame.BorderSizePixel = 0
    tabFrame.Parent = main

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -120, 1, -40)
    content.Position = UDim2.new(0, 120, 0, 40)
    content.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    content.BorderSizePixel = 0
    content.Parent = main

    -- Создание вкладок
    local tabs = {}
    local tabNames = { "Aimbot", "ESP", "Misc", "Levi" }
    local pages = {}

    local function selectTab(name)
        for n, p in pairs(pages) do
            p.Visible = (n == name)
        end
        for n, b in pairs(tabs) do
            b.BackgroundColor3 = (n == name) and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(22, 22, 28)
        end
    end

    for i, name in ipairs(tabNames) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -10, 0, 36)
        btn.Position = UDim2.new(0, 5, 0, 5 + (i - 1) * 42)
        btn.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        btn.TextSize = 13
        btn.Font = Enum.Font.GothamSemibold
        btn.Parent = tabFrame

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = btn

        local page = Instance.new("ScrollingFrame")
        page.Size = UDim2.new(1, -10, 1, -10)
        page.Position = UDim2.new(0, 5, 0, 5)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.CanvasSize = UDim2.new(0, 0, 0, 0)
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.ScrollBarThickness = 4
        page.Visible = (i == 1)
        page.Parent = content
        pages[name] = page

        btn.MouseButton1Click:Connect(function()
            selectTab(name)
        end)

        tabs[name] = btn
    end
    selectTab("Aimbot")

    -- Хелпер: переключатель
    local function addToggle(page, text, default, callback)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -10, 0, 36)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        frame.BorderSizePixel = 0
        frame.Parent = page

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = frame

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -60, 1, 0)
        lbl.Position = UDim2.new(0, 10, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
        lbl.TextSize = 13
        lbl.Font = Enum.Font.GothamSemibold
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = frame

        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 50, 0, 22)
        btn.Position = UDim2.new(1, -55, 0.5, -11)
        btn.BackgroundColor3 = default and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(60, 60, 70)
        btn.Text = default and "ON" or "OFF"
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 11
        btn.Font = Enum.Font.GothamBold
        btn.Parent = frame

        local bc = Instance.new("UICorner")
        bc.CornerRadius = UDim.new(0, 5)
        bc.Parent = btn

        local state = default
        btn.MouseButton1Click:Connect(function()
            state = not state
            btn.BackgroundColor3 = state and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(60, 60, 70)
            btn.Text = state and "ON" or "OFF"
            callback(state)
        end)
    end

    -- Хелпер: слайдер
    local function addSlider(page, text, min, max, default, callback)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -10, 0, 56)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        frame.BorderSizePixel = 0
        frame.Parent = page

        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = frame

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -20, 0, 20)
        lbl.Position = UDim2.new(0, 10, 0, 4)
        lbl.BackgroundTransparency = 1
        lbl.Text = text .. ": " .. default
        lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
        lbl.TextSize = 13
        lbl.Font = Enum.Font.GothamSemibold
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = frame

        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(1, -20, 0, 6)
        bar.Position = UDim2.new(0, 10, 0, 34)
        bar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        bar.Parent = frame

        local barC = Instance.new("UICorner")
        barC.CornerRadius = UDim.new(1, 0)
        barC.Parent = bar

        local fill = Instance.new("Frame")
        fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        fill.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
        fill.BorderSizePixel = 0
        fill.Parent = bar

        local fillC = Instance.new("UICorner")
        fillC.CornerRadius = UDim.new(1, 0)
        fillC.Parent = fill

        local dragging = false
        bar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
            end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local relX = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                local val = math.floor(min + (max - min) * relX)
                fill.Size = UDim2.new(relX, 0, 1, 0)
                lbl.Text = text .. ": " .. val
                callback(val)
            end
        end)
    end

    close.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)

    return gui, pages, addToggle, addSlider
end

local gui, pages, addToggle, addSlider = createGUI()

-- ============================================================
--  AIMBOT
-- ============================================================

local function isLevi(plr)
    return plr.Name:lower():find(Config.Levi.Name) ~= nil
end

local function getTarget()
    local best, bestDist = nil, Config.Aim.FOV
    local leviT = nil

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            local part = plr.Character:FindFirstChild(Config.Aim.Part) or plr.Character:FindFirstChild("HumanoidRootPart")
            if hum and part and hum.Health > 0 then
                if Config.Aim.TeamCheck and plr.Team == LocalPlayer.Team then continue end
                if Config.Aim.WallCheck then
                    local ray = Ray.new(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position).Unit * 600)
                    local hit = workspace:FindPartOnRayWithIgnoreList(ray, { LocalPlayer.Character, Camera })
                    if not (hit and hit:IsDescendantOf(plr.Character)) then continue end
                end
                local sp, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local dist = (Vector2.new(sp.X, sp.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)).Magnitude
                    if isLevi(plr) then leviT = part end
                    if dist < bestDist then
                        bestDist = dist
                        best = part
                    end
                end
            end
        end
    end

    if Config.Levi.Priority and leviT then return leviT end
    return best
end

RunService.RenderStepped:Connect(function()
    if Config.Aim.Enabled and UserInputService:IsKeyDown(Config.Aim.Key) then
        local target = getTarget()
        if target then
            local predicted = target.Position + target.Velocity * Config.Aim.Prediction
            local newCF = CFrame.lookAt(Camera.CFrame.Position, predicted)
            Camera.CFrame = Camera.CFrame:Lerp(newCF, Config.Aim.Smooth)
        end
    end
end)

-- ============================================================
--  ESP
-- ============================================================

local espFolder = Instance.new("Folder")
espFolder.Name = "BH_ESP"
espFolder.Parent = game.CoreGui

local function createESP(plr)
    local char = plr.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") or espFolder:FindFirstChild(plr.Name) then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local levi = isLevi(plr)
    local color = levi and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(255, 60, 60)

    local box = Instance.new("BoxHandleAdornment")
    box.Name = plr.Name .. "_Box"
    box.Adornee = char.HumanoidRootPart
    box.Size = Vector3.new(4, 6, 4)
    box.AlwaysOnTop = true
    box.ZIndex = 5
    box.Transparency = 0.7
    box.Color3 = color
    box.Parent = espFolder

    local bill = Instance.new("BillboardGui")
    bill.Name = plr.Name .. "_Bill"
    bill.Size = UDim2.new(0, 200, 0, 60)
    bill.AlwaysOnTop = true
    bill.StudsOffset = Vector3.new(0, 3, 0)
    bill.Adornee = char.Head
    bill.Parent = espFolder

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Size = UDim2.new(1, 0, 0.4, 0)
    nameLbl.BackgroundTransparency = 1
    nameLbl.TextColor3 = color
    nameLbl.TextStrokeTransparency = 0
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 13
    nameLbl.Text = levi and ">>> LEVI <<<" or plr.Name
    nameLbl.Parent = bill

    local hpLbl = Instance.new("TextLabel")
    hpLbl.Size = UDim2.new(1, 0, 0.3, 0)
    hpLbl.Position = UDim2.new(0, 0, 0.4, 0)
    hpLbl.BackgroundTransparency = 1
    hpLbl.TextColor3 = Color3.fromRGB(0, 255, 0)
    hpLbl.TextStrokeTransparency = 0
    hpLbl.Font = Enum.Font.GothamBold
    hpLbl.TextSize = 12
    hpLbl.Text = "HP: " .. math.floor(hum.Health)
    hpLbl.Parent = bill

    local distLbl = Instance.new("TextLabel")
    distLbl.Size = UDim2.new(1, 0, 0.3, 0)
    distLbl.Position = UDim2.new(0, 0, 0.7, 0)
    distLbl.BackgroundTransparency = 1
    distLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    distLbl.TextStrokeTransparency = 0
    distLbl.Font = Enum.Font.GothamBold
    distLbl.TextSize = 11
    distLbl.Text = ""
    distLbl.Parent = bill

    local tracer = Instance.new("LineHandleAdornment")
    tracer.Name = plr.Name .. "_Tracer"
    tracer.Adornee = char.HumanoidRootPart
    tracer.Length = 0
    tracer.Thickness = 2
    tracer.AlwaysOnTop = true
    tracer.Color3 = color
    tracer.Parent = espFolder

    task.spawn(function()
        while espFolder:FindFirstChild(plr.Name .. "_Bill") do
            if not char.Parent or not char:FindFirstChild("HumanoidRootPart") then break end
            local hrp = char.HumanoidRootPart
            hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hpLbl.Text = "HP: " .. math.floor(hum.Health) end
            local dist = (hrp.Position - Camera.CFrame.Position).Magnitude
            distLbl.Text = math.floor(dist) .. "m"
            local sp, onScreen = Camera:WorldToViewportPoint(hrp.Position)
            if onScreen and Config.ESP.Tracer then
                local dir = (Vector2.new(sp.X, sp.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)).Magnitude
                tracer.Length = dir
                tracer.CFrame = CFrame.lookAt(Camera.CFrame.Position, hrp.Position)
            else
                tracer.Length = 0
            end
            RunService.RenderStepped:Wait()
        end
    end)
end

local function clearESP()
    espFolder:ClearAllChildren()
end

RunService.RenderStepped:Connect(function()
    if not Config.ESP.Enabled then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and not espFolder:FindFirstChild(plr.Name) then
            createESP(plr)
        end
    end
end)

-- ============================================================
--  MISC
-- ============================================================

RunService.RenderStepped:Connect(function()
    if not LocalPlayer.Character then return end
    local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    if Config.Misc.Fly then
        local move = Vector3.zero
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
        if move.Magnitude > 0 then
            hrp.CFrame = hrp.CFrame + move.Unit * 3
        end
    end

    if Config.Misc.Speed then hum.WalkSpeed = Config.Misc.SpeedValue end

    if Config.Misc.Noclip then
        for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if Config.Misc.InfJump and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

task.spawn(function()
    while task.wait(0.4) do
        if Config.Misc.Hitbox then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp.Size = Vector3.new(Config.Misc.HitboxSize, Config.Misc.HitboxSize, Config.Misc.HitboxSize)
                        hrp.Transparency = 1
                        hrp.CanCollide = false
                    end
                end
            end
        end
    end
end)

if Config.Misc.AntiAFK then
    LocalPlayer.Idled:Connect(function()
        local vim = game:GetService("VirtualInputManager")
        vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
        vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)
end

if Config.Misc.Fullbright then
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.Brightness = 2
    Lighting.FogEnd = 100000
end

-- ============================================================
--  ПРИВЯЗКА GUI К КОНФИГУ
-- ============================================================

-- Aimbot
addToggle(pages["Aimbot"], "Aimbot", Config.Aim.Enabled, function(v) Config.Aim.Enabled = v end)
addToggle(pages["Aimbot"], "Team Check", Config.Aim.TeamCheck, function(v) Config.Aim.TeamCheck = v end)
addToggle(pages["Aimbot"], "Wall Check", Config.Aim.WallCheck, function(v) Config.Aim.WallCheck = v end)
addSlider(pages["Aimbot"], "FOV", 50, 600, Config.Aim.FOV, function(v) Config.Aim.FOV = v end)
addSlider(pages["Aimbot"], "Smooth", 1, 50, math.floor(Config.Aim.Smooth * 100), function(v) Config.Aim.Smooth = v / 100 end)

-- ESP
addToggle(pages["ESP"], "ESP", Config.ESP.Enabled, function(v)
    Config.ESP.Enabled = v
    if not v then clearESP() end
end)
addToggle(pages["ESP"], "Box", Config.ESP.Box, function(v) Config.ESP.Box = v end)
addToggle(pages["ESP"], "Name", Config.ESP.Name, function(v) Config.ESP.Name = v end)
addToggle(pages["ESP"], "Health", Config.ESP.Health, function(v) Config.ESP.Health = v end)
addToggle(pages["ESP"], "Distance", Config.ESP.Distance, function(v) Config.ESP.Distance = v end)
addToggle(pages["ESP"], "Tracer", Config.ESP.Tracer, function(v) Config.ESP.Tracer = v end)

-- Misc
addToggle(pages["Misc"], "Fly", Config.Misc.Fly, function(v) Config.Misc.Fly = v end)
addToggle(pages["Misc"], "Speed", Config.Misc.Speed, function(v) Config.Misc.Speed = v end)
addSlider(pages["Misc"], "Speed Value", 16, 200, Config.Misc.SpeedValue, function(v) Config.Misc.SpeedValue = v end)
addToggle(pages["Misc"], "Noclip", Config.Misc.Noclip, function(v) Config.Misc.Noclip = v end)
addToggle(pages["Misc"], "Inf Jump", Config.Misc.InfJump, function(v) Config.Misc.InfJump = v end)
addToggle(pages["Misc"], "Hitbox Expand", Config.Misc.Hitbox, function(v) Config.Misc.Hitbox = v end)
addSlider(pages["Misc"], "Hitbox Size", 2, 20, Config.Misc.HitboxSize, function(v) Config.Misc.HitboxSize = v end)

-- Levi
addToggle(pages["Levi"], "Levi Priority", Config.Levi.Priority, function(v) Config.Levi.Priority = v end)

-- Обновление ESP при респавне
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(1)
        if Config.ESP.Enabled then createESP(plr) end
    end)
end)

for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= LocalPlayer then
        plr.CharacterAdded:Connect(function()
            task.wait(1)
            if Config.ESP.Enabled then createESP(plr) end
        end)
    end
end
