-- GOJO V37 MOBILE
-- Delta / Roblox
-- Local movement and visual controls

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

local old = CoreGui:FindFirstChild("GOJO_V37")
if old then old:Destroy() end

local state = {
    enabled = false,
    fast = false,
    jump = false,
    spin = false,
    ring = false,
    normalSpeed = 37,
    carrySpeed = 20,
    fastSpeed = 80,
    jumpPower = 120,
    spinSpeed = 12,
    ringRadius = 8,
    carrying = false
}

local gui = Instance.new("ScreenGui")
gui.Name = "GOJO_V37"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(290, 470)
frame.Position = UDim2.new(0.5, -145, 0.5, -235)
frame.BackgroundColor3 = Color3.fromRGB(13, 14, 38)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(100, 100, 255)
outline.Thickness = 2
outline.Parent = frame

local header = Instance.new("TextButton")
header.Size = UDim2.new(1, 0, 0, 43)
header.BackgroundColor3 = Color3.fromRGB(35, 25, 85)
header.Text = "GOJO V37  |  MOBILE"
header.TextColor3 = Color3.fromRGB(190, 195, 255)
header.Font = Enum.Font.GothamBold
header.TextSize = 17
header.Parent = frame

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(0, 48)
content.Size = UDim2.new(1, 0, 1, -52)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.CanvasSize = UDim2.fromOffset(0, 750)
content.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = content

local function getHumanoid()
    local c = player.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function getRoot()
    local c = player.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function updateSpeed()
    local h = getHumanoid()
    if not h then return end

    if not state.enabled then
        h.WalkSpeed = 16
    elseif state.fast then
        h.WalkSpeed = state.fastSpeed
    elseif state.carrying then
        h.WalkSpeed = state.carrySpeed
    else
        h.WalkSpeed = state.normalSpeed
    end
end

local function makeButton(label, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -16, 0, 38)
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 100)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Text = label
    b.Parent = content
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(function()
        callback(b)
    end)
    return b
end

local function makeSlider(label, key, min, max, step, initial, callback)
    state[key] = initial
    makeButton(label .. ": " .. initial, function(b)
        state[key] = state[key] + step
        if state[key] > max then state[key] = min end
        b.Text = label .. ": " .. state[key]
        callback(state[key])
    end)
end

makeButton("Speed: OFF", function(b)
    state.enabled = not state.enabled
    b.Text = "Speed: " .. (state.enabled and "ON" or "OFF")
    updateSpeed()
end)

makeSlider("Speed without Brainrot", "normalSpeed",
    16, 100, 5, 37, updateSpeed)

makeSlider("Speed with Brainrot", "carrySpeed",
    10, 60, 5, 20, updateSpeed)

makeButton("Fast Mode: OFF", function(b)
    state.fast = not state.fast
    b.Text = "Fast Mode: " .. (state.fast and "ON" or "OFF")
    updateSpeed()
end)

makeSlider("Fast Speed", "fastSpeed",
    16, 150, 5, 80, updateSpeed)

makeButton("Big Jump: OFF", function(b)
    state.jump = not state.jump
    b.Text = "Big Jump: " .. (state.jump and "ON" or "OFF")
    local h = getHumanoid()
    if h then
        h.UseJumpPower = true
        h.JumpPower = state.jump and state.jumpPower or 50
    end
end)

makeSlider("Jump Power", "jumpPower",
    50, 250, 10, 120, function(v)
        local h = getHumanoid()
        if h and state.jump then h.JumpPower = v end
    end)

makeButton("Spin: OFF", function(b)
    state.spin = not state.spin
    b.Text = "Spin: " .. (state.spin and "ON" or "OFF")
end)

makeSlider("Spin Speed", "spinSpeed",
    1, 60, 2, 12, function() end)

makeButton("Ring: OFF", function(b)
    state.ring = not state.ring
    b.Text = "Ring: " .. (state.ring and "ON" or "OFF")
end)

makeSlider("Ring Radius", "ringRadius",
    4, 30, 2, 8, function() end)

makeButton("Anti-Knockback: unavailable", function()
    -- A client-only toggle cannot reliably override
    -- server-authoritative knockback in a public game.
end)

makeButton("Fly to Player: unavailable", function()
    -- Requires an authorized server-side movement mechanic.
end)

makeButton("Close Menu", function()
    gui:Destroy()
end)

local minimized = false
header.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    frame.Size = minimized and UDim2.fromOffset(290, 43)
        or UDim2.fromOffset(290, 470)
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
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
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
    local root = getRoot()
    if not root then return end

    if state.spin then
        root.CFrame = root.CFrame
            * CFrame.Angles(0, math.rad(state.spinSpeed), 0)
    end

    if state.ring then
        if not ringPart then
            ringPart = Instance.new("Part")
            ringPart.Name = "GojoRing"
            ringPart.Shape = Enum.PartType.Cylinder
            ringPart.Anchored = true
            ringPart.CanCollide = false
            ringPart.Material = Enum.Material.Neon
            ringPart.Color = Color3.fromRGB(100, 100, 255)
            ringPart.Parent = workspace
        end

        local radius = state.ringRadius
        ringPart.Size = Vector3.new(0.12, radius, radius)
        ringPart.CFrame = root.CFrame
            * CFrame.new(0, -2.5, 0)
            * CFrame.Angles(0, 0, math.rad(90))
    elseif ringPart then
        ringPart:Destroy()
        ringPart = nil
    end
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    updateSpeed()
    local h = getHumanoid()
    if h then
        h.UseJumpPower = true
        h.JumpPower = state.jump and state.jumpPower or 50
    end
end)

print("GOJO V37 loaded")
