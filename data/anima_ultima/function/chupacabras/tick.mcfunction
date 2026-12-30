# ============================================================
# Chupacabras Tick Handler (runs every game tick)
# Maintains hostility, effects, and storm-conditional buffs
# ============================================================

# --- Maintain hostility ---
# Keep anger maxed so the wolf never calms down
execute as @e[type=wolf,tag=au_chupacabras] run data modify entity @s anger_end_time set value 9999999999L
# Re-target nearest dummy (if within 16 blocks) or nearest survival player
execute as @e[type=wolf,tag=au_chupacabras] at @s if entity @e[type=minecraft:iron_golem,tag=au_dummy,distance=..16] run data modify entity @s angry_at set from entity @e[type=minecraft:iron_golem,tag=au_dummy,distance=..16,limit=1,sort=nearest] UUID
execute as @e[type=wolf,tag=au_chupacabras] at @s unless entity @e[type=minecraft:iron_golem,tag=au_dummy,distance=..16] run data modify entity @s angry_at set from entity @p[gamemode=!creative,gamemode=!spectator] UUID

# --- Base effects (always active) ---
# Strength II (amplifier 1)
execute as @e[type=wolf,tag=au_chupacabras] run effect give @s strength 5 1 true
# Speed II (amplifier 1) - base speed without storm
execute if score #storm_active au_data matches 0 as @e[type=wolf,tag=au_chupacabras] run effect give @s speed 5 1 true
# Resistance III (amplifier 2) - base resistance without storm
execute if score #storm_active au_data matches 0 as @e[type=wolf,tag=au_chupacabras] run effect give @s resistance 5 2 true

# --- Storm-boosted effects (when Demonic Storm / Vaho Demoníaco is active) ---
# Speed III (amplifier 2) during storm
execute if score #storm_ticks au_data matches 1.. as @e[type=wolf,tag=au_chupacabras] run effect give @s speed 5 2 true
# Resistance IV (amplifier 3) during storm
execute if score #storm_ticks au_data matches 1.. as @e[type=wolf,tag=au_chupacabras] run effect give @s resistance 5 3 true

# --- Sonidos siniestros del Chupacabras: Gritos de zorro intensificados ---
# Incrementar temporizador de sonido individual para cada Chupacabras
execute as @e[type=wolf,tag=au_chupacabras] run scoreboard players add @s au_data 1

# Grito estridente de zorro en la distancia/acecho (cada 60 ticks / 3s)
execute as @e[type=wolf,tag=au_chupacabras] at @s if score @s au_data matches 60 run playsound minecraft:entity.fox.screech hostile @a ~ ~ ~ 3.0 1.15

# Chillido agresivo de persecución cuando detecta a un jugador a menos de 14 bloques
execute as @e[type=wolf,tag=au_chupacabras] at @s if score @s au_data matches 30 if entity @a[distance=..14] run playsound minecraft:entity.fox.aggro hostile @a ~ ~ ~ 2.5 1.20

# Ataque y mordisco frenético cuerpo a cuerpo (distancia menor a 3 bloques)
execute as @e[type=wolf,tag=au_chupacabras] at @s if score @s au_data matches 15 if entity @a[distance=..3] run playsound minecraft:entity.fox.bite hostile @a ~ ~ ~ 2.5 1.20
execute as @e[type=wolf,tag=au_chupacabras] at @s if score @s au_data matches 15 if entity @a[distance=..3] run playsound minecraft:entity.fox.aggro hostile @a ~ ~ ~ 2.5 1.30

# Resetear temporizador de ciclo a los 80 ticks (4 segundos)
execute as @e[type=wolf,tag=au_chupacabras] if score @s au_data matches 80.. run scoreboard players set @s au_data 0
