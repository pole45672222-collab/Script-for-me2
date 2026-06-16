-- // BRAINROT NOCLIP ДЛЯ DELTA EXECUTOR
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- Специально для Delta
local function getParent()
    return gethui and gethui() or game:GetService("CoreGui")
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrainrotDelta"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = getParent()

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 340, 0, 240)
Frame.Position = UDim2.new(0.5, -170, 0.4, 0)
Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 18)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "🧠 BRAINROT NOCLIP 🧠"
Title.TextColor3 = Color3.fromRGB(255, 110, 200)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = Frame

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0.85, 0, 0, 80)
ToggleBtn.Position = UDim2.new(0.075, 0, 0.32, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 70, 110)
ToggleBtn.Text = "NOCLIP: OFF"
ToggleBtn.TextColor3 = Color3.new(1,1,1)
ToggleBtn.TextScaled = true
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Parent = Frame

Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 14)

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 35)
Status.Position = UDim2.new(0, 0, 0.78, 0)
Status.BackgroundTransparency = 1
Status.Text = "Нажми кнопку или N"
Status.TextColor3 = Color3.fromRGB(160, 200, 255)
Status.TextScaled = true
Status.Parent = Frame

-- Логика
local enabled = false
local connection

ToggleBtn.MouseButton1Click:Connect(function()
    enabled = not enabled
    
    if enabled then
        ToggleBtn.Text = "NOCLIP: ON 🔥"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
        Status.Text = "Стены больше не преграда"
        
        connection = RunService.Stepped:Connect(function()
            local char = player.Character
            if not char then return end
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.CanCollide = false
                end
            end
        end)
    else
        ToggleBtn.Text = "NOCLIP: OFF"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 70, 110)
        Status.Text = "Коллизия включена"
        
        if connection then 
            connection:Disconnect() 
        end
        
        local char = player.Character
        if char then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.CanCollide = true
                end
            end
        end
    end
end)

-- Hotkey N (работает на большинстве executors)
UserInputService.InputBegan:Connect(function(inp, gp)
    if gp then return end
    if inp.KeyCode == Enum.KeyCode.N then
        ToggleBtn.MouseButton1Click:Fire()
    end
end)

print("✅ Brainrot Noclip для Delta загружен! Ищи окно в игре.")
