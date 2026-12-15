# ============================================================
# Roll ranged weapons: Enchanted Bow / Crossbow
# 45% chance
# ============================================================
execute store result score #day11_rng au_data run random value 1..100
execute if score #day11_rng au_data matches 46..100 run return 0

execute store result score #day11_rng au_data run random value 1..3

# Ballesta para Pillager / Piglin
execute if entity @s[type=minecraft:pillager] if score #day11_rng au_data matches 1 run return run item replace entity @s weapon.mainhand with minecraft:crossbow[enchantments={"minecraft:quick_charge":1}]
execute if entity @s[type=minecraft:pillager] if score #day11_rng au_data matches 2 run return run item replace entity @s weapon.mainhand with minecraft:crossbow[enchantments={"minecraft:multishot":1}]
execute if entity @s[type=minecraft:pillager] if score #day11_rng au_data matches 3 run return run item replace entity @s weapon.mainhand with minecraft:crossbow[enchantments={"minecraft:piercing":2}]
execute if entity @s[type=minecraft:piglin] if score #day11_rng au_data matches 1 run return run item replace entity @s weapon.mainhand with minecraft:crossbow[enchantments={"minecraft:quick_charge":1}]
execute if entity @s[type=minecraft:piglin] if score #day11_rng au_data matches 2 run return run item replace entity @s weapon.mainhand with minecraft:crossbow[enchantments={"minecraft:multishot":1}]
execute if entity @s[type=minecraft:piglin] if score #day11_rng au_data matches 3 run return run item replace entity @s weapon.mainhand with minecraft:crossbow[enchantments={"minecraft:piercing":2}]

# Arco para Skeleton / Stray / Bogged / Parched
execute if score #day11_rng au_data matches 1 run item replace entity @s weapon.mainhand with minecraft:bow[enchantments={"minecraft:power":1}]
execute if score #day11_rng au_data matches 2 run item replace entity @s weapon.mainhand with minecraft:bow[enchantments={"minecraft:power":2,"minecraft:punch":1}]
execute if score #day11_rng au_data matches 3 run item replace entity @s weapon.mainhand with minecraft:bow[enchantments={"minecraft:power":2,"minecraft:flame":1}]
