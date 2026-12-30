# ============================================================
# Spawn 2 to 3 Arañas Bebé at Araña Madre death location
# ============================================================
execute store result score #day12_rng au_data run random value 2..3
summon minecraft:spider ~0.3 ~0.1 ~0.3 {CustomName:'\u00A7cAraña Bebé',CustomNameVisible:0b,Tags:["au_arana_bebe","au_day12_spider","au_rg_checked"]}
summon minecraft:spider ~-0.3 ~0.1 ~-0.3 {CustomName:'\u00A7cAraña Bebé',CustomNameVisible:0b,Tags:["au_arana_bebe","au_day12_spider","au_rg_checked"]}
execute if score #day12_rng au_data matches 3 run summon minecraft:spider ~ ~0.1 ~0.3 {CustomName:'\u00A7cAraña Bebé',CustomNameVisible:0b,Tags:["au_arana_bebe","au_day12_spider","au_rg_checked"]}

playsound minecraft:entity.spider.death hostile @a ~ ~ ~ 1 1.6
particle minecraft:poof ~ ~0.5 ~ 0.4 0.3 0.4 0.05 15
