# Setup Scoreboards
scoreboard objectives add au_deaths deathCount "Muertes"
scoreboard objectives add au_data dummy "Anima Ultima Data"
scoreboard objectives add au_status dummy "Estado Jugador"
scoreboard objectives add au_block_shield custom:minecraft.damage_blocked_by_shield "Escudo Bloqueado"
scoreboard objectives add au_damage_taken custom:minecraft.damage_taken "Dano Recibido"
scoreboard objectives add au_cuco_cd dummy "Cuco CD"
scoreboard objectives add au_time_rest custom:minecraft.time_since_rest "Tiempo sin dormir"
scoreboard objectives add au_cuco_spawn_cd dummy "Cuco Spawn CD"
scoreboard objectives add au_cuco_sound dummy "Cuco Sound Timer"
scoreboard objectives add au_cuco_range dummy "Cuco Teleport Range"
scoreboard objectives add au_ciguapa_lock dummy "Ciguapa Gaze Lock"
scoreboard objectives add au_ciguapa_id dummy "Ciguapa Entity ID"
scoreboard objectives add au_ciguapa_freeze dummy "Ciguapa Freeze Timer"
scoreboard objectives add au_arthropod_effect dummy "Arthropod Effect"
scoreboard objectives add au_uuid0 dummy "UUID0"
scoreboard objectives add au_team_id dummy "Team ID"
scoreboard objectives add au_madre_id dummy "Madre Spider ID"
scoreboard objectives add au_dummy_dmg dummy "Dummy Total Damage x100"
scoreboard objectives add au_dummy_ticks dummy "Dummy Combat Ticks"
scoreboard objectives add au_dummy_no_hit dummy "Dummy No-Hit Ticks"
scoreboard objectives add au_dummy_active dummy "Dummy Combat Active"
scoreboard objectives add au_dummy_id dummy "Dummy ID"

# Initialize global scores if not set
execute unless score #total_deaths au_data = #total_deaths au_data run scoreboard players set #total_deaths au_data 0
execute unless score #day au_data = #day au_data run scoreboard players set #day au_data 1
execute unless score #storm_ticks au_data = #storm_ticks au_data run scoreboard players set #storm_ticks au_data 0
execute unless score #storm_active au_data = #storm_active au_data run scoreboard players set #storm_active au_data 0
execute unless score #weather_sync au_data = #weather_sync au_data run scoreboard players set #weather_sync au_data 0
execute unless score #chupacabras_rng au_data = #chupacabras_rng au_data run scoreboard players set #chupacabras_rng au_data 0
execute unless score #cuco_rng au_data = #cuco_rng au_data run scoreboard players set #cuco_rng au_data 0
execute unless score #cuco_night_timer au_data = #cuco_night_timer au_data run scoreboard players set #cuco_night_timer au_data 0
execute unless score #ciguapa_rng au_data = #ciguapa_rng au_data run scoreboard players set #ciguapa_rng au_data 0
execute unless score #next_ciguapa_id au_data = #next_ciguapa_id au_data run scoreboard players set #next_ciguapa_id au_data 0
execute unless score #day9_announced au_data = #day9_announced au_data run scoreboard players set #day9_announced au_data 0
execute unless score #day11_announced au_data = #day11_announced au_data run scoreboard players set #day11_announced au_data 0
execute unless score #day11_spawn_timer au_data = #day11_spawn_timer au_data run scoreboard players set #day11_spawn_timer au_data 0
execute unless score #day11_rng au_data = #day11_rng au_data run scoreboard players set #day11_rng au_data 0
execute unless score #robagallinas_rng au_data = #robagallinas_rng au_data run scoreboard players set #robagallinas_rng au_data 0
execute unless score #day12_announced au_data = #day12_announced au_data run scoreboard players set #day12_announced au_data 0
execute unless score #day12_rng au_data = #day12_rng au_data run scoreboard players set #day12_rng au_data 0
execute unless score #next_madre_id au_data = #next_madre_id au_data run scoreboard players set #next_madre_id au_data 0
execute unless score #next_dummy_id au_data = #next_dummy_id au_data run scoreboard players set #next_dummy_id au_data 0
execute unless score #next_team_num_id au_data = #next_team_num_id au_data run scoreboard players set #next_team_num_id au_data 16
