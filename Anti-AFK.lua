local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "DEXTER Coordinates",
   LoadingTitle = "Ініціалізація...",
   LoadingSubtitle = "Delta X",
   ConfigurationSaving = { Enabled = false }
})

local Tab = Window:CreateTab("📍 Позиція", 4483362458)
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local coordsLabel = Tab:CreateLabel("Координати: X: 0, Y: 0, Z: 0")

-- Оновлення координат кожного кадру
RunService.RenderStepped:Connect(function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local pos = player.Character.HumanoidRootPart.Position
        coordsLabel:Set("Координати: X: " .. math.floor(pos.X) .. ", Y: " .. math.floor(pos.Y) .. ", Z: " .. math.floor(pos.Z))
    end
end)

-- Кнопка для копіювання в буфер обміну
Tab:CreateButton({
    Name = "📋 Копіювати координати",
    Callback = function()
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local pos = player.Character.HumanoidRootPart.Position
            local posString = math.floor(pos.X) .. ", " .. math.floor(pos.Y) .. ", " .. math.floor(pos.Z)
            setclipboard(posString)
            Rayfield:Notify({Title = "Скопійовано!", Content = posString, Duration = 2})
        end
    end
})
