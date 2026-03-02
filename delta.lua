-- HUNTER BEST MENU (ВСЕ ТВОИ СКРИПТЫ)
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Главное меню (кружок с тянкой)
local hubGui = Instance.new("ScreenGui")
local hubButton = Instance.new("ImageButton")

hubGui.Name = "HunterBestHub"
hubGui.ResetOnSpawn = false
hubGui.Parent = player.PlayerGui
hubGui.IgnoreGuiInset = true

-- Кружок с тянкой
hubButton.Parent = hubGui
hubButton.Size = UDim2.new(0, 70, 0, 70)
hubButton.Position = UDim2.new(0, 15, 0.5, -35)
hubButton.BackgroundColor3 = Color3.fromRGB(255, 180, 200)
hubButton.BackgroundTransparency = 0.1
hubButton.Image = "rbxassetid://14013115306"
hubButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
hubButton.ScaleType = Enum.ScaleType.Fit
hubButton.Draggable = true
hubButton.Active = true
hubButton.BorderSizePixel = 0

-- Фрейм меню
local menuFrame = Instance.new("Frame")
menuFrame.Parent = hubGui
menuFrame.Size = UDim2.new(0, 250, 0, 350)
menuFrame.Position = UDim2.new(0, 100, 0.5, -175)
menuFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
menuFrame.BackgroundTransparency = 0.1
menuFrame.Visible = false
menuFrame.Active = true
menuFrame.Draggable = true

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 15)
menuCorner.Parent = menuFrame

-- Заголовок
local menuTitle = Instance.new("TextLabel")
menuTitle.Parent = menuFrame
menuTitle.Size = UDim2.new(1, 0, 0, 40)
menuTitle.Text = "✨ HUNTER BEST ✨"
menuTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
menuTitle.BackgroundColor3 = Color3.fromRGB(255, 150, 170)
menuTitle.Font = Enum.Font.GothamBold
menuTitle.TextSize = 18

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 15)
titleCorner.Parent = menuTitle

-- Кнопка закрытия меню
local closeMenu = Instance.new("TextButton")
closeMenu.Parent = menuTitle
closeMenu.Size = UDim2.new(0, 25, 0, 25)
closeMenu.Position = UDim2.new(1, -30, 0, 7)
closeMenu.Text = "✕"
closeMenu.TextColor3 = Color3.fromRGB(255, 255, 255)
closeMenu.BackgroundTransparency = 1
closeMenu.Font = Enum.Font.GothamBold
closeMenu.TextSize = 16
closeMenu.MouseButton1Click:Connect(function()
    menuFrame.Visible = false
end)

-- Список скриптов
local scriptList = Instance.new("ScrollingFrame")
scriptList.Parent = menuFrame
scriptList.Size = UDim2.new(1, -10, 1, -50)
scriptList.Position = UDim2.new(0, 5, 0, 45)
scriptList.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
scriptList.BackgroundTransparency = 0
scriptList.BorderSizePixel = 0
scriptList.ScrollBarThickness = 4
scriptList.CanvasSize = UDim2.new(0, 0, 0, 0)
scriptList.AutomaticCanvasSize = Enum.AutomaticSize.Y

local listCorner = Instance.new("UICorner")
listCorner.CornerRadius = UDim.new(0, 10)
listCorner.Parent = scriptList

local listLayout = Instance.new("UIListLayout")
listLayout.Parent = scriptList
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding = UDim.new(0, 5)

local listPadding = Instance.new("UIPadding")
listPadding.Parent = scriptList
listPadding.PaddingTop = UDim.new(0, 5)
listPadding.PaddingLeft = UDim.new(0, 5)
listPadding.PaddingRight = UDim.new(0, 5)

-- Функция создания кнопки
local function createButton(name, color, scriptCode)
    local btn = Instance.new("TextButton")
    btn.Parent = scriptList
    btn.Size = UDim2.new(1, 0, 0, 45)
    btn.BackgroundColor3 = color
    btn.Text = ""
    btn.BorderSizePixel = 0
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn
    
    local btnText = Instance.new("TextLabel")
    btnText.Parent = btn
    btnText.Size = UDim2.new(1, -40, 1, 0)
    btnText.Position = UDim2.new(0, 10, 0, 0)
    btnText.Text = name
    btnText.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnText.BackgroundTransparency = 1
    btnText.Font = Enum.Font.GothamBold
    btnText.TextSize = 14
    btnText.TextXAlignment = Enum.TextXAlignment.Left
    
    local btnIcon = Instance.new("TextLabel")
    btnIcon.Parent = btn
    btnIcon.Size = UDim2.new(0, 30, 1, 0)
    btnIcon.Position = UDim2.new(1, -35, 0, 0)
    btnIcon.Text = "▶"
    btnIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnIcon.BackgroundTransparency = 1
    btnIcon.Font = Enum.Font.GothamBold
    btnIcon.TextSize = 16
    
    btn.MouseButton1Click:Connect(function()
        menuFrame.Visible = false
        loadstring(scriptCode)()
    end)
    
    return btn
end

-- ========== ТВОИ СКРИПТЫ (БЕЗ ИЗМЕНЕНИЙ) ==========

