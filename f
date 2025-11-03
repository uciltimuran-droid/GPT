-- FPS Game Panel Script
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Configuration
local Config = {
    Enabled = false,
    ESP = {
        Enabled = false,
        ShowDistance = true,
        ShowTracers = true,
        TeamCheck = true
    },
    Aimbot = {
        Enabled = false,
        Target = "Head", -- "Head" or "Body"
        Smoothness = 1,
        FOV = 50,
        TeamCheck = true
    },
    FOV = {
        Visible = true,
        Size = 50,
        Color = Color3.fromRGB(255, 255, 255)
    }
}

-- UI Creation
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FPSPanel"
ScreenGui.Parent = player.PlayerGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 300, 0, 400)
MainFrame.Position = UDim2.new(0, 10, 0, 10)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(0.7, 0, 1, 0)
TitleLabel.Position = UDim2.new(0, 5, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "FPS Panel"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.Parent = TitleBar

-- Minimize Button
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -60, 0, 0)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.TextSize = 14
MinimizeButton.Parent = TitleBar

-- Close Button (Minimize to bar)
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
CloseButton.BorderSizePixel = 0
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 14
CloseButton.Parent = TitleBar

-- Content Frame
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, 0, 1, -30)
ContentFrame.Position = UDim2.new(0, 0, 0, 30)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- Minimized Bar
local MinimizedBar = Instance.new("Frame")
MinimizedBar.Name = "MinimizedBar"
MinimizedBar.Size = UDim2.new(0, 200, 0, 30)
MinimizedBar.Position = UDim2.new(0, 10, 0, 10)
MinimizedBar.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
MinimizedBar.BorderSizePixel = 0
MinimizedBar.Visible = false
MinimizedBar.Parent = ScreenGui

local MinimizedLabel = Instance.new("TextLabel")
MinimizedLabel.Name = "MinimizedLabel"
MinimizedLabel.Size = UDim2.new(0.6, 0, 1, 0)
MinimizedLabel.Position = UDim2.new(0, 5, 0, 0)
MinimizedLabel.BackgroundTransparency = 1
MinimizedLabel.Text = "FPS Panel"
MinimizedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizedLabel.TextXAlignment = Enum.TextXAlignment.Left
MinimizedLabel.Font = Enum.Font.GothamBold
MinimizedLabel.TextSize = 12
MinimizedLabel.Parent = MinimizedBar

local RestoreButton = Instance.new("TextButton")
RestoreButton.Name = "RestoreButton"
RestoreButton.Size = UDim2.new(0, 60, 0, 30)
RestoreButton.Position = UDim2.new(1, -65, 0, 0)
RestoreButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
RestoreButton.BorderSizePixel = 0
RestoreButton.Text = "Restore"
RestoreButton.TextColor3 = Color3.fromRGB(255, 255, 255)
RestoreButton.Font = Enum.Font.Gotham
RestoreButton.TextSize = 12
RestoreButton.Parent = MinimizedBar

