# ============================================================
# Assign Resistance 2 + 1 random effect (1..5) to an arthropod
# ============================================================
tag @s add au_arthropod
execute store result score @s au_arthropod_effect run random value 1..5
