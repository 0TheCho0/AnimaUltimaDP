# ============================================================
# Check conditions for Paso Sombrío (Shadow Step)
# ============================================================

# Incrementar cooldown entre teletransportaciones
scoreboard players add @s au_data 1

# Asegurar rango aleatorio (10..20) si no estaba inicializado
execute unless score @s au_cuco_range matches 10..20 store result score @s au_cuco_range run random value 10..20

# Esperar al menos 200 ticks (10 segundos) entre teletransportaciones
execute if score @s au_data matches ..199 run return 0

# Comprobar si hay un jugador en supervivencia dentro de 48 bloques
execute unless entity @p[gamemode=!creative,gamemode=!spectator,distance=..48] run return 0

scoreboard players set #do_tp au_data 0

# Condición 1: Si el jugador sale del rango aleatorio (10..20 bloques)
execute store result score #cx au_data run data get entity @s Pos[0]
execute store result score #cy au_data run data get entity @s Pos[1]
execute store result score #cz au_data run data get entity @s Pos[2]
execute store result score #px au_data run data get entity @p[gamemode=!creative,gamemode=!spectator] Pos[0]
execute store result score #py au_data run data get entity @p[gamemode=!creative,gamemode=!spectator] Pos[1]
execute store result score #pz au_data run data get entity @p[gamemode=!creative,gamemode=!spectator] Pos[2]

scoreboard players operation #px au_data -= #cx au_data
scoreboard players operation #py au_data -= #cy au_data
scoreboard players operation #pz au_data -= #cz au_data

scoreboard players operation #diff_y au_data = #py au_data

scoreboard players operation #px au_data *= #px au_data
scoreboard players operation #py au_data *= #py au_data
scoreboard players operation #pz au_data *= #pz au_data
scoreboard players operation #dist_sq au_data = #px au_data
scoreboard players operation #dist_sq au_data += #py au_data
scoreboard players operation #dist_sq au_data += #pz au_data

scoreboard players operation #range_sq au_data = @s au_cuco_range
scoreboard players operation #range_sq au_data *= #range_sq au_data
execute if score #dist_sq au_data > #range_sq au_data run scoreboard players set #do_tp au_data 1

# Condición 2: Si el jugador está a una altura inalcanzable (diferencia de Y >= 3 o <= -4)
execute if score #diff_y au_data matches 3.. run scoreboard players set #do_tp au_data 1
execute if score #diff_y au_data matches ..-4 run scoreboard players set #do_tp au_data 1

# Si se cumple alguna condición, ejecutar Paso Sombrío
execute if score #do_tp au_data matches 1 run function anima_ultima:cuco/shadow_step