-- 1. Hunter_Best script (AIM)
local aimScript = [[
-- AIM ASSIST С ПОИСКОМ ПО НИКУ (автодополнение)
local player = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- GUI
local gui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local title = Instance.new("TextLabel")
local statusLabel = Instance.new("TextLabel")
local modeLabel = Instance.new("TextLabel")
local targetLabel = Instance.new("TextLabel")
local inputBox = Instance.new("TextBox")
local suggestionsFrame = Instance.new("ScrollingFrame")
local setTargetBtn = Instance.new("TextButton")
local clearTargetBtn = Instance.new("TextButton")
local modeBtn = Instance.new("TextButton")
local partBtn = Instance.new("TextButton")
local aimBtn = Instance.new("TextButton")
local closeBtn = Instance.new("TextButton")
local infoLabel = Instance.new("TextLabel")

gui.Name = "AimWithSearch"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

-- Основное окно
frame.Parent = gui
frame.Size = UDim2.new(0, 300, 0, 380)
frame.Position = UDim2.new(0.5, -150, 0.25, 0)
frame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
frame.BackgroundTransparency = 0.1
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

-- Заголовок
title.Parent = frame
title.Size = UDim2.new(1, -30, 0, 35)
title.Position = UDim2.new(0, 10, 0, 5)
title.Text = "🎯 AIM С ПОИСКОМ"
title.TextColor3 = Color3.fromRGB(255, 70, 70)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопка закрытия
closeBtn.Parent = frame
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.BackgroundTransparency = 1
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 20
closeBtn.MouseButton1Click:Connect(function() 
    gui:Destroy()
    print("❌ AIM ASSIST ВЫКЛЮЧЕН")
end)

-- Статус
statusLabel.Parent = frame
statusLabel.Size = UDim2.new(1, -20, 0, 25)
statusLabel.Position = UDim2.new(0, 10, 0, 45)
statusLabel.Text = "СТАТУС: ВКЛ"
statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 14
statusLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Режим
modeLabel.Parent = frame
modeLabel.Size = UDim2.new(1, -20, 0, 20)
modeLabel.Position = UDim2.new(0, 10, 0, 70)
modeLabel.Text = "РЕЖИМ: АВТО"
modeLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
modeLabel.BackgroundTransparency = 1
modeLabel.Font = Enum.Font.GothamBold
modeLabel.TextSize = 12
modeLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Текущая цель
targetLabel.Parent = frame
targetLabel.Size = UDim2.new(1, -20, 0, 20)
targetLabel.Position = UDim2.new(0, 10, 0, 90)
targetLabel.Text = "ЦЕЛЬ: НЕТ"
targetLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
targetLabel.BackgroundTransparency = 1
targetLabel.Font = Enum.Font.Gotham
targetLabel.TextSize = 12
targetLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Поле для ввода
local inputFrame = Instance.new("Frame")
inputFrame.Parent = frame
inputFrame.Size = UDim2.new(1, -20, 0, 35)
inputFrame.Position = UDim2.new(0, 10, 0, 115)
inputFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
inputFrame.BackgroundTransparency = 0.3
inputFrame.BorderSizePixel = 0
inputFrame.ZIndex = 2

local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 5)
inputCorner.Parent = inputFrame

inputBox.Parent = inputFrame
inputBox.Size = UDim2.new(1, -10, 1, -10)
inputBox.Position = UDim2.new(0, 5, 0, 5)
inputBox.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
inputBox.BackgroundTransparency = 0
inputBox.Text = ""
inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
inputBox.PlaceholderText = "начни писать ник..."
inputBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
inputBox.Font = Enum.Font.Gotham
inputBox.TextSize = 13
inputBox.ClearTextOnFocus = true
inputBox.BorderSizePixel = 0
inputBox.ZIndex = 2

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 3)
boxCorner.Parent = inputBox

-- Фрейм с предложениями
suggestionsFrame.Parent = frame
suggestionsFrame.Size = UDim2.new(1, -20, 0, 100)
suggestionsFrame.Position = UDim2.new(0, 10, 0, 152)
suggestionsFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
suggestionsFrame.BackgroundTransparency = 0
suggestionsFrame.BorderSizePixel = 0
suggestionsFrame.Visible = false
suggestionsFrame.ZIndex = 3
suggestionsFrame.ScrollBarThickness = 4
suggestionsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
suggestionsFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y

local suggestionsCorner = Instance.new("UICorner")
suggestionsCorner.CornerRadius = UDim.new(0, 5)
suggestionsCorner.Parent = suggestionsFrame

local suggestionsLayout = Instance.new("UIListLayout")
suggestionsLayout.Parent = suggestionsFrame
suggestionsLayout.SortOrder = Enum.SortOrder.Name
suggestionsLayout.Padding = UDim.new(0, 2)

local suggestionsPadding = Instance.new("UIPadding")
suggestionsPadding.Parent = suggestionsFrame
suggestionsPadding.PaddingTop = UDim.new(0, 5)
suggestionsPadding.PaddingLeft = UDim.new(0, 5)
suggestionsPadding.PaddingRight = UDim.new(0, 5)

-- Кнопки
setTargetBtn.Parent = frame
setTargetBtn.Size = UDim2.new(0.45, 0, 0, 30)
setTargetBtn.Position = UDim2.new(0.05, 0, 0.7, 0)
setTargetBtn.Text = "ЦЕЛИТЬСЯ"
setTargetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
setTargetBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
setTargetBtn.Font = Enum.Font.GothamBold
setTargetBtn.TextSize = 12
setTargetBtn.BorderSizePixel = 0
setTargetBtn.ZIndex = 2

local setCorner = Instance.new("UICorner")
setCorner.CornerRadius = UDim.new(0, 5)
setCorner.Parent = setTargetBtn

clearTargetBtn.Parent = frame
clearTargetBtn.Size = UDim2.new(0.4, 0, 0, 30)
clearTargetBtn.Position = UDim2.new(0.55, 0, 0.7, 0)
clearTargetBtn.Text = "СБРОС"
clearTargetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
clearTargetBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
clearTargetBtn.Font = Enum.Font.Gotham
clearTargetBtn.TextSize = 12
clearTargetBtn.BorderSizePixel = 0
clearTargetBtn.ZIndex = 2

local clearCorner = Instance.new("UICorner")
clearCorner.CornerRadius = UDim.new(0, 5)
clearCorner.Parent = clearTargetBtn

-- Кнопка режима
modeBtn.Parent = frame
modeBtn.Size = UDim2.new(0.45, 0, 0, 30)
modeBtn.Position = UDim2.new(0.05, 0, 0.8, 0)
modeBtn.Text = "АВТО"
modeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
modeBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 100)
modeBtn.Font = Enum.Font.Gotham
modeBtn.TextSize = 11
modeBtn.BorderSizePixel = 0
modeBtn.ZIndex = 2

local modeCorner = Instance.new("UICorner")
modeCorner.CornerRadius = UDim.new(0, 5)
modeCorner.Parent = modeBtn

-- Часть тела
partBtn.Parent = frame
partBtn.Size = UDim2.new(0.4, 0, 0, 30)
partBtn.Position = UDim2.new(0.55, 0, 0.8, 0)
partBtn.Text = "ГОЛОВА"
partBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
partBtn.BackgroundColor3 = Color3.fromRGB(100, 50, 150)
partBtn.Font = Enum.Font.Gotham
partBtn.TextSize = 11
partBtn.BorderSizePixel = 0
partBtn.ZIndex = 2

