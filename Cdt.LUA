-- ПРИМЕР ЗАЩИЩЕННОЙ СИСТЕМЫ (Код выполняется только на сервере)
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    -- Создаем папку для статистики игрока
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    -- Создаем значение для Токенов
    local tokens = Instance.new("IntValue")
    tokens.Name = "Tokens"
    tokens.Value = 100 -- Начальный баланс
    tokens.Parent = leaderstats
end)

-- Функция начисления валюты за легальное действие (например, заезд на финише)
local function awardTokens(player, amount)
    if player and player:FindFirstChild("leaderstats") then
        local pTokens = player.leaderstats:FindFirstChild("Tokens")
        if pTokens then
            -- Изменение происходит строго на сервере
            pTokens.Value = pTokens.Value + amount 
        end
    end
end
