# ============================================================
# Macro: Remove a player from a team (Team Admin or Global Admin)
# Usage: /function anima_ultima:teams/remove_member {team:"lobos",player:"Steve"}
# ============================================================
$execute unless data storage anima_ultima:teams teams.$(team) run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"El equipo '$(team)' no existe (revisa mayúsculas/minúsculas).","color":"red"}]
$execute unless data storage anima_ultima:teams teams.$(team) run return 0

$data modify storage anima_ultima:teams _perm_check.team_id set value "$(team)"
function anima_ultima:teams/check_perm with storage anima_ultima:teams _perm_check
execute if score #has_perm au_data matches 0 run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"No tienes permiso para gestionar miembros de este equipo.","color":"red"}]
execute if score #has_perm au_data matches 0 run return 0

$execute unless entity @a[name=$(player),team=$(team)] run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"$(player) no pertenece al equipo $(team).","color":"red"}]
$execute unless entity @a[name=$(player),team=$(team)] run return 0

$team leave $(player)
$scoreboard players set $(player) au_team_id 0
$tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"$(player) fue removido del equipo $(team).","color":"yellow"}]