# Public read result, private per-player clock, and stable storage owner.
scoreboard objectives add cooldown_api dummy
scoreboard objectives add hpww.cd.clock dummy
scoreboard objectives add hpww.cd.owner dummy
# Kept for the one-time legacy import and older versions of add_spell.py.
scoreboard objectives add cooldown_api_active dummy
scoreboard players set #0 cooldown_api 0
scoreboard players set #1 cooldown_api 1
scoreboard players set #-1 cooldown_api -1
scoreboard players set #20 cooldown_api 20
scoreboard players set #25 cooldown_api 25
scoreboard players set #max_seconds cooldown_api 4000000
scoreboard players set #min_seconds cooldown_api -4000000
scoreboard players set #max_ticks cooldown_api 80000000
