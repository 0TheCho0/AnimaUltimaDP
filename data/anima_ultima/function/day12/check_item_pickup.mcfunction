# ============================================================
# Check if nearby player is allowed to pick up this dropped item
# ============================================================
execute if score #cur_item_team au_data matches 0 unless score @s au_uuid0 = #cur_item_uuid0 au_data run scoreboard players set #item_block au_data 1
execute if score #cur_item_team au_data matches 1.. unless score @s au_team_id = #cur_item_team au_data run scoreboard players set #item_block au_data 1
