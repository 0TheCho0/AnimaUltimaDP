# ============================================================
# Handler when a player sleeps in a bed
# ============================================================

# Revoke advancement immediately so it can trigger on subsequent sleeps
advancement revoke @s only anima_ultima:sleep_in_bed

# Only trigger if Diablo has at least 7 souls / deaths
execute if score #total_deaths au_data matches 7.. run function anima_ultima:cuco/roll_chance