-- Create UI Elements
local function CreateToggle(name, text, defaultValue, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Name = name .. "Toggle"
    ToggleFrame.Size = UDim2.new(1, -10, 0, 25)
    ToggleFrame.BackgroundTransparency = 1
    ToggleFrame.Parent = ContentFrame
    
    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Name = "Button"
    ToggleButton.Size = UDim2.new(0, 40, 0, 20)
    ToggleButton.Position = UDim2.new(1, -45, 0, 2)
    ToggleButton.BackgroundColor3 = defaultValue and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(170, 0, 0)
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Text = ""
    ToggleButton.Font = Enum.Font.Gotham
    ToggleButton.TextSize = 12
    ToggleButton.Parent = ToggleFrame
    
    local ToggleLabel = Instance.new("TextLabel")
    ToggleLabel.Name = "Label"
    ToggleLabel.Size = UDim2.new(1, -50, 1, 0)
    ToggleLabel.BackgroundTransparency = 1
    ToggleLabel.Text = text
    ToggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    ToggleLabel.Font = Enum.Font.Gotham
    ToggleLabel.TextSize = 12
    ToggleLabel.Parent = ToggleFrame
    
    ToggleButton.MouseButton1Click:Connect(function()
        local newValue = not defaultValue
        defaultValue = newValue
        ToggleButton.BackgroundColor3 = newValue and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(170, 0, 0)
        callback(newValue)
    end)
    
    return ToggleFrame
end

local function CreateSlider(name, text, minValue, maxValue, defaultValue, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Name = name .. "Slider"
    SliderFrame.Size = UDim2.new(1, -10, 0, 40)
    SliderFrame.BackgroundTransparency = 1
    SliderFrame.Parent = ContentFrame
    
    local SliderLabel = Instance.new("TextLabel")
    SliderLabel.Name = "Label"
    SliderLabel.Size = UDim2.new(1, 0, 0, 20)
    SliderLabel.BackgroundTransparency = 1
    SliderLabel.Text = text .. ": " .. defaultValue
    SliderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
    SliderLabel.Font = Enum.Font.Gotham
    SliderLabel.TextSize = 12
    SliderLabel.Parent = SliderFrame
    
    local SliderTrack = Instance.new("Frame")
    SliderTrack.Name = "Track"
    SliderTrack.Size = UDim2.new(1, 0, 0, 5)
    SliderTrack.Position = UDim2.new(0, 0, 0, 25)
    SliderTrack.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    SliderTrack.BorderSizePixel = 0
    SliderTrack.Parent = SliderFrame
    
    local SliderThumb = Instance.new("Frame")
    SliderThumb.Name = "Thumb"
    SliderThumb.Size = UDim2.new(0, 10, 0, 15)
    SliderThumb.Position = UDim2.new(0, 0, 0, 20)
    SliderThumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SliderThumb.BorderSizePixel = 0
    SliderThumb.Parent = SliderFrame
    
    local function UpdateSlider(value)
        local percent = (value - minValue) / (maxValue - minValue)
        SliderThumb.Position = UDim2.new(percent, -5, 0, 20)
        SliderLabel.Text = text .. ": " .. math.floor(value)
        callback(value)
    end
    
    local dragging = false
    SliderThumb.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)
    
    SliderThumb.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local mousePos = Vector2.new(input.Position.X, input.Position.Y)
            local absolutePos = SliderTrack.AbsolutePosition
            local absoluteSize = SliderTrack.AbsoluteSize
            
            local relativeX = (mousePos.X - absolutePos.X) / absoluteSize.X
            relativeX = math.clamp(relativeX, 0, 1)
            
            local value = minValue + (maxValue - minValue) * relativeX
            UpdateSlider(value)
        end
    end)
    
    UpdateSlider(defaultValue)
    return SliderFrame
end

