-- Config table
Config = {}

-- General Settings
Config.PoliceJobs = {'police', 'sheriff'} -- Jobs that count as police
Config.EnableBlip = true -- Enable map blips
Config.Debug = false -- Debug prints (set to true for troubleshooting)

-- Robbery Locations
Config.Banks = {
   ['humane_labs'] = {
    label = "Humane Labs",
    coords = vector3(3536.17, 3660.11, 28.12),
    radius = 1.5,
    minPolice = 3, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 600000, -- Timer duration in milliseconds (600 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 429, color = 1, scale = 0.8},
    requiredItem = {name = 'pendrive', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 1200000, max = 1300000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['kfc_lab'] = {
    label = "KFC LAB",
    coords = vector3(-78.0, 6223.95, 31.09),
    radius = 1.5,
    minPolice = 3, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 600000, -- Timer duration in milliseconds (600 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 429, color = 1, scale = 0.8},
    requiredItem = {name = 'pendrive', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 1200000, max = 1300000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['main_bank'] = {
    label = "MainBank",
    coords = vector3(253.83, 225.27, 101.88),
    radius = 1.5,
    minPolice = 3, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 400000, -- Timer duration in milliseconds (400 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 255, color = 1, scale = 0.8},
    requiredItem = {name = 'pendrive', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 800000, max = 900000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['aircraft'] = {
    label = "Air Craft",
    coords = vector3(3082.93, -4688.29, 27.25),
    radius = 1.5,
    minPolice = 3, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 600000, -- Timer duration in milliseconds (600 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 429, color = 1, scale = 0.8},
    requiredItem = {name = 'pendrive', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 1200000, max = 1300000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['hospital_lab'] = {
    label = "HOSPITAL LAB",
    coords = vector3(241.72, -1373.29, 39.53),
    radius = 1.5,
    minPolice = 3, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 600000, -- Timer duration in milliseconds (600 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 429, color = 1, scale = 0.8},
    requiredItem = {name = 'pendrive', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 1200000, max = 1300000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['military_lab'] = {
    label = "Military LAB",
    coords = vector3(-2353.59, 3257.54, 92.90),
    radius = 1.5,
    minPolice = 3, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 600000, -- Timer duration in milliseconds (600 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 429, color = 1, scale = 0.8},
    requiredItem = {name = 'pendrive', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 1200000, max = 1300000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['jewellery'] = {
    label = "jewellery",
    coords = vector3(-630.94, -229.23, 38.06),
    radius = 1.5,
    minPolice = 2, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 200000, -- Timer duration in milliseconds (200 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 617, color = 1, scale = 0.8},
    requiredItem = {name = 'safecracker', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 70000, max = 120000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['shop_robbery'] = {
    label = "Shop Robbery",
    coords = vector3(-708.23, -904.11, 19.22),
    radius = 1.5,
    minPolice = 2, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 150000, -- Timer duration in milliseconds (150 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 255, color = 5, scale = 0.8},
    requiredItem = {name = 'safecracker', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 35000, max = 50000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['shop_robbery_2'] = {
    label = "Shop Robbery 2",
    coords = vector3(1161.18, -313.88, 69.21),
    radius = 1.5,
    minPolice = 2, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 150000, -- Timer duration in milliseconds (150 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 255, color = 5, scale = 0.8},
    requiredItem = {name = 'safecracker', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 35000, max = 50000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
},

['shop_robbery_3'] = {
    label = "Shop Robbery 3",
    coords = vector3(1987.72, 3048.53, 47.22),
    radius = 1.5,
    minPolice = 2, -- Minimum police required for this location
    showTimer = true, -- Show on-screen timer for this robbery
    timerDuration = 150000, -- Timer duration in milliseconds (150 seconds)
    cooldown = 30, -- Cooldown in minutes (30 minutes)
    blip = {sprite = 255, color = 5, scale = 0.8},
    requiredItem = {name = 'safecracker', amount = 1},
    reward = {
        items = {
            { name = 'black_money', min = 35000, max = 50000, chance = 0.9 }
        }
    },
    animations = {
        start = {dict = 'anim@heists@ornate_bank@thermal_charge', anim = 'thermal_charge', duration = 3500},
        process = {dict = 'anim@heists@ornate_bank@hack', anim = 'hack_loop', flag = 1}
    },
    progress = {
        label = "Hacking security system...",
        duration = 30000, -- Progress bar duration (30 seconds)
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true
        }
    }
}
}

-- Notification Settings
Config.Notify = {
    success = "Robbery successful! You got %d black money",
    fail = "Robbery failed!",
    cancel = "Robbery cancelled!",
    no_cops = "Not enough police (%d required)",
    no_item = "You need a %s to do this",
    cooldown = "This location was recently robbed. Wait %d minutes",
    started = "Robbery in progress at %s",
    alarm = "Alarm triggered at %s!"
}

-- Police Alert Settings
Config.PoliceAlert = {
    cooldown = 30000,
    blip = {
        sprite = 161,
        scale = 2.0,
        color = 1,
        alpha = 250,
        flash = true
    }
}