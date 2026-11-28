--[[
    BH + Levi | FLIGHT FARM V16 (Noclip + Speed)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

-- ============================================================
--  GUI
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "Flight_Farm_V16"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 340)
main.Position = UDim2.new(0.5, -160, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 255, 128)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
title.Text = "  FLIGHT FARM V16"
title.TextColor3 = Color3.fromRGB(0, 255, 128)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 25, 0, 25)
minimizeBtn.Position = UDim2.new(1, -30, 0, 2.5)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = main
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 4)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -58, 0, 2.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)

local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 50, 0, 50)
floatBtn.Position = UDim2.new(0, 20, 0.5, -25)
floatBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 128)
floatBtn.Text = "FARM"
floatBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
floatBtn.Font = Enum.Font.GothamBlack
floatBtn.Visible = false
floatBtn.Parent = gui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(1, 0)

minimizeBtn.MouseButton1Click:Connect(function() main.Visible = false; floatBtn.Visible = true end)
floatBtn.MouseButton1Click:Connect(function() main.Visible = true; floatBtn.Visible = false end)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Настройка скорости полета
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0, 260, 0, 20)
speedLabel.Position = UDim2.new(0, 30, 0, 40)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Скорость полета: 150"
speedLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = main

local speedBar = Instance.new("Frame")
speedBar.Size = UDim2.new(0, 260, 0, 6)
speedBar.Position = UDim2.new(0, 30, 0, 65)
speedBar.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
speedBar.Parent = main
Instance.new("UICorner", speedBar).CornerRadius = UDim.new(1, 0)

local speedFill = Instance.new("Frame")
speedFill.Size = UDim2.new(0.5, 0, 1, 0)
speedFill.BackgroundColor3 = Color3.fromRGB(0, 255, 128)
speedFill.Parent = speedBar
Instance.new("UICorner", speedFill).CornerRadius = UDim.new(1, 0)

local flySpeed = 150
local dragging = false

speedBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local relX = math.clamp((input.Position.X - speedBar.AbsolutePosition.X) / speedBar.AbsoluteSize.X, 0.1, 1)
        flySpeed = math.floor(50 + (300 - 50) * relX)
        speedFill.Size = UDim2.new(relX, 0, 1, 0)
        speedLabel.Text = "Скорость полета: " .. flySpeed
    end
end)

-- Кнопка фарма
local farmBtn = Instance.new("TextButton")
farmBtn.Size = UDim2.new(0, 260, 0, 45)
farmBtn.Position = UDim2.new(0, 30, 0, 85)
farmBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
farmBtn.Text = "ВКЛЮЧИТЬ ПОЛЕТНЫЙ ФАРМ"
farmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
farmBtn.Font = Enum.Font.GothamBold
farmBtn.Parent = main
Instance.new("UICorner", farmBtn).CornerRadius = UDim.new(0, 6)

local farmStatus = Instance.new("TextLabel")
farmStatus.Size = UDim2.new(0, 260, 0, 25)
farmStatus.Position = UDim2.new(0, 30, 0, 140)
farmStatus.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
farmStatus.Text = "ФАРМ: ВЫКЛЮЧЕН"
farmStatus.TextColor3 = Color3.fromRGB(255, 100, 100)
farmStatus.Font = Enum.Font.GothamBold
farmStatus.TextSize = 12
farmStatus.Parent = main
Instance.new("UICorner", farmStatus).CornerRadius = UDim.new(0, 4)

local playerStatus = Instance.new("TextLabel")
playerStatus.Size = UDim2.new(0, 260, 0, 25)
playerStatus.Position = UDim2.new(0, 30, 0, 175)
playerStatus.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
playerStatus.Text = "СТАТУС: ОЖИДАНИЕ"
playerStatus.TextColor3 = Color3.fromRGB(255, 255, 100)
playerStatus.Font = Enum.Font.GothamBold
playerStatus.TextSize = 12
playerStatus.Parent = main
Instance.new("UICorner", playerStatus).CornerRadius = UDim.new(0, 4)

local statusLog = Instance.new("TextLabel")
statusLog.Size = UDim2.new(1, 0, 0, 30)
statusLog.Position = UDim2.new(0, 0, 0, 220)
statusLog.BackgroundTransparency = 1
statusLog.Text = "Лог: Ожидание"
statusLog.TextColor3 = Color3.fromRGB(150, 150, 150)
statusLog.Font = Enum.Font.Gotham
statusLog.TextSize = 11
statusLog.Parent = main

