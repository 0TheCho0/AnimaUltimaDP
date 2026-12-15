# ============================================================
# Check conditions for Paso Sombrío (Shadow Step)
# ============================================================

# Incrementar temporizador de cooldown de Paso Sombrío
scoreboard players add @s au_data 1

# Esperar al menos 40 ticks (2 segundos) entre teletransportaciones
execute if score @s au_data matches ..39 run return 0

# Comprobar si hay un jugador en supervivencia dentro de 48 bloques
execute unless entity @p[gamemode=!creative,gamemode=!spectator,distance=..48] run return 0

scoreboard players set #do_tp au_data 0

# Condición 1: Si el jugador se aleja más de 10 bloques
execute if entity @p[gamemode=!creative,gamemode=!spectator,distance=10.1..48] run scoreboard players set #do_tp au_data 1

# Condición 2: Si el jugador está a una altura inalcanzable (diferencia de Y >= 3 o <= -4)
execute store result score #cuco_y au_data run data get entity @s Pos[1]
execute store result score #player_y au_data run data get entity @p[gamemode=!creative,gamemode=!spectator] Pos[1]
scoreboard players operation #diff_y au_data = #player_y au_data
scoreboard players operation #diff_y au_data -= #cuco_y au_data
execute if score #diff_y au_data matches 3.. run scoreboard players set #do_tp au_data 1
execute if score #diff_y au_data matches ..-4 run scoreboard players set #do_tp au_data 1

# Si se cumple alguna condición, ejecutar Paso Sombrío
execute if score #do_tp au_data matches 1 run function anima_ultima:cuco/shadow_step

