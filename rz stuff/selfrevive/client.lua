local isDead = false

-- Detect death
CreateThread(function()
    while true do
        Wait(500)
        local ped = PlayerPedId()

        if IsEntityDead(ped) and not isDead then
            isDead = true
        end
    end
end)

-- Revive on R
CreateThread(function()
    while true do
        Wait(0)

        if isDead then
            DrawText2D(0.5, 0.8, "Press ~r~R~w~ to revive")

            if IsControlJustPressed(0, 45) then -- R key
                RevivePlayer()
            end
        end
    end
end)

function RevivePlayer()
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)

    NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, GetEntityHeading(ped), true, false)
    SetEntityHealth(ped, 200)
    ClearPedTasksImmediately(ped)
    ClearPedBloodDamage(ped)

    isDead = false
end

function DrawText2D(x, y, text)
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextCentre(true)
    SetTextOutline()
    BeginTextCommandDisplayText("STRING")
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(x, y)
end