local partCorner = Instance.new("UICorner")
partCorner.CornerRadius = UDim.new(0, 5)
partCorner.Parent = partBtn

-- Вкл/Выкл аим
aimBtn.Parent = frame
aimBtn.Size = UDim2.new(0.9, 0, 0, 35)
aimBtn.Position = UDim2.new(0.05, 0, 0.9, 0)
aimBtn.Text = "ВЫКЛ"
aimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
aimBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
aimBtn.Font = Enum.Font.GothamBold
aimBtn.TextSize = 14
aimBtn.BorderSizePixel = 0
aimBtn.ZIndex = 2

local aimCorner = Instance.new("UICorner")
aimCorner.CornerRadius = UDim.new(0, 5)
aimCorner.Parent = aimBtn

-- Переменные
local aimEnabled = true
local aimMode = 1 -- 1=АВТО, 2=ПО НИКУ
local targetPlayer = nil
local targetName = ""
local aimPart = 1 -- 1=голова, 2=туловище, 3=корень
local parts = {"ГОЛОВА", "ТУЛОВИЩЕ", "КОРЕНЬ"}

-- Функция обновления предложений
local function updateSuggestions()
    -- Очищаем старые предложения
    for _, child in pairs(suggestionsFrame:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    local searchText = inputBox.Text:lower()
    if searchText == "" then
        suggestionsFrame.Visible = false
        return
    end
    
    local matches = {}
    
    -- Собираем всех игроков
    for _, plr in pairs(game.Players:GetPlayers()) do
        if plr ~= player then
            local name = plr.Name:lower()
            local displayName = plr.DisplayName:lower()
            
            if name:find(searchText) or displayName:find(searchText) then
                table.insert(matches, plr)
            end
        end
    end
    
    -- Показываем предложения
    if #matches > 0 then
        suggestionsFrame.Visible = true
        
        -- Сортируем по близости к поиску
        table.sort(matches, function(a, b)
            local aName = a.Name:lower()
            local bName = b.Name:lower()
            local aDisplay = a.DisplayName:lower()
            local bDisplay = b.DisplayName:lower()
            
            local aPos = aName:find(searchText) or aDisplay:find(searchText) or 999
            local bPos = bName:find(searchText) or bDisplay:find(searchText) or 999
            return aPos < bPos
        end)
        
        -- Создаем кнопки
        for _, plr in pairs(matches) do
            local btn = Instance.new("TextButton")
            btn.Parent = suggestionsFrame
            btn.Size = UDim2.new(1, 0, 0, 25)
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            btn.BackgroundTransparency = 0
            btn.Text = plr.Name .. " [" .. plr.DisplayName .. "]"
            btn.TextColor3 = Color3.fromRGB(200, 200, 255)
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 12
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.BorderSizePixel = 0
            btn.ZIndex = 4
            
            local btnCorner = Instance.new("UICorner")
            btnCorner.CornerRadius = UDim.new(0, 3)
            btnCorner.Parent = btn
            
            -- При наведении
            btn.MouseEnter:Connect(function()
                btn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
            end)
            
            btn.MouseLeave:Connect(function()
                btn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
            end)
            
            -- При клике
            btn.MouseButton1Click:Connect(function()
                inputBox.Text = plr.Name
                suggestionsFrame.Visible = false
                setTargetByName(plr.Name)
            end)
        end
    else
        suggestionsFrame.Visible = false
    end
end

-- Функция установки цели по имени
local function setTargetByName(name)
    local plr = game.Players:FindFirstChild(name)
    if plr and plr ~= player then
        targetPlayer = plr
        targetName = plr.Name
        targetLabel.Text = "ЦЕЛЬ: " .. plr.Name
        targetLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        aimMode = 2 -- Переключаем на режим ПО НИКУ
        modeLabel.Text = "РЕЖИМ: ПО НИКУ"
        modeBtn.Text = "ПО НИКУ"
        suggestionsFrame.Visible = false
    else
        targetLabel.Text = "ИГРОК НЕ НАЙДЕН"
        targetLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end

-- Функция поиска ближайшего игрока
local function findClosestPlayer()
    local closest = nil
    local shortestDist = math.huge
    local myPos = camera.CFrame.Position
    
    for _, plr in pairs(game.Players:GetPlayers()) do
        if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local root = plr.Character.HumanoidRootPart
            local dist = (root.Position - myPos).Magnitude
            
            -- Проверка видимости
            local ray = Ray.new(myPos, (root.Position - myPos).Unit * dist)
            local hit = workspace:FindPartOnRayWithIgnoreList(ray, {player.Character})
            
            if not hit or hit:IsDescendantOf(plr.Character) then
                if dist < shortestDist then
                    shortestDist = dist
                    closest = plr
                end
            end
        end
    end
    
    return closest
end

-- Функция проверки жив ли игрок
local function isPlayerAlive(plr)
    if not plr or not plr.Character then return false end
    local humanoid = plr.Character:FindFirstChild("Humanoid")
    return humanoid and humanoid.Health > 0
end

-- Функция получения части для аима
local function getTargetPart(plr)
    if not plr or not plr.Character then return nil end
    
    if aimPart == 1 then -- Голова
        return plr.Character:FindFirstChild("Head") or 
               plr.Character:FindFirstChild("HumanoidRootPart")
    elseif aimPart == 2 then -- Туловище
        return plr.Character:FindFirstChild("HumanoidRootPart") or 
               plr.Character:FindFirstChild("Torso") or 
               plr.Character:FindFirstChild("UpperTorso")
    else -- Корень
        return plr.Character:FindFirstChild("HumanoidRootPart")
    end
end

-- Очистка цели
local function clearTarget()
    targetPlayer = nil
    targetName = ""
    aimMode = 1
    modeLabel.Text = "РЕЖИМ: АВТО"
    modeBtn.Text = "АВТО"
    targetLabel.Text = "ЦЕЛЬ: АВТО"
    targetLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
    inputBox.Text = ""
    suggestionsFrame.Visible = false
end

-- События ввода
inputBox.Changed:Connect(function()
    if inputBox.Text ~= "" then
        updateSuggestions()
    else
        suggestionsFrame.Visible = false
    end
end)

inputBox.FocusLost:Connect(function(enterPressed)
    if enterPressed and inputBox.Text ~= "" then
        setTargetByName(inputBox.Text)
    end
    task.wait(0.2)
    suggestionsFrame.Visible = false
end)

-- Кнопки
setTargetBtn.MouseButton1Click:Connect(function()
    if inputBox.Text ~= "" then
        setTargetByName(inputBox.Text)
    end
end)

clearTargetBtn.MouseButton1Click:Connect(clearTarget)

-- Смена режима
modeBtn.MouseButton1Click:Connect(function()
    if aimMode == 1 then
        aimMode = 2
        modeLabel.Text = "РЕЖИМ: ПО НИКУ"
        modeBtn.Text = "ПО НИКУ"
        if not targetPlayer then
            targetLabel.Text = "ВВЕДИ НИК"
            targetLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
        end
    else
        aimMode = 1
        modeLabel.Text = "РЕЖИМ: АВТО"
        modeBtn.Text = "АВТО"
        targetLabel.Text = "ЦЕЛЬ: АВТО"
        targetLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
    end
end)

-- Смена части тела
partBtn.MouseButton1Click:Connect(function()
    aimPart = aimPart + 1
    if aimPart > 3 then aimPart = 1 end
    partBtn.Text = parts[aimPart]
end)

-- Вкл/Выкл аим
aimBtn.MouseButton1Click:Connect(function()
    aimEnabled = not aimEnabled
    if aimEnabled then
        aimBtn.Text = "ВЫКЛ"
        aimBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        statusLabel.Text = "СТАТУС: ВКЛ"
        statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        aimBtn.Text = "ВКЛ"
        aimBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        statusLabel.Text = "СТАТУС: ВЫКЛ"
        statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end)

-- Главный цикл аима
RunService.RenderStepped:Connect(function()
    if not aimEnabled then return end
    
    local currentTarget = nil
    
    if aimMode == 1 then -- АВТО
        currentTarget = findClosestPlayer()
        if currentTarget then
            targetLabel.Text = "ЦЕЛЬ: " .. currentTarget.Name
            targetLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        end
    else -- ПО НИКУ
        if targetPlayer and isPlayerAlive(targetPlayer) then
            currentTarget = targetPlayer
        elseif targetPlayer then
            targetLabel.Text = "ЦЕЛЬ УМЕР: " .. targetName
            targetLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
            targetPlayer = nil
        end
    end
    
    if currentTarget then
        local part = getTargetPart(currentTarget)
        if part then
            local targetCF = CFrame.lookAt(camera.CFrame.Position, part.Position)
            camera.CFrame = camera.CFrame:Lerp(targetCF, 0.25)
        end
    end
end)

-- Горячая клавиша F4
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.F4 then
        aimEnabled = not aimEnabled
        if aimEnabled then
            aimBtn.Text = "ВЫКЛ"
            aimBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
            statusLabel.Text = "СТАТУС: ВКЛ"
            statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        else
            aimBtn.Text = "ВКЛ"
            aimBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
            statusLabel.Text = "СТАТУС: ВЫКЛ"
            statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
        end
    end
end)

