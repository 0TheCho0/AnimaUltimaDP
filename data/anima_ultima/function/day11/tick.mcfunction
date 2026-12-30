# ============================================================
# Day 11 Tick Handler (runs every game tick)
# ============================================================

# 1. Anunciar el Día 11 una sola vez cuando #day >= 11
execute if score #day au_data matches 11.. if score #day11_announced au_data matches 0 run function anima_ultima:day11/announce

# 2. Garantizar que todos los mobs hostiles (excepto vindicator, piglin_brute y El Cuco) tengan al menos Fuerza 1
execute if score #day au_data matches 11.. as @e[type=#anima_ultima:hostile_mobs,type=!minecraft:vindicator,type=!minecraft:piglin_brute,tag=!au_cuco] run effect give @s strength 5 0 true

# 3. Equipar herramientas/armaduras encantadas con mayor probabilidad en nuevos mobs hostiles
execute if score #day au_data matches 11.. as @e[type=#anima_ultima:hostile_mobs,tag=!au_day11_checked,tag=!au_cuco] run function anima_ultima:day11/roll_gear

# 4. Spawner en zonas iluminadas (nivel de luz >= 7) cada 5 segundos (100 ticks)
execute if score #day au_data matches 11.. run scoreboard players add #day11_spawn_timer au_data 1
execute if score #day au_data matches 11.. if score #day11_spawn_timer au_data matches 100.. run function anima_ultima:day11/light_spawn
