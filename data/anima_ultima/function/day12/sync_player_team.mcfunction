# ============================================================
# Sync player UUID[0] and team ID (equipo_1 .. equipo_16)
# ============================================================
execute store result score @s au_uuid0 run data get entity @s UUID[0]
execute if entity @s[team=] run scoreboard players set @s au_team_id 0

execute if entity @s[team=equipo_1] run scoreboard players set @s au_team_id 1
execute if entity @s[team=equipo_2] run scoreboard players set @s au_team_id 2
execute if entity @s[team=equipo_3] run scoreboard players set @s au_team_id 3
execute if entity @s[team=equipo_4] run scoreboard players set @s au_team_id 4
execute if entity @s[team=equipo_5] run scoreboard players set @s au_team_id 5
execute if entity @s[team=equipo_6] run scoreboard players set @s au_team_id 6
execute if entity @s[team=equipo_7] run scoreboard players set @s au_team_id 7
execute if entity @s[team=equipo_8] run scoreboard players set @s au_team_id 8
execute if entity @s[team=equipo_9] run scoreboard players set @s au_team_id 9
execute if entity @s[team=equipo_10] run scoreboard players set @s au_team_id 10
execute if entity @s[team=equipo_11] run scoreboard players set @s au_team_id 11
execute if entity @s[team=equipo_12] run scoreboard players set @s au_team_id 12
execute if entity @s[team=equipo_13] run scoreboard players set @s au_team_id 13
execute if entity @s[team=equipo_14] run scoreboard players set @s au_team_id 14
execute if entity @s[team=equipo_15] run scoreboard players set @s au_team_id 15
execute if entity @s[team=equipo_16] run scoreboard players set @s au_team_id 16
