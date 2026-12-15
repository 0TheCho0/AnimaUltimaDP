# ============================================================
# Shield bypass handler when player blocks El Cuco's attack
# ============================================================

scoreboard players set @s au_block_shield 0
scoreboard players set @s au_cuco_cd 20

# Sonido y partículas de rotura/desactivación de escudo y ataque de Cuco
playsound minecraft:item.shield.break player @s ~ ~ ~ 2 0.9
playsound anima_ultima:cuco.attacks hostile @a ~ ~ ~ 2 1
particle minecraft:large_smoke ~ ~1 ~ 0.3 0.3 0.3 0.05 15

# Daño base de 6 (atraviesa escudo y armadura haciendo al menos 1 corazón entero aun con Full Protección 4)
damage @s 6.0 minecraft:generic by @e[type=wither_skeleton,tag=au_cuco,distance=..4,limit=1]
effect give @s wither 10 1 true
