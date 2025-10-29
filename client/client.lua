local Robbery = {
    active = false,
    location = nil,
    startTime = 0,
    cooldowns = {},
    policeBlips = {} -- Track blips per player
}

-- Initialize
Citizen.CreateThread(function()
    while not exports.ox_lib or not ESX do
        ESX = exports['es_extended']:getSharedObject()
        Citizen.Wait(100)
    end

    -- Create blips
    if Config.EnableBlip then
        for k, v in pairs(Config.Banks) do
            local blip = AddBlipForCoord(v.coords.x, v.coords.y, v.coords.z)
            SetBlipSprite(blip, v.blip.sprite)
            SetBlipColour(blip, v.blip.color)
            SetBlipScale(blip, v.blip.scale)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName('STRING')
            AddTextComponentString(v.label)
            EndTextCommandSetBlipName(blip)
            if Config.Debug then
                print(string.format("Created blip for %s at %s", v.label, tostring(v.coords)))
            end
        end
    end

    -- Main robbery thread
    Citizen.CreateThread(function()
        while true do
            local playerPed = PlayerPedId()
            local playerCoords = GetEntityCoords(playerPed)
            local wait = 1000
            local textUIShown = false

            for location, data in pairs(Config.Banks) do
                local dist = #(playerCoords - data.coords)
                if dist < 20.0 then
                    wait = 0
                    if not Robbery.active and not Robbery.cooldowns[location] then
                        DrawMarker(1, data.coords.x, data.coords.y, data.coords.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.5, 1.5, 1.0, 255, 0, 0, 100, false, true, 2, false, nil, nil, false)

                        if dist < data.radius then
                            exports.ox_lib:showTextUI('[E] Rob ' .. data.label, {
                                position = "left-center",
                                icon = 'fa-solid fa-building-shield'
                            })
                            textUIShown = true

                            if IsControlJustReleased(0, 38) then
                                StartRobbery(location)
                            end
                        end
                    elseif Robbery.cooldowns[location] then
                        local remaining = math.max(0, math.ceil((Robbery.cooldowns[location] - GetGameTimer()) / 60000))
                        if dist < data.radius then
                            exports.ox_lib:showTextUI('Cooldown: ' .. remaining .. ' minutes', {
                                position = "left-center",
                                icon = 'fa-solid fa-clock'
                            })
                            textUIShown = true
                        end
                    end
                end
            end

            if not textUIShown then
                exports.ox_lib:hideTextUI()
            end
            Citizen.Wait(wait)
        end
    end)
end)

-- Draw timer
function DrawTimer(remainingTime)
    BeginTextCommandDisplayText('STRING')
    AddTextComponentString(string.format('Robbery Time Remaining: %d seconds', math.ceil(remainingTime / 1000)))
    SetTextFont(4)
    SetTextScale(0.45, 0.45)
    SetTextColour(255, 255, 255, 255)
    SetTextCentre(true)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextOutline()
    EndTextCommandDisplayText(0.5, 0.1)
end

-- Start robbery
function StartRobbery(location)
    if Robbery.active then
        exports.ox_lib:notify({ type = 'error', description = 'A robbery is already in progress!' })
        return
    end

    local data = Config.Banks[location]
    ESX.TriggerServerCallback('robbery:checkRequirements', function(success, message)
        if not success then
            exports.ox_lib:notify({ type = 'error', description = message })
            return
        end

        if data.animations.start then
            PlayAnimation(data.animations.start.dict, data.animations.start.anim, data.animations.start.duration)
        end

        local progressSuccess = exports.ox_lib:progressBar({
            duration = data.progress.duration,
            label = data.progress.label,
            useWhileDead = data.progress.useWhileDead,
            canCancel = data.progress.canCancel,
            disable = data.progress.disable,
            anim = data.animations.process
        })

        if not progressSuccess then
            exports.ox_lib:notify({ type = 'error', description = Config.Notify.cancel })
            return
        end

        TriggerServerEvent('robbery:start', location)
        Robbery.active = true
        Robbery.location = location
        Robbery.startTime = GetGameTimer()

        TriggerServerEvent('robbery:alertPolice', location)

        if data.showTimer then
            Citizen.CreateThread(function()
                while Robbery.active and Robbery.location == location do
                    local elapsed = GetGameTimer() - Robbery.startTime
                    local remaining = data.timerDuration - elapsed
                    if remaining > 0 then
                        DrawTimer(remaining)
                    else
                        CompleteRobbery(true)
                        break
                    end
                    Citizen.Wait(0)
                end
            end)
        else
            Citizen.SetTimeout(data.timerDuration, function()
                if Robbery.active and Robbery.location == location then
                    CompleteRobbery(true)
                end
            end)
        end
    end, location)
