# ============================================================
# Roll chance for biped mob to spawn as Ciguapa variant
# Runs when Diablo has at least 9 souls
# ============================================================

# Marcar para no volver a evaluar este mob
tag @s add au_checked

# Tirada de 10% (1 en 10) de probabilidad base de convertirse en Ciguapa
execute store result score #ciguapa_rng au_data run random value 1..10

# Si sale 1, convertir en Ciguapa
execute if score #ciguapa_rng au_data matches 1 run function anima_ultima:ciguapa/convert
