# ============================================================
# Admin helper: List all Day & Soul milestones and their status
# ============================================================
tellraw @s ["",{"text":"=== [ ANUNCIOS: DÍAS Y ALMAS ] ===\n","color":"gold","bold":true}]
tellraw @s [{"text":"📅 Día actual: ","color":"gray"},{"score":{"name":"#day","objective":"au_data"},"color":"yellow","bold":true},{"text":"  |  ☠ Almas: ","color":"gray"},{"score":{"name":"#total_deaths","objective":"au_data"},"color":"red","bold":true}]

tellraw @s [{"text":"\n--- Por Días ---","color":"aqua","bold":true}]

# Día 1
tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"Día 1: ","color":"yellow","bold":true},{"text":"Inicio de Anima Ultima (muerte permanente).","color":"white"}]

# Día 3
execute if score #day au_data matches 3.. run tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"Día 3: ","color":"yellow","bold":true},{"text":"Vaho Demoníaco (las muertes activan/extienden la tormenta).","color":"white"}]
execute if score #day au_data matches ..2 run tellraw @s [{"text":"[✗] ","color":"dark_gray","bold":true},{"text":"Día 3: ","color":"gray","bold":true},{"text":"Vaho Demoníaco (las muertes activan/extienden la tormenta).","color":"dark_gray"}]

# Día 9
execute if score #day au_data matches 9.. run tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"Día 9: ","color":"yellow","bold":true},{"text":"Artrópodos con Resistencia II + efecto aleatorio (+1 en tormenta).","color":"white"}]
execute if score #day au_data matches ..8 run tellraw @s [{"text":"[✗] ","color":"dark_gray","bold":true},{"text":"Día 9: ","color":"gray","bold":true},{"text":"Artrópodos con Resistencia II + efecto aleatorio (+1 en tormenta).","color":"dark_gray"}]

# Día 11
execute if score #day au_data matches 11.. run tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"Día 11: ","color":"yellow","bold":true},{"text":"20% sueño, spawn en luz <= 7, equipo encantado y Fuerza I.","color":"white"}]
execute if score #day au_data matches ..10 run tellraw @s [{"text":"[✗] ","color":"dark_gray","bold":true},{"text":"Día 11: ","color":"gray","bold":true},{"text":"20% sueño, spawn en luz <= 7, equipo encantado y Fuerza I.","color":"dark_gray"}]

# Día 12
execute if score #day au_data matches 12.. run tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"Día 12: ","color":"yellow","bold":true},{"text":"Araña Madre + Bebés (x0.30 daño), Equipos de 3 (sin compartir), Pillagers con Tótem (0.05% drop).","color":"white"}]
execute if score #day au_data matches ..11 run tellraw @s [{"text":"[✗] ","color":"dark_gray","bold":true},{"text":"Día 12: ","color":"gray","bold":true},{"text":"Araña Madre + Bebés (x0.30 daño), Equipos de 3 (sin compartir), Pillagers con Tótem (0.05% drop).","color":"dark_gray"}]

tellraw @s [{"text":"\n--- Por Almas Obtenidas ---","color":"red","bold":true}]

# 4 Almas
execute if score #total_deaths au_data matches 4.. run tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"4 Almas: ","color":"red","bold":true},{"text":"Despertar del Chupacabras (al matar animales de granja).","color":"white"}]
execute if score #total_deaths au_data matches ..3 run tellraw @s [{"text":"[✗] ","color":"dark_gray","bold":true},{"text":"4 Almas: ","color":"gray","bold":true},{"text":"Despertar del Chupacabras (al matar animales de granja).","color":"dark_gray"}]

# 7 Almas
execute if score #total_deaths au_data matches 7.. run tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"7 Almas: ","color":"red","bold":true},{"text":"Despertar de El Cuco (camas / insomnio nocturno).","color":"white"}]
execute if score #total_deaths au_data matches ..6 run tellraw @s [{"text":"[✗] ","color":"dark_gray","bold":true},{"text":"7 Almas: ","color":"gray","bold":true},{"text":"Despertar de El Cuco (camas / insomnio nocturno).","color":"dark_gray"}]

# 9 Almas
execute if score #total_deaths au_data matches 9.. run tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"9 Almas: ","color":"red","bold":true},{"text":"Despertar de las Ciguapas (cabeza girada, Velocidad III y Fuerza II).","color":"white"}]
execute if score #total_deaths au_data matches ..8 run tellraw @s [{"text":"[✗] ","color":"dark_gray","bold":true},{"text":"9 Almas: ","color":"gray","bold":true},{"text":"Despertar de las Ciguapas (cabeza girada, Velocidad III y Fuerza II).","color":"dark_gray"}]

# 13 Almas
execute if score #total_deaths au_data matches 13.. run tellraw @s [{"text":"[✓] ","color":"green","bold":true},{"text":"13 Almas: ","color":"red","bold":true},{"text":"Los Robagallinas (1/20 en mobs hostiles sobre pollo Vel III / Res III).","color":"white"}]
execute if score #total_deaths au_data matches ..12 run tellraw @s [{"text":"[✗] ","color":"dark_gray","bold":true},{"text":"13 Almas: ","color":"gray","bold":true},{"text":"Los Robagallinas (1/20 en mobs hostiles sobre pollo Vel III / Res III).","color":"dark_gray"}]

# Umbrales extra de tormenta
tellraw @s [{"text":"[•] ","color":"gold","bold":true},{"text":"19 / 26 / 33 / 39 / 46 Almas: ","color":"gold","bold":true},{"text":"Aumentan los umbrales de duración de la tormenta demoníaca.","color":"gray"}]
tellraw @s [{"text":"==================================","color":"gold","bold":true}]