print("✅ AIM С ПОИСКОМ загружен")
print("🔍 Начни писать ник - появятся предложения")
print("🎯 АВТО режим или по нику")
]]

-- 2. KILASIK Multi-Fling
local flingScript = [[
loadstring(game:HttpGet("https://raw.githubusercontent.com/K1LAS1K/Ultimate-Fling-GUI/main/flingscript.lua"))()
]]

-- 3. Fly Script
local flyScript = [[
-- FLY SCRIPT - Обычный полет
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- GUI
local gui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local title = Instance.new("TextLabel")
local statusLabel = Instance.new("TextLabel")
local speedLabel = Instance.new("TextLabel")
local flyBtn = Instance.new("TextButton")
local speedUp = Instance.new("TextButton")
local speedDown = Instance.new("TextButton")
local closeBtn = Instance.new("TextButton")
local infoLabel = Instance.new("TextLabel")

gui.Name = "FlyScript"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

-- Основное окно
frame.Parent = gui
frame.Size = UDim2.new(0, 220, 0, 180)
frame.Position = UDim2.new(0.5, -110, 0.7, 0)
frame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
frame.BackgroundTransparency = 0.1
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

-- Заголовок
title.Parent = frame
title.Size = UDim2.new(1, -30, 0, 30)
title.Position = UDim2.new(0, 10, 0, 5)
title.Text = "🕊️ FLY"
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопка закрытия
closeBtn.Parent = frame
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.BackgroundTransparency = 1
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.MouseButton1Click:Connect(function() 
    gui:Destroy()
end)

-- Статус
statusLabel.Parent = frame
statusLabel.Size = UDim2.new(1, -20, 0, 25)
statusLabel.Position = UDim2.new(0, 10, 0, 40)
statusLabel.Text = "ПОЛЕТ: ВЫКЛ"
statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 14
statusLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Скорость
speedLabel.Parent = frame
speedLabel.Size = UDim2.new(1, -20, 0, 20)
speedLabel.Position = UDim2.new(0, 10, 0, 65)
speedLabel.Text = "СКОРОСТЬ: 50"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextSize = 12
speedLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопки
flyBtn.Parent = frame
flyBtn.Size = UDim2.new(0.8, 0, 0, 35)
flyBtn.Position = UDim2.new(0.1, 0, 0.5, 0)
flyBtn.Text = "ВКЛЮЧИТЬ ПОЛЕТ"
flyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
flyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
flyBtn.Font = Enum.Font.GothamBold
flyBtn.TextSize = 12
flyBtn.BorderSizePixel = 0

local flyCorner = Instance.new("UICorner")
flyCorner.CornerRadius = UDim.new(0, 5)
flyCorner.Parent = flyBtn

speedUp.Parent = frame
speedUp.Size = UDim2.new(0.3, 0, 0, 30)
speedUp.Position = UDim2.new(0.15, 0, 0.7, 0)
speedUp.Text = "+"
speedUp.TextColor3 = Color3.fromRGB(255, 255, 255)
speedUp.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
speedUp.Font = Enum.Font.GothamBold
speedUp.TextSize = 18
speedUp.BorderSizePixel = 0

local upCorner = Instance.new("UICorner")
upCorner.CornerRadius = UDim.new(0, 5)
upCorner.Parent = speedUp

speedDown.Parent = frame
speedDown.Size = UDim2.new(0.3, 0, 0, 30)
speedDown.Position = UDim2.new(0.55, 0, 0.7, 0)
speedDown.Text = "-"
speedDown.TextColor3 = Color3.fromRGB(255, 255, 255)
speedDown.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
speedDown.Font = Enum.Font.GothamBold
speedDown.TextSize = 18
speedDown.BorderSizePixel = 0

local downCorner = Instance.new("UICorner")
downCorner.CornerRadius = UDim.new(0, 5)
downCorner.Parent = speedDown

-- Инфо
infoLabel.Parent = frame
infoLabel.Size = UDim2.new(1, -20, 0, 20)
infoLabel.Position = UDim2.new(0, 10, 0.9, 0)
infoLabel.Text = "Пробел - вверх | Shift - вниз"
infoLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
infoLabel.BackgroundTransparency = 1
infoLabel.Font = Enum.Font.Gotham
infoLabel.TextSize = 10
infoLabel.TextXAlignment = Enum.TextXAlignment.Center

-- Переменные для полета
local flying = false
local speed = 50
local bodyVelocity = nil
local bodyGyro = nil
local flyConnection = nil

-- Функция старта полета
local function startFly()
    local char = player.Character
    if not char then return end
    
    local root = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")
    
    if not root or not humanoid then return end
    
    flying = true
    
    -- Настройка персонажа
    humanoid.PlatformStand = true
    
    -- BodyVelocity для движения
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Parent = root
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
    
    -- BodyGyro для контроля направления
    bodyGyro = Instance.new("BodyGyro")
    bodyGyro.Parent = root
    bodyGyro.MaxTorque = Vector3.new(10000, 10000, 10000)
    bodyGyro.P = 10000
    bodyGyro.D = 1000
    
    -- Обновление статуса
    statusLabel.Text = "ПОЛЕТ: ВКЛ"
    statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    flyBtn.Text = "ВЫКЛЮЧИТЬ ПОЛЕТ"
    flyBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    
    -- Цикл полета
    flyConnection = RunService.Heartbeat:Connect(function()
        if not flying or not char or not root then
            stopFly()
            return
        end
        
        local moveDirection = Vector3.new(0, 0, 0)
        
        -- Управление
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            moveDirection = moveDirection + camera.CFrame.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            moveDirection = moveDirection - camera.CFrame.LookVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            moveDirection = moveDirection - camera.CFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            moveDirection = moveDirection + camera.CFrame.RightVector
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            moveDirection = moveDirection + Vector3.new(0, 1, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            moveDirection = moveDirection + Vector3.new(0, -1, 0)
        end
        
        if moveDirection.Magnitude > 0 then
            bodyVelocity.Velocity = moveDirection.Unit * speed
        else
            bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        end
        
        -- Поворот персонажа по направлению камеры
        bodyGyro.CFrame = CFrame.new(root.Position, root.Position + camera.CFrame.LookVector)
    end)
end

-- Функция остановки полета
local function stopFly()
    flying = false
    
    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end
    
    if bodyVelocity then
        bodyVelocity:Destroy()
        bodyVelocity = nil
    end
    
    if bodyGyro then
        bodyGyro:Destroy()
        bodyGyro = nil
    end
    
    local char = player.Character
    if char then
        local humanoid = char:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.PlatformStand = false
        end
    end
    
    statusLabel.Text = "ПОЛЕТ: ВЫКЛ"
    statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    flyBtn.Text = "ВКЛЮЧИТЬ ПОЛЕТ"
    flyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
end

-- Кнопки
flyBtn.MouseButton1Click:Connect(function()
    if flying then
        stopFly()
    else
        startFly()
    end
end)

speedUp.MouseButton1Click:Connect(function()
    speed = math.min(200, speed + 10)
    speedLabel.Text = "СКОРОСТЬ: " .. speed
end)

speedDown.MouseButton1Click:Connect(function()
    speed = math.max(10, speed - 10)
    speedLabel.Text = "СКОРОСТЬ: " .. speed
end)

-- Остановка при смерти
player.CharacterAdded:Connect(function()
    if flying then
        stopFly()
    end
end)

print("✅ FLY SCRIPT загружен")
print("🕊️ Кнопка в GUI для включения")
]]

-- 4. Bring + Anti-CD
local bringScript = [[
-- Bring All с выбором игроков
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local RunService = game:GetService("RunService")

-- GUI
local screenGui = Instance.new("ScreenGui")
local mainFrame = Instance.new("Frame")
local title = Instance.new("TextLabel")
local statusText = Instance.new("TextLabel")
local bringBtn = Instance.new("TextButton")
local toggleBtn = Instance.new("TextButton")
local playersList = Instance.new("ScrollingFrame")
local closeBtn = Instance.new("TextButton")
local selectAllBtn = Instance.new("TextButton")
local deselectAllBtn = Instance.new("TextButton")

screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.Name = "BringSelector"
screenGui.ResetOnSpawn = false

mainFrame.Parent = screenGui
mainFrame.Size = UDim2.new(0, 350, 0, 450)
mainFrame.Position = UDim2.new(0.5, -175, 0.2, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
mainFrame.BackgroundTransparency = 0.1
mainFrame.Active = true
mainFrame.Draggable = true

title.Parent = mainFrame
title.Size = UDim2.new(1, -30, 0, 30)
title.Text = "🌀 BRING SELECTOR"
title.TextColor3 = Color3.fromRGB(100, 200, 255)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 35)

closeBtn.Parent = mainFrame
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -30, 0, 0)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
closeBtn.MouseButton1Click:Connect(function() screenGui.Enabled = false end)

statusText.Parent = mainFrame
statusText.Size = UDim2.new(1, -20, 0, 25)
statusText.Position = UDim2.new(0, 10, 0, 35)
statusText.Text = "Выбери игроков для bring"
statusText.TextColor3 = Color3.fromRGB(255, 255, 0)
statusText.BackgroundTransparency = 1

-- Кнопки выбора всех
selectAllBtn.Parent = mainFrame
selectAllBtn.Size = UDim2.new(0.4, 0, 0, 25)
selectAllBtn.Position = UDim2.new(0.05, 0, 0.12, 0)
selectAllBtn.Text = "ВСЕ"
selectAllBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 200)

deselectAllBtn.Parent = mainFrame
deselectAllBtn.Size = UDim2.new(0.4, 0, 0, 25)
deselectAllBtn.Position = UDim2.new(0.55, 0, 0.12, 0)
deselectAllBtn.Text = "СБРОС"
deselectAllBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

-- Список игроков
playersList.Parent = mainFrame
playersList.Size = UDim2.new(1, -20, 0, 250)
playersList.Position = UDim2.new(0, 10, 0, 0.18, 0)
playersList.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
playersList.CanvasSize = UDim2.new(0, 0, 0, 0)
playersList.ScrollBarThickness = 6

-- Кнопки действий
bringBtn.Parent = mainFrame
bringBtn.Size = UDim2.new(0.4, 0, 0, 35)
bringBtn.Position = UDim2.new(0.05, 0, 0.85, 0)
bringBtn.Text = "BRING (1 раз)"
bringBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)

