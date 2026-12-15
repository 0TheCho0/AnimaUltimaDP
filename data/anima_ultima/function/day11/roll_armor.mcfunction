# ============================================================
# Roll armor pieces: Leather, Copper, Chainmail, Iron, Gold, Diamond
# (No Netherite; skips helmet on Ciguapas)
# ============================================================

# --- Casco (45% prob., solo si NO es Ciguapa) ---
execute store result score #day11_rng au_data run random value 1..100
execute if entity @s[tag=!au_ciguapa] if score #day11_rng au_data matches 1..8 run item replace entity @s armor.head with minecraft:leather_helmet[enchantments={"minecraft:protection":1}]
execute if entity @s[tag=!au_ciguapa] if score #day11_rng au_data matches 9..16 run item replace entity @s armor.head with minecraft:copper_helmet[enchantments={"minecraft:protection":1}]
execute if entity @s[tag=!au_ciguapa] if score #day11_rng au_data matches 17..24 run item replace entity @s armor.head with minecraft:chainmail_helmet[enchantments={"minecraft:protection":1}]
execute if entity @s[tag=!au_ciguapa] if score #day11_rng au_data matches 25..32 run item replace entity @s armor.head with minecraft:iron_helmet[enchantments={"minecraft:protection":2}]
execute if entity @s[tag=!au_ciguapa] if score #day11_rng au_data matches 33..39 run item replace entity @s armor.head with minecraft:golden_helmet[enchantments={"minecraft:protection":2}]
execute if entity @s[tag=!au_ciguapa] if score #day11_rng au_data matches 40..45 run item replace entity @s armor.head with minecraft:diamond_helmet[enchantments={"minecraft:protection":2}]
execute if entity @s[tag=!au_ciguapa] if score #day11_rng au_data matches 40..45 run data modify entity @s drop_chances.head set value 0.0f

# --- Pechera (45% prob.) ---
execute store result score #day11_rng au_data run random value 1..100
execute if score #day11_rng au_data matches 1..8 run item replace entity @s armor.chest with minecraft:leather_chestplate[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 9..16 run item replace entity @s armor.chest with minecraft:copper_chestplate[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 17..24 run item replace entity @s armor.chest with minecraft:chainmail_chestplate[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 25..32 run item replace entity @s armor.chest with minecraft:iron_chestplate[enchantments={"minecraft:protection":2}]
execute if score #day11_rng au_data matches 33..39 run item replace entity @s armor.chest with minecraft:golden_chestplate[enchantments={"minecraft:protection":2}]
execute if score #day11_rng au_data matches 40..45 run item replace entity @s armor.chest with minecraft:diamond_chestplate[enchantments={"minecraft:protection":2,"minecraft:thorns":1}]
execute if score #day11_rng au_data matches 40..45 run data modify entity @s drop_chances.chest set value 0.0f

# --- Pantalones (45% prob.) ---
execute store result score #day11_rng au_data run random value 1..100
execute if score #day11_rng au_data matches 1..8 run item replace entity @s armor.legs with minecraft:leather_leggings[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 9..16 run item replace entity @s armor.legs with minecraft:copper_leggings[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 17..24 run item replace entity @s armor.legs with minecraft:chainmail_leggings[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 25..32 run item replace entity @s armor.legs with minecraft:iron_leggings[enchantments={"minecraft:protection":2}]
execute if score #day11_rng au_data matches 33..39 run item replace entity @s armor.legs with minecraft:golden_leggings[enchantments={"minecraft:protection":2}]
execute if score #day11_rng au_data matches 40..45 run item replace entity @s armor.legs with minecraft:diamond_leggings[enchantments={"minecraft:protection":2}]
execute if score #day11_rng au_data matches 40..45 run data modify entity @s drop_chances.legs set value 0.0f

# --- Botas (45% prob.) ---
execute store result score #day11_rng au_data run random value 1..100
execute if score #day11_rng au_data matches 1..8 run item replace entity @s armor.feet with minecraft:leather_boots[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 9..16 run item replace entity @s armor.feet with minecraft:copper_boots[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 17..24 run item replace entity @s armor.feet with minecraft:chainmail_boots[enchantments={"minecraft:protection":1}]
execute if score #day11_rng au_data matches 25..32 run item replace entity @s armor.feet with minecraft:iron_boots[enchantments={"minecraft:protection":2}]
execute if score #day11_rng au_data matches 33..39 run item replace entity @s armor.feet with minecraft:golden_boots[enchantments={"minecraft:protection":2}]
execute if score #day11_rng au_data matches 40..45 run item replace entity @s armor.feet with minecraft:diamond_boots[enchantments={"minecraft:protection":2}]
execute if score #day11_rng au_data matches 40..45 run data modify entity @s drop_chances.feet set value 0.0f
