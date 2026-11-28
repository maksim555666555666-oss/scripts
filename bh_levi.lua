--[[
    BH + Levi | POWERFUL AUTO FARM V4
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    Aim = { Enabled = true, Key = Enum.KeyCode.E, FOV = 300, Smooth = 0.35, TeamCheck = false, Prediction = 0.16, Part = "Head", Silent = true, AutoShoot = true },
    ESP = { Enabled = true, Box = true, Name = true, Health = true, Distance = true, Tracer = true, Levi = true },
    Misc = { Fly = false, Speed = false, SpeedValue = 65, Noclip = false, InfJump = true, AntiAFK = true, Fullbright = true, Hitbox = true, HitboxSize = 8 },
    Farm = { AutoChest = false, SpeedDelay = 0.1, ReturnBack = true, ScanRadius = 10000 },
    Levi = { Priority = true, Name = "levi" }
}

-- ============================================================
--  GUI
-- ============================================================

local function createGUI()
    local gui = Instance.new("ScreenGui")
    gui.Name = "BH_Levi_Hub_V4"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.Parent = game.CoreGui

    local main = Instance.new("Frame")
    main.Size = UDim2.new(0, 520, 0, 360)
    main.Position = UDim2.new(0.5, -260, 0.5, -180)
    main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
    main.Active = true
    main.Draggable = true
    main.Parent = gui
    Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 170, 0)
    stroke.Thickness = 2
    stroke.Parent = main

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 40)
    title.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    title.Text = "  BH + LEVI  |  MEGA FARM"
    title.TextColor3 = Color3.fromRGB(255, 170, 0)
    title.TextSize = 16
    title.Font = Enum.Font.GothamBlack
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = main
    Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 30, 0, 30)
    close.Position = UDim2.new(1, -35, 0, 5)
    close.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    close.Text = "X"
    close.TextColor3 = Color3.fromRGB(255, 255, 255)
    close.Font = Enum.Font.GothamBold
    close.Parent = main
    Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)
    close.MouseButton1Click:Connect(function() gui:Destroy() end)

    local tabFrame = Instance.new("Frame")
    tabFrame.Size = UDim2.new(0, 120, 1, -40)
    tabFrame.Position = UDim2.new(0, 0, 0, 40)
    tabFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    tabFrame.Parent = main

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -120, 1, -40)
    content.Position = UDim2.new(0, 120, 0, 40)
    content.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
    content.Parent = main

    local tabs = {}
    local tabNames = { "Auto Farm", "Aimbot", "ESP", "Misc" }
    local pages = {}

    local function selectTab(name)
        for n, p in pairs(pages) do p.Visible = (n == name) end
        for n, b in pairs(tabs) do
            b.BackgroundColor3 = (n == name) and Color3.fromRGB(255, 170, 0) or Color3.fromRGB(20, 20, 25)
            b.TextColor3 = (n == name) and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(150, 150, 160)
        end
    end

    for i, name in ipairs(tabNames) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -10, 0, 36)
        btn.Position = UDim2.new(0, 5, 0, 5 + (i - 1) * 42)
        btn.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(150, 150, 160)
        btn.TextSize = 12
        btn.Font = Enum.Font.GothamBold
        btn.Parent = tabFrame
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

        local page = Instance.new("ScrollingFrame")
        page.Size = UDim2.new(1, -10, 1, -10)
        page.Position = UDim2.new(0, 5, 0, 5)
        page.BackgroundTransparency = 1
        page.AutomaticCanvasSize = Enum.AutomaticSize.Y
        page.ScrollBarThickness = 3
        page.Visible = (i == 1)
        page.Parent = content
        pages[name] = page

        btn.MouseButton1Click:Connect(function() selectTab(name) end)
        tabs[name] = btn
    end
    selectTab("Auto Farm")

    local function addToggle(page, text, default, callback)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -10, 0, 36)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        frame.Parent = page
        Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -60, 1, 0)
        lbl.Position = UDim2.new(0, 10, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = text
        lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
        lbl.TextSize = 12
        lbl.Font = Enum.Font.GothamBold
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = frame

        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 50, 0, 22)
        btn.Position = UDim2.new(1, -55, 0.5, -11)
        btn.BackgroundColor3 = default and Color3.fromRGB(255, 170, 0) or Color3.fromRGB(45, 45, 50)
        btn.Text = default and "ON" or "OFF"
        btn.TextColor3 = default and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
        btn.TextSize = 11
        btn.Font = Enum.Font.GothamBold
        btn.Parent = frame
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

        local state = default
        btn.MouseButton1Click:Connect(function()
            state = not state
            btn.BackgroundColor3 = state and Color3.fromRGB(255, 170, 0) or Color3.fromRGB(45, 45, 50)
            btn.Text = state and "ON" or "OFF"
            btn.TextColor3 = state and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
            callback(state)
        end)
    end

    local function addSlider(page, text, min, max, default, callback)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -10, 0, 56)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        frame.Parent = page
        Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -20, 0, 20)
        lbl.Position = UDim2.new(0, 10, 0, 4)
        lbl.BackgroundTransparency = 1
        lbl.Text = text .. ": " .. default
        lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
        lbl.TextSize = 12
        lbl.Font = Enum.Font.GothamBold
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = frame

        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(1, -20, 0, 6)
        bar.Position = UDim2.new(0, 10, 0, 34)
        bar.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
        bar.Parent = frame
        Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

        local fill = Instance.new("Frame")
        fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        fill.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
        fill.Parent = bar
        Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

        local dragging = false
        bar.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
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

    return gui, pages, addToggle, addSlider
