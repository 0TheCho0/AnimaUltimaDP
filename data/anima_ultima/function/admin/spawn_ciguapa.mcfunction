# Manually spawn a Ciguapa at player position for testing
execute as @s at @s run summon zombie ~ ~ ~ {Tags:["au_ciguapa","au_checked","au_ciguapa_new"]}
execute as @e[tag=au_ciguapa_new] run function anima_ultima:ciguapa/convert
tag @e[tag=au_ciguapa_new] remove au_ciguapa_new
