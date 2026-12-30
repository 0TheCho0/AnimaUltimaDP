# ============================================================
# Day 12 Announcement & Team Setup
# ============================================================
scoreboard players set #day12_announced au_data 1

# Crear equipos base de 3 personas (equipo_1 .. equipo_16)
team add equipo_1
team modify equipo_1 color red
team add equipo_2
team modify equipo_2 color blue
team add equipo_3
team modify equipo_3 color green
team add equipo_4
team modify equipo_4 color yellow
team add equipo_5
team modify equipo_5 color light_purple
team add equipo_6
team modify equipo_6 color aqua
team add equipo_7
team modify equipo_7 color gold
team add equipo_8
team modify equipo_8 color dark_green
team add equipo_9
team modify equipo_9 color dark_aqua
team add equipo_10
team modify equipo_10 color dark_purple
team add equipo_11
team modify equipo_11 color dark_red
team add equipo_12
team modify equipo_12 color dark_blue
team add equipo_13
team modify equipo_13 color gray
team add equipo_14
team modify equipo_14 color white
team add equipo_15
team modify equipo_15 color dark_gray
team add equipo_16
team modify equipo_16 color black

playsound minecraft:ambient.cave ambient @a ~ ~ ~ 1000 0.65
playsound minecraft:entity.ender_dragon.growl ambient @a ~ ~ ~ 0.6 0.8

tellraw @a ["",{"text":"☠ ","color":"dark_red","bold":true},{"text":"[Día 12] ","color":"red","bold":true},{"text":"Las crías del abismo despiertan y los saqueadores desafían a la muerte.\n","color":"gold","italic":true},{"text":"• Araña Madre: al morir suelta de 2 a 3 Arañas Bebé (x0.30 de daño).\n• Equipos de 3: usa /team join equipo_1 <jugador> (hasta equipo_16). No se pueden compartir objetos fuera de tu equipo.\n• Pillagers: todos llevan un Tótem de la Inmortalidad equipado (0.05% de drop).","color":"yellow","italic":true}]
