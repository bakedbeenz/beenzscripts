-- config.lua
Config = {}

-- Advent Calendar Configuration
Config.AdventCalendar = {
    -- Season dates (month/day)
    StartDate = { month = 11, day = 1 },    -- December 1st
    EndDate = { month = 11, day = 24 },     -- December 24th
    
    -- Daily reset time (24-hour format)
    ResetTime = "00:00", -- Midnight reset
    
    -- UI Settings
    UI = {
        Title = "Advent Calendar",
        Subtitle = "Daily Rewards",
        OpenKey = 38, -- E key
        OpenCommand = "advent", -- Chat command
    },
    
    -- Daily Rewards Configuration
    Rewards = {
        [1] = { 
            { type = "item", name = "bread", amount = 2, label = "Bread" },
            { type = "item", name = "water", amount = 2, label = "Water" }
        },
        [2] = { 
            { type = "item", name = "lockpick", amount = 1, label = "Lockpick" }
        },
        [3] = { 
            { type = "item", name = "metalscrap", amount = 5, label = "Metal Scrap" }
        },
        [4] = { 
            { type = "item", name = "plastic", amount = 3, label = "Plastic" }
        },
        [5] = { 
            { type = "item", name = "copper", amount = 2, label = "Copper" }
        },
        [6] = { 
            { type = "item", name = "iron", amount = 3, label = "Iron" }
        },
        [7] = { 
            { type = "item", name = "aluminum", amount = 2, label = "Aluminum" }
        },
        [8] = { 
            { type = "item", name = "steel", amount = 2, label = "Steel" }
        },
        [9] = { 
            { type = "item", name = "glass", amount = 3, label = "Glass" }
        },
        [10] = { 
            { type = "item", name = "rubber", amount = 2, label = "Rubber" }
        },
        [11] = { 
            { type = "item", name = "scrapmetal", amount = 4, label = "Scrap Metal" }
        },
        [12] = { 
            { type = "item", name = "electronickit", amount = 1, label = "Electronic Kit" }
        },
        [13] = { 
            { type = "item", name = "trojan_usb", amount = 1, label = "Trojan USB" }
        },
        [14] = { 
            { type = "item", name = "security_card_01", amount = 1, label = "Security Card" }
        },
        [15] = { 
            { type = "item", name = "security_card_02", amount = 1, label = "Security Card" }
        },
        [16] = { 
            { type = "weapon", name = "weapon_pistol", amount = 1, label = "Pistol" }
        },
        [17] = { 
            { type = "item", name = "pistol_ammo", amount = 30, label = "Pistol Ammo" }
        },
        [18] = { 
            { type = "item", name = "armor", amount = 1, label = "Armor" }
        },
        [19] = { 
            { type = "item", name = "medkit", amount = 2, label = "Medkit" }
        },
        [20] = { 
            { type = "item", name = "bandage", amount = 5, label = "Bandage" }
        },
        [21] = { 
            { type = "item", name = "advancedlockpick", amount = 1, label = "Advanced Lockpick" }
        },
        [22] = { 
            { type = "item", name = "phone", amount = 1, label = "Phone" }
        },
        [23] = { 
            { type = "item", name = "radio", amount = 1, label = "Radio" }
        },
        [24] = { 
            { type = "money", name = "cash", amount = 5000, label = "$5,000" }
        }
    },
    
    -- Notification Messages
    Messages = {
        NotSeason = "It's not advent season!",
        AlreadyClaimed = "You already claimed today's reward!",
        RewardReceived = "You received your advent calendar reward!",
        RewardFailed = "Failed to give rewards!",
        NoReward = "No reward configured for this day!"
    }
}

-- Debug mode (set to true for testing outside of December)
Config.DebugMode = false
