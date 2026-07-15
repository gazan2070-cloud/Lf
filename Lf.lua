-- ============================================
--  RYZEN GOLD BOMB SPAWNER (FULL FUNCTIONAL)
--  Для MMB ROBLOX Real Zyleak
--  Спавнит ИМЕННО золотую (платную) бомбу
-- ============================================

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "RyzenGoldSpawner"
gui.Parent = player:WaitForChild("PlayerGui")
gui.ResetOnSpawn = false

-- ===== МЕНЮ =====
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 220)
frame.Position = UDim2.new(0.5, -175, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 3
frame.BorderColor3 = Color3.fromRGB(255, 215, 0)
frame.Parent = gui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "🌟 GOLD BOMB SPAWNER"
title.TextColor3 = Color3.fromRGB(255, 215, 0)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Кнопка спавна
local spawnBtn = Instance.new("TextButton")
spawnBtn.Size = UDim2.new(0.9, 0, 0, 50)
spawnBtn.Position = UDim2.new(0.05, 0, 0.25, 0)
spawnBtn.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
spawnBtn.Text = "💣 ЗОЛОТАЯ БОМБА"
spawnBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
spawnBtn.TextScaled = true
spawnBtn.Font = Enum.Font.GothamBold
spawnBtn.Parent = frame

-- Кнопка обхода покупки
local bypassBtn = Instance.new("TextButton")
bypassBtn.Size = UDim2.new(0.9, 0, 0, 40)
bypassBtn.Position = UDim2.new(0.05, 0, 0.58, 0)
bypassBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
bypassBtn.Text = "🛒 СДЕЛАТЬ БЕСПЛАТНОЙ"
bypassBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
bypassBtn.TextScaled = true
bypassBtn.Font = Enum.Font.GothamBold
bypassBtn.Parent = frame

-- Статус
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 1, -35)
status.BackgroundTransparency = 1
status.Text = "⚡ Готов к спавну"
status.TextColor3 = Color3.fromRGB(100, 255, 100)
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.Parent = frame

-- Кнопка закрытия
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 30)
closeBtn.Position = UDim2.new(1, -40, 0, 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = frame

local showBtn = Instance.new("TextButton")
showBtn.Size = UDim2.new(0, 60, 0, 40)
showBtn.Position = UDim2.new(1, -70, 0, 10)
showBtn.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
showBtn.Text = "🔽"
showBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
showBtn.TextScaled = true
showBtn.Font = Enum.Font.GothamBold
showBtn.Visible = false
showBtn.Parent = gui

closeBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
    showBtn.Visible = true
end)

showBtn.MouseButton1Click:Connect(function()
    frame.Visible = true
    showBtn.Visible = false
end)

-- ===== ФУНКЦИЯ ПОИСКА ЗОЛОТОЙ БОМБЫ =====
local function findGoldBomb()
    status.Text = "🔍 Поиск золотой бомбы..."
    status.TextColor3 = Color3.fromRGB(255, 255, 0)
    
    local found = nil
    
    -- Ищем по цвету, названию, свойствам
    for _, obj in pairs(game:GetDescendants()) do
        -- Проверяем название
        if obj.Name:lower():match("gold") or obj.Name:lower():match("golden") then
            if obj:IsA("Tool") or obj:IsA("Model") then
                -- Проверяем цвет (если есть)
                local colorOk = false
                if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                    local handle = obj.Handle
                    if handle and handle:IsA("BasePart") then
                        local color = handle.BrickColor or handle.Color
                        if color then
                            local r, g, b = color.r or 0, color.g or 0, color.b or 0
                            if g > 150 and r > 100 and b < 100 then
                                colorOk = true
                            end
                        end
                    end
                end
                
                -- Если название содержит gold и цвет золотой, или просто имя подходит
                if colorOk or obj.Name:lower():match("gold") then
                    found = obj
                    break
                end
            end
        end
    end
    
    -- Если не нашли, ищем любую бомбу и проверяем, платная ли она
    if not found then
        for _, obj in pairs(game:GetDescendants()) do
            if obj:IsA("Tool") and obj.Name:lower():match("bomb") then
                -- Проверяем, есть ли у неё цена
                local attributes = obj:GetAttributes()
                if attributes.Price and attributes.Price > 0 then
                    found = obj
                    break
                end
            end
        end
    end
    
    return found
