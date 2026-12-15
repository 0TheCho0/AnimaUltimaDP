# ============================================================
# Roll melee weapons: Sword, Axe, Spear, Trident (no Netherite)
# 45% chance to equip an enchanted weapon
# ============================================================
execute store result score #day11_rng au_data run random value 1..100
execute if score #day11_rng au_data matches 46..100 run return 0

execute store result score #day11_rng au_data run random value 1..15
# Espadas (Cobre, Hierro, Oro, Diamante)
execute if score #day11_rng au_data matches 1 run item replace entity @s weapon.mainhand with minecraft:copper_sword[enchantments={"minecraft:sharpness":1}]
execute if score #day11_rng au_data matches 2 run item replace entity @s weapon.mainhand with minecraft:iron_sword[enchantments={"minecraft:sharpness":1}]
execute if score #day11_rng au_data matches 3 run item replace entity @s weapon.mainhand with minecraft:golden_sword[enchantments={"minecraft:sharpness":2,"minecraft:fire_aspect":1}]
execute if score #day11_rng au_data matches 4 run item replace entity @s weapon.mainhand with minecraft:diamond_sword[enchantments={"minecraft:sharpness":2}]
execute if score #day11_rng au_data matches 4 run data modify entity @s drop_chances.mainhand set value 0.0f

# Hachas (Cobre, Hierro, Oro, Diamante)
execute if score #day11_rng au_data matches 5 run item replace entity @s weapon.mainhand with minecraft:copper_axe[enchantments={"minecraft:sharpness":1}]
execute if score #day11_rng au_data matches 6 run item replace entity @s weapon.mainhand with minecraft:iron_axe[enchantments={"minecraft:sharpness":2}]
execute if score #day11_rng au_data matches 7 run item replace entity @s weapon.mainhand with minecraft:golden_axe[enchantments={"minecraft:sharpness":2}]
execute if score #day11_rng au_data matches 8 run item replace entity @s weapon.mainhand with minecraft:diamond_axe[enchantments={"minecraft:sharpness":2}]
execute if score #day11_rng au_data matches 8 run data modify entity @s drop_chances.mainhand set value 0.0f

# Lanzas (Madera, Piedra, Cobre, Hierro, Oro, Diamante)
execute if score #day11_rng au_data matches 9 run item replace entity @s weapon.mainhand with minecraft:wooden_spear[enchantments={"minecraft:sharpness":1}]
execute if score #day11_rng au_data matches 10 run item replace entity @s weapon.mainhand with minecraft:stone_spear[enchantments={"minecraft:sharpness":1}]
execute if score #day11_rng au_data matches 11 run item replace entity @s weapon.mainhand with minecraft:copper_spear[enchantments={"minecraft:sharpness":1}]
execute if score #day11_rng au_data matches 12 run item replace entity @s weapon.mainhand with minecraft:iron_spear[enchantments={"minecraft:sharpness":2}]
execute if score #day11_rng au_data matches 13 run item replace entity @s weapon.mainhand with minecraft:golden_spear[enchantments={"minecraft:sharpness":2}]
execute if score #day11_rng au_data matches 14 run item replace entity @s weapon.mainhand with minecraft:diamond_spear[enchantments={"minecraft:sharpness":2}]
execute if score #day11_rng au_data matches 14 run data modify entity @s drop_chances.mainhand set value 0.0f

# Tridente
execute if score #day11_rng au_data matches 15 run item replace entity @s weapon.mainhand with minecraft:trident[enchantments={"minecraft:impaling":2}]
