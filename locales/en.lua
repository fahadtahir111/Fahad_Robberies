Locales = {
    ['en'] = {
        ['robbery_in_progress'] = "Robbery in progress at %s",
        ['robbery_complete'] = "Robbery complete at %s. Reward: $%d",
        ['not_enough_police'] = "Not enough police online (%d required)",
        ['missing_item'] = "You need a %s to do this",
        ['cooldown_active'] = "This location was recently robbed. Wait %d minutes"
    },
    -- Add other languages as needed
}

function _U(key, ...)
    local lang = GetConvar('esx:locale', 'en')
    if Locales[lang] and Locales[lang][key] then
        return string.format(Locales[lang][key], ...)
    end
    return string.format(Locales['en'][key], ...)
end