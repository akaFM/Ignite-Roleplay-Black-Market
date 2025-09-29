_menuPool = NativeUI.CreatePool()
local isMenuOpen = false
local dealerSpawned = false 

ESX = exports["es_extended"]:getSharedObject() 

Citizen.CreateThread(function()

    while not ESX.IsPlayerLoaded() do
        Citizen.Wait(0)
    end 

    playerPed = GetPlayerPed(-1)

    TriggerServerEvent('requestCurrentSeller')

end)

RegisterNetEvent('receiveCurrentSeller')
AddEventHandler('receiveCurrentSeller', function(receivedSeller)
    currentSeller = receivedSeller
end)

--checking when player is close to ped, generating dialogue
Citizen.CreateThread(function()


    Wait(1000)
    local pedDrawDistance = 1.65

    while true do
        Citizen.Wait(0)
        local playerCoords = GetEntityCoords(playerPed)
        for i, npc in ipairs(npc_list) do
            local distanceFromNpc = Vdist(playerCoords.x, playerCoords.y, playerCoords.z, npc.x, npc.y, npc.z)
            if distanceFromNpc <= pedDrawDistance and currentSeller ~= nil then
                if i == currentSeller then
                    DrawPrompt("Press ~INPUT_CONTEXT~ to talk to the dealer.")
                    if IsControlJustPressed(0, 38) then
                        OpenPurchaseMenu()
                    end
                else
                    DrawPrompt("You're wasting my time. Come back when you're serious.")
                end
            end
        end
    end

end)

function DrawPrompt(text)
    SetTextComponentFormat("STRING")
    AddTextComponentString(text)
    DisplayHelpTextFromStringLabel(0, 0, 1, -1)
end

function OpenPurchaseMenu()

    _menuPool:Remove();
    _menuPool = NativeUI.CreatePool()
    _blackMarketMenu = NativeUI.CreateMenu('Black Market', nil)
    _menuPool:Add(_blackMarketMenu)
    _menuPool:RefreshIndex()
    _menuPool:MouseControlsEnabled (false)
    _menuPool:MouseEdgeEnabled (false)
    _menuPool:ControlDisablingEnabled(false)

    local item1 = NativeUI.CreateItem('Brass Knuckles - $650', 'Hits like a train.')
    local item2 = NativeUI.CreateItem('Antique Dagger - $1000', 'Super accurate slices.')
    local item3 = NativeUI.CreateItem('Machete - $850', 'Raw blade power.')
    local item4 = NativeUI.CreateItem('Mannitol - $225', "A pretty strong chemical.")
    local item5 = NativeUI.CreateItem('Information - $800', 'Knowledge is power. But be careful- I might say the same thing twice.')
    local item6 = NativeUI.CreateItem('Exit Shop', 'Stop talking to the dealer.')

    item1.Activated = function(ParentMenu, SelectedItem)
        TriggerServerEvent('a_igniteblackmarket:giveItem', 'weapon_knuckle', 1, 650)
    end

    item2.Activated = function(ParentMenu, SelectedItem)
        TriggerServerEvent('a_igniteblackmarket:giveItem', 'weapon_dagger', 1, 1000)
    end

    item3.Activated = function(ParentMenu, SelectedItem)
        TriggerServerEvent('a_igniteblackmarket:giveItem', 'weapon_machete', 1, 850)
    end

    item4.Activated = function(ParentMenu, SelectedItem)
        TriggerServerEvent('a_igniteblackmarket:giveItem', 'mannitol', 1, 225)
    end

    item5.Activated = function(ParentMenu, SelectedItem)
        TriggerServerEvent('a_igniteblackmarket:giveItem', 'hint', 0, 800)
    end

    item6.Activated = function(ParentMenu, SelectedItem)
        isMenuOpen = false;
        FreezeEntityPosition(playerPed,false)
    end

    _blackMarketMenu:AddItem(item1)
    _blackMarketMenu:AddItem(item2)
    _blackMarketMenu:AddItem(item3)
    _blackMarketMenu:AddItem(item4)
    _blackMarketMenu:AddItem(item5)
    _blackMarketMenu:AddItem(item6)

    _blackMarketMenu:Visible(true)
    FreezeEntityPosition(playerPed, true)
    isMenuOpen = true 

    while isMenuOpen do

        Citizen.Wait(0)
        _menuPool:ProcessMenus()

        if IsControlJustPressed(0, 177) or IsControlJustPressed(0, 322) then 
            isMenuOpen = false
            FreezeEntityPosition(playerPed,false)
        end

    end

end

---ped spawner---
Citizen.CreateThread(function()
    for _,npc in pairs(npc_list) do
        local ped_hash = GetHashKey(npc.ped_model)
       
        RequestModel(ped_hash)
        while not HasModelLoaded(ped_hash) do
            Citizen.Wait(200)
        end

        local ped = CreatePed(1, ped_hash, npc.x, npc.y, npc.z -1.0, npc.h, false, true)
        SetEntityHeading(ped, npc.h)
        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)

        if not (weapon_model == "") then
            local weapon_hash = GetHashKey(npc.weapon_model)
            GiveWeaponToPed(ped, weapon_hash, 0, true, true)
        end

        if not (npc.anim_dict == "") then
            RequestAnimDict(npc.anim_dict)
            while not HasAnimDictLoaded(npc.anim_dict) do
                Citizen.Wait(200)
            end
        end

        if not (npc.animation == "") then
            TaskPlayAnim(ped, npc.anim_dict, npc.animation, 1.0, 1.0, -1, 9, 1.0, 0, 0, 0)
        end
	end
end)