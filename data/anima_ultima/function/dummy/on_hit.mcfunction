# ============================================================
# Handle a hit on the Test Dummy: heal, accumulate, update display
# ============================================================
data modify entity @s Health set value 1024.0f
scoreboard players operation @s au_dummy_dmg += #hit_dmg au_data

execute if score @s au_dummy_active matches 0 run scoreboard players set @s au_dummy_ticks 0
scoreboard players set @s au_dummy_active 1
scoreboard players set @s au_dummy_no_hit 0

scoreboard players set #c100 au_data 100

# Formatear daño del golpe (#hit_dmg)
scoreboard players operation #dmg_whole au_data = #hit_dmg au_data
scoreboard players operation #dmg_whole au_data /= #c100 au_data
scoreboard players operation #dmg_dec au_data = #hit_dmg au_data
scoreboard players operation #dmg_dec au_data %= #c100 au_data

data modify storage anima_ultima:dummy dmg_pad set value ""
execute if score #dmg_dec au_data matches ..9 run data modify storage anima_ultima:dummy dmg_pad set value "0"
execute store result storage anima_ultima:dummy dmg_whole int 1 run scoreboard players get #dmg_whole au_data
execute store result storage anima_ultima:dummy dmg_dec int 1 run scoreboard players get #dmg_dec au_data

# Formatear daño total (@s au_dummy_dmg)
scoreboard players operation #tot_whole au_data = @s au_dummy_dmg
scoreboard players operation #tot_whole au_data /= #c100 au_data
scoreboard players operation #tot_dec au_data = @s au_dummy_dmg
scoreboard players operation #tot_dec au_data %= #c100 au_data

data modify storage anima_ultima:dummy tot_pad set value ""
execute if score #tot_dec au_data matches ..9 run data modify storage anima_ultima:dummy tot_pad set value "0"
execute store result storage anima_ultima:dummy tot_whole int 1 run scoreboard players get #tot_whole au_data
execute store result storage anima_ultima:dummy tot_dec int 1 run scoreboard players get #tot_dec au_data

# Actualizar text_display asociado
scoreboard players operation #target_dummy_id au_data = @s au_dummy_id
execute as @e[type=minecraft:text_display,tag=au_dummy_display,distance=..8] if score @s au_dummy_id = #target_dummy_id au_data run function anima_ultima:dummy/update_damage_display with storage anima_ultima:dummy