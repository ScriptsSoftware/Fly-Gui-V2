local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

local flying = false
local speed = 80
local connection = nil

-- GUI
local sg = Instance.new("ScreenGui")
sg.ResetOnSpawn = false
sg.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 270, 0, 170)
frame.Position = UDim2.new(0.03, 0, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = sg

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
title.Text = "FLY GUI V2"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.Parent = frame

local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, 0, 0, 20)
credit.Position = UDim2.new(0, 0, 0, 40)
credit.BackgroundTransparency = 1
credit.Text = "by Scripts Software"
credit.TextColor3 = Color3.fromRGB(0, 180, 255)
credit.Font = Enum.Font.Gotham
credit.TextSize = 13
credit.Parent = frame

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0.9, 0, 0, 45)
toggle.Position = UDim2.new(0.05, 0, 0.35, 0)
toggle.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
toggle.Text = "ENABLE FLY"
toggle.TextColor3 = Color3.new(0,0,0)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 16
toggle.Parent = frame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.45, 0, 0, 30)
speedLabel.Position = UDim2.new(0.05, 0, 0.72, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Speed: " .. speed
speedLabel.TextColor3 = Color3.new(1,1,1)
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = frame

local plus = Instance.new("TextButton")
plus.Size = UDim2.new(0.22, 0, 0, 30)
plus.Position = UDim2.new(0.52, 0, 0.72, 0)
plus.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
plus.Text = "+"
plus.TextColor3 = Color3.new(1,1,1)
plus.Parent = frame

local minus = Instance.new("TextButton")
minus.Size = UDim2.new(0.22, 0, 0, 30)
minus.Position = UDim2.new(0.76, 0, 0.72, 0)
minus.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
minus.Text = "-"
minus.TextColor3 = Color3.new(1,1,1)
minus.Parent = frame

-- Functions
local function startFly()
    if flying then return end
    flying = true

    humanoid.PlatformStand = true

    connection = RunService.RenderStepped:Connect(function()
        local camera = workspace.CurrentCamera
        local move = humanoid.MoveDirection

        if move.Magnitude > 0 then
            root.Velocity = camera.CFrame:VectorToWorldSpace(move) * speed
        else
            root.Velocity = Vector3.new(0, 0.1, 0)
        end

        -- Up / Down
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            root.Velocity = root.Velocity + Vector3.new(0, speed/2, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            root.Velocity = root.Velocity - Vector3.new(0, speed/2, 0)
        end
    end)

    toggle.Text = "DISABLE FLY"
    toggle.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
end

local function stopFly()
    if not flying then return end
    flying = false
    if connection then connection:Disconnect() end
    humanoid.PlatformStand = false
    root.Velocity = Vector3.new(0,0,0)

    toggle.Text = "ENABLE FLY"
    toggle.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
end

-- Controls
toggle.MouseButton1Click:Connect(function()
    if flying then stopFly() else startFly() end
end)

plus.MouseButton1Click:Connect(function()
    speed = speed + 10
    speedLabel.Text = "Speed: " .. speed
end)

minus.MouseButton1Click:Connect(function()
    if speed >= 30 then
        speed = speed - 10
        speedLabel.Text = "Speed: " .. speed
    end
end)

-- Reset on respawn
player.CharacterAdded:Connect(function(new)
    task.wait(0.5)
    character = new
    root = new:WaitForChild("HumanoidRootPart")
    humanoid = new:WaitForChild("Humanoid")
    if flying then stopFly() end
end)

StarterGui:SetCore("SendNotification", {
    Title = "Fly GUI V2",
    Text = "by Scripts Software - Mobile Version",
    Duration = 6
})
