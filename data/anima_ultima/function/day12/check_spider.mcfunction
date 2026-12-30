# ============================================================
# Roll 20% chance for a newly spawned spider to become Araña Madre
# ============================================================
tag @s add au_day12_spider
execute store result score #day12_rng au_data run random value 1..5
execute if score #day12_rng au_data matches 1 run function anima_ultima:day12/spawn_arana_madre
execute if score #day12_rng au_data matches 1 run tp @s ~ -1000 ~
execute if score #day12_rng au_data matches 1 run kill @s
