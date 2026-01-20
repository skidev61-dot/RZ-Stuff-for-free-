-- /h command for heal
RegisterCommand('h', function(source, args, rawCommand)
    TriggerClientEvent('redzone:heal', source)
end, false)

-- /a command for armour
RegisterCommand('a', function(source, args, rawCommand)
    TriggerClientEvent('redzone:armour', source)
end, false)
