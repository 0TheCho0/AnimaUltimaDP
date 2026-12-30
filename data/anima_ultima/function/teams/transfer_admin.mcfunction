# ============================================================
# Macro: Transfer Team Admin role to another online player
# Usage: /function anima_ultima:teams/transfer_admin {id:"lobos",player:"Alex"}
# ============================================================
$execute unless data storage anima_ultima:teams teams.$(id) run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"El equipo '$(id)' no existe (revisa mayúsculas/minúsculas).","color":"red"}]
$execute unless data storage anima_ultima:teams teams.$(id) run return 0

$data modify storage anima_ultima:teams _perm_check.team_id set value "$(id)"
function anima_ultima:teams/check_perm with storage anima_ultima:teams _perm_check
execute if score #has_perm au_data matches 0 run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"No tienes permiso para transferir la administración de este equipo.","color":"red"}]
execute if score #has_perm au_data matches 0 run return 0

$execute unless entity @a[name=$(player)] run tellraw @s [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"El jugador '$(player)' debe estar conectado para recibir la administración.","color":"red"}]
$execute unless entity @a[name=$(player)] run return 0

$execute store result storage anima_ultima:teams teams.$(id).admin_u0 int 1 run data get entity @a[name=$(player),limit=1] UUID[0]
$execute store result storage anima_ultima:teams teams.$(id).admin_u1 int 1 run data get entity @a[name=$(player),limit=1] UUID[1]
$tellraw @a [{"text":"[Equipos] ","color":"gold","bold":true},{"text":"$(player)","color":"aqua","bold":true},{"text":" ahora es el administrador del equipo $(id).","color":"yellow"}]