# ============================================================
# Per-Dummy Tick Handler
# ============================================================

# 1. Hacer que mobs hostiles cercanos detecten y ataquen al muñeco
tag @s add au_dummy_cur
execute as @e[type=#anima_ultima:hostile_mobs,distance=..16,tag=!au_dummy_aggro] run function anima_ultima:dummy/aggro_mob
tag @s remove au_dummy_cur

# 2. Calcular daño recibido en este tick (precisión x100)
execute store result score #cur_hp au_data run data get entity @s Health 100
scoreboard players set #hit_dmg au_data 102400
scoreboard players operation #hit_dmg au_data -= #cur_hp au_data

execute if score #hit_dmg au_data matches 1.. run function anima_ultima:dummy/on_hit

# 3. Temporizador de combate y cálculo de DPS tras 5s (100 ticks) sin recibir daño
execute if score @s au_dummy_active matches 1 run scoreboard players add @s au_dummy_ticks 1
execute if score @s au_dummy_active matches 1 run scoreboard players add @s au_dummy_no_hit 1
execute if score @s au_dummy_active matches 1 if score @s au_dummy_no_hit matches 100.. run function anima_ultima:dummy/on_dps