toggleBtn.Parent = mainFrame
toggleBtn.Size = UDim2.new(0.4, 0, 0, 35)
toggleBtn.Position = UDim2.new(0.55, 0, 0.85, 0)
toggleBtn.Text = "ПОСТОЯННО: OFF"
toggleBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

-- Переменные
local selectedPlayers = {}
local playerButtons = {}
local bringActive = false
local bringThread = nil

-- Функция обновления списка игроков
local function updatePlayersList()
    -- Очищаем
    for _, v in pairs(playersList:GetChildren()) do
        if v:IsA("TextButton") then v:Destroy() end
    end
    playerButtons = {}
    
    local yPos = 0
    
    for _, plr in pairs(game.Players:GetPlayers()) do
        if plr ~= player then
            local btn = Instance.new("TextButton")
            btn.Parent = playersList
            btn.Size = UDim2.new(1, -10, 0, 25)
            btn.Position = UDim2.new(0, 5, 0, yPos)
            btn.Text = plr.Name .. " [" .. math.floor(plr:GetNetworkPing() * 1000) .. "ms]"
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)

btn.BorderSizePixel = 0
            
            -- Сохраняем кнопку
            playerButtons[plr] = btn
            
            -- Клик для выбора/снятия
            btn.MouseButton1Click:Connect(function()
                if selectedPlayers[plr] then
                    selectedPlayers[plr] = nil
                    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
                else
                    selectedPlayers[plr] = true
                    btn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
                end
                statusText.Text = "Выбрано: " .. countSelected() .. " игроков"
            end)
            
            yPos = yPos + 27
        end
    end
    
    playersList.CanvasSize = UDim2.new(0, 0, 0, yPos)
