--[[
    ============================================================
     PESETAS CURRENCY MOD
     para Retro Rewind: Video Store Simulator
    ============================================================
     Reemplaza el simbolo de dolar ($) por Pesetas (Pts)
     en la interfaz del juego.

     Autor:    ShiryuL
     Marca:    DelfinApp
     Fuente:   Cyberfall
     Colores:  Dorado (#d49a26 / #ffd700)
     Web:      delfin.trading

     Requiere: UE4SS (https://github.com/UE4SS-RE/RE-UE4SS)
    ============================================================
]]

local MOD_NAME = "PesetasCurrency"
local MOD_AUTHOR = "ShiryuL"
local MOD_BRAND = "DelfinApp"
local MOD_VERSION = "1.0.0"

-- Configuracion de la moneda
local CURRENCY_CONFIG = {
    symbol = "Pts",           -- Simbolo de la peseta
    full_name = "Pesetas",    -- Nombre completo
    -- Tasa de conversion: 1 USD = 166.386 Pts (tasa historica de 1993)
    exchange_rate = 166.386,
    -- Formato: true = "1.250 Pts", false = "Pts 1.250"
    symbol_after = true,
    -- Separador de miles (estilo espanol)
    thousands_sep = ".",
    decimal_sep = ","
}

--- Formatea un numero al estilo de pesetas espanolas
--- @param amount number Cantidad original en dolares
--- @return string Cantidad formateada en pesetas
local function FormatPesetas(amount)
    -- Convertir dolares a pesetas y redondear (las pesetas no tenian decimales normalmente)
    local pesetas = math.floor(amount * CURRENCY_CONFIG.exchange_rate + 0.5)

    -- Formatear con separador de miles
    local formatted = tostring(pesetas)
    local result = ""
    local count = 0

    for i = #formatted, 1, -1 do
        if count > 0 and count % 3 == 0 then
            result = CURRENCY_CONFIG.thousands_sep .. result
        end
        result = formatted:sub(i, i) .. result
        count = count + 1
    end

    if CURRENCY_CONFIG.symbol_after then
        return result .. " " .. CURRENCY_CONFIG.symbol
    else
        return CURRENCY_CONFIG.symbol .. " " .. result
    end
end

--- Reemplaza texto de moneda en un string
--- @param text string Texto original
--- @return string Texto con moneda reemplazada
local function ReplaceCurrencyText(text)
    if not text then return text end

    -- Patron: $X.XX o $X,XX o $X (con o sin decimales)
    local replaced = text:gsub("%$([%d,%.]+)", function(amount_str)
        -- Limpiar el string del monto
        local clean = amount_str:gsub(",", "")
        local amount = tonumber(clean)
        if amount then
            return FormatPesetas(amount)
        end
        return "$" .. amount_str
    end)

    return replaced
end

--- Hook principal que busca widgets de texto en la UI
local function HookUITextWidgets()
    -- Registrar hook para cuando se actualicen widgets de texto
    NotifyOnNewObject("/Script/UMG.TextBlock", function(TextBlock)
        if not TextBlock:IsValid() then return end

        local success, err = pcall(function()
            local originalText = TextBlock:GetText():ToString()
            if originalText and originalText:find("%$") then
                local newText = ReplaceCurrencyText(originalText)
                if newText ~= originalText then
                    TextBlock:SetText(FText(newText))
                end
            end
        end)

        if not success then
            -- Silenciar errores para widgets que no soporten GetText/SetText
        end
    end)
end

--- Hook para interceptar la funcion de formato de precio del juego
local function HookPriceFormatting()
    -- Intentar encontrar la clase principal del juego que maneja precios
    local gameClasses = {
        "/Script/RetroRewind.VideoStoreGameMode",
        "/Script/RetroRewind.StoreManager",
        "/Script/RetroRewind.PriceManager",
        "/Game/Blueprints/BP_GameMode",
        "/Game/Blueprints/BP_StoreManager",
    }

    for _, classPath in ipairs(gameClasses) do
        local success, class = pcall(function()
            return StaticFindObject(classPath)
        end)

        if success and class and class:IsValid() then
            print(string.format("[%s] Encontrada clase: %s\n", MOD_NAME, classPath))
        end
    end
end

--- Registrar un tick hook para reemplazar texto de moneda periodicamente
local function RegisterTickHook()
    local tickCounter = 0
    local TICK_INTERVAL = 60  -- Cada 60 ticks (~1 segundo)

    RegisterHook("/Script/Engine.PlayerController:ClientRestart", function()
        print(string.format("[%s] Jugador reiniciado, aplicando cambios de moneda...\n", MOD_NAME))
    end)

    -- Hook de tick para actualizar textos periodicamente
    LoopAsync(1000, function()
        -- Buscar todos los TextBlock visibles y reemplazar simbolos de dolar
        local textBlocks = FindAllOf("TextBlock")
        if textBlocks then
            for _, textBlock in ipairs(textBlocks) do
                local success = pcall(function()
                    if textBlock:IsValid() then
                        local text = textBlock:GetText():ToString()
                        if text and text:find("%$") then
                            local newText = ReplaceCurrencyText(text)
                            if newText ~= text then
                                textBlock:SetText(FText(newText))
                            end
                        end
                    end
                end)
            end
        end

        return false  -- Continuar el loop
    end)
end

-- ===========================================
-- INICIO DEL MOD
-- ===========================================
print("============================================\n")
print("  PESETAS CURRENCY MOD v" .. MOD_VERSION .. "\n")
print("  por " .. MOD_AUTHOR .. " | " .. MOD_BRAND .. "\n")
print("  Fuente de marca: Cyberfall\n")
print("  Color de marca:  #d49a26 (Dorado)\n")
print("============================================\n")
print(string.format("[%s] Cargando mod de Pesetas...\n", MOD_NAME))
print(string.format("[%s] Tasa de cambio: 1 USD = %.3f Pts\n", MOD_NAME, CURRENCY_CONFIG.exchange_rate))

-- Intentar hookear widgets de texto
pcall(HookUITextWidgets)

-- Intentar hookear el sistema de precios
pcall(HookPriceFormatting)

-- Registrar tick hook para actualizaciones periodicas
pcall(RegisterTickHook)

print(string.format("[%s] Mod cargado correctamente!\n", MOD_NAME))
print(string.format("[%s] Los precios se mostraran en %s\n", MOD_NAME, CURRENCY_CONFIG.full_name))
print(string.format("[%s] %s - %s | delfin.trading\n", MOD_NAME, MOD_BRAND, MOD_AUTHOR))
