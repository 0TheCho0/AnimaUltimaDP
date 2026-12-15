# ============================================================
# Cuco Tick Handler (runs every game tick)
# ============================================================

# 1. Reducir cooldowns en jugadores
execute as @a[scores={au_cuco_spawn_cd=1..}] run scoreboard players remove @s au_cuco_spawn_cd 1
execute as @a[scores={au_cuco_cd=1..}] run scoreboard players remove @s au_cuco_cd 1

# 2. Comprobar periódicamente el spawn nocturno por insomnio (cada 5 segundos / 100 ticks)
scoreboard players add #cuco_night_timer au_data 1
execute if score #cuco_night_timer au_data matches 100.. run function anima_ultima:cuco/check_night_spawn

# 3. Si un jugador cerca de El Cuco recibe Wither 1 (aplicado por su golpe), reproducir sonido de ataque y mejorarlo inmediatamente a Wither 2 por 10 segundos
execute as @a[nbt={active_effects:[{id:"minecraft:wither",amplifier:0b}]}] at @s if entity @e[type=wither_skeleton,tag=au_cuco,distance=..4] run playsound anima_ultima:cuco.attacks hostile @a ~ ~ ~ 2 1
execute as @a[nbt={active_effects:[{id:"minecraft:wither",amplifier:0b}]}] at @s if entity @e[type=wither_skeleton,tag=au_cuco,distance=..4] run effect give @s wither 10 1 true

# 4. Detectar si un jugador bloqueó daño cerca de El Cuco para ignorar y romper el escudo
execute as @a[scores={au_block_shield=1..}] at @s if entity @e[type=wither_skeleton,tag=au_cuco,distance=..4] run function anima_ultima:cuco/on_shield_block
execute as @a[scores={au_block_shield=1..}] run scoreboard players set @s au_block_shield 0

# 5. Sonido de daño al ser herido mientras sigue vivo
execute as @e[type=wither_skeleton,tag=au_cuco,nbt={HurtTime:10s}] at @s run playsound anima_ultima:cuco.hurt hostile @a ~ ~ ~ 2 1

# 6. Sonido amenazante Cuco_attack producido de vez en cuando por el mismo Cuco (cada 7 segundos / 140 ticks)
execute as @e[type=wither_skeleton,tag=au_cuco] run scoreboard players add @s au_cuco_sound 1
execute as @e[type=wither_skeleton,tag=au_cuco] at @s if score @s au_cuco_sound matches 140.. run playsound anima_ultima:cuco.attacks hostile @a ~ ~ ~ 2.0 1.0
execute as @e[type=wither_skeleton,tag=au_cuco] if score @s au_cuco_sound matches 140.. run scoreboard players set @s au_cuco_sound 0

# 7. Comprobar y ejecutar Paso Sombrío (teletransporte por distancia o desnivel)
execute as @e[type=wither_skeleton,tag=au_cuco] at @s run function anima_ultima:cuco/check_teleport

# 8. Buffs de tormenta (Resistencia 2 y Fuerza 1 cuando #storm_ticks >= 1)
execute if score #storm_ticks au_data matches 1.. as @e[type=wither_skeleton,tag=au_cuco] run effect give @s resistance 2 1 true
execute if score #storm_ticks au_data matches 1.. as @e[type=wither_skeleton,tag=au_cuco] run effect give @s strength 2 0 true
