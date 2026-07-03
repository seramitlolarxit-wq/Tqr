local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Шаблон для быстрого и чистого создания элементов UI
local function CreateUI(class, parent, props)
    local obj = Instance.new(class)
    obj.Parent = parent
    for i, v in pairs(props) do obj[i] = v end
    return obj
end

-- Главное окно
local Main = CreateUI("Frame", ScreenGui, {Size = UDim2.new(0, 400, 0, 480), Position = UDim2.new(0.5, -200, 0.5, -240), BackgroundColor3 = Color3.fromRGB(20, 20, 22), Draggable = true, Active = true})
CreateUI("UICorner", Main, {CornerRadius = UDim.new(0, 10)})

-- Верхний бар
local TopBar = CreateUI("Frame", Main, {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = Color3.fromRGB(28, 28, 32)})
CreateUI("UICorner", TopBar, {CornerRadius = UDim.new(0, 10)})
CreateUI("TextLabel", TopBar, {Size = UDim2.new(1, -40, 1, 0), Position = UDim2.new(0, 15, 0, 0), BackgroundTransparency = 1, Text = "PREMIUM MENU", TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left})

-- Кнопка закрытия интерфейса
local CloseBtn = CreateUI("TextButton", TopBar, {Size = UDim2.new(0, 30, 0, 30), Position = UDim2.new(1, -35, 0, 5), BackgroundTransparency = 1, Text = "X", TextColor3 = Color3.fromRGB(220, 60, 60), Font = Enum.Font.GothamBold, TextSize = 16})

-- Сетка панелей (Левая - вкладки, Правая - функции)
local LeftPanel = CreateUI("Frame", Main, {Size = UDim2.new(0, 130, 1, -40), Position = UDim2.new(0, 0, 0, 40), BackgroundColor3 = Color3.fromRGB(15, 15, 17)})
local RightPanel = CreateUI("Frame", Main, {Size = UDim2.new(1, -130, 1, -40), Position = UDim2.new(0, 130, 0, 40), BackgroundTransparency = 1})

CreateUI("UIListLayout", LeftPanel, {Padding = UDim.new(0, 2), HorizontalAlignment = Enum.HorizontalAlignment.Center})

-- Контейнеры для страниц
local Pages = {}
local function CreatePage(name)
    local Page = CreateUI("ScrollingFrame", RightPanel, {Size = UDim2.new(1, -10, 1, -10), Position = UDim2.new(0, 5, 0, 5), BackgroundTransparency = 1, ScrollBarThickness = 3, Visible = false})
    CreateUI("UIListLayout", Page, {Padding = UDim.new(0, 6)})
    Pages[name] = Page
    return Page
end

-- Переключение вкладок
local function OpenPage(name)
    for _, page in pairs(Pages) do page.Visible = false end
    if Pages[name] then Pages[name].Visible = true end
end

-- Создание кнопок вкладок
local function AddTab(text, pageName)
    local btn = CreateUI("TextButton", LeftPanel, {Size = UDim2.new(0, 120, 0, 35), Text = text, BackgroundColor3 = Color3.fromRGB(25, 25, 30), TextColor3 = Color3.fromRGB(200, 200, 200), Font = Enum.Font.GothamBold, TextSize = 12})
    CreateUI("UICorner", btn, {CornerRadius = UDim.new(0, 6)})
    btn.MouseButton1Click:Connect(function() OpenPage(pageName) end)
end

-- Инициализация вкладок и страниц
AddTab("🧠 Брейнорот", "Brainrot")
AddTab("⛵ Корабль", "Boat")
AddTab("🔪 MM2", "MM2")
AddTab("🎯 Аимбот", "Aim")

local BrainrotPage = CreatePage("Brainrot")
local BoatPage = CreatePage("Boat")
local MM2Page = CreatePage("MM2")
local AimPage = CreatePage("Aim")

OpenPage("Brainrot") -- Открываем первую по умолчанию

------------------------------------------------------------------------
-- ЛОГИКА: 🧠 УКРАДИ БРЕЙНОРОТ (ЛАГ, СПИД, ДЖАМП)
------------------------------------------------------------------------
-- Скорость и прыжок
local SpeedInp = CreateUI("TextBox", BrainrotPage, {Size = UDim2.new(1, 0, 0, 35), Text = "", PlaceholderText = "Скорость бега (Жми Enter)", BackgroundColor3 = Color3.fromRGB(32, 32, 38), TextColor3 = Color3.new(1,1,1), Font = Enum.Font.Gotham, TextSize = 13})
CreateUI("UICorner", SpeedInp, {CornerRadius = UDim.new(0, 6)})
SpeedInp.FocusLost:Connect(function(enter) if enter and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(SpeedInp.Text) or 16 end end)

