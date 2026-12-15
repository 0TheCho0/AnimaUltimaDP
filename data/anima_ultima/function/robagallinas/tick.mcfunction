# ============================================================
# Robagallinas Tick Handler (runs every game tick)
# ============================================================

# 1. Comprobar nuevos mobs hostiles si El Diablo tiene >= 13 almas (1/20 de probabilidad)
execute if score #total_deaths au_data matches 13.. as @e[type=#anima_ultima:hostile_mobs,tag=!au_rg_checked,tag=!au_cuco,tag=!au_ciguapa,tag=!au_robagallinas] at @s run function anima_ultima:robagallinas/check_spawn

# 2. Mantener Velocidad 3 y Resistencia 3 en los pollos de Robagallinas
execute as @e[type=minecraft:chicken,tag=au_rg_chicken] run effect give @s speed 5 2 true
execute as @e[type=minecraft:chicken,tag=au_rg_chicken] run effect give @s resistance 5 2 true

# 3. Mantener efectos de cada variante de Robagallinas
execute as @e[tag=au_rg_tactico] run effect give @s resistance 5 2 true

execute as @e[tag=au_rg_normal] run effect give @s resistance 5 2 true
execute as @e[tag=au_rg_normal] run effect give @s strength 5 2 true

execute as @e[tag=au_rg_pesado] run effect give @s resistance 5 2 true
execute as @e[tag=au_rg_pesado] run effect give @s strength 5 0 true

execute as @e[tag=au_rg_asalto] run effect give @s resistance 5 2 true

execute as @e[tag=au_rg_festivo] run effect give @s resistance 5 2 true
