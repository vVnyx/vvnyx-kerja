print("^2vVnyx^7-^2Kerja v^41^7.^40^7.^40 ^7- ^2vVnyx-kerja Script by ^1vVnyx^7")

-- Pastikan baris di bawah ini ada di paling atas
Config = Config or {}

Config.ProsesKerjaLocations = {
    --Penambang
    {
        name = 'Penambang1',
        coords = vector3(2654.5869, 2812.2007, 34.1478),
        length = 2.0,
        width = 2.0,
        height = 2.0,
        debugPoly = false,
        items = {
            ['batu'] = {
                rewardItem = 'batu_cuci',
                reward = {min = 1, max = 1}
            },
        },
        animation = {
            animDict = "anim@amb@clubhouse@bar@drink@idle_a",
            anim = "idle_a_bartender",
            flags = 49,
        },
        
        blip = {
            sprite = 632, 
            color = 5,   
            scale = 0.5,
            label = 'Proses Batu'
        }
    },

    --Penebang
    {
        name = 'penebang2',
        coords = vector3(-494.6132, 5295.5122, 80.6100),
        length = 3.0,
        width = 3.0,
        height = 2.0,
        debugPoly = false,
        items = {
            ['pohon'] = {
                rewardItem = 'kayu_potong',
                reward = {min = 1, max = 1}
            },
        },
        animation = {
            animDict = "mini@repair",
            anim = "fixing_a_ped",
            flags = 49,
        },
        
        blip = {
            sprite = 285, 
            color = 10,   
            scale = 0.5,
            label = 'Proses Kayu'
        }
    },
     {
        name = 'penebang2',
        coords = vector3(-590.9430, 5342.1191, 70.2354),
        length = 3.0,
        width = 3.0,
        height = 2.0,
        debugPoly = false,
        items = {
            ['kayu_potong'] = {
                rewardItem = 'kayu_kemas',
                reward = {min = 1, max = 1}
            },
        },
        animation = {
            animDict = "mini@repair",
            anim = "fixing_a_ped",
            flags = 49,
        },
        
        blip = {
            sprite = 285, 
            color = 10,  
            scale = 0.5,
            label = 'Proses Paket Kayu'
        }
    },

    --minyak
    {
        name = 'minyak1',
        coords = vector3(2666.1340, 1444.7102, 20.8223),
        length = 2.5,
        width = 2.5,
        height = 2.0,
        debugPoly = false,
        items = {
            ['minyak'] = {
                rewardItem = 'minyak_proses',
                reward = {min = 1, max = 1}
            },
        },
        animation = {
            animDict = "amb@world_human_gardener_plant@male@base",
            anim = "base",
            flags = 49,
        },
        blip = {
            sprite = 851, 
            color = 1,  
            scale = 0.5,
            label = 'Proses Minyak'
        }
    },
    {
        name = 'minyak2',
        coords = vector3(2792.2998, 1712.5554, 24.6033),
        length = 2.5,
        width = 2.5,
        height = 2.0,
        debugPoly = false,
        items = {
            ['minyak_proses'] = {
                rewardItem = 'minyak_olah',
                reward = {min = 1, max = 1}
            },
        },
        animation = {
            animDict = "amb@world_human_gardener_plant@male@base",
            anim = "base",
            flags = 49,
        },
        blip = {
            sprite = 851, 
            color = 1,  
            scale = 0.5,
            label = 'Proses Kemas Minyak'
        }
    },

    --PENJAHIT
    {
        name = 'penjahit1',
        coords = vector3(712.1381, -974.1180, 30.3953),
        length = 2.5,
        width = 2.5,
        height = 2.0,
        debugPoly = false,
        items = {
            ['wool'] = {
                rewardItem = 'kain',
                reward = {min = 1, max = 1}
            },
        },
        animation = {
            animDict = "amb@world_human_gardener_plant@male@base",
            anim = "base",
            flags = 49,
        },
        blip = {
            sprite = 175, 
            color = 48,  
            scale = 0.5,
            label = 'Proses Kain'
        }
    },
    {
        name = 'penjahit2',
        coords = vector3(716.5110, -960.0048, 30.3954),
        length = 2.5,
        width = 2.5,
        height = 2.0,
        debugPoly = false,
        items = {
            ['kain'] = {
                rewardItem = 'baju_jadi',
                reward = {min = 1, max = 1}
            },
        },
        animation = {
            animDict = "amb@world_human_gardener_plant@male@base",
            anim = "base",
            flags = 49,
        },
        blip = {
            sprite = 175, 
            color = 48,  
            scale = 0.5,
            label = 'Proses Baju'
        }
    }
}

Config.proseskerjaitems = {}