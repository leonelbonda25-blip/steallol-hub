-- [[ POLACO 2.0 LOADER ]]
local L_Title = "Polaco Hub - Loading"
local L_Color = Color3.fromRGB(0, 150, 255)

-- Notificación de inicio
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "STEALLOL LOADER",
    Text = "Verificando credenciales...",
    Duration = 5,
    Icon = "rbxassetid://12345678" -- Puedes poner un ID de imagen aquí
})

-- Función de Carga
local function LoadHub()
    -- Aquí pones el link de donde está alojado tu script completo
    -- Recomiendo usar Raw de GitHub o Pastebin
    local scriptURL = "TU_LINK_AQUÍ_RAW" 
    
    local success, err = pcall(function()
        loadstring(game:HttpGet(scriptURL))()
    end)

    if success then
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "¡ÉXITO!",
            Text = "Hub cargado. Presiona [G] para abrir.",
            Duration = 5
        })
    else
        warn("Error al cargar el Hub: " .. tostring(err))
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "ERROR",
            Text = "No se pudo conectar con el servidor.",
            Duration = 5
        })
    end
end

-- Simulación de carga estética
task.wait(1.5)
LoadHub()
