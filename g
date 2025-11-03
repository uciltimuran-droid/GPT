-- Movable & Minimize ESP Panel Script (LocalScript) -- Place this LocalScript in StarterPlayer > StarterPlayerScripts

-- GUI Creation local ScreenGui = Instance.new("ScreenGui") ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui") ScreenGui.ResetOnSpawn = false

local Panel = Instance.new("Frame") Panel.Size = UDim2.new(0, 200, 0, 120) Panel.Position = UDim2.new(0.05, 0, 0.2, 0) Panel.BackgroundColor3 = Color3.fromRGB(25, 25, 25) Panel.Active = true Panel.Draggable = true Panel.Parent = ScreenGui

local Title = Instance.new("TextLabel") Title.Size = UDim2.new(1, 0, 0, 25) Title.Text = "ESP Panel" Title.BackgroundColor3 = Color3.fromRGB(45, 45, 45) Title.TextColor3 = Color3.fromRGB(255, 255, 255) Title.Parent = Panel

local MinimizeButton = Instance.new("TextButton") MinimizeButton.Size = UDim2.new(0, 20, 0, 20) MinimizeButton.Position = UDim2.new(1, -25, 0, 2) MinimizeButton.Text = "-" MinimizeButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70) MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255) MinimizeButton.Parent = Panel

local Content = Instance.new("Frame") Content.Size = UDim2.new(1, 0, 1, -25) Content.Position = UDim2.new(0, 0, 0, 25) Content.BackgroundTransparency = 1 Content.Parent = Panel

local ESPToggle = Instance.new("TextButton") ESPToggle.Size = UDim2.new(1, -10, 0, 40) ESPToggle.Position = UDim2.new(0, 5, 0, 5) ESPToggle.Text = "ESP: OFF" ESPToggle.BackgroundColor3 = Color3.fromRGB(60, 60, 60) ESPToggle.TextColor3 = Color3.fromRGB(255, 255, 255) ESPToggle.Parent = Content

local espEnabled = false

MinimizeButton.MouseButton1Click:Connect(function() Content.Visible = not Content.Visible end)

-- ESP Logic local RunService = game:GetService("RunService") local Players = game:GetService("Players") local LocalPlayer = Players.LocalPlayer

local function createESP(player) if player == LocalPlayer then return end

local Billboard = Instance.new("BillboardGui")
Billboard.Name = "ESP"
Billboard.Size = UDim2.new(4, 0, 1, 0)
Billboard.AlwaysOnTop = true

local NameLabel = Instance.new("TextLabel")
NameLabel.Size = UDim2.new(1, 0, 1, 0)
NameLabel.BackgroundTransparency = 1
NameLabel.TextColor3 = Color3.new(1, 0, 0)
NameLabel.TextScaled = true
NameLabel.Parent = Billboard

Billboard.Parent = player.Character:WaitForChild("Head")

-- Line ESP
local Beam = Instance.new("Beam")
local Attachment1 = Instance.new("Attachment", player.Character:WaitForChild("HumanoidRootPart"))
local Attachment2 = Instance.new("Attachment", LocalPlayer.Character:WaitForChild("HumanoidRootPart"))
Beam.Attachment0 = Attachment2
Beam.Attachment1 = Attachment1
Beam.Parent = player.Character

end

local function removeESP(player) if player.Character and player.Character:FindFirstChild("Head") then local esp = player.Character.Head:FindFirstChild("ESP") if esp then esp:Destroy() end end if player.Character then for _, v in pairs(player.Character:GetChildren()) do if v:IsA("Beam") then v:Destroy() end end end end

ESPToggle.MouseButton1Click:Connect(function() espEnabled = not espEnabled ESPToggle.Text = espEnabled and "ESP: ON" or "ESP: OFF"

for _, player in pairs(Players:GetPlayers()) do
    if espEnabled then
        if player.Character and player.Character:FindFirstChild("Head") then
            createESP(player)
        end
    else
        removeESP(player)
    end
end

end)

Players.PlayerAdded:Connect(function(player) player.CharacterAdded:Connect(function() if espEnabled then createESP(player) end end) end)

Players.PlayerRemoving:Connect(function(player) removeESP(player) end)
