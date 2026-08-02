fx_version 'cerulean'
game 'gta5'

description 'Pirated - Custom Framework for Pirate Server'

server_scripts {
    'server/database.lua',
    'server/player.lua',
    'server/main.lua',
    'server/items.lua'
}

client_scripts {
    'client/hud.lua',
    'client/inventory.lua',
    'client/items.lua'
}

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/script.js'
}

export 'ShowNotification'
server_export 'GetPlayerFromId'
