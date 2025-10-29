ESX = exports['es_extended']:getSharedObject()

ESX.RegisterServerCallback('robbery:checkRequirements', function(source, cb, location)
    local xPlayer = ESX.GetPlayerFromId(source)
    local data = Config.Banks[location]
    local cops = GetCurrentCops()

    if Config.Debug then
        print(string.format("Checking requirements for %s: %d cops online, %d required", location, cops, data.minPolice))
    end

    if cops < data.minPolice then
        cb(false, string.format(Config.Notify.no_cops, data.minPolice))
        return
    end

    if data.requiredItem then
        local item = xPlayer.getInventoryItem(data.requiredItem.name)
        if not item or item.count < data.requiredItem.amount then
            cb(false, string.format(Config.Notify.no_item, data.requiredItem.name))
            return
        end
    end

    cb(true, "Requirements met")
end)

ESX.RegisterServerCallback('robbery:isPolice', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source) -- Fixed typo: was GetPlayerFromIdlaml
    local isPolice = xPlayer and xPlayer.job and IsJobPolice(xPlayer.job.name)
    if Config.Debug then
        print(string.format("Player %d isPolice: %s", source, tostring(isPolice)))
    end
    cb(isPolice)
end)

RegisterNetEvent('robbery:start')
AddEventHandler('robbery:start', function(location)
    local xPlayer = ESX.GetPlayerFromId(source)
    local data = Config.Banks[location]

    if not xPlayer or not data then
        if Config.Debug then
            print(string.format("Invalid robbery start attempt: player %s, location %s", tostring(source), tostring(location)))
        end
        return
    end

    if data.requiredItem then
        xPlayer.removeInventoryItem(data.requiredItem.name, data.requiredItem.amount)
        if Config.Debug then
            print(string.format("Removed %d %s from player %s for %s", data.requiredItem.amount, data.requiredItem.name, xPlayer.identifier, location))
        end
    end

    -- Notify all police players
    local policeNotified = 0
    for _, playerId in pairs(ESX.GetPlayers()) do
        local xTarget = ESX.GetPlayerFromId(playerId)
        if xTarget and xTarget.job and IsJobPolice(xTarget.job.name) then
            TriggerClientEvent('robbery:alertBlip', playerId, data.coords)
            TriggerClientEvent('ox_lib:notify', playerId, {
                type = 'inform',
                description = string.format(Config.Notify.alarm, data.label)
            })
            policeNotified = policeNotified + 1
            if Config.Debug then
                print(string.format("Notified police player %s (ID: %d) about robbery at %s", xTarget.identifier, playerId, location))
            end
        end
    end

    if Config.Debug then
        print(string.format("Robbery started at %s by player %s. Notified %d police players.", location, xPlayer.identifier, policeNotified))
    end
end)

RegisterNetEvent('robbery:complete')
AddEventHandler('robbery:complete', function(location)
    local xPlayer = ESX.GetPlayerFromId(source)
    local data = Config.Banks[location]

    if not xPlayer or not data then
        if Config.Debug then
            print(string.format("Invalid robbery completion: player %s, location %s", tostring(source), tostring(location)))
        end
        return
    end

    if Config.Debug then
        print(string.format("Processing rewards for %s by player %s", location, xPlayer.identifier))
    end

    -- Award black money
    if data.reward and data.reward.items then
        for _, item in ipairs(data.reward.items) do
            if item.name == 'black_money' then
                local amount = math.random(item.min, item.max)
                xPlayer.addAccountMoney('black_money', amount)
                if Config.Debug then
                    print(string.format("Added %d black_money to player %s for %s", amount, xPlayer.identifier, location))
                end
                TriggerClientEvent('ox_lib:notify', source, {
                    type = 'success',
                    description = string.format(Config.Notify.success, amount)
                })
            else
                if Config.Debug then
                    print(string.format("Item %s not recognized as black_money for %s", item.name, location))
                end
            end
        end
    else
        if Config.Debug then
            print(string.format("No reward items defined for %s", location))
        end
    end

    TriggerClientEvent('robbery:syncCooldown', -1, location, data.cooldown)
    if Config.Debug then
        print(string.format("Robbery completed at %s by player %s, cooldown set to %d minutes", location, xPlayer.identifier, data.cooldown))
    end
end)

RegisterNetEvent('robbery:syncCooldown')
AddEventHandler('robbery:syncCooldown', function(location, cooldown)
    TriggerClientEvent('robbery:syncCooldown', -1, location, cooldown)
end)

RegisterNetEvent('robbery:removePoliceBlips')
AddEventHandler('robbery:removePoliceBlips', function()
    local policeRemoved = 0
    for _, playerId in pairs(ESX.GetPlayers()) do
        local xTarget = ESX.GetPlayerFromId(playerId)
        if xTarget and xTarget.job and IsJobPolice(xTarget.job.name) then
            TriggerClientEvent('robbery:removePoliceBlips', playerId)
            policeRemoved = policeRemoved + 1
            if Config.Debug then
                print(string.format("Removed blip for police player %s (ID: %d)", xTarget.identifier, playerId))
            end
        end
    end
    if Config.Debug then
        print(string.format("Removed blips for %d police players", policeRemoved))
    end
end)

function GetCurrentCops()
    local count = 0
    for _, player in pairs(ESX.GetPlayers()) do
        local xPlayer = ESX.GetPlayerFromId(player)
        if xPlayer and xPlayer.job and IsJobPolice(xPlayer.job.name) then
            count = count + 1
        end
    end
    if Config.Debug then
        print(string.format("Current cops online: %d", count))
    end
    return count
end

function IsJobPolice(job)
    for _, v in pairs(Config.PoliceJobs) do
        if job == v then
            return true
        end
    end
    return false
end