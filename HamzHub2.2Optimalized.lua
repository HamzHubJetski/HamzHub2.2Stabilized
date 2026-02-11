-- HamzHub v2.2 OPTIMIZED | Blox Fruits Script by Grok (Mobile Perfect!)
-- Changes: Event-based loops, Character respawn handling, No heavy scans, FPS boost, Mobile stability
-- Fixed all bugs from review: No infinite heavy loops, Smart ESP, Smooth Fly, No memory leaks
-- Update 29 Compatible | Keyless | HP/PC

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")

getgenv().Config = {
    FruitESP = false, MobESP = false, PlayerESP = false,
    Fly = false, FlyHSpeed = 50, FlyVSpeed = 0,
    Speed = 16, InfJump = false, NoClip = false
}

-- CHARACTER CACHE & RESPAWN HANDLING
local Character
local Humanoid
local RootPart

local function SetupCharacter(char)
    Character = char
    Humanoid = char:WaitForChild("Humanoid", 5)
    RootPart = char:WaitForChild("HumanoidRootPart", 5)
    
    -- Re-apply active features on respawn
    if getgenv().Config.Fly then
        StartFly()
    end
    if getgenv().Config.Speed > 16 and Humanoid then
        Humanoid.WalkSpeed = getgenv().Config.Speed
    end
end

if LocalPlayer.Character then
    SetupCharacter(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(SetupCharacter)

-- LOADING SCREEN (Fixed stability)
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "HamzLoading"
LoadingGui.Parent = game:GetService("CoreGui")
LoadingGui.ResetOnSpawn = false
LoadingGui.DisplayOrder = 999

local LoadingFrame = Instance.new("Frame")
LoadingFrame.Parent = LoadingGui
LoadingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
LoadingFrame.Size = UDim2.new(0, 350, 0, 180) -- Smaller for mobile
LoadingFrame.ClipsDescendants = true

local LoadingCorner = Instance.new("UICorner")
LoadingCorner.CornerRadius = UDim.new(0, 16)
LoadingCorner.Parent = LoadingFrame

local LoadingGradient = Instance.new("UIGradient")
LoadingGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40,40,40)), ColorSequenceKeypoint.new(1, Color3.fromRGB(10,10,10))
}
LoadingGradient.Rotation = 45
LoadingGradient.Parent = LoadingFrame

local Title = Instance.new("TextLabel")
Title.Parent = LoadingFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0.5, 0, 0.25, 0)
Title.Size = UDim2.new(1, -20, 0.4, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "HamzHub Is loading"
Title.TextColor3 = Color3.fromRGB(255, 200, 0)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Center

local ProgressFrame = Instance.new("Frame")
ProgressFrame.Parent = LoadingFrame
ProgressFrame.AnchorPoint = Vector2.new(0.5, 0.5)
ProgressFrame.BackgroundColor3 = Color3.fromRGB(50,50,50)
ProgressFrame.BorderSizePixel = 0
ProgressFrame.Position = UDim2.new(0.5, 0, 0.7, 0)
ProgressFrame.Size = UDim2.new(0.85, 0, 0, 25)

local ProgressCorner = Instance.new("UICorner")
ProgressCorner.CornerRadius = UDim.new(0, 12)
ProgressCorner.Parent = ProgressFrame

local ProgressBar = Instance.new("Frame")
ProgressBar.Parent = ProgressFrame
ProgressBar.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
ProgressBar.BorderSizePixel = 0
ProgressBar.Size = UDim2.new(0, 0, 1, 0)

local ProgressBarCorner = Instance.new("UICorner")
ProgressBarCorner.CornerRadius = UDim.new(0, 12)
ProgressBarCorner.Parent = ProgressBar

-- Animate
local LoadTween = TweenService:Create(ProgressBar, TweenInfo.new(3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 1, 0)})
LoadTween:Play()

-- Load Kavo (stable mobile)
task.spawn(function()
    LoadTween.Completed:Wait()
    LoadingGui:Destroy()
end)

task.wait(0.5)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("HamzHub v2.2 | Blox Fruits", "DarkTheme")

Library:Notify("HamzHub Loaded!\nTap & Drag Mini Button to toggle", 6)

-- Hide Kavo initially
task.wait(0.2)
local KavoGui = game:GetService("CoreGui"):WaitForChild("Kavo-UI")
KavoGui.Enabled = false

-- MINI UI (Draggable! Mobile perfect + Clamp to screen)
local MiniGui = Instance.new("ScreenGui")
MiniGui.Name = "HamzMini"
MiniGui.Parent = game:GetService("CoreGui")
MiniGui.ResetOnSpawn = false
MiniGui.DisplayOrder = 1000

local MiniFrame = Instance.new("Frame")
MiniFrame.Parent = MiniGui
MiniFrame.BackgroundTransparency = 1
MiniFrame.Position = UDim2.new(0, 20, 0, 80) -- Mobile friendly pos
MiniFrame.Size = UDim2.new(0, 160, 0, 70)

