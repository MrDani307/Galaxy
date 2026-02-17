-- GalaxyBlock Spawner v2 (Две рабочие кнопки)
local player = game:GetService("Players").LocalPlayer
local replicatedStorage = game:GetService("ReplicatedStorage")

-- Ждём ремоту
local remote = replicatedStorage:WaitForChild("SpawnGalaxyBlock")

-- Создаём GUI
local gui = Instance.new("ScreenGui")
gui.Name = "GalaxySpawner"
gui.ResetOnSpawn = true
gui.Parent = player:WaitForChild("PlayerGui")
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999

-- Цвета для кнопок
local colors = {
    x10 = {
        main = Color3.fromRGB(100, 50, 200),  -- фиолетовый
        accent = Color3.fromRGB(150, 100, 255) -- светлый фиолет
    },
    x100 = {
        main = Color3.fromRGB(200, 30, 120),  -- розовый
        accent = Color3.fromRGB(255, 100, 180) -- светлый розовый
    }
}

-- Функция создания кнопки
local function createButton(xPos, yPos, colorSet, labelText, spawnCount)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 45, 0, 45)
    btn.Position = UDim2.new(xPos, -22, yPos, -22)
    btn.BackgroundColor3 = colorSet.main
    btn.BorderSizePixel = 0
    btn.Active = true
    btn.Draggable = true  -- можно двигать
    btn.Text = ""
    btn.Parent = gui

    -- Скругление
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = btn

    -- Обводка
    local stroke = Instance.new("UIStroke")
    stroke.Color = colorSet.accent
    stroke.Thickness = 1.5
    stroke.Parent = btn

    -- Иконка
    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(1, 0, 0.5, 0)
    icon.Position = UDim2.new(0, 0, 0.1, 0)
    icon.BackgroundTransparency = 1
    icon.Text = "🌀"
    icon.TextColor3 = Color3.fromRGB(255, 255, 255)
    icon.TextScaled = true
    icon.Font = Enum.Font.GothamBold
    icon.Parent = btn

    -- Текст (x10 / x100)
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 0.3, 0)
    textLabel.Position = UDim2.new(0, 0, 0.6, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = labelText
    textLabel.TextColor3 = Color3.fromRGB(220, 220, 255)
    textLabel.TextScaled = true
    textLabel.Font = Enum.Font.Gotham
    textLabel.Parent = btn

    -- Нажатие
    btn.MouseButton1Click:Connect(function()
        -- Спавним нужное количество раз
        for i = 1, spawnCount do
            remote:FireServer()
        end
        
        -- Визуальный эффект (вспышка)
        btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        stroke.Color = Color3.fromRGB(255, 255, 255)
        task.wait(0.05)
        btn.BackgroundColor3 = colorSet.main
        stroke.Color = colorSet.accent
    end)

    return btn
end

-- Создаём две кнопки
local btn10 = createButton(0.4, 0.5, colors.x10, "x10", 10)
local btn100 = createButton(0.6, 0.5, colors.x100, "x100", 100)

-- Маленькие декоративные звёздочки (для красоты)
for i = 1, 6 do
    local star = Instance.new("TextLabel")
    star.Size = UDim2.new(0, 5, 0, 5)
    star.Position = UDim2.new(math.random(30, 70) / 100, 0, math.random(30, 70) / 100, 0)
    star.BackgroundTransparency = 1
    star.Text = "✦"
    star.TextColor3 = Color3.fromRGB(180, 150, 255)
    star.TextScaled = true
    star.Font = Enum.Font.Gotham
    star.Parent = gui
    
    -- Анимация звёздочки
    coroutine.wrap(function()
        while true do
            star.Rotation = star.Rotation + 1
            star.TextTransparency = 0.3 + math.sin(tick() * 2 + i) * 0.3
            task.wait(0.05)
        end
    end)()
end