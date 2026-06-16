-- // BRAINROT CHEATS GUI — FIXED + RELIABLE 2026
-- Вставь ВЕСЬ код

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- Более надёжный способ создать GUI
local function getGuiParent()
    return (gethui and gethui()) or player:FindFirstChild("PlayerGui") or game:GetService("CoreGui")
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrainrotCheats"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = getGuiParent()

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 400, 0, 320)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 16)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "🧠 BRAINROT CHEATS 🧠"
Title.TextColor3 = Color3.fromRGB(255, 100, 200)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

-- Простая кнопка Noclip (чтобы проверить, работает ли вообще)
local NoclipBtn = Instance.new("TextButton")
NoclipBtn.Size = UDim2.new(0.8, 0, 0, 60)
NoclipBtn.Position = UDim2.new(0.1, 0, 0.3, 0)
NoclipBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 100)
NoclipBtn.Text = "NOCLIP: OFF"
NoclipBtn.TextColor3 = Color3.new(1,1,1)
NoclipBtn.TextScaled = true
NoclipBtn.Font = Enum.Font.GothamBold
NoclipBtn.Parent = MainFrame

Instance.new("UICorner", NoclipBtn).CornerRadius = UDim.new(0, 12)

local noclipEnabled = false
local noclipConn

NoclipBtn.MouseButton1Click:Connect(function()
    noclipEnabled = not noclipEnabled
    NoclipBtn.Text = noclipEnabled and "NOCLIP: ON 🔥" or "NOCLIP: OFF"
    NoclipBtn.BackgroundColor3 = noclipEnabled and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(255, 60, 100)

    if noclipConn then noclipConn:Disconnect() end

    if noclipEnabled then
        noclipConn = RunService.Stepped:Connect(function()
            local char = player.Character
            if not char then return end
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end)
    else
        local char = player.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end)

-- Горячая клавиша N
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.N then
        NoclipBtn.MouseButton1Click:Fire() -- имитируем нажатие кнопки
    end
end)

player.CharacterAdded:Connect(function()
    wait(1) -- небольшая задержка после респавна
    print("Персонаж обновлён")
end)

print("✅ GUI должен появиться сейчас! Если не видно — смотри ниже.")
