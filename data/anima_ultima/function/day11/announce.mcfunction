# ============================================================
# Day 11 Announcement & Gamerule Update
# ============================================================
scoreboard players set #day11_announced au_data 1
gamerule players_sleeping_percentage 20

playsound minecraft:ambient.cave ambient @a ~ ~ ~ 1000 0.7
playsound minecraft:entity.wither.spawn ambient @a ~ ~ ~ 0.5 0.6

tellraw @a ["",{"text":"☠ ","color":"dark_red","bold":true},{"text":"[Día 11] ","color":"red","bold":true},{"text":"La oscuridad ya no retrocede ante la luz y las huestes se arman para la guerra.\n","color":"gold","italic":true},{"text":"• Solo el 20% de los jugadores activos debe dormir para pasar la noche.\n• Los mobs hostiles ahora aparecen en nivel de luz 7 o menor.\n• Mayor probabilidad de herramientas/armaduras encantadas y todos poseen al menos Fuerza 1.","color":"yellow","italic":true}]