end

-- Complete robbery
function CompleteRobbery(success)
    if not Robbery.active then return end

    local location = Robbery.location
    local data = Config.Banks[location]
    Robbery.active = false
    Robbery.location = nil
    Robbery.startTime = 0

    if success then
        TriggerServerEvent('robbery:complete', location)
    else
        exports.ox_lib:notify({ type = 'error', description = Config.Notify.fail })
    end

    -- Remove police blips
    TriggerServerEvent('robbery:removePoliceBlips')

    local cooldownTime = GetGameTimer() + (data.cooldown * 60000)
    Robbery.cooldowns[location] = cooldownTime
    TriggerServerEvent('robbery:syncCooldown', location, data.cooldown)
    if Config.Debug then
        print(string.format("Set cooldown for %s: %d minutes, expires at %d", location, data.cooldown, cooldownTime))
    end
end

-- Play animation
function PlayAnimation(dict, anim, duration)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Citizen.Wait(10) end
    TaskPlayAnim(PlayerPedId(), dict, anim, 8.0, -8.0, -1, 0, 0, false, false, false)
    Citizen.Wait(duration)
    StopAnimTask(PlayerPedId(), dict, anim, 1.0)
end

-- Cancel robbery if player leaves
Citizen.CreateThread(function()
    while true do
        if Robbery.active then
            local playerPed = PlayerPedId()
            local playerCoords = GetEntityCoords(playerPed)
            local data = Config.Banks[Robbery.location]
            local dist = #(playerCoords - data.coords)
            if dist > data.radius + 5.0 then
                CompleteRobbery(false)
                exports.ox_lib:notify({ type = 'error', description = Config.Notify.cancel })
            end
        end
        Citizen.Wait(1000)
    end
end)

-- Client events
RegisterNetEvent('robbery:syncCooldown')
AddEventHandler('robbery:syncCooldown', function(location, cooldown)
    Robbery.cooldowns[location] = GetGameTimer() + (cooldown * 60000)
    if Config.Debug then
        print(string.format("Synced cooldown for %s: %d minutes", location, cooldown))
    end
end)

-- Client-side (only showing relevant changes for brevity)
RegisterNetEvent('robbery:alertBlip')
AddEventHandler('robbery:alertBlip', function(coords)
    ESX.TriggerServerCallback('robbery:isPolice', function(isPolice)
        if isPolice then
            local playerId = PlayerId()
            -- Remove existing blip if present
            if Robbery.policeBlips[playerId] then
                RemoveBlip(Robbery.policeBlips[playerId])
                Robbery.policeBlips[playerId] = nil
                if Config.Debug then
                    print(string.format("Removed existing blip for police player %d", playerId))
                end
            end
            -- Create new blip
            local blip = AddBlipForCoord(coords.x, coords.y, coords.z)
            SetBlipSprite(blip, Config.PoliceAlert.blip.sprite)
            SetBlipScale(blip, Config.PoliceAlert.blip.scale)
            SetBlipColour(blip, Config.PoliceAlert.blip.color)
            SetBlipAlpha(blip, Config.PoliceAlert.blip.alpha)
            SetBlipAsShortRange(blip, false)
            BeginTextCommandSetBlipName('STRING')
            AddTextComponentString('Robbery in Progress')
            EndTextCommandSetBlipName(blip)
            if Config.PoliceAlert.blip.flash then
                PulseBlip(blip)
            end
            Robbery.policeBlips[playerId] = blip
            if Config.Debug then
                print(string.format("Created alert blip for police player %d at %s", playerId, tostring(coords)))
            end
        end
    end)
end)

RegisterNetEvent('robbery:removePoliceBlips')
AddEventHandler('robbery:removePoliceBlips', function()
    ESX.TriggerServerCallback('robbery:isPolice', function(isPolice)
        if isPolice then
            local playerId = PlayerId()
            if Robbery.policeBlips[playerId] then
                RemoveBlip(Robbery.policeBlips[playerId])
                Robbery.policeBlips[playerId] = nil
                if Config.Debug then
                    print(string.format("Removed alert blip for police player %d", playerId))
                end
            end
        end
    end)
end)
