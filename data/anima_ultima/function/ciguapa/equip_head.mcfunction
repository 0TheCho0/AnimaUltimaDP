# ============================================================
# Equip the matching 180-deg rotated head for this biped mob
# Supports both adult and baby (26.2) variants
# ============================================================

# Adultos
execute if entity @s[type=minecraft:zombie,nbt=!{IsBaby:1b}] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_zombie",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]
execute if entity @s[type=minecraft:husk,nbt=!{IsBaby:1b}] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_husk",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]
execute if entity @s[type=minecraft:drowned,nbt=!{IsBaby:1b}] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_drowned",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]

# Bebés (26.2)
execute if entity @s[type=minecraft:zombie,nbt={IsBaby:1b}] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_zombie_baby",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]
execute if entity @s[type=minecraft:husk,nbt={IsBaby:1b}] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_husk_baby",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]
execute if entity @s[type=minecraft:drowned,nbt={IsBaby:1b}] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_drowned_baby",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]

# Sin variante bebé aparte
execute if entity @s[type=minecraft:skeleton] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_skeleton",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]
execute if entity @s[type=minecraft:stray] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_stray",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]
execute if entity @s[type=minecraft:wither_skeleton] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_wither_skeleton",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]
execute if entity @s[type=minecraft:bogged] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_bogged",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]
execute if entity @s[type=minecraft:parched] run item replace entity @s armor.head with minecraft:paper[item_model="anima_ultima:ciguapa_parched",custom_name='{"text":"Cabeza Girada","color":"dark_purple","italic":false}',unbreakable={}]

data modify entity @s drop_chances.head set value 0.0f
