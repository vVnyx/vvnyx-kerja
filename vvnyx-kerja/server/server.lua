local QBCore = exports['qb-core']:GetCoreObject()

-- DIUBAH: Argumen terakhir sekarang 'rewardData' (tabel) bukan 'rewardAmountPerItem' (angka)
RegisterNetEvent('vvnyx-proseskerja:proseskerjaitem', function(item, itemAmount, rewardItemName, rewardData)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)

    if not Player then
        TriggerClientEvent('QBCore:Notify', src, 'Kesalahan: Objek pemain tidak ditemukan.', 'error', 4500)
        return
    end

    if not item or not itemAmount or itemAmount <= 0 then
        TriggerClientEvent('QBCore:Notify', src, 'Kesalahan: Data penjualan tidak valid.', 'error', 4500)
        return
    end

    -- DIUBAH: Validasi untuk data reward yang baru
    if not rewardData or not rewardData.min or not rewardData.max or rewardData.min > rewardData.max then
        TriggerClientEvent('QBCore:Notify', src, 'Kesalahan: Konfigurasi imbalan item tidak valid di config.', 'error', 4500)
        return
    end

    -- DIUBAH: Menghasilkan angka acak dan menghitung total reward
    local randomAmountPerItem = math.random(rewardData.min, rewardData.max)
    local totalRewardAmount = itemAmount * randomAmountPerItem

    local hasItems = exports.ox_inventory:Search(src, 'count', item) >= itemAmount
    if not hasItems then
        TriggerClientEvent('QBCore:Notify', src, 'Gagal memproses. Anda tidak memiliki cukup item.', 'error', 5000)
        return
    end

    -- local canCarry = exports.ox_inventory:CanCarryItem(src, rewardItemName, totalRewardAmount)
    -- if not canCarry then
    --     TriggerClientEvent('QBCore:Notify', src, 'Inventaris Anda penuh, tidak dapat menerima item hasil proses.', 'error', 5000)
    --     return
    -- end
    
    if exports.ox_inventory:RemoveItem(src, item, itemAmount) then
        exports.ox_inventory:AddItem(src, rewardItemName, totalRewardAmount)
        TriggerClientEvent('QBCore:Notify', src, 'Pekerjaan Anda selesai! Anda mendapatkan ' .. totalRewardAmount .. ' ' .. QBCore.Shared.Items[rewardItemName].label, 'success', 5500)
    else
        TriggerClientEvent('QBCore:Notify', src, 'Terjadi kesalahan saat memproses item.', 'error', 5000)
    end
end)

RegisterNetEvent('vvnyx-proseskerja:cancelproseskerja', function()
    local src = source
end)