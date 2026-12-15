# ============================================================
# Roll 10% chance (1 in 10) to spawn El Cuco on sleep
# ============================================================

execute store result score #cuco_rng au_data run random value 1..10

# If rolled 1 (10%), summon El Cuco and interrupt sleep
execute if score #cuco_rng au_data matches 1 at @s run function anima_ultima:cuco/spawn

