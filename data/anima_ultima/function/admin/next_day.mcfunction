# ============================================================
# Admin helper: Advance #day by 1
# ============================================================
scoreboard players add #day au_data 1

playsound minecraft:entity.experience_orb.pickup master @a ~ ~ ~ 1 0.8
tellraw @a ["",{"text":"[","color":"dark_red","bold":true},{"text":"AnimaUltima","color":"red","bold":true},{"text":"] ","color":"dark_red","bold":true},{"text":"Se ha avanzado al ","color":"gold"},{"text":"Día ","color":"yellow","bold":true},{"score":{"name":"#day","objective":"au_data"},"color":"yellow","bold":true},{"text":".","color":"gold"}]

# Anuncio informativo si se alcanza el Día 3 (Vaho Demoníaco)
execute if score #day au_data matches 3 run tellraw @a ["",{"text":"☠ ","color":"dark_red","bold":true},{"text":"[Día 3] ","color":"red","bold":true},{"text":"El Vaho Demoníaco ha despertado: cada muerte desatará o extenderá una tormenta.","color":"gold","italic":true}]
