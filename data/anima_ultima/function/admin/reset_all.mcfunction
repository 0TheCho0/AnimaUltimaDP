# Reset all AnimaUltima game data for testing
scoreboard players set #total_deaths au_data 0
scoreboard players set #storm_ticks au_data 0
scoreboard players set #storm_active au_data 0
scoreboard players set #weather_sync au_data 0
scoreboard players set #day au_data 3
scoreboard players set #day9_announced au_data 0
scoreboard players set #day11_announced au_data 0
scoreboard players set #day12_announced au_data 0

# Reset weather and time
gamerule advance_weather true
gamerule advance_time true
gamerule players_sleeping_percentage 100
weather clear
time resume

# Reset all players
tag @a remove au_dead
scoreboard players set @a au_status 0
scoreboard players set @a au_deaths 0
scoreboard players reset @a au_cuco_spawn_cd
scoreboard players reset @a au_cuco_cd
scoreboard players reset @a au_ciguapa_lock
scoreboard players reset @a au_ciguapa_id
effect clear @a minecraft:slowness
kill @e[type=wither_skeleton,tag=au_cuco]
kill @e[tag=au_ciguapa]
kill @e[tag=au_robagallinas]
kill @e[tag=au_rg_chicken]
kill @e[tag=au_arana_madre]
kill @e[tag=au_arana_bebe]
kill @e[tag=au_madre_marker]
gamemode survival @a

tellraw @a [{"text":"[","color":"dark_red","bold":true},{"text":"AnimaUltima","color":"red","bold":true},{"text":"] ","color":"dark_red","bold":true},{"text":"Todas las estadísticas, muertes y tormentas han sido reiniciadas. Día establecido en 3.","color":"green"}]
