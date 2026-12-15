# ============================================================
# True damage handler when player is struck by El Cuco
# Deals true damage (ignoring armor) and applies Wither II
# ============================================================

# 1. Cooldown de golpe para evitar bucles (20 ticks = 1 segundo)
scoreboard players set @s au_cuco_cd 20
scoreboard players set @s au_damage_taken 0

# 2. Aplicar Wither 2 durante 10 segundos (200 ticks)
effect give @s wither 10 1 true

# 3. Daño verdadero que atraviesa armadura (al menos 1 corazón entero aun con Full Protección 4)
damage @s 6.0 minecraft:generic by @e[type=wither_skeleton,tag=au_cuco,distance=..3.5,limit=1]

# 4. Efectos visuales y de sonido de ataque desgarrador
particle minecraft:soul ~ ~1 ~ 0.3 0.5 0.3 0.05 15
playsound anima_ultima:cuco.attacks hostile @a ~ ~ ~ 2 1
