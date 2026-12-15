# ============================================================
# Check if this Ciguapa has targeted a player
# Runs as @e[tag=au_ciguapa,tag=!au_ciguapa_detected] at @s
# ============================================================
tag @s add au_ciguapa_trigger
execute on target if entity @s[type=minecraft:player,gamemode=!creative,gamemode=!spectator] unless score @s au_ciguapa_lock matches 1.. run function anima_ultima:ciguapa/on_detect
tag @s remove au_ciguapa_trigger
