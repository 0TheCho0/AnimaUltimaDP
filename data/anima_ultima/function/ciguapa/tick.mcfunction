# ============================================================
# Ciguapa Tick Handler (runs every game tick)
# ============================================================

# 1. Comprobar nuevos mobs bípedos si El Diablo tiene al menos 9 almas
execute if score #total_deaths au_data matches 9.. as @e[type=#anima_ultima:biped_mobs,tag=!au_checked,tag=!au_ciguapa,tag=!au_cuco] run function anima_ultima:ciguapa/check_spawn

# 2. Mantener permanentemente Velocidad 3 y Fuerza 2 en todas las Ciguapas
execute as @e[tag=au_ciguapa] run effect give @s speed 5 2 true
execute as @e[tag=au_ciguapa] run effect give @s strength 5 1 true

# 2b. Buffs de tormenta (Resistencia 2 y Fuerza 3 cuando #storm_ticks >= 1)
execute if score #storm_ticks au_data matches 1.. as @e[tag=au_ciguapa] run effect give @s resistance 2 1 true
execute if score #storm_ticks au_data matches 1.. as @e[tag=au_ciguapa] run effect give @s strength 2 2 true

# 3. Detectar cuando una Ciguapa fija como objetivo a un jugador
execute as @e[tag=au_ciguapa,tag=!au_ciguapa_detected] at @s run function anima_ultima:ciguapa/check_detection

# 4. Mantener la mirada fija y el zoom durante 3 segundos (60 ticks)
execute as @a[scores={au_ciguapa_lock=1..}] at @s run function anima_ultima:ciguapa/maintain_gaze

# 5. Descongelar la Ciguapa cuando terminen los 3 segundos (60 ticks)
execute as @e[tag=au_ciguapa,scores={au_ciguapa_freeze=1..}] run scoreboard players remove @s au_ciguapa_freeze 1
execute as @e[tag=au_ciguapa,scores={au_ciguapa_freeze=0}] run data modify entity @s NoAI set value 0b
execute as @e[tag=au_ciguapa,scores={au_ciguapa_freeze=0}] run scoreboard players reset @s au_ciguapa_freeze

# 6. Actualizar la cabeza si una Ciguapa se transforma (ej: husk->zombie->drowned, skeleton->stray)
execute as @e[tag=au_ciguapa,type=minecraft:zombie,nbt=!{IsBaby:1b}] unless items entity @s armor.head *[minecraft:item_model="anima_ultima:ciguapa_zombie"] run function anima_ultima:ciguapa/equip_head
execute as @e[tag=au_ciguapa,type=minecraft:zombie,nbt={IsBaby:1b}] unless items entity @s armor.head *[minecraft:item_model="anima_ultima:ciguapa_zombie_baby"] run function anima_ultima:ciguapa/equip_head
execute as @e[tag=au_ciguapa,type=minecraft:drowned,nbt=!{IsBaby:1b}] unless items entity @s armor.head *[minecraft:item_model="anima_ultima:ciguapa_drowned"] run function anima_ultima:ciguapa/equip_head
execute as @e[tag=au_ciguapa,type=minecraft:drowned,nbt={IsBaby:1b}] unless items entity @s armor.head *[minecraft:item_model="anima_ultima:ciguapa_drowned_baby"] run function anima_ultima:ciguapa/equip_head
execute as @e[tag=au_ciguapa,type=minecraft:stray] unless items entity @s armor.head *[minecraft:item_model="anima_ultima:ciguapa_stray"] run function anima_ultima:ciguapa/equip_head
