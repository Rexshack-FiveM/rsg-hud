fx_version 'cerulean'
game 'gta5'
name 'rsg-hud'
author 'RexShack'
version '1.0.1'
repository 'https://github.com/Rexshack-FiveM/rsg-hud'
description 'RSG HUD for FiveM for GTA V Enhanced'
shared_scripts { '@rsg-core/shared/locale.lua', 'shared/config.lua' }
client_script 'client/main.lua'
ui_page 'html/index.html'
files { 'html/*', 'locales/*.json' }
dependency 'rsg-core'
