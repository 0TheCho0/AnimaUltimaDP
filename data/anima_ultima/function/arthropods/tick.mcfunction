# ============================================================
# Arthropods Day 9 Tick Handler (runs every game tick)
# ============================================================

# 1. Anunciar el Día 9 una sola vez cuando #day >= 9
execute if score #day au_data matches 9.. if score #day9_announced au_data matches 0 run function anima_ultima:arthropods/announce_day9

# 2. Asignar efecto aleatorio a nuevos artrópodos cuando #day >= 9
execute if score #day au_data matches 9.. as @e[type=#anima_ultima:arthropods,tag=!au_arthropod] run function anima_ultima:arthropods/assign

# 3. Mantener efectos base en todos los artrópodos marcados (sin tormenta)
execute if score #day au_data matches 9.. if score #storm_active au_data matches 0 as @e[tag=au_arthropod] run effect give @s resistance 5 2 true
execute if score #day au_data matches 9.. if score #storm_active au_data matches 0 as @e[tag=au_arthropod,scores={au_arthropod_effect=1}] run effect give @s strength 5 3 true
execute if score #day au_data matches 9.. if score #storm_active au_data matches 0 as @e[tag=au_arthropod,scores={au_arthropod_effect=2}] run effect give @s speed 5 3 true
execute if score #day au_data matches 9.. if score #storm_active au_data matches 0 as @e[tag=au_arthropod,scores={au_arthropod_effect=3}] run effect give @s jump_boost 5 3 true
execute if score #day au_data matches 9.. as @e[tag=au_arthropod,scores={au_arthropod_effect=4}] run effect give @s invisibility 5 0 true
execute if score #day au_data matches 9.. if score #storm_active au_data matches 0 as @e[tag=au_arthropod,scores={au_arthropod_effect=5}] run effect give @s regeneration 5 3 true

# 4. Buffs de tormenta (+1 al amplificador cuando #storm_ticks >= 1)
execute if score #day au_data matches 9.. if score #storm_ticks au_data matches 1.. as @e[tag=au_arthropod] run effect give @s resistance 2 3 true
execute if score #day au_data matches 9.. if score #storm_ticks au_data matches 1.. as @e[tag=au_arthropod,scores={au_arthropod_effect=1}] run effect give @s strength 2 4 true
execute if score #day au_data matches 9.. if score #storm_ticks au_data matches 1.. as @e[tag=au_arthropod,scores={au_arthropod_effect=2}] run effect give @s speed 2 4 true
execute if score #day au_data matches 9.. if score #storm_ticks au_data matches 1.. as @e[tag=au_arthropod,scores={au_arthropod_effect=3}] run effect give @s jump_boost 2 4 true
execute if score #day au_data matches 9.. if score #storm_ticks au_data matches 1.. as @e[tag=au_arthropod,scores={au_arthropod_effect=5}] run effect give @s regeneration 2 4 true
