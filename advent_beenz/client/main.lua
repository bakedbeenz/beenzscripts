local displayUI = false

-- Function to open advent calendar UI
function OpenAdventCalendar()
    displayUI = true
    -- Your UI implementation here
    -- This would show 24 boxes representing each day
    -- When a player clicks a day, trigger the server event:
    -- TriggerServerEvent('qb-adventcalendar:claimReward', dayNumber)
end

-- Example key mapping to open the calendar
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if IsControlJustReleased(0, 38) then -- E key
            OpenAdventCalendar()
        end
    end
end)
