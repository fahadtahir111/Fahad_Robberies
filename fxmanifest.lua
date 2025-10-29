fx_version 'cerulean'
use_experimental_fxv2_oal 'yes'
lua54 'yes'
game 'gta5'


author 'fahad'
decription 'Fahad Advanced Robberies'

client_scripts {
	'@es_extended/imports.lua',
    '@ox_lib/init.lua',
	'locales/en.lua',
	'config.lua',
	'client/client.lua'
}

server_scripts {
	'@mysql-async/lib/MySQL.lua',
	'locales/en.lua',
	'config.lua',
	'server/server.lua'
 }