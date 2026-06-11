--[[
    ИНЖЕКТОР DELTA | SEX TELEPORT
    Версия: 1.0.0 (NSFW 18+)
    Цель: Телепорт к выбранному игроку с анимацией полового акта
--]]

-- Инициализация библиотеки
local Delta = loadstring(game:HttpGet("https://raw.githubusercontent.com/DeltaStream/Delta/main/source.lua"))()
local UI = Delta:CreateWindow("SEX INJECTOR", "NSFW 18+")

-- Сервисы
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- Переменные
local LocalPlayer = Players.LocalPlayer
local TargetPlayer = nil
local IsSexActive = false
local SexConnection = nil
local CurrentAnimation = nil
local FakeDick = nil
local FakeAss = nil

-- Функция создания 3D моделей (хуй и жопа)
local function CreateSexModels()
    -- Создаём хуй для LocalPlayer
    if not FakeDick then
        FakeDick = Instance.new("Part")
        FakeDick.Name = "FakeDick"
        FakeDick.Size = Vector3.new(0.5, 2.5, 0.5)
        FakeDick.Color = Color3.fromRGB(255, 204, 153)
        FakeDick.Material = Enum.Material.SmoothPlastic
        FakeDick.CanCollide = false
        FakeDick.Massless = true

        -- Головка
        local Tip = Instance.new("Part")
        Tip.Name = "Tip"
        Tip.Size = Vector3.new(0.6, 0.8, 0.6)
        Tip.Color = Color3.fromRGB(255, 150, 150)
        Tip.Material = Enum.Material.SmoothPlastic
        Tip.CanCollide = false
        Tip.Massless = true

        local Weld = Instance.new("WeldConstraint")
        Weld.Part0 = FakeDick
        Weld.Part1 = Tip
        Tip.Position = FakeDick.Position + Vector3.new(0, 1.65, 0)
        Tip.Parent = FakeDick

        FakeDick.Parent = workspace
    end

    -- Создаём жопу для TargetPlayer
    if TargetPlayer and TargetPlayer.Character and not FakeAss then
        local HRP = TargetPlayer.Character:FindFirstChild("HumanoidRootPart")
        if HRP then
            FakeAss = Instance.new("Part")
            FakeAss.Name = "FakeAss"
            FakeAss.Size = Vector3.new(1.5, 1, 1.5)
            FakeAss.Color = Color3.fromRGB(255, 204, 153)
            FakeAss.Material = Enum.Material.SmoothPlastic
            FakeAss.CanCollide = false
            FakeAss.Massless = true
            FakeAss.CFrame = HRP.CFrame * CFrame.new(0, -2, -1)
            FakeAss.Parent = workspace
        end
    end
end

-- Функция анимации секса
local function PlaySexAnimation()
    if not TargetPlayer or not TargetPlayer.Character then return end
    if not LocalPlayer.Character then return end

    CreateSexModels()

    local LocalHRP = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local TargetHRP = TargetPlayer.Character:FindFirstChild("HumanoidRootPart")

    if not LocalHRP or not TargetHRP then return end

    -- Позиционирование
    local function PositionForSex()
        if FakeDick and FakeAss and TargetHRP and LocalHRP then
            -- Обновляем позицию жопы
            FakeAss.CFrame = TargetHRP.CFrame * CFrame.new(0, -2, -1)

            -- Позиция хуя за LocalPlayer
            local dickPos = LocalHRP.CFrame * CFrame.new(0, -1, -2)
            FakeDick.CFrame = dickPos

            -- Анимация движения
            local targetPos = FakeAss.Position
            local dickMove = targetPos + Vector3.new(0, 0, 1.5)

            -- Толчковая анимация
            TweenService:Create(FakeDick, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
                CFrame = CFrame.new(dickMove) * CFrame.Angles(math.rad(-30), 0, 0)
            }):Play()
        end
    end

    -- Запускаем цикл анимации
    SexConnection = RunService.RenderStepped:Connect(function()
        if IsSexActive and TargetPlayer and TargetPlayer.Character then
            -- Телепорт к цели
            if TargetHRP and LocalHRP then
                LocalHRP.CFrame = TargetHRP.CFrame * CFrame.new(0, 0, 3)
            end
            PositionForSex()
        end
    end)
end

-- Функция очистки
local function CleanupSex()
    IsSexActive = false
    if SexConnection then
        SexConnection:Disconnect()
        SexConnection = nil
    end
    if FakeDick then
        FakeDick:Destroy()
        FakeDick = nil
    end
    if FakeAss then
        FakeAss:Destroy()
        FakeAss = nil
    end
end

-- Создание UI
local MainTab = UI:CreateTab("SEX MENU", "heart")

-- Поле SEX (заголовок)
MainTab:CreateSection("SEX FUNCTION 18+")

-- Выбор игрока
local PlayerDropdown = MainTab:CreateDropdown("Выбери игрока для ебли", function(selectedPlayer)
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Name == selectedPlayer and player ~= LocalPlayer then
            TargetPlayer = player
            break
        end
    end
end)

-- Обновление списка игроков
local function UpdatePlayerList()
    local playerNames = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(playerNames, player.Name)
        end
    end
    PlayerDropdown:Refresh(playerNames)
end

UpdatePlayerList()
Players.PlayerAdded:Connect(UpdatePlayerList)
Players.PlayerRemoving:Connect(function(player)
    if player == TargetPlayer then
        CleanupSex()
        TargetPlayer = nil
    end
    UpdatePlayerList()
end)

-- Кнопка включения/выключения SEX
local SexToggle = MainTab:CreateToggle("SEX ON/OFF", false, function(state)
    if state then
        if TargetPlayer then
            IsSexActive = true
            PlaySexAnimation()
        else
            Delta:Notify("Выбери игрока сначала!", "error")
            SexToggle:Set(false)
        end
    else
        CleanupSex()
    end
end)

-- Дополнительные настройки анимации
MainTab:CreateSection("НАСТРОЙКИ ЕБЛИ")

MainTab:CreateSlider("Скорость ебли", 1, 10, 5, function(speed)
    -- Здесь можно менять скорость твина
end)

MainTab:CreateSlider("Глубина проникновения", 0.5, 3, 1.5, function(depth)
    -- Здесь можно менять глубину
end)

-- Защита от ошибок
LocalPlayer.CharacterAdded:Connect(function()
    if IsSexActive then
        CleanupSex()
        if TargetPlayer then
            wait(0.5)
            IsSexActive = true
            PlaySexAnimation()
        end
    end
end)

-- Уведомление о загрузке
Delta:Notify("SEX INJECTOR ЗАГРУЖЕН | Создано для ебли", "success")
