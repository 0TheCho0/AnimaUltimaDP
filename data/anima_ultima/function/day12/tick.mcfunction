# ============================================================
# Day 12 Tick Handler (runs every game tick)
# ============================================================

# 1. Anunciar el Día 12 una sola vez cuando #day >= 12
execute if score #day au_data matches 12.. if score #day12_announced au_data matches 0 run function anima_ultima:day12/announce

# 2. Araña Madre: convertir algunas arañas nuevas (20% prob.) e inicializar tamaño
execute if score #day au_data matches 12.. as @e[type=minecraft:spider,tag=!au_day12_spider,tag=!au_arana_madre,tag=!au_arana_bebe,tag=!au_robagallinas] at @s run function anima_ultima:day12/check_spider
execute if score #day au_data matches 12.. as @e[type=minecraft:spider,tag=au_arana_madre,tag=!au_madre_init] run function anima_ultima:day12/init_arana_madre
execute if score #day au_data matches 12.. as @e[type=minecraft:spider,tag=au_arana_bebe,tag=!au_bebe_init] run function anima_ultima:day12/init_arana_bebe

# 3. Detectar muerte de Araña Madre via su marker pasajero para soltar 2-3 arañas bebé
execute if score #day au_data matches 12.. as @e[type=minecraft:marker,tag=au_madre_marker] at @s run function anima_ultima:day12/check_madre_marker

# 4. Pillagers, Evokers y Vindicators: equipar Tótem de la Inmortalidad en la mano secundaria (excluye Robagallinas Festivo para conservar sus cohetes)
execute if score #day au_data matches 12.. as @e[type=minecraft:pillager,tag=!au_day12_pillager,tag=!au_rg_festivo] run function anima_ultima:day12/equip_pillager
execute if score #day au_data matches 12.. as @e[type=minecraft:evoker,tag=!au_day12_pillager] run function anima_ultima:day12/equip_pillager
execute if score #day au_data matches 12.. as @e[type=minecraft:vindicator,tag=!au_day12_pillager] run function anima_ultima:day12/equip_pillager

# 5. Equipos: sincronizar IDs y bloquear recogida de ítems tirados por otros equipos
execute if score #day au_data matches 12.. run function anima_ultima:day12/teams_tick
