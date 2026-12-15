# ============================================================
# Day 9 Announcement: Los Artrópodos crecen en fuerza
# ============================================================
scoreboard players set #day9_announced au_data 1
playsound minecraft:ambient.cave ambient @a ~ ~ ~ 1000 0.75
playsound minecraft:entity.spider.ambient hostile @a ~ ~ ~ 1.5 0.6
tellraw @a ["",{"text":"☠ ","color":"dark_red","bold":true},{"text":"[Día 9] ","color":"red","bold":true},{"text":"Los Artrópodos crecen en fuerza, la influencia de las almas empieza a extenderse.\n","color":"gold","italic":true},{"text":"(Todos los artrópodos ahora tienen Resistencia 2 y uno de estos efectos: Fuerza 3 / Velocidad 3 / Salto 3 / Invisibilidad / Regeneración 3).","color":"yellow","italic":true}]
