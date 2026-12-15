# ============================================================
# Handler when a player kills El Cuco
# ============================================================

# 1. Revoke advancement immediately so it can trigger on subsequent kills
advancement revoke @s only anima_ultima:kill_cuco

# 2. Reproducir sonido de muerte de El Cuco y partículas (en el Overworld)
execute if predicate anima_ultima:is_overworld at @s run playsound anima_ultima:cuco.death hostile @a ~ ~ ~ 2 1
execute if predicate anima_ultima:is_overworld at @s run particle minecraft:soul ~ ~1 ~ 0.5 0.5 0.5 0.05 35
execute if predicate anima_ultima:is_overworld at @s run particle minecraft:large_smoke ~ ~1 ~ 0.4 0.5 0.4 0.05 20
