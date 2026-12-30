# ============================================================
# Macro: Modify a team's abbreviation
# Usage: /function anima_ultima:teams/set_abbr {id:"lobos",abbr:"NEW"}
# ============================================================
$execute unless data storage anima_ultima:teams teams.$(id) run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"El equipo '$(id)' no existe (revisa mayúsculas/minúsculas).","color":"red"}]
$execute unless data storage anima_ultima:teams teams.$(id) run return 0

$data modify storage anima_ultima:teams _perm_check.team_id set value "$(id)"
function anima_ultima:teams/check_perm with storage anima_ultima:teams _perm_check
execute if score #has_perm au_data matches 0 run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"No tienes permiso para modificar este equipo.","color":"red"}]
execute if score #has_perm au_data matches 0 run return 0

$data modify storage anima_ultima:teams teams.$(id).abbr set value "$(abbr)"
$function anima_ultima:teams/apply_style with storage anima_ultima:teams teams.$(id)
$tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"Abreviatura de $(id) actualizada a [$(abbr)].","color":"green"}]