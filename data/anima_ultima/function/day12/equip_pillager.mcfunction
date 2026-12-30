# ============================================================
# Equip Totem of Undying in Pillager offhand (pops on lethal hit)
# ============================================================
tag @s add au_day12_pillager
item replace entity @s weapon.offhand with minecraft:totem_of_undying
data modify entity @s drop_chances.offhand set value 0.0f
