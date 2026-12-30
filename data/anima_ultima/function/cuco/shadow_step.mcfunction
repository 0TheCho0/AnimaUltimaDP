# ============================================================
# Paso Sombrío (Shadow Step) Teleport for El Cuco
# ============================================================

# Resetear cooldown del Paso Sombrío (10s / 200 ticks) y sortear nuevo rango (10..20)
scoreboard players set @s au_data 0
execute store result score @s au_cuco_range run random value 10..20

# Efectos en la posición de salida
particle minecraft:large_smoke ~ ~1 ~ 0.4 0.7 0.4 0.05 30
particle minecraft:reverse_portal ~ ~1 ~ 0.4 0.7 0.4 0.08 25
particle minecraft:soul_fire_flame ~ ~0.5 ~ 0.3 0.5 0.3 0.02 15
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1.5 0.5
playsound minecraft:entity.wither.shoot hostile @a ~ ~ ~ 1.2 0.7

# Teletransportarse exactamente al lado del jugador objetivo mirando hacia él
execute at @p[gamemode=!creative,gamemode=!spectator] run tp @s ~ ~ ~ facing entity @p

# Efectos en la posición de llegada
execute at @s run particle minecraft:large_smoke ~ ~1 ~ 0.4 0.7 0.4 0.05 30
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.4 0.7 0.4 0.08 25
execute at @s run playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1.5 0.6
execute at @s run playsound anima_ultima:cuco.attacks hostile @a ~ ~ ~ 2.0 1.0