local function CreateDropdown(name, text, options, defaultValue, callback)
    local DropdownFrame = Instance.new("Frame")
    DropdownFrame.Name = name .. "Dropdown"
    DropdownFrame.Size = UDim2.new(1, -10, 0, 40)
    DropdownFrame.BackgroundTransparency = 1
    DropdownFrame.Parent = ContentFrame
    
    local DropdownLabel = Instance.new("TextLabel")
    DropdownLabel.Name = "Label"
    DropdownLabel.Size = UDim2.new(0.5, 0, 0, 20)
    DropdownLabel.BackgroundTransparency = 1
    DropdownLabel.Text = text
    DropdownLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    DropdownLabel.TextXAlignment = Enum.TextXAlignment.Left
    DropdownLabel.Font = Enum.Font.Gotham
    DropdownLabel.TextSize = 12
    DropdownLabel.Parent = DropdownFrame
    
    local DropdownButton = Instance.new("TextButton")
    DropdownButton.Name = "Button"
    DropdownButton.Size = UDim2.new(0.4, 0, 0, 25)
    DropdownButton.Position = UDim2.new(0.55, 0, 0, 0)
    DropdownButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    DropdownButton.BorderSizePixel = 0
    DropdownButton.Text = defaultValue
    DropdownButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    DropdownButton.Font = Enum.Font.Gotham
    DropdownButton.TextSize = 12
    DropdownButton.Parent = DropdownFrame
    
    local DropdownMenu = Instance.new("ScrollingFrame")
    DropdownMenu.Name = "Menu"
    DropdownMenu.Size = UDim2.new(0.4, 0, 0, 0)
    DropdownMenu.Position = UDim2.new(0.55, 0, 0, 25)
    DropdownMenu.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    DropdownMenu.BorderSizePixel = 0
    DropdownMenu.ScrollBarThickness = 3
    DropdownMenu.Visible = false
    DropdownMenu.Parent = DropdownFrame
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = DropdownMenu
    
    for _, option in pairs(options) do
        local OptionButton = Instance.new("TextButton")
        OptionButton.Size = UDim2.new(1, 0, 0, 20)
        OptionButton.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
        OptionButton.BorderSizePixel = 0
        OptionButton.Text = option
        OptionButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        OptionButton.Font = Enum.Font.Gotham
        OptionButton.TextSize = 11
        OptionButton.Parent = DropdownMenu
        
        OptionButton.MouseButton1Click:Connect(function()
            DropdownButton.Text = option
            DropdownMenu.Visible = false
            callback(option)
        end)
    end
    
    DropdownButton.MouseButton1Click:Connect(function()
        DropdownMenu.Visible = not DropdownMenu.Visible
        DropdownMenu.Size = UDim2.new(0.4, 0, 0, math.min(#options * 20, 100))
    end)
    
    return DropdownFrame
end

-- Create UI Layout
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 5)
UIListLayout.Parent = ContentFrame

-- Create Toggles
local ESPToggle = CreateToggle("ESP", "ESP Enabled", Config.ESP.Enabled, function(value)
    Config.ESP.Enabled = value
end)

local TracersToggle = CreateToggle("Tracers", "Show Tracers", Config.ESP.ShowTracers, function(value)
    Config.ESP.ShowTracers = value
end)

local DistanceToggle = CreateToggle("Distance", "Show Distance", Config.ESP.ShowDistance, function(value)
    Config.ESP.ShowDistance = value
end)

local TeamCheckToggle = CreateToggle("TeamCheck", "Team Check", Config.ESP.TeamCheck, function(value)
    Config.ESP.TeamCheck = value
end)

local AimbotToggle = CreateToggle("Aimbot", "Aimbot Enabled", Config.Aimbot.Enabled, function(value)
    Config.Aimbot.Enabled = value
end)

local FOVToggle = CreateToggle("FOV", "Show FOV Circle", Config.FOV.Visible, function(value)
    Config.FOV.Visible = value
end)

-- Create Sliders
local FOVSizeSlider = CreateSlider("FOVSize", "FOV Size", 1, 100, Config.FOV.Size, function(value)
    Config.FOV.Size = value
end)

local SmoothnessSlider = CreateSlider("Smoothness", "Aimbot Smoothness", 1, 10, Config.Aimbot.Smoothness, function(value)
    Config.Aimbot.Smoothness = value
end)

-- Create Dropdowns
local TargetDropdown = CreateDropdown("Target", "Aimbot Target", {"Head", "Body"}, Config.Aimbot.Target, function(value)
    Config.Aimbot.Target = value
end)

-- ESP System
local ESPObjects = {}
local FOVCircle = nil

local function CreateESP(player)
    if ESPObjects[player] then return end
    
    local espFolder = Instance.new("Folder")
    espFolder.Name = player.Name .. "ESP"
    espFolder.Parent = ScreenGui
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "Highlight"
    highlight.Adornee = nil
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.OutlineTransparency = 0
    highlight.Parent = espFolder
    
    local distanceLabel = Instance.new("TextLabel")
    distanceLabel.Name = "DistanceLabel"
    distanceLabel.Size = UDim2.new(0, 100, 0, 20)
    distanceLabel.BackgroundTransparency = 1
    distanceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    distanceLabel.TextStrokeTransparency = 0
    distanceLabel.Font = Enum.Font.GothamBold
    distanceLabel.TextSize = 14
    distanceLabel.Visible = false
    distanceLabel.Parent = espFolder
    
    local tracer = Instance.new("Frame")
    tracer.Name = "Tracer"
    tracer.Size = UDim2.new(0, 1, 0, 1)
    tracer.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    tracer.BorderSizePixel = 0
    tracer.Visible = false
    tracer.Parent = espFolder
    
    ESPObjects[player] = espFolder
end

local function RemoveESP(player)
    if ESPObjects[player] then
        ESPObjects[player]:Destroy()
        ESPObjects[player] = nil
    end
end

local function UpdateESP()
    for player, espFolder in pairs(ESPObjects) do
        if player and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character:FindFirstChild("HumanoidRootPart") then
            local highlight = espFolder:FindFirstChild("Highlight")
            local distanceLabel = espFolder:FindFirstChild("DistanceLabel")
            local tracer = espFolder:FindFirstChild("Tracer")
            
            if highlight then
                highlight.Adornee = player.Character
                
                -- Team check
                if Config.ESP.TeamCheck and player.Team == player.Team then
                    highlight.FillColor = Color3.fromRGB(0, 255, 0)
                else
                    highlight.FillColor = Color3.fromRGB(255, 0, 0)
                end
            end
            
            if distanceLabel and Config.ESP.ShowDistance then
                local distance = (player.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                distanceLabel.Text = player.Name .. " (" .. math.floor(distance) .. "m)"
                
                -- Update position on screen
                local vector, onScreen = workspace.CurrentCamera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
                if onScreen then
                    distanceLabel.Position = UDim2.new(0, vector.X, 0, vector.Y)
                    distanceLabel.Visible = true
                else
                    distanceLabel.Visible = false
                end
            else
                if distanceLabel then
                    distanceLabel.Visible = false
                end
            end
            
            if tracer and Config.ESP.ShowTracers then
                local vector, onScreen = workspace.CurrentCamera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
                if onScreen then
                    local screenCenter = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y)
                    
                    tracer.Size = UDim2.new(0, 2, 0, (Vector2.new(vector.X, vector.Y) - screenCenter).Magnitude)
                    tracer.Position = UDim2.new(0, screenCenter.X, 0, screenCenter.Y)
                    tracer.Rotation = math.deg(math.atan2(vector.Y - screenCenter.Y, vector.X - screenCenter.X)) + 90
                    tracer.Visible = true
                else
                    tracer.Visible = false
                end
            else
                if tracer then
                    tracer.Visible = false
                end
            end
        else
            if espFolder then
                local highlight = espFolder:FindFirstChild("Highlight")
                local distanceLabel = espFolder:FindFirstChild("DistanceLabel")
                local tracer = espFolder:FindFirstChild("Tracer")
                
                if highlight then highlight.Adornee = nil end
                if distanceLabel then distanceLabel.Visible = false end
                if tracer then tracer.Visible = false end
            end
        end
    end
end

-- FOV Circle
local function CreateFOVCircle()
    if FOVCircle then FOVCircle:Destroy() end
    
    FOVCircle = Instance.new("Frame")
    FOVCircle.Name = "FOVCircle"
    FOVCircle.Size = UDim2.new(0, Config.FOV.Size * 2, 0, Config.FOV.Size * 2)
    FOVCircle.Position = UDim2.new(0.5, -Config.FOV.Size, 0.5, -Config.FOV.Size)
    FOVCircle.BackgroundColor3 = Config.FOV.Color
    FOVCircle.BackgroundTransparency = 0.7
    FOVCircle.BorderSizePixel = 0
    FOVCircle.Visible = Config.FOV.Visible
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = FOVCircle
    
    FOVCircle.Parent = ScreenGui
end

-- Aimbot System
local function GetClosestPlayer()
    local closestPlayer = nil
    local closestDistance = Config.FOV.Size
    
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("Humanoid") and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
            if Config.Aimbot.TeamCheck and otherPlayer.Team == player.Team then
                continue
            end
            
            local character = otherPlayer.Character
            local targetPart = character:FindFirstChild(Config.Aimbot.Target) or character:FindFirstChild("HumanoidRootPart")
            
            if targetPart then
                local vector, onScreen = workspace.CurrentCamera:WorldToViewportPoint(targetPart.Position)
                local distance = (Vector2.new(vector.X, vector.Y) - Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)).Magnitude
                
                if onScreen and distance <= closestDistance then
                    closestPlayer = otherPlayer
                    closestDistance = distance
                end
            end
        end
    end
    
    return closestPlayer
end

local function AimAt(targetPlayer)
    if not targetPlayer or not targetPlayer.Character then return end
    
    local character = targetPlayer.Character
    local targetPart = character:FindFirstChild(Config.Aimbot.Target) or character:FindFirstChild("HumanoidRootPart")
    
    if targetPart then
        local camera = workspace.CurrentCamera
        local mouse = player:GetMouse()
        
        local targetPosition = targetPart.Position
        local screenPoint = camera:WorldToScreenPoint(targetPosition)
        
        if screenPoint then
            local smoothness = Config.Aimb