end

-- Подсчет выбранных
local function countSelected()
    local count = 0
    for _, v in pairs(selectedPlayers) do
        if v then count = count + 1 end
    end
    return count
end

-- Функция bring (разово)
local function bringOnce()
    local myChar = player.Character
    if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then
        statusText.Text = "Нет персонажа!"
        return
    end
    
    local myPos = myChar.HumanoidRootPart.Position
    local count = 0
    
    for plr, selected in pairs(selectedPlayers) do
        if selected and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            plr.Character.HumanoidRootPart.CFrame = CFrame.new(myPos + Vector3.new(math.random(-3,3), 0, math.random(-3,3)))
            count = count + 1
        end
    end
    
    statusText.Text = "Притянуто: " .. count
    task.wait(1)
    statusText.Text = "Выбрано: " .. countSelected()
end

-- Функция постоянного bring
local function constantBring()
    while bringActive do
        local myChar = player.Character
        if myChar and myChar:FindFirstChild("HumanoidRootPart") then
            local myPos = myChar.HumanoidRootPart.Position
            
            for plr, selected in pairs(selectedPlayers) do
                if selected and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    plr.Character.HumanoidRootPart.CFrame = CFrame.new(myPos + Vector3.new(math.random(-2,2), 0, math.random(-2,2)))
                end
            end
        end
        task.wait(0.1)
    end
end

-- Выбрать всех
selectAllBtn.MouseButton1Click:Connect(function()
    for plr, btn in pairs(playerButtons) do
        selectedPlayers[plr] = true
        btn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    end
    statusText.Text = "Выбрано: " .. countSelected() .. " игроков"
end)

-- Сброс выбора
deselectAllBtn.MouseButton1Click:Connect(function()
    selectedPlayers = {}
    for plr, btn in pairs(playerButtons) do
        btn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    end
    statusText.Text = "Выбрано: 0"
end)

-- Bring разово
bringBtn.MouseButton1Click:Connect(bringOnce)

-- Тоггл постоянного bring
toggleBtn.MouseButton1Click:Connect(function()
    if bringActive then
        bringActive = false
        toggleBtn.Text = "ПОСТОЯННО: OFF"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        if bringThread then
            task.cancel(bringThread)
            bringThread = nil
        end
    else
        if countSelected() == 0 then
            statusText.Text = "Сначала выбери игроков!"
            return
        end
        bringActive = true
        toggleBtn.Text = "ПОСТОЯННО: ON"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        bringThread = task.spawn(constantBring)
    end
end)

-- Обновление списка при входе/выходе игроков
game.Players.PlayerAdded:Connect(updatePlayersList)
game.Players.PlayerRemoving:Connect(updatePlayersList)

-- Запуск
updatePlayersList()

print("🌀 BRING SELECTOR загружен")

-- Anti-Cooldown для всех способностей (с кнопками ВКЛ/ВЫКЛ)
local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

print("🔍 ЗАПУСК УНИВЕРСАЛЬНОГО ПОИСКА CD...")

-- Переменная состояния
local enabled = true
local connection = nil

-- Список всех способностей
local abilities = {
    "Ravage",
    "Swift Sweep", 
    "Collateral Ruin",
    "Brutal Knee Blow",
    "Rib Breaker",
    "Cursed Energy"
}

