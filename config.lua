Config = {}
-- value is the Ammoammount
-- weaponSlots: 0 = Machinegun, 1 = Rockets, 4 = Barragerockets -- For other weapons you have to figure it out yourself
-- Using same Id's could lead to issues!
Config.vehicles = {
    buzzard = { weapons = {{imgSrc = 'img/rocket.png', id = 'rockets', weaponSlot = 1, value = 10}, {imgSrc = 'img/ammo.png', id = 'buzzard-gun', weaponSlot = 0, value = 300}}},
    rhino = { weapons = {{imgSrc = 'img/rocket.png', id = 'tank-gun', weaponSlot = 0, value = 10}}},
    chernobog = { weapons = {{imgSrc = 'img/barragerocket.png', id = 'gun', weaponSlot = 4, value = 20}}},
    hunter = { weapons = {{imgSrc = 'img/barragerocket.png', id = 'rockets', weaponSlot = 4, value = 20}, {imgSrc = 'img/rocket.png', id = 'rockets', weaponSlot = 1, value = 20}}},
}

Config.updateMsec = 100 -- Time between Weaponammo updates | If you reduce this value your Weaponammo will update more often (every 100msec), but it will lower the perfromance.
Config.toggleHudKey = 'x'

-- Restockpoint
Config.restockKey = 38 -- See Controls: https://docs.fivem.net/docs/game-references/controls/
Config.infobar = 'Press [E] to restock Vehicleammo...' -- See Controls: https://docs.fivem.net/docs/game-references/controls/
Config.restockTime = 4000 -- Time to restock your ammo
Config.minDistance = 10.0 -- How far away from the coords you can restock your ammo
Config.restockPoints = {
    vector3(-2127.1506, 3209.5510, 32.8100),
    vector3(-1859.7731, 2796.6023, 32.7037)
}
