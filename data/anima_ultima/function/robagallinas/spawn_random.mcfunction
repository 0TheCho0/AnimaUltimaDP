# ============================================================
# Spawn 1 of the 5 Robagallinas variants at current position
# ============================================================
execute store result score #robagallinas_rng au_data run random value 1..5
execute if score #robagallinas_rng au_data matches 1 run function anima_ultima:robagallinas/spawn_tactico
execute if score #robagallinas_rng au_data matches 2 run function anima_ultima:robagallinas/spawn_normal
execute if score #robagallinas_rng au_data matches 3 run function anima_ultima:robagallinas/spawn_pesado
execute if score #robagallinas_rng au_data matches 4 run function anima_ultima:robagallinas/spawn_asalto
execute if score #robagallinas_rng au_data matches 5 run function anima_ultima:robagallinas/spawn_festivo