-- Функция глубокого поиска
local function findAndResetCD()
    if not enabled then return false end
    
    local found = false
    
    -- 1. Проверяем ВСЕХ потомков игрока
    for _, obj in pairs(player:GetDescendants()) do
        -- Ищем объекты с именем CD или Cooldown
        if (obj.Name == "CD" or obj.Name == "Cooldown") and obj:IsA("NumberValue") then
            if obj.Value > 0 then
                print("✅ Найден CD: " .. obj.Parent.Name .. " = " .. obj.Value .. " -> 0")
                obj.Value = 0
                found = true
            end
        end
        
        -- Ищем объекты с похожими именами
        if obj.Name:lower():find("cd") or obj.Name:lower():find("cooldown") then
            if obj:IsA("NumberValue") and obj.Value > 0 then
                print("📌 Найден похожий: " .. obj:GetFullName() .. " = " .. obj.Value)
                obj.Value = 0
                found = true
            end
        end
    end
    
    -- 2. Проверяем атрибуты
    for _, obj in pairs(player:GetDescendants()) do
        local attrs = obj:GetAttributes()
        for attrName, attrValue in pairs(attrs) do
            if type(attrValue) == "number" and (attrName:lower():find("cd") or attrName:lower():find("cooldown")) then
                if attrValue > 0 then
                    print("📌 Атрибут CD у " .. obj:GetFullName() .. " = " .. attrValue)
                    obj:SetAttribute(attrName, 0)
                    found = true
                end
            end
        end
    end
    
    -- 3. Специально для способностей (поиск по именам)
    for _, name in pairs(abilities) do
        local ability = player:FindFirstChild(name, true)
        if ability then
            local cd = ability:FindFirstChild("CD") or ability:FindFirstChild("Cooldown")
            if cd and cd:IsA("NumberValue") and cd.Value > 0 then
                print("🔥 Найдена способность " .. name .. " с CD = " .. cd.Value)
                cd.Value = 0
                found = true
            end
        end
    end
    
    return found
end

-- Запуск/остановка
local function start()
    if connection then return end
    enabled = true
    connection = RunService.Heartbeat:Connect(function()
        findAndResetCD()
    end)
    print("✅ Анти-CD ВКЛЮЧЕН")
end

local function stop()
    enabled = false
    if connection then
        connection:Disconnect()
        connection = nil
    end
    print("⏸️ Анти-CD ВЫКЛЮЧЕН")
end

-- Создание GUI с кнопками
local gui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local title = Instance.new("TextLabel")
local statusText = Instance.new("TextLabel")
local onButton = Instance.new("TextButton")
local offButton = Instance.new("TextButton")
local closeButton = Instance.new("TextButton")

-- Настройки GUI
gui.Name = "AntiCD_GUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

frame.Size = UDim2.new(0, 220, 0, 160)
frame.Position = UDim2.new(0.5, -110, 0.8, 0)
frame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
frame.BackgroundTransparency = 0.1
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

-- Заголовок
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 0)
title.Text = "⚡️ AUTO CD RESET"
title.TextColor3 = Color3.new(0, 1, 0)
title.BackgroundTransparency = 1
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Статус
statusText.Size = UDim2.new(1, 0, 0, 25)
statusText.Position = UDim2.new(0, 0, 0.25, 0)
statusText.Text = "Статус: ВКЛ"
statusText.TextColor3 = Color3.new(0, 1, 0)
statusText.BackgroundTransparency = 1
statusText.TextSize = 14
statusText.Parent = frame

-- Кнопка ВКЛ
onButton.Size = UDim2.new(0.4, 0, 0, 30)
onButton.Position = UDim2.new(0.05, 0, 0.55, 0)
onButton.Text = "ВКЛ"
onButton.TextColor3 = Color3.new(1, 1, 1)
onButton.BackgroundColor3 = Color3.new(0, 0.7, 0)
onButton.BorderSizePixel = 0
onButton.TextSize = 14
onButton.Parent = frame

-- Кнопка ВЫКЛ
offButton.Size = UDim2.new(0.4, 0, 0, 30)
offButton.Position = UDim2.new(0.55, 0, 0.55, 0)
offButton.Text = "ВЫКЛ"
offButton.TextColor3 = Color3.new(1, 1, 1)
offButton.BackgroundColor3 = Color3.new(0.7, 0, 0)
offButton.BorderSizePixel = 0
offButton.TextSize = 14
offButton.Parent = frame

-- Кнопка закрытия
closeButton.Size = UDim2.new(0.9, 0, 0, 25)
closeButton.Position = UDim2.new(0.05, 0, 0.8, 0)
closeButton.Text = "ЗАКРЫТЬ"
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
closeButton.BorderSizePixel = 0
closeButton.TextSize = 12
closeButton.Parent = frame

-- Функции кнопок
onButton.MouseButton1Click:Connect(function()
    start()
    statusText.Text = "Статус: ВКЛ"
    statusText.TextColor3 = Color3.new(0, 1, 0)
end)

offButton.MouseButton1Click:Connect(function()
    stop()
    statusText.Text = "Статус: ВЫКЛ"
    statusText.TextColor3 = Color3.new(1, 0, 0)
end)

closeButton.MouseButton1Click:Connect(function()
    stop()
    gui:Destroy()
end)

-- Горячая клавиша F6 для вкл/выкл
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.F6 then
        if enabled then
            stop()
            statusText.Text = "Статус: ВЫКЛ"
            statusText.TextColor3 = Color3.new(1, 0, 0)
        else
            start()
            statusText.Text = "Статус: ВКЛ"
            statusText.TextColor3 = Color3.new(0, 1, 0)
        end
    end
end)

-- Автоматический запуск
start()

print("✅ Универсальный сброс CD запущен")
print("📌 Кнопки ВКЛ/ВЫКЛ добавлены в GUI")
print("📌 Горячая клавиша F6 для переключения")
]]

