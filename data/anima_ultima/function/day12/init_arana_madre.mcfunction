# ============================================================
# Initialize Araña Madre size, x1.4 damage multiplier, and tracking marker
# ============================================================
tag @s add au_madre_init
attribute @s minecraft:scale base set 1.5
attribute @s minecraft:attack_damage modifier add anima_ultima:mother_spider_damage 1.4 add_multiplied_total
scoreboard players add #next_madre_id au_data 1
scoreboard players operation @s au_madre_id = #next_madre_id au_data
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["au_madre_marker","au_madre_marker_new"]}
scoreboard players operation @e[type=minecraft:marker,tag=au_madre_marker_new,limit=1] au_madre_id = @s au_madre_id
tag @e[type=minecraft:marker,tag=au_madre_marker_new] remove au_madre_marker_new
