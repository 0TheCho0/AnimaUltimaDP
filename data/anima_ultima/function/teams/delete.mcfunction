# ============================================================
# Macro: Delete a custom team
# Usage: /function anima_ultima:teams/delete {id:"lobos"}
# ============================================================
$execute unless data storage anima_ultima:teams teams.$(id) run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"El equipo '$(id)' no existe (revisa mayúsculas/minúsculas).","color":"red"}]
$execute unless data storage anima_ultima:teams teams.$(id) run return 0

$data modify storage anima_ultima:teams _perm_check.team_id set value "$(id)"
function anima_ultima:teams/check_perm with storage anima_ultima:teams _perm_check
execute if score #has_perm au_data matches 0 run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"No tienes permiso para eliminar este equipo.","color":"red"}]
execute if score #has_perm au_data matches 0 run return 0

$execute as @a[team=$(id)] run scoreboard players set @s au_team_id 0
$team remove $(id)
$data remove storage anima_ultima:teams teams.$(id)
$tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"Equipo $(id) eliminado.","color":"red"}]