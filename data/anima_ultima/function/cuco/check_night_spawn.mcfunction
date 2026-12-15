# ============================================================
# Check conditions for El Cuco Night Insomnia Spawning
# Runs periodically (every 5 seconds / 100 ticks) from cuco/tick
# ============================================================

# 1. Resetear el temporizador de chequeo
scoreboard players set #cuco_night_timer au_data 0

# 2. Comprobar que El Diablo haya alcanzado al menos 7 almas
execute unless score #total_deaths au_data matches 7.. run return 0

# 3. Comprobar que sea de noche en el Overworld (13000 a 23000 ticks del timeline 'day')
execute in minecraft:overworld store result score #daytime au_data run time query minecraft:day
execute unless score #daytime au_data matches 13000..23000 run return 0

# 4. Para cada jugador en modo supervivencia/aventura en el Overworld:
# - Que lleve al menos 1 día sin dormir (au_time_rest >= 24000)
# - Que su cooldown de 3 minutos no esté activo (au_cuco_spawn_cd <= 0)
# - Que no haya ya un Cuco vivo cerca (distancia 64 bloques)
execute as @a[gamemode=!creative,gamemode=!spectator,scores={au_time_rest=24000..}] at @s if predicate anima_ultima:is_overworld unless score @s au_cuco_spawn_cd matches 1.. unless entity @e[type=wither_skeleton,tag=au_cuco,distance=..64] run function anima_ultima:cuco/try_night_spawn
