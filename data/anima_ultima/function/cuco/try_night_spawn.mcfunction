# ============================================================
# Check random chance for El Cuco night insomnia spawn
# Executed as and at player
# ============================================================

# Generar número aleatorio 1..20 (5% de probabilidad en cada chequeo)
execute store result score #cuco_rng au_data run random value 1..20

# Si sale 1, spawnear a El Cuco e iniciar cooldown
execute if score #cuco_rng au_data matches 1 run function anima_ultima:cuco/spawn

