--[[
    BH + Levi | AFK AUTO FARM + TOGGLE UI
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ============================================================
--  GUI С КНОПКОЙ СКРЫТИЯ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "AFK_Farm_Hub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = game.CoreGui

-- Основное окно
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 240)
main.Position = UDim2.new(0.5, -160, 0.5, -120)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(255, 170, 0)
stroke.Thickness = 2

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 30)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
title.Text = "  AFK AUTO FARM"
title.TextColor3 = Color3.fromRGB(255, 170, 0)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

-- Кнопка свернуть
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 25, 0, 25)
minimizeBtn.Position = UDim2.new(1, -30, 0, 2.5)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = main
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 4)

-- Кнопка закрыть
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -58, 0, 2.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)

-- Плавающая кнопка (появляется когда меню свернуто)
local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 50, 0, 50)
floatBtn.Position = UDim2.new(0, 20, 0.5, -25)
floatBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
floatBtn.Text = "AFK"
floatBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
floatBtn.Font = Enum.Font.GothamBlack
floatBtn.Visible = false
floatBtn.Parent = gui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(1, 0)

-- Логика сворачивания
minimizeBtn.MouseButton1Click:Connect(function()
    main.Visible = false
    floatBtn.Visible = true
end)

floatBtn.MouseButton1Click:Connect(function()
    main.Visible = true
    floatBtn.Visible = false
end)

closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Кнопка АФК Фарма
local farmBtn = Instance.new("TextButton")
farmBtn.Size = UDim2.new(0, 260, 0, 45)
farmBtn.Position = UDim2.new(0, 30, 0, 60)
farmBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
farmBtn.Text = "ВКЛЮЧИТЬ АФК ФАРМ"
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
status.Font = Enum.Font.Gotham
status.Parent = main

-- ============================================================
--  ЛОГИКА ФАРМА
-- ============================================================

local isFarming = false

farmBtn.MouseButton1Click:Connect(function()
    isFarming = not isFarming
    if isFarming then
        farmBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        farmBtn.Text = "ФАРМ ИДЕТ (ВЫКЛ)"
        status.Text = "Статус: Сканирую карту..."
    else
        farmBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        farmBtn.Text = "ВКЛЮЧИТЬ АФК ФАРМ"
        status.Text = "Статус: Выключен"
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if isFarming and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") and not isFarming then break end
                local name = string.lower(obj.Name)
                if string.find(name, "chest") or string.find(name, "crate") or string.find(name, "box") then
                    if obj.Parent and obj.Position then
                        -- Телепорт к сундуку
                        hrp.CFrame = obj.CFrame + Vector3.new(0, 3, 0)
                        task.wait(0.1)
                        -- Подбор
                        firetouchinterest(hrp, obj, 0)
                        task.wait(0.05)
                        firetouchinterest(hrp, obj, 1)
                        status.Text = "Собран: " .. obj.Name
                    end
                end
            end
        end
    end
end)

-- ============================================================
--  АНТИ-АФК И ВСПОМОГАТЕЛЬНОЕ
-- ============================================================

LocalPlayer.Idled:Connect(function()
    local vim = game:GetService("VirtualInputManager")
    vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
    vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
end)

Lighting.Ambient = Color3.fromRGB(255, 255, 255)
Lighting.Brightness = 2
Lighting.FogEnd = 100000

-- ESP Леви
local espFolder = Instance.new("Folder", game.CoreGui)
RunService.RenderStepped:Connect(function()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") and not espFolder:FindFirstChild(plr.Name) then
            if plr.Name:lower():find("levi") then
                local bill = Instance.new("BillboardGui", espFolder)
                bill.Name = plr.Name
                bill.Adornee = plr.Character.Head
                bill.Size = UDim2.new(0, 100, 0, 50)
                bill.AlwaysOnTop = true
                local txt = Instance.new("TextLabel", bill)
                txt.Size = UDim2.new(1, 0, 1, 0)
                txt.BackgroundTransparency = 1
                txt.Text = ">>> LEVI <<<"
                txt.TextColor3 = Color3.fromRGB(255, 215, 0)
                txt.TextStrokeTransparency = 0
            end
        end
    end
end)
