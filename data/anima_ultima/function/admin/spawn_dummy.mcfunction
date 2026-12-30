# ============================================================
# Admin helper: Spawn an immortal Test Dummy at executor's position
# Mobs target it like a player; displays hit damage and 5s-idle DPS
# ============================================================
scoreboard players add #next_dummy_id au_data 1

summon minecraft:iron_golem ~ ~ ~ {NoAI:1b,Silent:1b,PersistenceRequired:1b,Health:1024.0f,CustomName:"Muñeco de Pruebas",CustomNameVisible:0b,Tags:["au_dummy","au_dummy_new","au_day11_checked"]}
summon minecraft:text_display ~ ~3.2 ~ {billboard:"center",background:1073741824,text:{text:"Muñeco de Pruebas",color:"gray"},Tags:["au_dummy_display","au_dummy_display_new"]}

attribute @e[type=minecraft:iron_golem,tag=au_dummy_new,limit=1] minecraft:max_health base set 1024.0
attribute @e[type=minecraft:iron_golem,tag=au_dummy_new,limit=1] minecraft:knockback_resistance base set 1.0
data modify entity @e[type=minecraft:iron_golem,tag=au_dummy_new,limit=1] Health set value 1024.0f

scoreboard players operation @e[type=minecraft:iron_golem,tag=au_dummy_new,limit=1] au_dummy_id = #next_dummy_id au_data
scoreboard players set @e[type=minecraft:iron_golem,tag=au_dummy_new,limit=1] au_dummy_dmg 0
scoreboard players set @e[type=minecraft:iron_golem,tag=au_dummy_new,limit=1] au_dummy_ticks 0
scoreboard players set @e[type=minecraft:iron_golem,tag=au_dummy_new,limit=1] au_dummy_no_hit 0
scoreboard players set @e[type=minecraft:iron_golem,tag=au_dummy_new,limit=1] au_dummy_active 0

scoreboard players operation @e[type=minecraft:text_display,tag=au_dummy_display_new,limit=1] au_dummy_id = #next_dummy_id au_data

tag @e[type=minecraft:iron_golem,tag=au_dummy_new] remove au_dummy_new
tag @e[type=minecraft:text_display,tag=au_dummy_display_new] remove au_dummy_display_new

tellraw @s [{"text":"[AnimaUltima] ","color":"red","bold":true},{"text":"Muñeco de pruebas invocado.","color":"green"}]