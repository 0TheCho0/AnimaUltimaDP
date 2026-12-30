# ============================================================
# Macro: Create a custom team (creator becomes Team Admin)
# Usage: /function anima_ultima:teams/create {id:"lobos",name:"Los Lobos",abbr:"LOB",color:"red"}
# ============================================================
$execute if data storage anima_ultima:teams teams.$(id) run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"Ya existe un equipo con el ID '$(id)'.","color":"red"}]
$execute if data storage anima_ultima:teams teams.$(id) run return 0

$team add $(id)
scoreboard players add #next_team_num_id au_data 1

$data modify storage anima_ultima:teams teams.$(id).id set value "$(id)"
$data modify storage anima_ultima:teams teams.$(id).name set value "$(name)"
$data modify storage anima_ultima:teams teams.$(id).abbr set value "$(abbr)"
$data modify storage anima_ultima:teams teams.$(id).color set value "$(color)"
$execute store result storage anima_ultima:teams teams.$(id).num_id int 1 run scoreboard players get #next_team_num_id au_data
$data modify storage anima_ultima:teams teams.$(id).admin_u0 set value 0
$data modify storage anima_ultima:teams teams.$(id).admin_u1 set value 0
$execute if entity @s[type=player] store result storage anima_ultima:teams teams.$(id).admin_u0 int 1 run data get entity @s UUID[0]
$execute if entity @s[type=player] store result storage anima_ultima:teams teams.$(id).admin_u1 int 1 run data get entity @s UUID[1]

$function anima_ultima:teams/apply_style with storage anima_ultima:teams teams.$(id)
execute as @a at @s run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.5 1.2
$tellraw @a [{"text":"★ ","color":"gold","bold":true},{"text":"[Equipos] ","color":"gold","bold":true},{"text":"¡Se ha creado el equipo ","color":"yellow"},{"text":"$(name) [$(abbr)]","color":"$(color)","bold":true},{"text":"!","color":"yellow"}]