local sg = Instance.new("ScreenGui")
sg.Name = "DexomiToggle"
sg.ResetOnSpawn = false
sg.Enabled = true
sg.IgnoreGuiInset = true
sg.DisplayOrder = 10000
sg.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 40, 0, 40)
toggleBtn.Position = UDim2.new(0.5, -20, 0.18, -20)
toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
toggleBtn.Text = "DX"
toggleBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
toggleBtn.TextScaled = true
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.BorderSizePixel = 0
toggleBtn.Parent = sg

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = toggleBtn

local mainGui = Instance.new("Frame")
mainGui.Name = "DexomiMain"
mainGui.Size = UDim2.new(0, 240, 0, 380)
mainGui.Position = UDim2.new(1, -235, 1, 0)
mainGui.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
mainGui.BorderSizePixel = 0
mainGui.Parent = sg

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainGui

local mainTitle = Instance.new("TextButton")
mainTitle.Size = UDim2.new(1, 0, 0, 40)
mainTitle.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
mainTitle.BorderSizePixel = 0
mainTitle.Text = "Dexomi 🪐"
mainTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
mainTitle.TextScaled = true
mainTitle.Font = Enum.Font.GothamBold
mainTitle.Parent = mainGui

local tweenService = game:GetService("TweenService")
local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local fullPos = UDim2.new(1, -235, 1, -200)
local miniPos = UDim2.new(1, -235, 1, -40)
local fullSize = UDim2.new(0, 240, 0, 380)
local miniSize = UDim2.new(0, 240, 0, 40)

local isFull = false

local function toggle()
    isFull = not isFull
    
    if isFull then
        tweenService:Create(mainGui, tweenInfo, {Position = fullPos, Size = fullSize}):Play()
    else
        tweenService:Create(mainGui, tweenInfo, {Position = miniPos, Size = miniSize}):Play()
    end
end

toggleBtn.MouseButton1Click:Connect(toggle)
mainTitle.MouseButton1Click:Connect(toggle)

game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "Dexomi 🪐",
    Text = "By Amal4ik",
    Duration = 6
})