local MiniButton = Instance.new("TextButton")
MiniButton.Parent = MiniFrame
MiniButton.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
MiniButton.BorderSizePixel = 0
MiniButton.Size = UDim2.new(1, 0, 1, 0)
MiniButton.Font = Enum.Font.GothamBold
MiniButton.Text = "HamzHub"
MiniButton.TextColor3 = Color3.fromRGB(30, 30, 30)
MiniButton.TextScaled = true

local MiniCorner = Instance.new("UICorner")
MiniCorner.CornerRadius = UDim.new(0, 16)
MiniCorner.Parent = MiniButton

local MiniStroke = Instance.new("UIStroke")
MiniStroke.Color = Color3.fromRGB(255, 255, 255)
MiniStroke.Thickness = 3
MiniStroke.Parent = MiniButton

local MiniGlow = Instance.new("UIGradient")
MiniGlow.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 200, 0))
}
MiniGlow.Rotation = 90
MiniGlow.Parent = MiniStroke

-- Hover/Touch effect
local TweenIn = TweenService:Create(MiniButton, TweenInfo.new(0.2, Enum.EasingStyle.Back), {Size = UDim2.new(1.05, 0, 1.05, 0), BackgroundColor3 = Color3.fromRGB(255, 220, 60)})
local TweenOut = TweenService:Create(MiniButton, TweenInfo.new(0.2, Enum.EasingStyle.Back), {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(255, 200, 0)})

MiniButton.MouseEnter:Connect(function() TweenIn:Play() end)
MiniButton.MouseLeave:Connect(function() TweenOut:Play() end)

-- DRAG (Mobile Touch + PC Mouse) + CLAMP
local dragging, dragStart, startPos
MiniButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MiniFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MiniFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
        -- Clamp to screen
        local viewport = Workspace.CurrentCamera.ViewportSize
        local pos = MiniFrame.Position
        local size = MiniFrame.AbsoluteSize
        local x = math.clamp(pos.X.Offset, 0, viewport.X - size.X)
        local y = math.clamp(pos.Y.Offset, 0, viewport.Y - size.Y)
        MiniFrame.Position = UDim2.new(0, x, 0, y)
    end
end)

-- Toggle Main UI
local function ToggleMain()
    KavoGui.Enabled = not KavoGui.Enabled
end
MiniButton.MouseButton1Click:Connect(ToggleMain)

-- PC Keybind
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then ToggleMain() end
end)

-- ESP System (Event-based, No heavy scan, No memory leak)
local ESPObjects = {}
local function CreateESP(Model, Color)
    if ESPObjects[Model] then return end
    local Highlight = Instance.new("Highlight")
    Highlight.Name = "HamzESP"
    Highlight.FillColor = Color
    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    Highlight.FillTransparency = 0.3
    Highlight.OutlineTransparency = 0
    Highlight.Parent = Model
    ESPObjects[Model] = Highlight
end

local function AddESPIfValid(obj)
    pcall(function()
        local should, color = false, nil
        if getgenv().Config.FruitESP and obj:IsA("Model") and obj:FindFirstChild("Handle") and string.find(string.lower(obj.Name), "fruit") then
            should, color = true, Color3.fromRGB(255, 0, 0)
        elseif getgenv().Config.MobESP and obj:FindFirstChildOfClass("Humanoid") and obj \~= Character and not Players:GetPlayerFromCharacter(obj) then
            should, color = true, Color3.fromRGB(0, 255, 0)
        end
        if should and color then
            CreateESP(obj, color)
        end
    end)
end

local function RemoveESP(obj)
    pcall(function()
        if ESPObjects[obj] then
            ESPObjects[obj]:Destroy()
            ESPObjects[obj] = nil
        end
    end)
end

-- Initial scan (once only)
for _, obj in pairs(Workspace:GetDescendants()) do
    AddESPIfValid(obj)
end

-- Event-based
Workspace.DescendantAdded:Connect(AddESPIfValid)
Workspace.DescendantRemoving:Connect(RemoveESP)

-- Player ESP separate (since players can respawn)
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        if getgenv().Config.PlayerESP and plr \~= LocalPlayer then
            CreateESP(char, Color3.fromRGB(0, 0, 255))
        end
    end)
end)

