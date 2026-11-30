-- FIXED FARM V33
-- Complete local GUI
-- Speed / Big Jump / Spin / Auto-Chase / Ring

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local PlayerGui = LP:WaitForChild("PlayerGui")

local Config = {
    Speed = 37,
    FastSpeed = 80,
    FastMode = false,

    BigJump = false,
    JumpPower = 120,

    Spin = false,
    SpinSpeed = 12,

    Chase = false,
    ChaseSpeed = 35,
    ChaseDistance = 8,
    Target = nil,

    ShowRing = true,
    RingDistance = 15
}

local function getChar()
    return LP.Character
end

local function getRoot(player)
    local char = player.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
    local char = getChar()
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function apply()
    local hum = getHumanoid()
    if not hum then return end

    hum.WalkSpeed = Config.FastMode
        and Config.FastSpeed or Config.Speed

    hum.UseJumpPower = true
    hum.JumpPower = Config.BigJump
        and Config.JumpPower or 50
end

-- Remove previous GUI
local old = PlayerGui:FindFirstChild("FixedFarmV33")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "FixedFarmV33"
GUI.ResetOnSpawn = false
GUI.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(285, 420)
Main.Position = UDim2.new(0.5, -142, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(15, 17, 16)
Main.BorderSizePixel = 0
Main.Parent = GUI

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(35, 190, 90)
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(20, 100, 55)
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Position = UDim2.fromOffset(10, 0)
Title.BackgroundTransparency = 1
Title.Text = "FIXED FARM V33"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 17
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -12, 1, -50)
Content.Position = UDim2.fromOffset(6, 45)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.CanvasSize = UDim2.new()
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 6)
Layout.Parent = Content

local function makeButton(text, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 34)
    b.BackgroundColor3 = Color3.fromRGB(30, 75, 45)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 13
    b.Font = Enum.Font.GothamSemibold
    b.Text = text
    b.Parent = Content

    Instance.new("UICorner", b).CornerRadius =
        UDim.new(0, 7)

    b.MouseButton1Click:Connect(callback)
    return b
end

local function makeSlider(title, minimum, maximum, initial, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -8, 0, 48)
    holder.BackgroundTransparency = 1
    holder.Parent = Content

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, 0, 0, 22)
    text.BackgroundTransparency = 1
    text.TextColor3 = Color3.new(1, 1, 1)
    text.TextSize = 12
    text.Text = title .. ": " .. initial
    text.Parent = holder

    local bar = Instance.new("TextButton")
    bar.Size = UDim2.new(1, -8, 0, 10)
    bar.Position = UDim2.fromOffset(4, 30)
    bar.Text = ""
    bar.BackgroundColor3 = Color3.fromRGB(55, 60, 55)
    bar.Parent = holder

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(
        (initial - minimum) / (maximum - minimum), 0, 1, 0
    )
    fill.BackgroundColor3 = Color3.fromRGB(35, 200, 90)
    fill.Parent = bar

    local dragging = false

    local function update(x)
        local percent = math.clamp(
            (x - bar.AbsolutePosition.X) /
            bar.AbsoluteSize.X, 0, 1
        )

        local value = math.floor(
            minimum + (maximum - minimum) * percent
        )

        fill.Size = UDim2.new(percent, 0, 1, 0)
        text.Text = title .. ": " .. value
        callback(value)
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input.Position.X)
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            update(input.Position.X)
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- SPEED
local speedButton
speedButton = makeButton("Fast Mode: OFF", function()
    Config.FastMode = not Config.FastMode
    speedButton.Text = "Fast Mode: " ..
        (Config.FastMode and "ON" or "OFF")
    apply()
end)

makeSlider("Normal Speed", 16, 100, Config.Speed, function(v)
    Config.Speed = v
    apply()
end)

makeSlider("Fast Speed", 16, 150, Config.FastSpeed, function(v)
    Config.FastSpeed = v
    apply()
end)

-- BIG JUMP
local jumpButton
jumpButton = makeButton("Big Jump: OFF", function()
    Config.BigJump = not Config.BigJump
    jumpButton.Text = "Big Jump: " ..
        (Config.BigJump and "ON" or "OFF")
    apply()
end)

makeSlider("Jump Power", 50, 250, Config.JumpPower, function(v)
    Config.JumpPower = v
    apply()
end)

