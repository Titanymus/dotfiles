-- Cargar la configuración base (común para ambas máquinas)
require("base")
require("plugins_comunes")

-- Detectar el hostname del sistema operativo
local handle = io.popen("hostname")
local hostname = handle:read("*a"):gsub("+", "")
handle:close()

-- Lógica condicional (Inyección de dependencias por hardware)
if hostname == "ernesto-ROG-Zephyrus-G14-GA402RJ-GA402RJ" then
    print("Cargando perfil de Alto Rendimiento (Zephyrus)...")
    require("host.rog")  -- Carga el archivo lua/host/rog.lua
elseif hostname == "imac-2011" then
    print("Cargando perfil de Bajo Consumo (iMac)...")
    require("host.imac")
else
    print("Host desconocido: Configuración base cargada.")
end
