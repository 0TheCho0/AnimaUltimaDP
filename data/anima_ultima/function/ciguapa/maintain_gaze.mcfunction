# ============================================================
# Keep player's gaze locked onto their detecting Ciguapa
# Runs every tick as @a[scores={au_ciguapa_lock=1..}] at @s
# ============================================================
scoreboard players operation #target_ciguapa_id au_data = @s au_ciguapa_id
scoreboard players set #found_ciguapa au_data 0

execute as @e[tag=au_ciguapa] if score @s au_ciguapa_id = #target_ciguapa_id au_data run function anima_ultima:ciguapa/mark_focus

execute if score #found_ciguapa au_data matches 1 at @s anchored eyes run rotate @s facing entity @e[tag=au_ciguapa_focus,limit=1] eyes
execute if score #found_ciguapa au_data matches 1 run effect give @s minecraft:slowness 1 5 true
execute if score #found_ciguapa au_data matches 1 run scoreboard players remove @s au_ciguapa_lock 1
tag @e[tag=au_ciguapa_focus] remove au_ciguapa_focus

# Si la Ciguapa murió o desapareció, cancelar el bloqueo y el zoom inmediatamente
execute if score #found_ciguapa au_data matches 0 run scoreboard players set @s au_ciguapa_lock 0
execute if score @s au_ciguapa_lock matches 0 run effect clear @s minecraft:slowness
