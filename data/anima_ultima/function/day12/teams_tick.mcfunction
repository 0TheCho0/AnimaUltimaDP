# ============================================================
# Day 12 Teams & Anti-Item-Sharing Tick
# ============================================================
execute as @a run function anima_ultima:day12/sync_player_team
execute as @e[type=minecraft:item,tag=!au_item_checked] run function anima_ultima:day12/tag_dropped_item
execute as @e[type=minecraft:item,tag=au_player_dropped] at @s run function anima_ultima:day12/protect_dropped_item
