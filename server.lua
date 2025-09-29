ESX = exports["es_extended"]:getSharedObject()

math.randomseed(os.time()) --giving math.random seed time to load
math.random(); math.random(); math.random()
local currentSeller = math.random(1,3)

RegisterNetEvent('requestCurrentSeller')
AddEventHandler('requestCurrentSeller', function()
    local src = source
    TriggerClientEvent('receiveCurrentSeller', src, currentSeller)
end)

RegisterServerEvent('a_igniteblackmarket:giveItem')
AddEventHandler('a_igniteblackmarket:giveItem', function (itemName, quantity, price)

    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)

    if(xPlayer.getMoney() >= price) then

        if(itemName == 'hint') then
            xPlayer.removeMoney(price)
            local randHint = math.random(1,4)
            TriggerClientEvent('okokNotify:Alert', _source, 'Information', hint_list[randHint], 14000, 'success', playSound)
            return
        end

        if xPlayer.canCarryItem(itemName, quantity) then
            xPlayer.removeMoney(price)
            xPlayer.addInventoryItem(itemName, quantity)
            TriggerClientEvent('esx:showNotification', source, 'You purchased the item!')
        else
            TriggerClientEvent('esx:showNotification', source, 'You can\'t carry this item.')
        end

    else
        TriggerClientEvent('esx:showNotification', source, 'You can\'t afford this item.')
    end 

end)