-- 5. Anti-Fling Lite
local antiFlingScript = [[
--[[
    LITE ANTI-FLING
    Версия: 1.0 (Лёгкая версия)
    Почти не нагружает игру!
]]

local player = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- Настройки (можно менять)
local settings = {
    autoEnable = true,           -- Включить при запуске
    maxVelocity = 60,            -- Макс скорость (если выше - флинг)
    checkInterval = 0.2,          -- Проверка каждые 0.2 сек (экономно)
    antiTools = true,             -- Защита от инструментов
    antiForces = true             -- Защита от сил
}

-- Переменные
local antiFlingOn = false
local heartbeatConn = nil

-- Функция защиты (лёгкая)
local function antiFlingProtection()
    if not antiFlingOn then return end
    
    -- Получаем персонажа
    local char = player.Character
    if not char then return end
    
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")
    
    if not hrp or not humanoid then return end
    
    local problem = false
    
    -- 1. Проверка скорости (самое важное)
    if hrp.Velocity.Magnitude > settings.maxVelocity then
        hrp.Velocity = Vector3.new(0, 0, 0)
        hrp.RotVelocity = Vector3.new(0, 0, 0)
        problem = true
    end
    
    -- 2. Удаление опасных сил (если включено)
    if settings.antiForces then
        for _, force in pairs(hrp:GetChildren()) do
            if force:IsA("BodyVelocity") or force:IsA("BodyForce") or force:IsA("BodyPosition") then
                force:Destroy()
                problem = true
            end
        end
    end
    
    -- 3. Проверка инструментов (если включено)
    if settings.antiTools then
        for _, tool in pairs(char:GetChildren()) do
            if tool:IsA("Tool") then
                local handle = tool:FindFirstChild("Handle")
                if handle and handle.Size.Magnitude > 15 then
                    tool:Destroy()
                    problem = true
                end
            end
        end
    end
    
    -- Если был флинг - легкий якорь на 0.1 сек
    if problem then
        hrp.Anchored = true
        wait(0.1)
        hrp.Anchored = false
    end
end

-- Включение
local function enable()
    if antiFlingOn then return end
    antiFlingOn = true
    
    if not heartbeatConn then
        heartbeatConn = RunService.Heartbeat:Connect(antiFlingProtection)
    end
    
    print("✅ Анти-флинг ВКЛ (эконом режим)")
    if statusText then statusText.Text = "СТАТУС: ВКЛ" end
end

-- Выключение
local function disable()
    antiFlingOn = false
    
    if heartbeatConn then
        heartbeatConn:Disconnect()
        heartbeatConn = nil
    end
    
    print("❌ Анти-флинг ВЫКЛ")
    if statusText then statusText.Text = "СТАТУС: ВЫКЛ" end
end

-- Переключение
local function toggle()
    if antiFlingOn then disable() else enable() end
end

-- СОЗДАНИЕ ПРОСТОГО GUI
local gui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local title = Instance.new("TextLabel")
local statusText = Instance.new("TextLabel")
local btnOn = Instance.new("TextButton")
local btnOff = Instance.new("TextButton")
local btnClose = Instance.new("TextButton")

-- Настройки GUI (маленькое и простое)
gui.Name = "AntiFlingLite"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

frame.Size = UDim2.new(0, 180, 0, 130)
frame.Position = UDim2.new(0.5, -90, 0.8, 0)
frame.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
frame.BackgroundTransparency = 0.2
frame.Active = true
frame.Draggable = true
frame.Parent = gui

title.Size = UDim2.new(1, 0, 0, 25)
title.Text = "⚡️ ANTI-FLING LITE"
title.TextColor3 = Color3.new(0, 1, 0)
title.BackgroundTransparency = 1
title.TextSize = 14
title.Font = Enum.Font.GothamBold
title.Parent = frame

statusText.Size = UDim2.new(1, 0, 0, 20)
statusText.Position = UDim2.new(0, 0, 0, 25)
statusText.Text = "СТАТУС: ВЫКЛ"
statusText.TextColor3 = Color3.new(1, 0, 0)
statusText.BackgroundTransparency = 1
statusText.TextSize = 12
statusText.Parent = frame

btnOn.Size = UDim2.new(0.4, 0, 0, 25)
btnOn.Position = UDim2.new(0.05, 0, 0.6, 0)
btnOn.Text = "ВКЛ"
btnOn.TextColor3 = Color3.new(1, 1, 1)
btnOn.BackgroundColor3 = Color3.new(0, 0.7, 0)
btnOn.BorderSizePixel = 0
btnOn.TextSize = 12
btnOn.Parent = frame

btnOff.Size = UDim2.new(0.4, 0, 0, 25)
btnOff.Position = UDim2.new(0.55, 0, 0.6, 0)
btnOff.Text = "ВЫКЛ"
btnOff.TextColor3 = Color3.new(1, 1, 1)
btnOff.BackgroundColor3 = Color3.new(0.7, 0, 0)
btnOff.BorderSizePixel = 0
btnOff.TextSize = 12
btnOff.Parent = frame

btnClose.Size = UDim2.new(0.9, 0, 0, 25)
btnClose.Position = UDim2.new(0.05, 0, 0.85, 0)
btnClose.Text = "ЗАКРЫТЬ"
btnClose.TextColor3 = Color3.new(1, 1, 1)
btnClose.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
btnClose.BorderSizePixel = 0
btnClose.TextSize = 10
btnClose.Parent = frame

btnOn.MouseButton1Click:Connect(enable)
btnOff.MouseButton1Click:Connect(disable)
btnClose.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Автозапуск
if settings.autoEnable then
    enable()
end

print("✅ ANTI-FLING LITE загружен (Beta test)")
]]

-- Создаем кнопки
createButton("🎯 AIM", Color3.fromRGB(255, 70, 70), aimScript)
createButton("🌀 FLING", Color3.fromRGB(150, 0, 150), flingScript)
createButton("🕊️ FLY", Color3.fromRGB(0, 150, 200), flyScript)
createButton("📦 BRING + ANTI-CD", Color3.fromRGB(0, 150, 150), bringScript)
createButton("🛡️ ANTI-FLING", Color3.fromRGB(100, 200, 100), antiFlingScript)

-- Открытие меню
hubButton.MouseButton1Click:Connect(function()
    menuFrame.Visible = not menuFrame.Visible
    if menuFrame.Visible then
        TweenService:Create(hubButton, TweenInfo.new(0.3), {Size = UDim2.new(0, 80, 0, 80)}):Play()
    else
        TweenService:Create(hubButton, TweenInfo.new(0.3), {Size = UDim2.new(0, 70, 0, 70)}):Play()
    end
end)

print("✅ HUNTER BEST MENU загружен!")
print("🌸 Нажми на тянку для открытия")
print("📦 Все 5 твоих скриптов внутри")
