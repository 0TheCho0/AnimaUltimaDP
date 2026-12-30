# ============================================================
# Track Araña Madre position and detect death via au_madre_id
# ============================================================
scoreboard players set #madre_alive au_data 0
scoreboard players operation #madre_check_id au_data = @s au_madre_id
tag @s add au_madre_marker_cur

execute as @e[type=minecraft:spider,tag=au_arana_madre] if score @s au_madre_id = #madre_check_id au_data run scoreboard players set #madre_alive au_data 1
execute if score #madre_alive au_data matches 1 as @e[type=minecraft:spider,tag=au_arana_madre] if score @s au_madre_id = #madre_check_id au_data run tp @e[type=minecraft:marker,tag=au_madre_marker_cur,limit=1] @s

tag @s remove au_madre_marker_cur
execute if score #madre_alive au_data matches 1 run return 0

# Solo soltar arañas bebé si hay un jugador cerca (evita activar por despawn lejano)
execute if entity @a[distance=..64] run function anima_ultima:day12/spawn_bebes
kill @s