-- SPIN
local spinButton
spinButton = makeButton("Spin: OFF", function()
    Config.Spin = not Config.Spin
    spinButton.Text = "Spin: " ..
        (Config.Spin and "ON" or "OFF")
end)

makeSlider("Spin Speed", 1, 60, Config.SpinSpeed, function(v)
    Config.SpinSpeed = v
end)

-- AUTO CHASE
local chaseButton
chaseButton = makeButton("Auto-Chase: OFF", function()
    Config.Chase = not Config.Chase

    if Config.Chase and not Config.Target then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and getRoot(p) then
                Config.Target = p
                break
            end
        end
    end

    chaseButton.Text = "Auto-Chase: " ..
        (Config.Chase and "ON" or "OFF")
end)

local targetButton
targetButton = makeButton("Select Player", function()
    local list = {}

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and getRoot(p) then
            table.insert(list, p)
        end
    end

    if #list == 0 then
        targetButton.Text = "No players found"
        return
    end

    local index = table.find(list, Config.Target) or 0
    Config.Target = list[index % #list + 1]
    targetButton.Text = "Target: " .. Config.Target.Name
end)

makeSlider("Chase Distance", 3, 30, Config.ChaseDistance, function(v)
    Config.ChaseDistance = v
end)

makeSlider("Chase Speed", 5, 80, Config.ChaseSpeed, function(v)
    Config.ChaseSpeed = v
end)

-- RING
local ringButton
ringButton = makeButton("Show Ring: ON", function()
    Config.ShowRing = not Config.ShowRing
    ringButton.Text = "Show Ring: " ..
        (Config.ShowRing and "ON" or "OFF")
end)

makeSlider("Ring Distance", 5, 40, Config.RingDistance, function(v)
    Config.RingDistance = v
end)

local Ring = Instance.new("Part")
Ring.Name = "V33Ring"
Ring.Shape = Enum.PartType.Cylinder
Ring.Size = Vector3.new(0.12, 30, 30)
Ring.Anchored = true
Ring.CanCollide = false
Ring.Material = Enum.Material.Neon
Ring.Color = Color3.fromRGB(35, 220, 100)
Ring.Transparency = 0.4
Ring.Parent = workspace

-- DRAG WINDOW
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- MINIMIZE / CLOSE
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(30, 28)
Minimize.Position = UDim2.new(1, -68, 0, 6)
Minimize.Text = "_"
Minimize.BackgroundColor3 = Color3.fromRGB(30, 70, 45)
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(30, 28)
Close.Position = UDim2.new(1, -34, 0, 6)
Close.Text = "X"
Close.BackgroundColor3 = Color3.fromRGB(130, 35, 35)
Close.TextColor3 = Color3.new(1, 1, 1)
Close.Parent = Header

local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Content.Visible = not minimized
    Main.Size = minimized
        and UDim2.fromOffset(285, 40)
        or UDim2.fromOffset(285, 420)
end)

local connection

connection = RunService.Heartbeat:Connect(function(dt)
    local r = getRoot(LP)
    if not r then return end

    -- Spin own character
    if Config.Spin then
        r.CFrame = r.CFrame *
            CFrame.Angles(0, math.rad(Config.SpinSpeed * 30 * dt), 0)
    end

    -- Local follow movement
    if Config.Chase and Config.Target then
        local targetRoot = getRoot(Config.Target)

        if targetRoot then
            local offset = targetRoot.Position - r.Position
            local distance = offset.Magnitude

            if distance > Config.ChaseDistance and distance > 0 then
                local step = math.min(
                    Config.ChaseSpeed * dt,
                    distance - Config.ChaseDistance
                )

                r.CFrame = r.CFrame + offset.Unit * step
            end
        else
            Config.Chase = false
            chaseButton.Text = "Auto-Chase: OFF"
        end
    end

    -- Ring follows own character
    Ring.Size = Vector3.new(
        0.12,
        Config.RingDistance * 2,
        Config.RingDistance * 2
    )

    Ring.CFrame = CFrame.new(
        r.Position.X,
        r.Position.Y - 3,
        r.Position.Z
    ) * CFrame.Angles(0, 0, math.rad(90))

    Ring.Transparency = Config.ShowRing and 0.4 or 1
end)

-- Character respawn
LP.CharacterAdded:Connect(function()
    task.wait(1)
    apply()
end)

-- Cleanup
Close.MouseButton1Click:Connect(function()
    if connection then connection:Disconnect() end
    Ring:Destroy()
    GUI:Destroy()
end)

apply()
