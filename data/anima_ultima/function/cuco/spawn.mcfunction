# ============================================================
# Summon El Cuco (Wither Skeleton con Guadaña de Netherita)
# Stats: 40 HP, Escala 0.83 (tamaño de esqueleto blanco), Daño base 12.0
# Armadura: Casco y Pechera de cuero tintados de negro, Full Prot 4, sin drop
# Sonidos personalizados: cuco.spawns, cuco.attacks, cuco.hurt, cuco.death
# ============================================================

# Paso 1: Interrumpir el sueño del jugador inmediatamente si estaba acostado
execute as @p[distance=..5,nbt={Sleeping:1b}] at @s run tp @s ~ ~ ~

# Paso 2: Invocar Wither Skeleton con Guadaña de Netherita, armadura de cuero negra y 40 HP iniciales
summon wither_skeleton ~ ~ ~ {Health:40.0f,Silent:1b,Attributes:[{id:"minecraft:max_health",base:40.0},{id:"minecraft:scale",base:0.83},{id:"minecraft:attack_damage",base:12.0},{id:"minecraft:movement_speed",base:0.30}],CustomName:'\u00A74\u00A7lEl Cuco',CustomNameVisible:1b,PersistenceRequired:1b,drop_chances:{mainhand:0.0f,offhand:0.0f,head:0.0f,chest:0.0f,legs:0.0f,feet:0.0f},Tags:["au_cuco","au_cuco_new"]}

# Paso 3: Equipar Guadaña de Netherite y armadura de cuero negra irrompibles mediante item replace (100% fiable)
item replace entity @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] weapon.mainhand with minecraft:netherite_hoe[custom_name={text:"Guada\u00F1a de Netherita",color:"dark_purple",italic:false},unbreakable={}]
item replace entity @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] armor.head with minecraft:leather_helmet[dyed_color=0,enchantments={"minecraft:protection":4},unbreakable={}]
item replace entity @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] armor.chest with minecraft:leather_chestplate[dyed_color=0,enchantments={"minecraft:protection":4},unbreakable={}]
item replace entity @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] armor.legs with minecraft:air
item replace entity @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] armor.feet with minecraft:air
data modify entity @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] drop_chances set value {mainhand:0.0f,offhand:0.0f,head:0.0f,chest:0.0f,legs:0.0f,feet:0.0f}

# Activar cooldown de spawn de 3 minutos (3600 ticks) en el jugador
execute if entity @s[type=player] run scoreboard players set @s au_cuco_spawn_cd 3600
scoreboard players set @p[distance=..16] au_cuco_spawn_cd 3600

# Paso 4: Configurar atributos (Escala a tamaño de esqueleto blanco, 8.0 de daño base físico)
attribute @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] minecraft:scale base set 0.83
attribute @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] minecraft:attack_damage base set 8.0
attribute @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] minecraft:movement_speed base set 0.30
attribute @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] minecraft:max_health base set 40.0

# Curar a vida máxima mediante data modify e inicializar temporizador de sonido y rango
execute as @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] run data modify entity @s Health set value 40.0f
scoreboard players set @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] au_cuco_sound 0
execute store result score @e[type=wither_skeleton,tag=au_cuco_new,limit=1,sort=nearest] au_cuco_range run random value 10..20

# Paso 5: Quitar etiqueta temporal
tag @e[type=wither_skeleton,tag=au_cuco_new] remove au_cuco_new

# Efectos visuales y sonido personalizado de aparición
particle minecraft:large_smoke ~ ~0.5 ~ 0.5 0.5 0.5 0.05 40
particle minecraft:soul_fire_flame ~ ~0.5 ~ 0.4 0.4 0.4 0.02 20
particle minecraft:reverse_portal ~ ~1 ~ 0.4 0.6 0.4 0.08 30
playsound anima_ultima:cuco.spawns hostile @a ~ ~ ~ 2 1
playsound minecraft:ambient.soul_sand_valley.mood hostile @a ~ ~ ~ 1.5 0.8

# Alerta en chat
tellraw @a[distance=..32] ["",{"text":"☠ ","color":"dark_red","bold":true},{"text":"[El Cuco] ","color":"red","bold":true},{"text":"¡Una figura oscura y huesuda emerge de las penumbras empuñando su guadaña!","color":"dark_red","italic":true}]
