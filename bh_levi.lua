 --[[
    Steal a Brainrot | FIXED FARM V31
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    GodmodeEnabled = false,
    NoclipEnabled = false,
    SpeedEnabled = false,
    SpeedValue = 37.4,
    InfJumpEnabled = false,
    HitboxEnabled = false,
    HitboxSize = 12,
    AutoChaseEnabled = false,
    AimbotEnabled = false,
    AntiKnockback = false,
    FlySpeed = 50,
    AutoStealEnabled = false,
    ShowRing = false,
    StealDistance = 15,
    StealSpeed = 0.5
}

-- ============================================================
--  GUI
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "Fixed_Farm_V31"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 340, 0, 420)
main.Position = UDim2.new(0.5, -170, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 255, 100)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
title.Text = "  FIXED FARM V31"
title.TextColor3 = Color3.fromRGB(0, 255, 100)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 25, 0, 25)
minBtn.Position = UDim2.new(1, -60, 0, 5)
minBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
minBtn.Font = Enum.Font.GothamBold
minBtn.Parent = main
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 4)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 60, 0, 60)
floatBtn.Position = UDim2.new(0, 20, 0.5, -30)
floatBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
floatBtn.Text = "MENU"
floatBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
floatBtn.Font = Enum.Font.GothamBlack
floatBtn.Visible = false
floatBtn.Parent = gui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(1, 0)

minBtn.MouseButton1Click:Connect(function() main.Visible = false; floatBtn.Visible = true end)
floatBtn.MouseButton1Click:Connect(function() main.Visible = true; floatBtn.Visible = false end)

local function createToggle(text, default, yPos, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    frame.Parent = main
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 50, 0, 22)
    btn.Position = UDim2.new(1, -55, 0.5, -11)
    btn.BackgroundColor3 = default and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = default and Color3.fromRGB(0,0,0) or Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        btn.TextColor3 = state and Color3.fromRGB(0,0,0) or Color3.fromRGB(255, 255, 255)
        callback(state)
    end)
end

createToggle("Godmode (Бессмертие)", Config.GodmodeEnabled, 45, function(v) Config.GodmodeEnabled = v end)
createToggle("Noclip", Config.NoclipEnabled, 85, function(v) Config.NoclipEnabled = v end)
createToggle("Speed Hack", Config.SpeedEnabled, 125, function(v) Config.SpeedEnabled = v end)
createToggle("Infinite Jump", Config.InfJumpEnabled, 165, function(v) Config.InfJumpEnabled = v end)
createToggle("Auto-Chase (Полет)", Config.AutoChaseEnabled, 205, function(v) Config.AutoChaseEnabled = v end)
createToggle("Aimbot (Удар)", Config.AimbotEnabled, 245, function(v) Config.AimbotEnabled = v end)
createToggle("Anti-Knockback", Config.AntiKnockback, 285, function(v) Config.AntiKnockback = v end)

local gearBtn = Instance.new("TextButton")
gearBtn.Size = UDim2.new(1, -20, 0, 35)
gearBtn.Position = UDim2.new(0, 10, 0, 330)
gearBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
gearBtn.Text = "⚙️ Настройки Авто-Кражи"
gearBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
gearBtn.Font = Enum.Font.GothamBlack
gearBtn.Parent = main
Instance.new("UICorner", gearBtn).CornerRadius = UDim.new(0, 6)

local subMenu = Instance.new("Frame")
subMenu.Size = UDim2.new(0, 320, 0, 300)
subMenu.Position = UDim2.new(0.5, -160, 0.5, -150)
subMenu.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
subMenu.Visible = false
subMenu.Parent = gui
Instance.new("UICorner", subMenu).CornerRadius = UDim.new(0, 10)
local subStroke = Instance.new("UIStroke", subMenu)
subStroke.Color = Color3.fromRGB(255, 170, 0)

local subTitle = Instance.new("TextLabel")
subTitle.Size = UDim2.new(1, 0, 0, 30)
subTitle.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
subTitle.Text = "Настройки Авто-Кражи"
subTitle.TextColor3 = Color3.fromRGB(255, 170, 0)
subTitle.Font = Enum.Font.GothamBold
subTitle.Parent = subMenu
Instance.new("UICorner", subTitle).CornerRadius = UDim.new(0, 10)

