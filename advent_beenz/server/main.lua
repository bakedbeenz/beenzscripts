-- qb-adventcalendar
-- Server-side script

local QBCore = exports['qb-core']:GetCoreObject()
local AdventCalendar = {}

-- Configuration - Adjust these dates and rewards as needed
AdventCalendar.Config = {
    startDate = { day = 1, month = 12 }, -- December 1st
    endDate = { day = 24, month = 12 },  -- December 24th
    resetTime = "00:00", -- Daily reset time
    rewards = {
        [1] = { { name = "bread", amount = 2, info = {} }, { name = "water", amount = 2, info = {} } },
        [2] = { { name = "lockpick", amount = 1, info = {} } },
        [3] = { { name = "metalscrap", amount = 5, info = {} } },
        [4] = { { name = "plastic", amount = 3, info = {} } },
        [5] = { { name = "copper", amount = 2, info = {} } },
        [6] = { { name = "iron", amount = 3, info = {} } },
        [7] = { { name = "aluminum", amount = 2, info = {} } },
        [8] = { { name = "steel", amount = 2, info = {} } },
        [9] = { { name = "glass", amount = 3, info = {} } },
        [10] = { { name = "rubber", amount = 2, info = {} } },
        [11] = { { name = "scrapmetal", amount = 4, info = {} } },
        [12] = { { name = "electronickit", amount = 1, info = {} } },
        [13] = { { name = "trojan_usb", amount = 1, info = {} } },
        [14] = { { name = "security_card_01", amount = 1, info = {} } },
        [15] = { { name = "security_card_02", amount = 1, info = {} } },
        [16] = { { name = "weapon_pistol", amount = 1, info = {} } },
        [17] = { { name = "pistol_ammo", amount = 30, info = {} } },
        [18] = { { name = "armor", amount = 1, info = {} } },
        [19] = { { name = "medkit", amount = 2, info = {} } },
        [20] = { { name = "bandage", amount = 5, info = {} } },
        [21] = { { name = "advancedlockpick", amount = 1, info = {} } },
        [22] = { { name = "phone", amount = 1, info = {} } },
        [23] = { { name = "radio", amount = 1, info = {} } },
        [24] = { { name = "money", amount = 5000, info = {} } }
    }
}

-- Player data table to track daily claims
AdventCalendar.PlayerData = {}

-- Check if current date is within advent calendar period
function AdventCalendar.IsAdventSeason()
    local currentDate = os.date("*t")
    local currentMonth = currentDate.month
    local currentDay = currentDate.day
    
    -- Check if we're in December and between the configured dates
    if currentMonth == AdventCalendar.Config.endDate.month then
        return currentDay >= AdventCalendar.Config.startDate.day and 
               currentDay <= AdventCalendar.Config.endDate.day
    end
    return false
end

-- Check if player can claim today's reward
function AdventCalendar.CanClaimToday(playerId, day)
    if not AdventCalendar.PlayerData[playerId] then
        return true
    end
    return not AdventCalendar.PlayerData[playerId].claimedDays[day]
end

-- Give rewards to player
function AdventCalendar.GiveRewards(player, day)
    local rewards = AdventCalendar.Config.rewards[day]
    if not rewards then return false end
    
    for _, reward in ipairs(rewards) do
        if reward.name == "money" then
            player.Functions.AddMoney("cash", reward.amount)
        else
            player.Functions.AddItem(reward.name, reward.amount, false, reward.info)
        end
    end
    
    return true
end

-- Event to claim daily reward
RegisterNetEvent('qb-adventcalendar:claimReward', function(day)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    
    if not Player then return end
    
    -- Check if it's advent season
    if not AdventCalendar.IsAdventSeason() then
        TriggerClientEvent('QBCore:Notify', src, "It's not advent season!", "error")
        return
    end
    
    -- Check if player already claimed today
    if not AdventCalendar.CanClaimToday(src, day) then
        TriggerClientEvent('QBCore:Notify', src, "You already claimed today's reward!", "error")
        return
    end
    
    -- Give rewards
    if AdventCalendar.GiveRewards(Player, day) then
        -- Mark as claimed
        if not AdventCalendar.PlayerData[src] then
            AdventCalendar.PlayerData[src] = {
                claimedDays = {}
            }
        end
        AdventCalendar.PlayerData[src].claimedDays[day] = true
        
        TriggerClientEvent('QBCore:Notify', src, "You received your advent calendar reward!", "success")
    else
        TriggerClientEvent('QBCore:Notify', src, "Failed to give rewards!", "error")
    end
end)

-- Reset claims daily at configured time
Citizen.CreateThread(function()
    while true do
        local currentTime = os.date("*t")
        local resetTime = AdventCalendar.Config.resetTime
        local hour, minute = resetTime:match("(%d+):(%d+)")
        
        if currentTime.hour == tonumber(hour) and currentTime.min == tonumber(minute) then
            AdventCalendar.PlayerData = {}
        end
        
        Citizen.Wait(60000) -- Check every minute
    end
end)

-- Client-side script would typically handle the UI and trigger the server event
