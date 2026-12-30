# ============================================================
# Tag newly dropped item with thrower UUID0 and team ID
# ============================================================
tag @s add au_item_checked
execute unless data entity @s Thrower run return 0

tag @s add au_player_dropped
execute store result score @s au_uuid0 run data get entity @s Thrower[0]
scoreboard players operation #thrower_uuid0 au_data = @s au_uuid0
scoreboard players set #thrower_team au_data 0
execute as @a if score @s au_uuid0 = #thrower_uuid0 au_data run scoreboard players operation #thrower_team au_data = @s au_team_id
scoreboard players operation @s au_team_id = #thrower_team au_data
