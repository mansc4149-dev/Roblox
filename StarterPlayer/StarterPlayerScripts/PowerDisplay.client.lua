local Players = game:GetService("Players")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PowerDisplayGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local label = Instance.new("TextLabel")
label.Name = "PowerLabel"
label.Size = UDim2.fromOffset(280, 44)
label.AnchorPoint = Vector2.new(0.5, 0)
label.Position = UDim2.fromScale(0.5, 0)
label.Position = label.Position + UDim2.fromOffset(0, 12)
label.BackgroundTransparency = 0.3
label.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
label.BorderSizePixel = 0
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.TextScaled = true
label.Font = Enum.Font.GothamBold
label.Text = "Power: 0"
label.Parent = screenGui

local function updateLabel(value)
	label.Text = "Power: " .. tostring(value)
end

local leaderstats = player:WaitForChild("leaderstats")
local power = leaderstats:WaitForChild("Power")

updateLabel(power.Value)
power:GetPropertyChangedSignal("Value"):Connect(function()
	updateLabel(power.Value)
end)