end

local gui, pages, addToggle, addSlider = createGUI()

-- ============================================================
--  POWERFUL AUTO FARM (MEGA)
-- ============================================================

task.spawn(function()
    while task.wait(Config.Farm.SpeedDelay) do
        if Config.Farm.AutoChest and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            local origPos = hrp.CFrame
            
            -- Сканируем ВСЕ объекты на карте, даже скрытые
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") then
                    local name = string.lower(obj.Name)
                    if string.find(name, "chest") or string.find(name, "crate") or string.find(name, "box") or string.find(name, "reward") then
                        if obj.Transparency < 1 or obj.Parent:IsA("Model") then
                            local dist = (hrp.Position - obj.Position).Magnitude
                            if dist <= Config.Farm.ScanRadius then
                                -- Телепорт прямо к сундуку
                                hrp.CFrame = obj.CFrame + Vector3.new(0, 3, 0)
                                task.wait(0.05)
                                -- Мгновенный подбор (физическое касание)
                                firetouchinterest(hrp, obj, 0)
                                firetouchinterest(hrp, obj, 1)
                                task.wait(0.05)
                            end
                        end
                    end
                end
            end
            
            -- Возврат на исходную точку
            if Config.Farm.ReturnBack then
                task.wait(0.1)
                hrp.CFrame = origPos
            end
        end
    end
end)

-- ============================================================
--  AIMBOT / SILENT AIM
-- ============================================================

local function isLevi(plr) return plr.Name:lower():find(Config.Levi.Name) ~= nil end

local function getTarget()
    local best, bestDist = nil, Config.Aim.FOV
    local leviT = nil

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            local part = plr.Character:FindFirstChild(Config.Aim.Part) or plr.Character:FindFirstChild("HumanoidRootPart")
            if hum and part and hum.Health > 0 then
                if Config.Aim.TeamCheck and plr.Team == LocalPlayer.Team then continue end
                local sp, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local dist = (Vector2.new(sp.X, sp.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)).Magnitude
                    if isLevi(plr) then leviT = part end
                    if dist < bestDist then bestDist = dist; best = part end
                end
            end
        end
    end
    if Config.Levi.Priority and leviT then return leviT end
    return best
end

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    if (method == "Fire" or method == "InvokeServer") and Config.Aim.Silent and Config.Aim.Enabled then
        if UserInputService:IsKeyDown(Config.Aim.Key) or Config.Aim.AutoShoot then
            local target = getTarget()
            if target then
                local args = {...}
                if args[1] and typeof(args[1]) == "CFrame" then
                    args[1] = CFrame.new(Camera.CFrame.Position, target.Position)
                elseif args[2] and typeof(args[2]) == "Vector3" then
                    args[2] = target.Position
                end
                return oldNamecall(self, unpack(args))
            end
        end
    end
    return oldNamecall(self, ...)
end)

