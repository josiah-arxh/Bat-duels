
local Players = game:GetService("Players")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "BrainrotHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,290,0,390)
frame.Position = UDim2.new(0.5,-145,0.5,-195)
frame.BackgroundColor3 = Color3.fromRGB(18,12,28)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner",frame).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-90,0,45)
title.BackgroundTransparency = 1
title.Text = "BRAINROT HUB"
title.TextColor3 = Color3.fromRGB(190,100,255)
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.Parent = frame

local autoSwing = false
local originalSpeed = 16
local originalJump = 50

local function getHumanoid()
    local character = player.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end

local function makeButton(name,y,callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-25,0,38)
    button.Position = UDim2.new(0,12,0,y)
    button.BackgroundColor3 = Color3.fromRGB(45,30,60)
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = frame
    button:SetAttribute("HubControl",true)

    Instance.new("UICorner",button)

    local enabled = false

    local function update()
        button.Text = name .. (enabled and " [ON]" or " [OFF]")
        button.BackgroundColor3 = enabled
            and Color3.fromRGB(115,45,170)
            or Color3.fromRGB(45,30,60)

        callback(enabled)
    end

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        update()
    end)

    update()
end

makeButton("Speed Boost",60,function(on)
    local hum = getHumanoid()
    if hum then
        hum.WalkSpeed = on and 32 or originalSpeed
    end
end)

makeButton("Jump Boost",105,function(on)
    local hum = getHumanoid()
    if hum then
        hum.UseJumpPower = true
        hum.JumpPower = on and 85 or originalJump
    end
end)

makeButton("Anti-Lag",150,function(on)
    if on then
        for _,obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter")
            or obj:IsA("Trail")
            or obj:IsA("Smoke")
            or obj:IsA("Fire") then
                obj.Enabled = false
            end
        end
    end
end)

makeButton("Anti-Hit",195,function(on)
    print("Anti-Hit:",on)
end)

makeButton("Auto-Swing",240,function(on)
    autoSwing = on
end)

task.spawn(function()
    while gui.Parent do
        if autoSwing then
            local character = player.Character
            local tool = character and character:FindFirstChildOfClass("Tool")

            if tool and tool.Name == "Bat" then
                tool:Activate()
            end
        end

        task.wait(0.6)
    end
end)

local reset = Instance.new("TextButton")
reset.Size = UDim2.new(1,-25,0,38)
reset.Position = UDim2.new(0,12,0,285)
reset.Text = "RESET MOVEMENT"
reset.TextColor3 = Color3.new(1,1,1)
reset.BackgroundColor3 = Color3.fromRGB(90,40,120)
reset.Font = Enum.Font.GothamBold
reset.Parent = frame
reset:SetAttribute("HubControl",true)

Instance.new("UICorner",reset)

reset.MouseButton1Click:Connect(function()
    local hum = getHumanoid()
    if hum then
        hum.WalkSpeed = originalSpeed
        hum.UseJumpPower = true
        hum.JumpPower = originalJump
    end
end)

local close = Instance.new("TextButton")
close.Size = UDim2.new(0,35,0,35)
close.Position = UDim2.new(1,-40,0,5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(110,35,150)
close.TextColor3 = Color3.new(1,1,1)
close.Parent = frame

close.MouseButton1Click:Connect(function()
    autoSwing = false
    gui:Destroy()
end)

local min = Instance.new("TextButton")
min.Size = UDim2.new(0,35,0,35)
min.Position = UDim2.new(1,-80,0,5)
min.Text = "-"
min.TextSize = 22
min.BackgroundColor3 = Color3.fromRGB(75,35,110)
min.TextColor3 = Color3.new(1,1,1)
min.Parent = frame

local minimized = false

min.MouseButton1Click:Connect(function()
    minimized = not minimized

    for _,obj in ipairs(frame:GetChildren()) do
        if obj:GetAttribute("HubControl") then
            obj.Visible = not minimized
        end
    end

    frame.Size = minimized
        and UDim2.new(0,290,0,45)
        or UDim2.new(0,290,0,390)
end)

print("Brainrot Hub loaded!")
makeButton("Hitbox Visualizer",330,function(on)
    for _,target in ipairs(Players:GetPlayers()) do
        if target ~= player then
            local character = target.Character
            local root = character and character:FindFirstChild("HumanoidRootPart")

            if root then
                local box = root:FindFirstChild("HitboxVisual")

                if on then
                    if not box then
                        box = Instance.new("BoxHandleAdornment")
                        box.Name = "HitboxVisual"
                        box.Adornee = root
                        box.Size = Vector3.new(4,6,4)
                        box.Color3 = Color3.fromRGB(190,80,255)
                        box.Transparency = 0.65
                        box.AlwaysOnTop = true
                        box.ZIndex = 5
                        box.Parent = root
                    end
                elseif box then
                    box:Destroy()
                end
            end
        end
    end
end)