end

-- ===== ФУНКЦИЯ СПАВНА ЗОЛОТОЙ БОМБЫ =====
local function spawnGoldBomb()
    status.Text = "⏳ Спавн золотой бомбы..."
    status.TextColor3 = Color3.fromRGB(255, 200, 0)
    
    -- Находим бомбу
    local bomb = findGoldBomb()
    
    if bomb then
        -- Клонируем бомбу
        local clone = bomb:Clone()
        clone.Parent = player.Backpack
        
        -- Делаем её бесплатной (если есть цена)
        if clone:GetAttribute("Price") then
            clone:SetAttribute("Price", 0)
        end
        
        -- Убираем любые блокировки
        for _, child in pairs(clone:GetDescendants()) do
            if child:IsA("BasePart") and child:FindFirstChild("ClickDetector") then
                child.ClickDetector.MaxActivationDistance = 999
            end
        end
        
        status.Text = "✅ ЗОЛОТАЯ БОМБА ЗАСПАВНЕНА!"
        status.TextColor3 = Color3.fromRGB(0, 255, 0)
        
        -- Выводим в консоль информацию
        print("[Ryzen] Золотая бомба заспавнена: " .. bomb.Name)
    else
        status.Text = "❌ Золотая бомба не найдена!"
        status.TextColor3 = Color3.fromRGB(255, 0, 0)
        print("[Ryzen] Ошибка: золотая бомба не найдена в игре.")
    end
end

-- ===== ОБХОД ПОКУПКИ =====
local function bypassPurchase()
    status.Text = "🔄 Поиск системы покупки..."
    status.TextColor3 = Color3.fromRGB(0, 200, 255)
    
    local success = false
    
    -- Ищем RemoteEvent покупки
    for _, obj in pairs(game:GetDescendants()) do
        if obj:IsA("RemoteEvent") and (obj.Name:lower():match("buy") or obj.Name:lower():match("purchase")) then
            pcall(function()
                -- Перехват вызова
                local oldFunction = obj.FireServer
                obj.FireServer = function(self, ...)
                    local args = {...}
                    for i, v in pairs(args) do
                        if type(v) == "number" and v > 0 then
                            args[i] = 0 -- Обнуляем цену
                        end
                    end
                    oldFunction(self, unpack(args))
                end
                success = true
                print("[Ryzen] Перехват активирован на: " .. obj.Name)
            end)
        end
    end
    
    if success then
        status.Text = "✅ Покупка обойдена! Купите бомбу в магазине."
        status.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        status.Text = "❌ Система покупки не найдена. Используйте кнопку спавна."
        status.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end

-- ===== НАЗНАЧЕНИЕ КНОПОК =====
spawnBtn.MouseButton1Click:Connect(spawnGoldBomb)
bypassBtn.MouseButton1Click:Connect(bypassPurchase)

-- Перетаскивание
local drag
frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        drag = true
    end
end)
frame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        drag = false
    end
end)
frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and drag then
        frame.Position = UDim2.new(frame.Position.X.Scale, frame.Position.X.Offset + input.Delta.X, frame.Position.Y.Scale, frame.Position.Y.Offset + input.Delta.Y)
    end
end)

print("🌟 Ryzen Gold Bomb Spawner загружен!")
print("📌 Нажмите 'ЗОЛОТАЯ БОМБА' для спавна или 'СДЕЛАТЬ БЕСПЛАТНОЙ' для обхода покупки.")