local JumpInp = CreateUI("TextBox", BrainrotPage, {Size = UDim2.new(1, 0, 0, 35), Text = "", PlaceholderText = "Высота прыжка (Жми Enter)", BackgroundColor3 = Color3.fromRGB(32, 32, 38), TextColor3 = Color3.new(1,1,1), Font = Enum.Font.Gotham, TextSize = 13})
CreateUI("UICorner", JumpInp, {CornerRadius = UDim.new(0, 6)})
JumpInp.FocusLost:Connect(function(enter) if enter and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then game.Players.LocalPlayer.Character.Humanoid.JumpPower = tonumber(JumpInp.Text) or 50 game.Players.LocalPlayer.Character.Humanoid.UseJumpPower = true end end)

-- Система лага
local targetVictim = nil
local activeLags = {}

local SelectLagBtn = CreateUI("TextButton", BrainrotPage, {Size = UDim2.new(1, 0, 0, 38), Text = "Выбрать игрока для ЛАГА", BackgroundColor3 = Color3.fromRGB(45, 30, 30), TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 13})
CreateUI("UICorner", SelectLagBtn, {CornerRadius = UDim.new(0, 6)})

SelectLagBtn.MouseButton1Click:Connect(function()
    local plrs = {}
    for _, p in pairs(game.Players:GetPlayers()) do if p ~= game.Players.LocalPlayer then table.insert(plrs, p) end end
    if #plrs > 0 then
        targetVictim = plrs[math.random(1, #plrs)]
        SelectLagBtn.Text = "Цель: " .. targetVictim.Name
    end
end)

local StartLagBtn = CreateUI("TextButton", BrainrotPage, {Size = UDim2.new(1, 0, 0, 38), Text = "💥 ЗАПУСТИТЬ ЛАГ", BackgroundColor3 = Color3.fromRGB(150, 40, 40), TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 13})
CreateUI("UICorner", StartLagBtn, {CornerRadius = UDim.new(0, 6)})

StartLagBtn.MouseButton1Click:Connect(function()
    if targetVictim and targetVictim.Character then
        local currentVictim = targetVictim
        activeLags[currentVictim.UserId] = true
        StartLagBtn.Text = "Атака активна!"
        
        task.spawn(function()
            while activeLags[currentVictim.UserId] and currentVictim.Parent == game.Players do
                pcall(function()
                    if currentVictim.Character and currentVictim.Character:FindFirstChild("HumanoidRootPart") then
                        -- Комбо-спам пакетами через InvokeServer
                        workspace.ItemSpawn:InvokeServer("WoodenPole", currentVictim.Character.HumanoidRootPart.CFrame, 9e9, nil, false)
                    end
                end)
                game:GetService("RunService").Heartbeat:Wait()
            end
        end)
        
        -- Очистка при ливе (чтобы не лагал после перезахода)
        local removeEvent
        removeEvent = game.Players.PlayerRemoving:Connect(function(leftPlayer)
            if leftPlayer.UserId == currentVictim.UserId then
                activeLags[currentVictim.UserId] = nil
                removeEvent:Disconnect()
            end
        end)
    end
end)

------------------------------------------------------------------------
-- ЛОГИКА: ⛵ ПОСТРОЙ КОРАБЛЬ (100% АВТОФАРМ ЗОЛОТА ДО СУНДУКА)
------------------------------------------------------------------------
local autoFarmActive = false
local FarmBtn = CreateUI("TextButton", BoatPage, {Size = UDim2.new(1, 0, 0, 40), Text = "Автофарм Золота: Выкл", BackgroundColor3 = Color3.fromRGB(35, 45, 35), TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 13})
CreateUI("UICorner", FarmBtn, {CornerRadius = UDim.new(0, 6)})

FarmBtn.MouseButton1Click:Connect(function()
    autoFarmActive = not autoFarmActive
    FarmBtn.Text = autoFarmActive and "Автофарм Золота: В ВКЛ" or "Автофарм Золота: Выкл"
    FarmBtn.BackgroundColor3 = autoFarmActive and Color3.fromRGB(45, 90, 45) or Color3.fromRGB(35, 45, 35)
    
    if autoFarmActive then
        task.spawn(function()
            while autoFarmActive do
                pcall(function()
                    local char = game.Players.LocalPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        -- Мгновенно летим сквозь контрольные точки зон движка игры
                        for i = 1, 10 do
                            if not autoFarmActive then break end
                            local stage = workspace:FindFirstChild("BoatStages"):FindFirstChild("NormalStages"):FindFirstChild("CaveStage" .. i)
                            if stage and stage:FindFirstChild("DarknessPart") then
                                char.HumanoidRootPart.CFrame = stage.DarknessPart.CFrame
                                task.wait(0.15)
                            end
                        end
                        -- Перемещение прямо в финал к золотому сундуку
                        local endZone = workspace:FindFirstChild("BoatStages"):FindFirstChild("NormalStages"):FindFirstChild("TheEnd")
                        if endZone and endZone:FindFirstChild("GoldenChest") then
                            char.HumanoidRootPart.CFrame = endZone.GoldenChest.CorrosivePart.CFrame
                        end
                    end
                end)
                task.wait(5) -- Время на респавн и получение золота
            end
        end)
    end
end)

------------------------------------------------------------------------
-- ЛОГИКА: 🔪 МАРДЕР МИСТЕРИ (СОВРЕМЕННЫЙ HIGHLIGHT ESP)
------------------------------------------------------------------------
local espActive = false
local EspBtn = CreateUI("TextButton", MM2Page, {Size = UDim2.new(1, 0, 0, 40), Text = "Включить ESP (Highlight)", BackgroundColor3 = Color3.fromRGB(32, 32, 38), TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 13})
CreateUI("UICorner", EspBtn, {CornerRadius = UDim.new(0, 6)})

EspBtn.MouseButton1Click:Connect(function()
    espActive = not espActive
    EspBtn.Text = espActive and "ESP: ВКЛ" or "Включить ESP (Highlight)"
    
    for _, p in pairs(game.Players:GetPlayers()) do
        if p.Character then
            if espActive then
                if not p.Character:FindFirstChild("SuperESP") then
                    local highlight = Instance.new("Highlight", p.Character)
                    highlight.Name = "SuperESP"
                    highlight.FillColor = (p.Backpack:FindFirstChild("Knife") or p.Character:FindFirstChild("Knife")) and Color3.new(1,0,0) or Color3.new(0,1,0)
                    highlight.FillTransparency = 0.4
                end
            else
                if p.Character:FindFirstChild("SuperESP") then p.Character.SuperESP:Destroy() end
            end
        end
    end
end)

------------------------------------------------------------------------
-- ЛОГИКА: 🎯 АИМБОТ
------------------------------------------------------------------------
local aimActive = false
local AimBtn = CreateUI("TextButton", AimPage, {Size = UDim2.new(1, 0, 0, 40), Text = "Авто-Аимбот: ВЫКЛ", BackgroundColor3 = Color3.fromRGB(32, 32, 38), TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 13})
CreateUI("UICorner", AimBtn, {CornerRadius = UDim.new(0, 6)})

AimBtn.MouseButton1Click:Connect(function()
    aimActive = not aimActive
    AimBtn.Text = aimActive and "Авто-Аимбот: ВКЛ" or "Авто-Аимбот: ВЫКЛ"
end)

game:GetService("RunService").RenderStepped:Connect(function()
    if aimActive then
        local target = nil
        local dist = math.huge
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= game.Players.LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                local mag = (p.Character.Head.Position - game.Players.LocalPlayer.Character.Head.Position).Magnitude
                if mag < dist then dist = mag; target = p.Character.Head end
            end
        end
        if target then
            workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, target.Position)
        end
    end
end)

-- Управление открытием/закрытием
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
local OpenToggle = CreateUI("TextButton", ScreenGui, {Size = UDim2.new(0, 45, 0, 45), Position = UDim2.new(0, 15, 0, 15), Text = "⭐", BackgroundColor3 = Color3.fromRGB(28, 28, 32), TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 18})
CreateUI("UICorner", OpenToggle, {CornerRadius = UDim.new(1, 0)})
OpenToggle.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)
