# ============================================================
# Macro: Check if @s is global admin (console / tag=au_admin)
# or the Team Admin of $(team_id). Sets #has_perm au_data (0/1).
# ============================================================
scoreboard players set #has_perm au_data 0
execute unless entity @s[type=player] run scoreboard players set #has_perm au_data 1
execute if entity @s[tag=au_admin] run scoreboard players set #has_perm au_data 1
execute if score #has_perm au_data matches 1 run return 1

execute store result score #caller_u0 au_data run data get entity @s UUID[0]
execute store result score #caller_u1 au_data run data get entity @s UUID[1]
$execute store result score #admin_u0 au_data run data get storage anima_ultima:teams teams.$(team_id).admin_u0
$execute store result score #admin_u1 au_data run data get storage anima_ultima:teams teams.$(team_id).admin_u1

execute if score #caller_u0 au_data = #admin_u0 au_data if score #caller_u1 au_data = #admin_u1 au_data run scoreboard players set #has_perm au_data 1