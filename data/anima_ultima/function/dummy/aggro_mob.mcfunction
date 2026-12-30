# ============================================================
# Aggro a nearby hostile mob onto the current Test Dummy
# ============================================================
tag @s add au_dummy_aggro
damage @s 0.01 minecraft:mob_attack by @e[type=minecraft:iron_golem,tag=au_dummy_cur,limit=1]