# ============================================================
# Convert biped mob into a Ciguapa variant
# Features:
# - Cabeza girada 180 grados (Backwards Player Head con textura invertida)
# - Velocidad 3 (Speed III / amplifier 2)
# - Fuerza 2 (Strength II / amplifier 1)
# ============================================================

# Paso 1: Asignar etiqueta Ciguapa
tag @s add au_ciguapa

# Paso 2: Asignar nombre (formato legacy como El Cuco y Chupacabras: §4§l)
data modify entity @s CustomName set value '\u00A74\u00A7lCiguapa'
data modify entity @s CustomNameVisible set value 1b

# Paso 3: Equipar cabeza girada 180° propia de cada mob (Resource Pack AnimaUltimaRP)
function anima_ultima:ciguapa/equip_head

# Paso 4: Aplicar buffs (Velocidad 3 y Fuerza 2)
# En Minecraft: amplifier 2 = Nivel 3 (Speed III), amplifier 1 = Nivel 2 (Strength II)
effect give @s speed infinite 6 true
effect give @s strength infinite 2 true

# Efectos visuales tenebrosos de transformación
particle minecraft:soul ~ ~1 ~ 0.3 0.4 0.3 0.02 12
particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.4 0.3 0.05 10