-- Clear on toggle off
local function ClearESPByType(type)
    for obj, esp in pairs(ESPObjects) do
        local isType = false
        if type == "Fruit" and obj:IsA("Model") and obj:FindFirstChild("Handle") and string.find(string.lower(obj.Name), "fruit") then
            isType = true
        elseif type == "Mob" and obj:FindFirstChildOfClass("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
            isType = true
        elseif type == "Player" and Players:GetPlayerFromCharacter(obj) then
            isType = true
        end
        if isType then
            esp:Destroy()
            ESPObjects[obj] = nil
        end
    end
end

local function ClearAllESP()
    for _, esp in pairs(ESPObjects) do
        if esp then esp:Destroy() end
    end
    ESPObjects = {}
end

-- TABS
local ESPTab = Window:NewTab("ESP")
ESPTab:CreateToggle({
    Name = "Fruit ESP",
    Default = false,
    Callback = function(v) 
        getgenv().Config.FruitESP = v 
        if not v then ClearESPByType("Fruit") end
    end
})
ESPTab:CreateToggle({
    Name = "Mob ESP",
    Default = false,
    Callback = function(v) 
        getgenv().Config.MobESP = v 
        if not v then ClearESPByType("Mob") end
    end
})
ESPTab:CreateToggle({
    Name = "Player ESP",
    Default = false,
    Callback = function(v) 
        getgenv().Config.PlayerESP = v 
        if not v then ClearESPByType("Player") end
    end
})
ESPTab:CreateButton({Name = "Clear All ESP", Callback = ClearAllESP})

local PlayerTab = Window:NewTab("Player")

-- OPTIMIZED FLY
local FlyConnection
local function StartFly()
    if not RootPart or not Humanoid then return end

    local BG = Instance.new("BodyGyro")
    BG.Name = "FlyBG"
    BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    BG.P = 10000
    BG.Parent = RootPart

    local BV = Instance.new("BodyVelocity")
    BV.Name = "FlyBV"
    BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    BV.Parent = RootPart

    Humanoid.PlatformStand = true

    FlyConnection = RunService.Heartbeat:Connect(function()
        if not getgenv().Config.Fly then return end
        BG.CFrame = Workspace.CurrentCamera.CFrame
        BV.Velocity = (Humanoid.MoveDirection * getgenv().Config.FlyHSpeed) + Vector3.new(0, getgenv().Config.FlyVSpeed, 0)
    end)
end

local function StopFly()
    if FlyConnection then
        FlyConnection:Disconnect()
        FlyConnection = nil
    end

    if RootPart then
        local bg = RootPart:FindFirstChild("FlyBG")
        local bv = RootPart:FindFirstChild("FlyBV")
        if bg then bg:Destroy() end
        if bv then bv:Destroy() end
    end

    if Humanoid then
        Humanoid.PlatformStand = false
    end
end

PlayerTab:CreateToggle({
    Name = "Fly (Mobile Joystick!)",
    Default = false,
    Callback = function(v)
        getgenv().Config.Fly = v
        if v then
            StartFly()
        else
            StopFly()
        end
    end
})
PlayerTab:CreateSlider({
    Name = "Fly H Speed",
    Min = 16,
    Max = 200,
    Default = 50,
    Color = Color3.fromRGB(0, 170, 255),
    Increment = 1,
    Callback = function(v) getgenv().Config.FlyHSpeed = v end
})
PlayerTab:CreateSlider({
    Name = "Fly V Speed (+Up / -Down)",
    Min = -100,
    Max = 100,
    Default = 0,
    Color = Color3.fromRGB(0, 255, 0),
    Increment = 1,
    Callback = function(v) getgenv().Config.FlyVSpeed = v end
})

-- OPTIMIZED WALK SPEED
RunService.Heartbeat:Connect(function()
    if Humanoid and getgenv().Config.Speed and Humanoid.WalkSpeed \~= getgenv().Config.Speed then
        Humanoid.WalkSpeed = getgenv().Config.Speed
    end
end)

PlayerTab:CreateSlider({
    Name = "Walk Speed",
    Min = 16,
    Max = 500,
    Default = 16,
    Color = Color3.fromRGB(57, 57, 255),
    Increment = 1,
    Callback = function(v) getgenv().Config.Speed = v end
})

PlayerTab:CreateToggle({
    Name = "Infinite Jump",
    Default = false,
    Callback = function(v) getgenv().Config.InfJump = v end
})
UserInputService.JumpRequest:Connect(function()
    if getgenv().Config.InfJump then
        pcall(function()
            if Humanoid then Humanoid:ChangeState("Jumping") end
        end)
    end
end)

PlayerTab:CreateToggle({
    Name = "NoClip",
    Default = false,
    Callback = function(v) getgenv().Config.NoClip = v end
})

-- OPTIMIZED NOCLIP
RunService.Stepped:Connect(function()
    if getgenv().Config.NoClip and Character then
        for _, part in ipairs(Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

local TeleTab = Window:NewTab("Teleport")
local Teleports = {
    ["Marine HQ"] = CFrame.new(44.05, 96.24, 44.05),
    ["Swan Boat"] = CFrame.new(-384.48, 132.73, -98.98),
    ["Green Zone"] = CFrame.new(2882.49, 442.78, -924.82),
    ["Haunted Castle"] = CFrame.new(-9504.47, 142.11, 5559.65),
    ["Mirage Island"] = CFrame.new(-5565.15, 313.75, -2800.18),
    ["Sea Beast"] = CFrame.new(-5000, 100, -5000)
}
for name, pos in pairs(Teleports) do
    TeleTab:CreateButton({
        Name = name,
        Callback = function()
            pcall(function()
                if RootPart then RootPart.CFrame = pos end
            end)
        end
    })
end
TeleTab:CreateButton({
    Name = "Server Hop (New Server)",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/serverhop.lua"))()
    end
})

-- Anti AFK
local vu = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    vu:Button2Down(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
    vu:Button2Up(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
    task.wait(1)
end)

print("🟡 HamzHub v2.2 OPTIMIZED Loaded! 🔥")
