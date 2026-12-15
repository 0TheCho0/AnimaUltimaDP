# ============================================================
# Triggered when a Ciguapa first detects a player
# Runs as the targeted player
# ============================================================

# Marcar esta Ciguapa para que no vuelva a disparar la detección y congelarla 3 segundos (60 ticks)
tag @e[tag=au_ciguapa_trigger,limit=1] add au_ciguapa_detected
scoreboard players set @e[tag=au_ciguapa_trigger,limit=1] au_ciguapa_freeze 60
tag @s add au_ciguapa_target_player
execute as @e[tag=au_ciguapa_trigger,limit=1] at @s anchored eyes run rotate @s facing entity @p[tag=au_ciguapa_target_player] eyes
tag @s remove au_ciguapa_target_player
data modify entity @e[tag=au_ciguapa_trigger,limit=1] NoAI set value 1b

# Asignar ID único compartido entre la Ciguapa y el jugador
scoreboard players add #next_ciguapa_id au_data 1
scoreboard players operation @s au_ciguapa_id = #next_ciguapa_id au_data
scoreboard players operation @e[tag=au_ciguapa_trigger,limit=1] au_ciguapa_id = #next_ciguapa_id au_data

# Bloquear mirada durante 3 segundos (60 ticks)
scoreboard players set @s au_ciguapa_lock 60

# Reproducir sonido ciguapa.detection
execute at @s run playsound anima_ultima:ciguapa.detection hostile @a ~ ~ ~ 2.0 1.0

# Voltear inmediatamente al jugador hacia los ojos de la Ciguapa (desde los ojos del jugador) y aplicar zoom
execute at @s anchored eyes run rotate @s facing entity @e[tag=au_ciguapa_trigger,limit=1] eyes
effect give @s minecraft:slowness 1 5 true
