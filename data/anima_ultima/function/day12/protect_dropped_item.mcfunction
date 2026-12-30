# ============================================================
# Block item pickup if a non-teammate player is within 2.5 blocks
# ============================================================
scoreboard players set #item_block au_data 0
scoreboard players operation #cur_item_team au_data = @s au_team_id
scoreboard players operation #cur_item_uuid0 au_data = @s au_uuid0
execute as @a[distance=..2.5] run function anima_ultima:day12/check_item_pickup
execute if score #item_block au_data matches 1 run data modify entity @s PickupDelay set value 15s
