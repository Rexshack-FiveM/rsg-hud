local shown, last = GetResourceKvpInt('hidden') == 0, nil
local player, labels = nil, LocaleTable()
if GetResourceState('rsg-core') == 'started' then player = exports['rsg-core']:GetPlayerData() end
AddEventHandler('rsg-core:client:dataChanged', function(data) player = data end)

local function send(data)
    local key = json.encode(data)
    if key == last then return end -- only update the page when something changes
    last = key
    SendNUIMessage(data)
end

RegisterCommand('hud', function()
    shown = not shown
    SetResourceKvpInt('hidden', shown and 0 or 1) -- remembered between sessions
end, false)

local function percent(value, min, max)
    if max <= min then return 0 end
    return math.floor(math.max(0, math.min(100, (value - min) / (max - min) * 100)) + 0.5)
end

CreateThread(function()
    Wait(1000) -- let the NUI page load
    while true do
        if shown and player and not IsPauseMenuActive() and IsScreenFadedIn() then
            local ped = PlayerPedId()
            send({
                visible = true, low = Config.Low,
                health = percent(GetEntityHealth(ped), 100, GetEntityMaxHealth(ped)),
                armour = GetPedArmour(ped),
                hunger = math.floor(player.metadata.hunger + 0.5),
                thirst = math.floor(player.metadata.thirst + 0.5),
                labels = labels,
            })
        else
            send({ visible = false })
        end
        Wait(Config.Refresh)
    end
end)