-- ============================================================
--  ЛОГИКА ПОЛЕТА + NOCLIP
-- ============================================================

local isFarming = false
local chestQueue = {}
local isProcessing = false

local function addChestToQueue(obj)
    if not obj or not obj:IsA("BasePart") then return end
    local name = string.lower(obj.Name)
    if string.find(name, "chest") or string.find(name, "crate") or string.find(name, "box") or string.find(name, "reward") then
        table.insert(chestQueue, obj)
    end
end

-- Noclip цикл (отключает коллизии у персонажа)
task.spawn(function()
    while task.wait(0.1) do
        if isFarming and LocalPlayer.Character then
            for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") and v.CanCollide then
                    v.CanCollide = false
                end
            end
        end
    end
end)

local function processQueue()
    if isProcessing then return end
    isProcessing = true

    while #chestQueue > 0 and isFarming do
        local chest = table.remove(chestQueue, 1)
        
        if chest and chest.Parent and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            statusLog.Text = "Лог: Летим к " .. chest.Name
            
            local originalGravity = workspace.Gravity
            workspace.Gravity = 0
            
            local targetPos = chest.Position + Vector3.new(0, 3, 0)
            
            -- Летим с учетом скорости
            while (hrp.Position - targetPos).Magnitude > 5 and isFarming do
                local direction = (targetPos - hrp.Position).Unit
                hrp.AssemblyLinearVelocity = direction * flySpeed
                task.wait(0.05)
            end
            
            hrp.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.5) -- Ждем сбора
            workspace.Gravity = originalGravity
        end
    end
    
    isProcessing = false
    if isFarming then
        statusLog.Text = "Лог: Все собрано. Ждем респавн..."
        playerStatus.Text = "СТАТУС: ЖДЕМ РЕСПАВН"
        playerStatus.TextColor3 = Color3.fromRGB(255, 255, 100)
    end
end

farmBtn.MouseButton1Click:Connect(function()
    isFarming = not isFarming
    if isFarming then
        farmBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 128)
        farmBtn.Text = "ФАРМ ИДЕТ (ВЫКЛ)"
        farmStatus.Text = "ФАРМ: ВКЛЮЧЕН"
        farmStatus.TextColor3 = Color3.fromRGB(0, 255, 128)
        
        chestQueue = {}
        for _, obj in ipairs(workspace:GetDescendants()) do
            addChestToQueue(obj)
        end
        statusLog.Text = "Лог: Найдено " .. #chestQueue .. " сундуков"
        task.spawn(processQueue)
    else
        farmBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        farmBtn.Text = "ВКЛЮЧИТЬ ПОЛЕТНЫЙ ФАРМ"
        farmStatus.Text = "ФАРМ: ВЫКЛЮЧЕН"
        farmStatus.TextColor3 = Color3.fromRGB(255, 100, 100)
        playerStatus.Text = "СТАТУС: ОЖИДАНИЕ"
        playerStatus.TextColor3 = Color3.fromRGB(255, 255, 100)
        statusLog.Text = "Лог: Выключен"
        chestQueue = {}
    end
end)

workspace.DescendantAdded:Connect(function(obj)
    if isFarming then
        addChestToQueue(obj)
        if not isProcessing then
            task.spawn(processQueue)
        end
    end
end)

task.spawn(function()
    while task.wait(1) do
        if isFarming then
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
                local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum.Health > 0 then
                    playerStatus.Text = "СТАТУС: ЖИВ"
                    playerStatus.TextColor3 = Color3.fromRGB(0, 255, 128)
                else
                    playerStatus.Text = "СТАТУС: МЕРТВ"
                    playerStatus.TextColor3 = Color3.fromRGB(255, 0, 0)
                end
            else
                playerStatus.Text = "СТАТУС: РЕСПАВН..."
                playerStatus.TextColor3 = Color3.fromRGB(255, 100, 100)
            end
        end
    end
end)

LocalPlayer.Idled:Connect(function()
    local vim = game:GetService("VirtualInputManager")
    vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
    vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
end)
