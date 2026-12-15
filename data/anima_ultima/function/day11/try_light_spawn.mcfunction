# ============================================================
# Attempt to spawn 1 hostile mob on a dim block (light <= 7)
# ============================================================
summon minecraft:marker ~ ~ ~ {Tags:["au_light_spawner"]}
spreadplayers ~ ~ 14 26 false @e[type=minecraft:marker,tag=au_light_spawner,limit=1,sort=nearest]

execute store result score #day11_rng au_data run random value 1..4
execute as @e[type=minecraft:marker,tag=au_light_spawner,limit=1,sort=nearest] at @s if predicate anima_ultima:lit_spawn_spot if score #day11_rng au_data matches 1 run summon minecraft:zombie ~ ~ ~
execute as @e[type=minecraft:marker,tag=au_light_spawner,limit=1,sort=nearest] at @s if predicate anima_ultima:lit_spawn_spot if score #day11_rng au_data matches 2 run summon minecraft:skeleton ~ ~ ~
execute as @e[type=minecraft:marker,tag=au_light_spawner,limit=1,sort=nearest] at @s if predicate anima_ultima:lit_spawn_spot if score #day11_rng au_data matches 3 run summon minecraft:creeper ~ ~ ~
execute as @e[type=minecraft:marker,tag=au_light_spawner,limit=1,sort=nearest] at @s if predicate anima_ultima:lit_spawn_spot if score #day11_rng au_data matches 4 run summon minecraft:spider ~ ~ ~

kill @e[type=minecraft:marker,tag=au_light_spawner]
