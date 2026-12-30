# ============================================================
# Macro: Add a player to a team (max 3 members)
# Usage: /function anima_ultima:teams/add_member {team:"lobos",player:"Steve"}
# ============================================================
$execute unless data storage anima_ultima:teams teams.$(team) run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"El equipo '$(team)' no existe (revisa mayúsculas/minúsculas).","color":"red"}]
$execute unless data storage anima_ultima:teams teams.$(team) run return 0

$data modify storage anima_ultima:teams _perm_check.team_id set value "$(team)"
function anima_ultima:teams/check_perm with storage anima_ultima:teams _perm_check
execute if score #has_perm au_data matches 0 run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"No tienes permiso para gestionar miembros de este equipo.","color":"red"}]
execute if score #has_perm au_data matches 0 run return 0

scoreboard players set #team_count au_data 0
$execute as @a[team=$(team)] run scoreboard players add #team_count au_data 1

$execute if entity @a[name=$(player),team=$(team)] run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"$(player) ya pertenece al equipo $(team).","color":"yellow"}]
$execute if entity @a[name=$(player),team=$(team)] run return 0

$execute if score #team_count au_data matches 3.. run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"El equipo $(team) ya tiene el máximo de 3 jugadores.","color":"red"}]
execute if score #team_count au_data matches 3.. run return 0

$team join $(team) $(player)
$execute store result score $(player) au_team_id run data get storage anima_ultima:teams teams.$(team).num_id
$tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"$(player) fue añadido al equipo $(team).","color":"green"}]