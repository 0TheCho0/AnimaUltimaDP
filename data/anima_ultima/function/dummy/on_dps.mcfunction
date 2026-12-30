# ============================================================
# Compute and display DPS after 5s (100 ticks) without taking damage
# ============================================================
scoreboard players set #c100 au_data 100
scoreboard players set #c20 au_data 20

# active_ticks = max(20, au_dummy_ticks - 100)
scoreboard players operation #active_ticks au_data = @s au_dummy_ticks
scoreboard players remove #active_ticks au_data 100
execute if score #active_ticks au_data matches ..19 run scoreboard players set #active_ticks au_data 20

# dps_x100 = (au_dummy_dmg * 20) / active_ticks
scoreboard players operation #dps_x100 au_data = @s au_dummy_dmg
scoreboard players operation #dps_x100 au_data *= #c20 au_data
scoreboard players operation #dps_x100 au_data /= #active_ticks au_data

scoreboard players operation #dps_whole au_data = #dps_x100 au_data
scoreboard players operation #dps_whole au_data /= #c100 au_data
scoreboard players operation #dps_dec au_data = #dps_x100 au_data
scoreboard players operation #dps_dec au_data %= #c100 au_data

data modify storage anima_ultima:dummy dps_pad set value ""
execute if score #dps_dec au_data matches ..9 run data modify storage anima_ultima:dummy dps_pad set value "0"
execute store result storage anima_ultima:dummy dps_whole int 1 run scoreboard players get #dps_whole au_data
execute store result storage anima_ultima:dummy dps_dec int 1 run scoreboard players get #dps_dec au_data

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
execute as @e[type=minecraft:text_display,tag=au_dummy_display,distance=..8] if score @s au_dummy_id = #target_dummy_id au_data run function anima_ultima:dummy/update_dps_display with storage anima_ultima:dummy

# Reiniciar estado de combate para la siguiente tanda
scoreboard players set @s au_dummy_active 0
scoreboard players set @s au_dummy_dmg 0
scoreboard players set @s au_dummy_ticks 0
scoreboard players set @s au_dummy_no_hit 0