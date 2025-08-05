local QBCore = exports['qb-core']:GetCoreObject()
local isProgressBarActive = false
local currentZoneItems = {}
local currentLocationData = nil -- < TAMBAHKAN BARIS INI

CreateThread(function()
    for _, locationData in pairs(Config.ProsesKerjaLocations) do
        -- Membuat Target Zone
        exports['qb-target']:AddBoxZone(locationData.name, locationData.coords, locationData.length, locationData.width, {
            name = locationData.name,
            debugPoly = locationData.debugPoly,
            minZ = locationData.coords.z - (locationData.height / 2),
            maxZ = locationData.coords.z + (locationData.height / 2),
        }, {
            options = {
                {
                    icon = 'fas fa-briefcase',
                    label = 'Proses Pekerjaan',
                    action = function()
                        if isProgressBarActive then
                            QBCore.Functions.Notify('Anda sedang melakukan kegiatan lain.', 'error', 3000)
                            return
                        end
                        currentLocationData = locationData
                        currentZoneItems = locationData.items
                        ShowMenu()
                    end,
                },
            },
            distance = 2.0
        })

        -- ==================================================================
        --  PENAMBAHAN KODE: Membuat Blip di Peta
        -- ==================================================================
        if locationData.blip then
            local mapBlip = AddBlipForCoord(locationData.coords)
            SetBlipSprite(mapBlip, locationData.blip.sprite)
            SetBlipDisplay(mapBlip, 4)
            SetBlipScale(mapBlip, locationData.blip.scale)
            SetBlipColour(mapBlip, locationData.blip.color)
            SetBlipAsShortRange(mapBlip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(locationData.blip.label)
            EndTextCommandSetBlipName(mapBlip)
        end
        -- ==================================================================
    end
end)

function ShowMenu()
    local registeredMenu = {
        id = 'item-menu',
        title = 'Proses Pekerjaan',
        options = {}
    }
    local menuOptions = {}

    for itemName, itemData in pairs(currentZoneItems) do
        local itemCount = exports.ox_inventory:Search('count', itemName)
        if itemCount > 0 and QBCore.Shared.Items[itemName] then
            table.insert(menuOptions, {
                title = QBCore.Shared.Items[itemName]["label"],
                event = 'vvnyx-proseskerja:giveinput',
                args = {
                    item = itemName,
                    rewardItem = itemData.rewardItem,
                    reward = itemData.reward, -- DIUBAH: Mengirim seluruh tabel reward
                }
            })
        end
    end

    if #menuOptions == 0 then
        QBCore.Functions.Notify('Anda tidak memiliki item yang dapat diproses di sini.', 'error', 3000)
        return
    end

    registeredMenu["options"] = menuOptions
    lib.registerContext(registeredMenu)
    lib.showContext('item-menu')
end

RegisterNetEvent('vvnyx-proseskerja:giveinput', function (data)
    if not currentZoneItems[data.item] then
        QBCore.Functions.Notify('Item ini tidak dapat diproses di lokasi saat ini.', 'error', 3000)
        return
    end

    local itemCount = exports.ox_inventory:Search('count', data.item)
    local itemLabel = QBCore.Shared.Items[data.item]["label"]
    local header = 'Proses ' .. itemLabel
    local descriptionText = 'Anda memiliki: ' .. itemCount .. ' ' .. itemLabel

    local input = lib.inputDialog(header, {
        {
            type = 'input',
            label = 'Jumlah Proses',
            placeholder = 'Maksimal: ' .. itemCount,
            required = true,
            type = 'number',
            description = descriptionText
        },
    })

    if input == nil or input[1] == nil or input[1] == '' then
        QBCore.Functions.Notify('Input dibatalkan atau jumlah belum diberikan.', 'error', 3000)
        return
    end

    local proseskerjaAmount = tonumber(input[1])

    if proseskerjaAmount and proseskerjaAmount > 0 then
        if itemCount < proseskerjaAmount then
            QBCore.Functions.Notify('Anda tidak memiliki cukup ' .. itemLabel .. ' untuk diproses.', 'error', 4500)
            return
        end

        local duration = proseskerjaAmount * 2000
        isProgressBarActive = true
        
        local animData = currentLocationData.animation or {
            animDict = "amb@world_human_clipboard@male@base",
            anim = "base",
            flags = 49,
        }

        exports['progressbar']:Progress({
            name = "proses_barang",
            duration = duration,
            label = "Sedang Bekerja...",
            useWhileDead = false,
            canCancel = true,
            controlDisables = {
                disableMovement = true,
                disableCarMovement = false,
                disableMouse = false,
                disableCombat = true,
            },
            animation = animData,
        }, function(cancelled)
            isProgressBarActive = false
            if not cancelled then
                -- DIUBAH: Mengirim data.reward (tabel) bukan lagi data.rewardAmount (angka)
                TriggerServerEvent('vvnyx-proseskerja:proseskerjaitem', data.item, proseskerjaAmount, data.rewardItem, data.reward)
            else
                QBCore.Functions.Notify('Proses dibatalkan.', 'error', 4500)
            end
        end)
    else
        QBCore.Functions.Notify('Jumlah tidak valid. Masukkan angka positif.', 'error', 4500)
    end
end)