--[[
    BH + Levi | OVERNIGHT FARM V11
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ============================================================
--  GUI
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "Overnight_Farm_V11"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 240)
main.Position = UDim2.new(0.5, -160, 0.5, -120)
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
title.Text = "  OVERNIGHT FARM V11"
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

local farmBtn = Instance.new("TextButton")
farmBtn.Size = UDim2.new(0, 260, 0, 45)
farmBtn.Position = UDim2.new(0, 30, 0, 60)
farmBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
farmBtn.Text = "ВКЛЮЧИТЬ ФАРМ НА НОЧЬ"
farmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
farmBtn.Font = Enum.Font.GothamBold
farmBtn.Parent = main
Instance.new("UICorner", farmBtn).CornerRadius = UDim.new(0, 6)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 0, 120)
status.BackgroundTransparency = 1
status.Text = "Статус: Выключен"
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.Parent = main

-- ============================================================
--  ЛОГИКА ФАРМА
-- ============================================================

local isFarming = false

farmBtn.MouseButton1Click:Connect(function()
    isFarming = not isFarming
    if isFarming then
        farmBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 128)
        farmBtn.Text = "ФАРМ ИДЕТ (ВЫКЛ)"
        status.Text = "Статус: Ищу сундуки..."
    else
        farmBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        farmBtn.Text = "ВКЛЮЧИТЬ ФАРМ НА НОЧЬ"
        status.Text = "Статус: Выключен"
    end
end)

task.spawn(function()
    while task.wait(0.5) do -- Пауза между полными циклами, чтобы не крашить телефон
        if isFarming then
            -- Проверка на смерть/респавн
            if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                status.Text = "Статус: Ждем респавна..."
                task.wait(2)
                continue
            end

            local hrp = LocalPlayer.Character.HumanoidRootPart
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            
            -- Если персонаж мертв, ждем
            if hum and hum.Health <= 0 then
                status.Text = "Статус: Персонаж мертв, ждем..."
                task.wait(3)
                continue
            end

            -- Поиск сундука
            local closestChest = nil
            local minDist = math.huge

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") then
                    local name = string.lower(obj.Name)
                    if string.find(name, "chest") or string.find(name, "crate") or string.find(name, "box") or string.find(name, "reward") then
                        local dist = (hrp.Position - obj.Position).Magnitude
                        if dist < minDist then
                            minDist = dist
                            closestChest = obj
                        end
                    end
                end
            end

            if closestChest then
                status.Text = "Летим к: " .. closestChest.Name
                hrp.CFrame = closestChest.CFrame + Vector3.new(0, 3, 0)
                task.wait(0.3) -- Ждем, чтобы игра засчитала сбор
            else
                status.Text = "Сундуков нет. Ждем респавн..."
                task.wait(2) -- Если сундуков нет, ждем подольше
            end
        end
    end
end)

-- ============================================================
--  АНТИ-АФК (Бесконечный)
-- ============================================================
LocalPlayer.Idled:Connect(function()
    local vim = game:GetService("VirtualInputManager")
    vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
    vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
end)
