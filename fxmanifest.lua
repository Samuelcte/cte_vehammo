fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'CTE Scripts: https://discord.gg/KcCqS297br | Samuel_cte'
version '2.0'
description 'An script that allows you to set ammolimits for vehicleweapons'

shared_scripts {
    '@ox_lib/init.lua'
}

client_scripts {
    'config.lua',
    'client.lua'
}

server_scripts {
    'config.lua',
    'server.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/script.js',
    'html/style.css',
    'html/img/rocket.png',
    'html/img/ammo.png',
    'html/img/barragerocket.png',
    'html/img/bullet.png'
}