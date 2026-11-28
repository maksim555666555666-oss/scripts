--[[
    Steal a Brainrot | GODMODE DUEL V2
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    SpeedEnabled = true,
    SpeedValue = 85, -- Очень быстро
    FlyEnabled = false,
    FlySpeed = 50,
    HitboxEnabled = true,
    HitboxSize = 15,
    KillAuraEnabled = true,
    AuraRange = 15,
    DesyncEnabled = true,
    AntiKnockback = true
}

-- ============================================================
--  GUI
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "Godmode_Duel_V2"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 360)
main.Position = UDim2.new(0.5, -160, 0.5, -180)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(255, 0, 100)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
title.Text = "  GODMODE DUEL V2"
title.TextColor3 = Color3.fromRGB(255, 0, 100)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 100)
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
    btn.BackgroundColor3 = default and Color3.fromRGB(255, 0, 100) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(255, 0, 100) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

createToggle("Speed Hack", Config.SpeedEnabled, 45, function(v) Config.SpeedEnabled = v end)
createToggle("Fly / Bhop", Config.FlyEnabled, 85, function(v) Config.FlyEnabled = v end)
createToggle("Hitbox Expander", Config.HitboxEnabled, 125, function(v) Config.HitboxEnabled = v end)
createToggle("Kill Aura", Config.KillAuraEnabled, 165, function(v) Config.KillAuraEnabled = v end)
createToggle("Desync / Evade", Config.DesyncEnabled, 205, function(v) Config.DesyncEnabled = v end)
createToggle("Anti-Knockback", Config.AntiKnockback, 245, function(v) Config.AntiKnockback = v end)

-- ============================================================
--  МЕГА-ЛОГИКА
-- ============================================================

-- Спидхак и Анти-отдача
RunService.RenderStepped:Connect(function()
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        
        if hum and hrp then
            if Config.SpeedEnabled then
                hum.WalkSpeed = Config.SpeedValue
            end

            if Config.AntiKnockback then
                if hrp.AssemblyLinearVelocity.Magnitude > 30 then
                    hrp.AssemblyLinearVelocity = Vector3.zero
                end
            end
        end
    end
end)

-- Fly (Полет)
RunService.RenderStepped:Connect(function()
    if Config.FlyEnabled and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hrp and hum then
            hrp.Velocity = Vector3.new(0, 0, 0)
            hum.HipHeight = 10
            
            local moveDir = Vector3.new()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += Camera.CFrame.RightVector end
            
            if moveDir.Magnitude > 0 then
                hrp.CFrame += moveDir.Unit * (Config.FlySpeed / 10)
            end
        end
    end
end)

-- Hitbox Expander (Мега-размер)
task.spawn(function()
    while task.wait(0.1) do
        if Config.HitboxEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp.Size = Vector3.new(Config.HitboxSize, Config.HitboxSize, Config.HitboxSize)
                        hrp.Transparency = 0.7
                        hrp.CanCollide = false
                    end
                end
            end
        end
    end
end)

-- Kill Aura (Авто-удар)
task.spawn(function()
    while task.wait(0.1) do
        if Config.KillAuraEnabled and LocalPlayer.Character then
            local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer and plr.Character then
                        local targetHrp = plr.Character:FindFirstChild("HumanoidRootPart")
                        if targetHrp and (hrp.Position - targetHrp.Position).Magnitude < Config.AuraRange then
                            -- Имитация удара (нужно подстроить под игру)
                            if LocalPlayer.Character:FindFirstChildOfClass("Tool") then
                                LocalPlayer.Character:FindFirstChildOfClass("Tool"):Activate()
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- Desync (Рассинхрон координат для защиты)
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    
    if Config.DesyncEnabled and method == "FireServer" then
        local args = {...}
        -- Подмена координат на 5 метров в сторону, чтобы враг мазал
        if args[1] and typeof(args[1]) == "CFrame" then
            local offset = Vector3.new(math.random(-5, 5), math.random(0, 3), math.random(-5, 5))
            args[1] = args[1] + offset
        end
        return oldNamecall(self, unpack(args))
    end
    
    return oldNamecall(self, ...)
end) 
