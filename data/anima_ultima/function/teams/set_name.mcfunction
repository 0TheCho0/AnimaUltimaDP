# ============================================================
# Macro: Modify a team's full name
# Usage: /function anima_ultima:teams/set_name {id:"lobos",name:"Nuevo Nombre"}
# ============================================================
$execute unless data storage anima_ultima:teams teams.$(id) run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"El equipo '$(id)' no existe (revisa mayúsculas/minúsculas).","color":"red"}]
$execute unless data storage anima_ultima:teams teams.$(id) run return 0

$data modify storage anima_ultima:teams _perm_check.team_id set value "$(id)"
function anima_ultima:teams/check_perm with storage anima_ultima:teams _perm_check
execute if score #has_perm au_data matches 0 run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"No tienes permiso para modificar este equipo.","color":"red"}]
execute if score #has_perm au_data matches 0 run return 0

$data modify storage anima_ultima:teams teams.$(id).name set value "$(name)"
$function anima_ultima:teams/apply_style with storage anima_ultima:teams teams.$(id)
$tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"Nombre de $(id) actualizado a $(name).","color":"green"}]