local backBtn = Instance.new("TextButton")
backBtn.Size = UDim2.new(0, 25, 0, 25)
backBtn.Position = UDim2.new(1, -30, 0, 2.5)
backBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
backBtn.Text = "<"
backBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
backBtn.Font = Enum.Font.GothamBold
backBtn.Parent = subMenu
Instance.new("UICorner", backBtn).CornerRadius = UDim.new(0, 4)

local function createSubToggle(text, default, yPos, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    frame.Parent = subMenu
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 50, 0, 22)
    btn.Position = UDim2.new(1, -55, 0.5, -11)
    btn.BackgroundColor3 = default and Color3.fromRGB(255, 170, 0) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = default and Color3.fromRGB(0,0,0) or Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(255, 170, 0) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        btn.TextColor3 = state and Color3.fromRGB(0,0,0) or Color3.fromRGB(255, 255, 255)
        callback(state)
    end)
end

createSubToggle("Auto-Steal (Кража)", Config.AutoStealEnabled, 45, function(v) Config.AutoStealEnabled = v end)
createSubToggle("Индикатор (Круг)", Config.ShowRing, 85, function(v) Config.ShowRing = v end)

local distLabel = Instance.new("TextLabel")
distLabel.Size = UDim2.new(1, -20, 0, 25)
distLabel.Position = UDim2.new(0, 10, 0, 135)
distLabel.BackgroundTransparency = 1
distLabel.Text = "Дистанция: " .. Config.StealDistance .. " м"
distLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
distLabel.Font = Enum.Font.GothamBold
distLabel.Parent = subMenu

local distBar = Instance.new("Frame")
distBar.Size = UDim2.new(1, -20, 0, 6)
distBar.Position = UDim2.new(0, 10, 0, 160)
distBar.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
distBar.Parent = subMenu
Instance.new("UICorner", distBar).CornerRadius = UDim.new(1, 0)

local distFill = Instance.new("Frame")
distFill.Size = UDim2.new(Config.StealDistance / 50, 0, 1, 0)
distFill.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
distFill.Parent = distBar
Instance.new("UICorner", distFill).CornerRadius = UDim.new(1, 0)

local timeLabel = Instance.new("TextLabel")
timeLabel.Size = UDim2.new(1, -20, 0, 25)
timeLabel.Position = UDim2.new(0, 10, 0, 180)
timeLabel.BackgroundTransparency = 1
timeLabel.Text = "Время кражи: 0.5 сек"
timeLabel.TextColor3 = Color3.fromRGB(255, 150, 0)
timeLabel.Font = Enum.Font.GothamBold
timeLabel.Parent = subMenu

local timeBar = Instance.new("Frame")
timeBar.Size = UDim2.new(1, -20, 0, 6)
timeBar.Position = UDim2.new(0, 10, 0, 205)
timeBar.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
timeBar.Parent = subMenu
Instance.new("UICorner", timeBar).CornerRadius = UDim.new(1, 0)

local timeFill = Instance.new("Frame")
timeFill.Size = UDim2.new((Config.StealSpeed - 0.1) / (5 - 0.1), 0, 1, 0)
timeFill.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
timeFill.Parent = timeBar
Instance.new("UICorner", timeFill).CornerRadius = UDim.new(1, 0)

gearBtn.MouseButton1Click:Connect(function() main.Visible = false; subMenu.Visible = true end)
backBtn.MouseButton1Click:Connect(function() subMenu.Visible = false; main.Visible = true end)

local dragging = nil
distBar.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = "dist" end end)
timeBar.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = "time" end end)

UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = nil end end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        if dragging == "dist" then
            local relX = math.clamp((input.Position.X - distBar.AbsolutePosition.X) / distBar.AbsoluteSize.X, 0, 1)
            Config.StealDistance = math.floor(5 + (50 - 5) * relX)
            distFill.Size = UDim2.new(relX, 0, 1, 0)
            distLabel.Text = "Дистанция: " .. Config.StealDistance .. " м"
        elseif dragging == "time" then
            local relX = math.clamp((input.Position.X - timeBar.AbsolutePosition.X) / timeBar.AbsoluteSize.X, 0, 1)
            Config.StealSpeed = math.floor((0.1 + (5 - 0.1) * relX) * 10) / 10
            timeFill.Size = UDim2.new(relX, 0, 1, 0)
            timeLabel.Text = "Время кражи: " .. Config.StealSpeed .. " сек (" .. (Config.StealSpeed * 1000) .. " мс)"
        end
    end
end)

local ring = Instance.new("Part")
ring.Name = "StealRing"
ring.Shape = Enum.PartType.Cylinder
ring.Anchored = true
ring.CanCollide = false
ring.Transparency = 1
ring.Color = Color3.fromRGB(255, 255, 0)
ring.Size = Vector3.new(0.1, Config.StealDistance * 2, Config.StealDistance * 2)
ring.Parent = workspace

-- ============================================================
--  ЛОГИКА
-- ============================================================

-- 1. GODMODE (Бессмертие)
task.spawn(function()
    while task.wait(0.1) do
        if Config.GodmodeEnabled and LocalPlayer.Character then
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.MaxHealth = 100
                hum.Health = 100
                -- Блокировка смерти
                if hum.Health < 1 then
                    hum.Health = 100
                end
            end
        end
    end
end)

-- 2. NOCLIP
RunService.Stepped:Connect(function()
    if Config.NoclipEnabled and LocalPlayer.Character then
        for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
        end
    end
end)

-- 3. SPEED HACK
RunService.RenderStepped:Connect(function()
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum and Config.SpeedEnabled then hum.WalkSpeed = Config.SpeedValue end
    end
end)

-- 4. INFINITE JUMP
UserInputService.JumpRequest:Connect(function()
    if Config.InfJumpEnabled and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- 5. ИНДИКАТОР
RunService.RenderStepped:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        if Config.ShowRing then
            ring.CFrame = CFrame.new(hrp.Position - Vector3.new(0, 2.5, 0)) * CFrame.Angles(0, 0, math.rad(90))
            ring.Size = Vector3.new(0.1, Config.StealDistance * 2, Config.StealDistance * 2)
            ring.Transparency = 0.5
        else
            ring.Transparency = 1
        end
    end
end)

-- 6. АНТИ-ОТДАЧА (Мягкая, без багов)
RunService.Heartbeat:Connect(function()
    if Config.AntiKnockback and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local vel = hrp.AssemblyLinearVelocity
            -- Если скорость слишком высокая (нас откинуло), гасим её
            if vel.Magnitude > 30 then
                hrp.AssemblyLinearVelocity = Vector3.new(vel.X * 0.1, vel.Y, vel.Z * 0.1)
            end
        end
    end
end)

-- 7. АВТО-КРАЖА (Безопасный цикл)
task.spawn(function()
    while task.wait(0.1) do
        if Config.AutoStealEnabled and LocalPlayer.Character then
            local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("BasePart") then
                        local name = string.lower(obj.Name)
                        if string.find(name, "brainrot") or string.find(name, "item") then
                            local dist = (hrp.Position - obj.Position).Magnitude
                            if dist <= Config.StealDistance then
                                task.wait(Config.StealSpeed)
                                if obj.Parent then
                                    firetouchinterest(hrp, obj, 0)
                                    task.wait(0.05)
                                    firetouchinterest(hrp, obj, 1)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- 8. АВТО-ПОЛЕТ (Плавный)
task.spawn(function()
    while task.wait(0.1) do
        if Config.AutoChaseEnabled and LocalPlayer.Character then
            local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local target = nil
                local minDist = 50
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                        local dist = (hrp.Position - plr.Character.HumanoidRootPart.Position).Magnitude
                        if dist < minDist then
                            minDist = dist
                            target = plr.Character.HumanoidRootPart
                        end
                    end
                end
                
                if target and minDist > 5 then
                    hrp.CFrame = hrp.CFrame:Lerp(CFrame.new(target.Position + Vector3.new(0, 2, 0)), 0.2)
                end
            end
        end
    end
end)
