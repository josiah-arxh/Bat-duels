
-- BRAINROT HUB | DELTA EDITION
-- Purple / Black GUI

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "BrainrotHub"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 290, 0, 360)
frame.Position = UDim2.new(0.5, -145, 0.5, -180)
frame.BackgroundColor3 = Color3.fromRGB(18, 12, 28)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 45)
title.BackgroundTransparency = 1
title.Text = "BRAINROT HUB"
title.TextColor3 = Color3.fromRGB(190, 100, 255)
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 35, 0, 35)
close.Position = UDim2.new(1, -40, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(110, 35, 150)
close.Parent = frame
Instance.new("UICorner", close)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local minimized = false
local min = Instance.new("TextButton")
min.Size = UDim2.new(0, 35, 0, 35)
min.Position = UDim2.new(1, -80, 0, 5)
min.Text = "-"
min.TextSize = 22
min.TextColor3 = Color3.new(1,1,1)
min.BackgroundColor3 = Color3.fromRGB(75, 35, 110)
min.Parent = frame
Instance.new("UICorner", min)

min.MouseButton1Click:Connect(function()
    minimized = not minimized

    for _, obj in ipairs(frame:GetChildren()) do
        if obj:GetAttribute("HubControl") then
            obj.Visible = not minimized
        end
    end

    frame.Size = minimized
        and UDim2.new(0,290,0,45)
        or UDim2.new(0,290,0,360)
end)

local function getHumanoid()
    local char = player.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function getRoot(character)
    return character and character:FindFirstChild("HumanoidRootPart")
end

local originalSpeed = 16
local originalJump = 50

local function toggle(name, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -25, 0, 38)
    button.Position = UDim2.new(0, 12, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(45, 30, 60)
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = frame
    button:SetAttribute("HubControl", true)

    local enabled = false

    local function update()
        button.Text = name .. (enabled and "  [ON]" or "  [OFF]")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(115, 45, 170)
            or Color3.fromRGB(45, 30, 60)
        callback(enabled)
    end

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        update()
    end)

    update()
end

-- SPEED BOOST
toggle("Speed Boost", 60, function(on)
    local hum = getHumanoid()
    if hum then
        hum.WalkSpeed = on and 32 or originalSpeed
    end
end)

-- JUMP BOOST
toggle("Jump Boost", 105, function(on)
    local hum = getHumanoid()
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = on and 85 or originalJump
    end
end)

-- ANTI LAG
toggle("Anti-Lag", 150, function(on)
    if on then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter")
            or obj:IsA("Trail")
            or obj:IsA("Smoke")
            or obj:IsA("Fire") then
                obj.Enabled = false
            end
        end
    end
end)

-- ANTI-HIT TOGGLE
toggle("Anti-Hit", 195, function(on)
    print("Anti-Hit toggle:", on)
    -- Actual knockback protection requires game-server support.
end)

-- AUTO-HIT TARGET DETECTION
local autoHitEnabled = false
local targetStatus = Instance.new("TextLabel")
targetStatus.Size = UDim2.new(1, -25, 0, 25)
targetStatus.Position = UDim2.new(0, 12, 0, 282)
targetStatus.BackgroundTransparency = 1
targetStatus.Text = "Target: None"
targetStatus.TextColor3 = Color3.fromRGB(210, 170, 255)
targetStatus.Font = Enum.Font.Gotham
targetStatus.TextSize = 12
targetStatus.Parent = frame
targetStatus:SetAttribute("HubControl", true)

toggle("Auto-Hit Target Scan", 240, function(on)
    autoHitEnabled = on
    if not on then
        targetStatus.Text = "Target: None"
    end
end)

task.spawn(function()
    while gui.Parent do
        if autoHitEnabled then
            local myRoot = getRoot(player.Character)
            local closestPlayer = nil
            local closestDistance = 18

            if myRoot then
                for _, otherPlayer in ipairs(Players:GetPlayers()) do
                    if otherPlayer ~= player then
                        local otherHum = otherPlayer.Character
                            and otherPlayer.Character:FindFirstChildOfClass("Humanoid")
                        local otherRoot = getRoot(otherPlayer.Character)

                        if otherHum and otherHum.Health > 0 and otherRoot then
                            local distance =
                                (myRoot.Position - otherRoot.Position).Magnitude

                            if distance < closestDistance then
                                closestDistance = distance
                                closestPlayer = otherPlayer
                            end
                        end
                    end
                end
            end

            targetStatus.Text = closestPlayer
                and "Target: " .. closestPlayer.Name
                or "Target: None"
        end

        task.wait(0.2)
    end
end)

-- RESET MOVEMENT
local reset = Instance.new("TextButton")
reset.Size = UDim2.new(1, -25, 0, 38)
reset.Position = UDim2.new(0, 12, 0, 310)
reset.Text = "RESET MOVEMENT"
reset.TextColor3 = Color3.new(1,1,1)
reset.BackgroundColor3 = Color3.fromRGB(90, 40, 120)
reset.Font = Enum.Font.GothamBold
reset.Parent = frame
reset:SetAttribute("HubControl", true)
Instance.new("UICorner", reset)

reset.MouseButton1Click:Connect(function()
    local hum = getHumanoid()
    if hum then
        hum.WalkSpeed = originalSpeed
        hum.UseJumpPower = true
        hum.JumpPower = originalJump
    end
end)

print("Brainrot Hub loaded!")
