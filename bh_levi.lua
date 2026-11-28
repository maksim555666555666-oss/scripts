--[[
    Steal a Brainrot | DUEL FIGHTER V21
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    SpeedEnabled = true,
    SpeedValue = 37.4, -- Строго по твоему запросу
    InfJumpEnabled = true,
    HitboxEnabled = true,
    HitboxSize = 12,
    AutoChaseEnabled = true, -- Лететь за игроком при ударе
    AimbotEnabled = true,
    AntiKnockback = true -- Стоять при стане/ударе
}

-- ============================================================
--  GUI
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "Duel_Fighter_V21"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 320)
main.Position = UDim2.new(0.5, -160, 0.5, -160)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 150, 255)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
title.Text = "  DUEL FIGHTER V21"
title.TextColor3 = Color3.fromRGB(0, 150, 255)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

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
    btn.BackgroundColor3 = default and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

createToggle("Speed Hack (37.4)", Config.SpeedEnabled, 45, function(v) Config.SpeedEnabled = v end)
createToggle("Infinite Jump", Config.InfJumpEnabled, 85, function(v) Config.InfJumpEnabled = v end)
createToggle("Hitbox Expander", Config.HitboxEnabled, 125, function(v) Config.HitboxEnabled = v end)
createToggle("Auto-Chase (Лететь за врагом)", Config.AutoChaseEnabled, 165, function(v) Config.AutoChaseEnabled = v end)
createToggle("Aimbot (Авто-удар)", Config.AimbotEnabled, 205, function(v) Config.AimbotEnabled = v end)
createToggle("Anti-Knockback (Не падать)", Config.AntiKnockback, 245, function(v) Config.AntiKnockback = v end)

-- ============================================================
--  МЕГА-ЛОГИКА (ПОЛНОСТЬЮ ПЕРЕПИСАНА)
-- ============================================================

-- Спидхак и Анти-отдача (Фиксация позиции)
RunService.RenderStepped:Connect(function()
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        
        if hum and hrp then
            -- Спидхак ровно 37.4
            if Config.SpeedEnabled then
                hum.WalkSpeed = Config.SpeedValue
            end

            -- Жесткий Анти-Кнокбэк (стоим как вкопанные при ударе и стане)
            if Config.AntiKnockback then
                -- Если игра пытается нас откинуть или уронить
                if hrp.AssemblyLinearVelocity.Magnitude > 5 then
                    hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
                end
                -- Принудительно держим равновесие (чтобы не падать от медузы)
                hum.PlatformStand = false
                hrp.CFrame = CFrame.new(hrp.Position) 
            end
        end
    end
end)

-- Бесконечный прыжок
UserInputService.JumpRequest:Connect(function()
    if Config.InfJumpEnabled and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- Hitbox Expander
task.spawn(function()
    while task.wait(0.1) do
        if Config.HitboxEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp.Size = Vector3.new(Config.HitboxSize, Config.HitboxSize, Config.HitboxSize)
                        hrp.Transparency = 0.5
                        hrp.CanCollide = false
                    end
                end
            end
        end
    end
end)

-- Аимбот с преследованием (Auto-Chase)
task.spawn(function()
    while task.wait(0.1) do
        if (Config.AimbotEnabled or Config.AutoChaseEnabled) and LocalPlayer.Character then
            local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            
            if hrp and hum then
                local target = nil
                local minDist = 25 -- Радиус поиска врага

                -- Ищем ближайшего врага
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer and plr.Character then
                        local targetHrp = plr.Character:FindFirstChild("HumanoidRootPart")
                        if targetHrp then
                            local dist = (hrp.Position - targetHrp.Position).Magnitude
                            if dist < minDist then
                                minDist = dist
                                target = targetHrp
                            end
                        end
                    end
                end

                if target then
                    -- 1. Физически летим (тянемся) к игроку, чтобы нанести удар
                    if Config.AutoChaseEnabled then
                        local direction = (target.Position - hrp.Position).Unit
                        hrp.AssemblyLinearVelocity = direction * 35 -- Скорость преследования
                    end

                    -- 2. Наносим удар
                    if Config.AimbotEnabled and minDist <= 15 then
                        if LocalPlayer.Character:FindFirstChildOfClass("Tool") then
                            LocalPlayer.Character:FindFirstChildOfClass("Tool"):Activate()
                        end
                    end
                end
            end
        end
    end
end)
