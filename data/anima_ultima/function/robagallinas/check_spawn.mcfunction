# ============================================================
# Roll 1/20 chance to replace a newly spawned hostile mob with a Robagallinas
# ============================================================
tag @s add au_rg_checked
execute store result score #robagallinas_rng au_data run random value 1..20
execute if score #robagallinas_rng au_data matches 1 run function anima_ultima:robagallinas/spawn_random
execute if score #robagallinas_rng au_data matches 1 run tp @s ~ -1000 ~
execute if score #robagallinas_rng au_data matches 1 run kill @s
