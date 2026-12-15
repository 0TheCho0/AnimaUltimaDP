# ============================================================
# Roll higher-chance enchanted weapons and armor (Day 11+)
# Runs once per newly spawned hostile mob (except El Cuco)
# ============================================================
tag @s add au_day11_checked

# 1. Armas cuerpo a cuerpo (45% prob., excluye Ciguapas)
execute if entity @s[tag=!au_ciguapa,type=minecraft:zombie] run function anima_ultima:day11/roll_melee
execute if entity @s[tag=!au_ciguapa,type=minecraft:husk] run function anima_ultima:day11/roll_melee
execute if entity @s[tag=!au_ciguapa,type=minecraft:drowned] run function anima_ultima:day11/roll_melee
execute if entity @s[tag=!au_ciguapa,type=minecraft:zombie_villager] run function anima_ultima:day11/roll_melee
execute if entity @s[tag=!au_ciguapa,type=minecraft:zombified_piglin] run function anima_ultima:day11/roll_melee
execute if entity @s[tag=!au_ciguapa,type=minecraft:piglin_brute] run function anima_ultima:day11/roll_melee
execute if entity @s[tag=!au_ciguapa,type=minecraft:vindicator] run function anima_ultima:day11/roll_melee
execute if entity @s[tag=!au_ciguapa,type=minecraft:wither_skeleton] run function anima_ultima:day11/roll_melee

# 2. Armas a distancia: Arco / Ballesta (45% prob., excluye Ciguapas)
execute if entity @s[tag=!au_ciguapa,type=minecraft:skeleton] run function anima_ultima:day11/roll_ranged
execute if entity @s[tag=!au_ciguapa,type=minecraft:stray] run function anima_ultima:day11/roll_ranged
execute if entity @s[tag=!au_ciguapa,type=minecraft:bogged] run function anima_ultima:day11/roll_ranged
execute if entity @s[tag=!au_ciguapa,type=minecraft:parched] run function anima_ultima:day11/roll_ranged
execute if entity @s[tag=!au_ciguapa,type=minecraft:pillager] run function anima_ultima:day11/roll_ranged
execute if entity @s[tag=!au_ciguapa,type=minecraft:piglin] run function anima_ultima:day11/roll_ranged

# 3. Armaduras: Cuero, Cobre, Cadenas, Hierro, Oro, Diamante (sin Netherita)
execute if entity @s[type=minecraft:zombie] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:husk] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:drowned] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:zombie_villager] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:skeleton] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:stray] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:bogged] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:parched] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:wither_skeleton] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:zombified_piglin] run function anima_ultima:day11/roll_armor
execute if entity @s[type=minecraft:piglin] run function anima_ultima:day11/roll_armor
