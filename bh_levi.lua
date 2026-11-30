-- GOJO V36 MOBILE
-- Local features for Roblox

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

local old = CoreGui:FindFirstChild("GOJO_V36")
if old then old:Destroy() end

local state = {
    speed = false,
    fast = false,
    jump = false,
    spin = false,
    ring = false,
    speedValue = 37,
    fastValue = 80,
    jumpValue = 120,
    spinValue = 12,
    ringDistance = 8
}

local gui = Instance.new("ScreenGui")
gui.Name = "GOJO_V36"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(285, 430)
frame.Position = UDim2.new(0.5, -142, 0.5, -215)
frame.BackgroundColor3 = Color3.fromRGB(13, 14, 38)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(100, 100, 255)
outline.Thickness = 2
outline.Parent = frame

local header = Instance.new("TextButton")
header.Size = UDim2.new(1, 0, 0, 42)
header.BackgroundColor3 = Color3.fromRGB(30, 25, 80)
header.Text = "GOJO V36"
header.TextColor3 = Color3.fromRGB(180, 190, 255)
header.Font = Enum.Font.GothamBold
header.TextSize = 21
header.Parent = frame

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(0, 48)
content.Size = UDim2.new(1, 0, 1, -52)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.CanvasSize = UDim2.fromOffset(0, 650)
content.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = content

local function humanoid()
    local c = player.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function root()
    local c = player.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function button(label, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 38)
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 100)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Text = label
    b.Parent = content
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(function()
        callback(b)
    end)
    return b
end

local function slider(label, key, min, max, step, initial, callback)
    state[key] = initial
    button(label .. ": " .. initial, function(b)
        state[key] = state[key] + step
        if state[key] > max then state[key] = min end
        b.Text = label .. ": " .. state[key]
        callback(state[key])
    end)
end

button("Speed: OFF", function(b)
    state.speed = not state.speed
    b.Text = "Speed: " .. (state.speed and "ON" or "OFF")
    local h = humanoid()
    if h then h.WalkSpeed = state.speed and state.speedValue or 16 end
end)

slider("Normal Speed", "speedValue", 16, 100, 5, 37, function(v)
    local h = humanoid()
    if h and state.speed and not state.fast then h.WalkSpeed = v end
end)

button("Fast Mode: OFF", function(b)
    state.fast = not state.fast
    b.Text = "Fast Mode: " .. (state.fast and "ON" or "OFF")
    local h = humanoid()
    if h then
        h.WalkSpeed = state.fast and state.fastValue
            or (state.speed and state.speedValue or 16)
    end
end)

slider("Fast Speed", "fastValue", 16, 150, 5, 80, function(v)
    local h = humanoid()
    if h and state.fast then h.WalkSpeed = v end
end)

button("Big Jump: OFF", function(b)
    state.jump = not state.jump
    b.Text = "Big Jump: " .. (state.jump and "ON" or "OFF")
    local h = humanoid()
    if h then
        h.UseJumpPower = true
        h.JumpPower = state.jump and state.jumpValue or 50
    end
end)

slider("Jump Power", "jumpValue", 50, 250, 10, 120, function(v)
    local h = humanoid()
    if h and state.jump then h.JumpPower = v end
end)

button("Spin: OFF", function(b)
    state.spin = not state.spin
    b.Text = "Spin: " .. (state.spin and "ON" or "OFF")
end)

slider("Spin Speed", "spinValue", 1, 60, 2, 12, function(v) end)

button("Ring: OFF", function(b)
    state.ring = not state.ring
    b.Text = "Ring: " .. (state.ring and "ON" or "OFF")
end)

slider("Ring Distance", "ringDistance", 4, 30, 2, 8, function(v) end)

local minimized = false
header.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    frame.Size = minimized and UDim2.fromOffset(285, 42)
        or UDim2.fromOffset(285, 430)
end)

local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale,
            startPos.X.Offset + d.X,
            startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local ringPart

RunService.Heartbeat:Connect(function()
    local r = root()
    if not r then return end

    if state.spin then
        r.CFrame = r.CFrame * CFrame.Angles(0, math.rad(state.spinValue), 0)
    end

    if state.ring then
        if not ringPart then
            ringPart = Instance.new("Part")
            ringPart.Shape = Enum.PartType.Cylinder
            ringPart.Anchored = true
            ringPart.CanCollide = false
            ringPart.Material = Enum.Material.Neon
            ringPart.Color = Color3.fromRGB(100, 100, 255)
            ringPart.Parent = workspace
        end
        local d = state.ringDistance
        ringPart.Size = Vector3.new(0.12, d, d)
        ringPart.CFrame = r.CFrame
            * CFrame.new(0, -2.5, 0)
            * CFrame.Angles(0, 0, math.rad(90))
    elseif ringPart then
        ringPart:Destroy()
        ringPart = nil
    end
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    local h = humanoid()
    if h then
        h.WalkSpeed = state.fast and state.fastValue
            or (state.speed and state.speedValue or 16)
        h.UseJumpPower = true
        h.JumpPower = state.jump and state.jumpValue or 50
    end
end)

button("CLOSE MENU", function()
    if ringPart then ringPart:Destroy() end
    gui:Destroy()
end)

print("GOJO V36 loaded")