RunService.RenderStepped:Connect(function()
    if Config.Aim.Enabled and UserInputService:IsKeyDown(Config.Aim.Key) and not Config.Aim.Silent then
        local target = getTarget()
        if target then
            local predicted = target.Position + target.Velocity * Config.Aim.Prediction
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(Camera.CFrame.Position, predicted), Config.Aim.Smooth)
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
    local color = levi and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(255, 170, 0)

    local box = Instance.new("BoxHandleAdornment")
    box.Name = plr.Name .. "_Box"
    box.Adornee = char.HumanoidRootPart
    box.Size = Vector3.new(4, 6, 4)
    box.AlwaysOnTop = true
    box.Transparency = 0.5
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
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 13
    nameLbl.Text = levi and ">>> LEVI <<<" or plr.Name
    nameLbl.Parent = bill

    local hpLbl = Instance.new("TextLabel")
    hpLbl.Size = UDim2.new(1, 0, 0.3, 0)
    hpLbl.Position = UDim2.new(0, 0, 0.4, 0)
    hpLbl.BackgroundTransparency = 1
    hpLbl.TextColor3 = Color3.fromRGB(0, 255, 0)
    hpLbl.Font = Enum.Font.GothamBold
    hpLbl.TextSize = 12
    hpLbl.Text = "HP: " .. math.floor(hum.Health)
    hpLbl.Parent = bill

    task.spawn(function()
        while espFolder:FindFirstChild(plr.Name .. "_Bill") do
            if not char.Parent or not char:FindFirstChild("HumanoidRootPart") then break end
            hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hpLbl.Text = "HP: " .. math.floor(hum.Health) end
            RunService.RenderStepped:Wait()
        end
    end)
end

local function clearESP() espFolder:ClearAllChildren() end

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
        if move.Magnitude > 0 then hrp.CFrame += move.Unit * 3 end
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
--  ПРИВЯЗКА GUI
-- ============================================================

-- Auto Farm
addToggle(pages["Auto Farm"], "MEGA Auto Farm", Config.Farm.AutoChest, function(v) Config.Farm.AutoChest = v end)
addToggle(pages["Auto Farm"], "Return Back", Config.Farm.ReturnBack, function(v) Config.Farm.ReturnBack = v end)
addSlider(pages["Auto Farm"], "Farm Speed (sec)", 0.05, 2, 0.1, function(v) Config.Farm.SpeedDelay = v end)
addSlider(pages["Auto Farm"], "Scan Radius", 100, 10000, 10000, function(v) Config.Farm.ScanRadius = v end)

-- Aimbot
addToggle(pages["Aimbot"], "Silent Aim", Config.Aim.Silent, function(v) Config.Aim.Silent = v end)
addToggle(pages["Aimbot"], "Auto Shoot", Config.Aim.AutoShoot, function(v) Config.Aim.AutoShoot = v end)
addToggle(pages["Aimbot"], "Team Check", Config.Aim.TeamCheck, function(v) Config.Aim.TeamCheck = v end)
addSlider(pages["Aimbot"], "FOV", 50, 600, Config.Aim.FOV, function(v) Config.Aim.FOV = v end)
addSlider(pages["Aimbot"], "Smooth", 1, 50, math.floor(Config.Aim.Smooth * 100), function(v) Config.Aim.Smooth = v / 100 end)
addToggle(pages["Aimbot"], "Levi Priority", Config.Levi.Priority, function(v) Config.Levi.Priority = v end)

-- ESP
addToggle(pages["ESP"], "ESP", Config.ESP.Enabled, function(v) Config.ESP.Enabled = v; if not v then clearESP() end end)
addToggle(pages["ESP"], "Box", Config.ESP.Box, function(v) Config.ESP.Box = v end)
addToggle(pages["ESP"], "Name", Config.ESP.Name, function(v) Config.ESP.Name = v end)
addToggle(pages["ESP"], "Health", Config.ESP.Health, function(v) Config.ESP.Health = v end)

-- Misc
addToggle(pages["Misc"], "Fly", Config.Misc.Fly, function(v) Config.Misc.Fly = v end)
addToggle(pages["Misc"], "Speed", Config.Misc.Speed, function(v) Config.Misc.Speed = v end)
addSlider(pages["Misc"], "Speed Value", 16, 200, Config.Misc.SpeedValue, function(v) Config.Misc.SpeedValue = v end)
addToggle(pages["Misc"], "Noclip", Config.Misc.Noclip, function(v) Config.Misc.Noclip = v end)
addToggle(pages["Misc"], "Inf Jump", Config.Misc.InfJump, function(v) Config.Misc.InfJump = v end)
addToggle(pages["Misc"], "Hitbox Expand", Config.Misc.Hitbox, function(v) Config.Misc.Hitbox = v end)
addSlider(pages["Misc"], "Hitbox Size", 2, 20, Config.Misc.HitboxSize, function(v) Config.Misc.HitboxSize = v end)
