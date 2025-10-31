local isInVeh = false
local isHudShown = false
local isVehWhitelisted = false
local isAtRestockpoint = false

local currentVeh
local currentVehModel


Citizen.CreateThread(function()
    while true do
        if IsPedInAnyVehicle(PlayerPedId(), false) then
            if not isInVeh then
                isInVeh = true
                -- Set current Vehicle
                currentVeh = GetVehiclePedIsIn(PlayerPedId(), false)
                currentVehModel = string.lower(GetDisplayNameFromVehicleModel(GetEntityModel(currentVeh)))
                
                checkVeh()
            end
        else
            if isInVeh then
                -- Unset current Vehicle
                currentVeh = nil
                currentVehModel = nil
                isVehWhitelisted = false
                isInVeh = false
                if isHudShown then
                    SendNUIMessage({
                        type = 'toggleHud',
                        action = 'hide'
                    })
                    isHudShown = false
                end

            end
        end
        Citizen.Wait(40)
    end
end)

function checkVeh()
    ---- 1
    -- Check if Veh in Config
    local var = nil
    print(currentVehModel)
    local var = Config.vehicles[currentVehModel]
    if var == nil then
        -- Not in Config
        isVehWhitelisted = false
        return
    else
        -- Is in Config
        isVehWhitelisted = true
        print("Creating Div Elements")
        SendNUIMessage({
            type = "createDivs",
            ammoTable = Config.vehicles[currentVehModel].weapons
        })

        ---- 2
        -- Check if Vehweapons are set
        local vehicle = Config.vehicles[currentVehModel]
        for _, weapon in ipairs(vehicle.weapons) do
            if GetVehicleWeaponCapacity(currentVeh, weapon.weaponSlot) ~= -1 then
                return
            end
        end
        ---- 3
        -- If not set then set Ammovalues from Config
        for _, weapon in ipairs(vehicle.weapons) do
            SetVehicleWeaponCapacity(currentVeh, weapon.weaponSlot, weapon.value)
        end
    end
end



-- Toggle Hud
RegisterKeyMapping('$toggleHud', 'Toggle HUD', 'keyboard', Config.toggleHudKey)
RegisterCommand('$toggleHud', function(source, args)
        -- Check if Vehicle is in Config
        if not isInVeh or not isVehWhitelisted then
            return
        end
        if isHudShown then
            SendNUIMessage({
                type = 'toggleHud',
                action = 'hide'
            })
            isHudShown = false
        elseif not isHudShown then
            SendNUIMessage({
                type = 'toggleHud',
                action = 'show'
            })
            isHudShown = true
            CreateThread(function()
                while true do
                    if not isHudShown then
                        break
                    end
                    local vehicle = Config.vehicles[currentVehModel]
                    for _, weapon in ipairs(vehicle.weapons) do
                        SendNUIMessage({
                            type = 'setAmmo',
                            ammoType = weapon.id,
                            value = GetVehicleWeaponCapacity(currentVeh, weapon.weaponSlot)
                        })
                    end
                    Wait(Config.updateMsec)
                end
            end)
        end
end)

-- Restockpoint
Citizen.CreateThread(function()
    while true do
        if isInVeh and isVehWhitelisted then
            for _, restockpoint in ipairs(Config.restockPoints) do
                local pos = GetEntityCoords(PlayerPedId())
                local dist = #( restockpoint - pos )
                if dist < Config.minDistance and not isAtRestockpoint then
                    isAtRestockpoint = true
                    lib.showTextUI(Config.infobar)
                    Citizen.CreateThread(function()
                        while true do
                            local pos = GetEntityCoords(PlayerPedId())
                            local pointCoords = restockpoint
                            local dist = #( pointCoords - pos )
                            if dist > Config.minDistance then
                                lib.hideTextUI()
                                isAtRestockpoint = false
                                break
                            end
                            if IsControlJustReleased(0, Config.restockKey) then
                                FreezeEntityPosition(GetVehiclePedIsIn(PlayerPedId(), false), true)
                                if lib.progressCircle({
                                    duration = Config.restockTime,
                                    position = 'bottom',
                                    useWhileDead = false,
                                    canCancel = true,
                                }) then 
                                    FreezeEntityPosition(GetVehiclePedIsIn(PlayerPedId(), false))
                                    for _, weapon in ipairs(Config.vehicles[currentVehModel].weapons) do
                                        SetVehicleWeaponCapacity(currentVeh, weapon.weaponSlot, weapon.value)
                                    end
                                else
                                    FreezeEntityPosition(GetVehiclePedIsIn(PlayerPedId(), false))           
                                end

                            end
                            Citizen.Wait(1)
                        end
                    end)
                end
            end
        end
        Citizen.Wait(1000)
    end
end)


function showInfoBar(text)
    SetTextComponentFormat('STRING')
    AddTextComponentString(text)
    EndTextCommandDisplayHelp(0, 0, 1, -1)
end

