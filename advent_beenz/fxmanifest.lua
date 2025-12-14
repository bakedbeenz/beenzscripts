-- fxmanifest.lua
fx_version 'cerulean'
game 'gta5'

author 'BakedBeenz'
description 'QBCore Advent Calendar System'
version '1.0.0'

shared_script 'config.lua'
server_script 'server/main.lua'
client_script 'client/main.lua'

ui_page 'html/ui.html'

files {
    'html/ui.html',
    'html/style.css',
    'html/script.js',
    'html/images/*.png'
}

lua54 'yes'
