# ============================================================
# Initialize Araña Bebé size and x0.50 damage multiplier
# ============================================================
tag @s add au_bebe_init
attribute @s minecraft:scale base set 0.60
attribute @s minecraft:attack_damage modifier add anima_ultima:baby_spider_damage -0.5 add_multiplied_total
