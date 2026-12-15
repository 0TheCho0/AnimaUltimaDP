# ============================================================
# Day 11 Light-Level <= 7 Hostile Mob Spawner
# Spawns hostile mobs in dim areas (light <= 7) at night, during storms, or underground
# ============================================================
scoreboard players set #day11_spawn_timer au_data 0

execute in minecraft:overworld store result score #daytime au_data run time query minecraft:day
execute if score #daytime au_data matches 13000..23000 as @r[gamemode=!creative,gamemode=!spectator] at @s unless entity @e[type=#anima_ultima:hostile_mobs,distance=..16] run return run function anima_ultima:day11/try_light_spawn
execute if score #storm_active au_data matches 1.. as @r[gamemode=!creative,gamemode=!spectator] at @s unless entity @e[type=#anima_ultima:hostile_mobs,distance=..16] run return run function anima_ultima:day11/try_light_spawn
execute as @r[gamemode=!creative,gamemode=!spectator,y=-64,dy=118] at @s unless entity @e[type=#anima_ultima:hostile_mobs,distance=..16] run function anima_ultima:day11/try_light_spawn
