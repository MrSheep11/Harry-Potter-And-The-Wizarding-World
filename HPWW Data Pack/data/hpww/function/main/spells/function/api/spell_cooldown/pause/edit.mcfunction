$execute if score #cd.mode cooldown_api matches 0 run return run data remove storage hpww:cooldown_api $(path)
$execute if score #cd.mode cooldown_api matches 1 run return run data modify storage hpww:cooldown_api $(path).constant set value 1b
$execute if score #cd.amount cooldown_api matches ..0 unless data storage hpww:cooldown_api $(path).constant run return run data remove storage hpww:cooldown_api $(path)
$execute if score #cd.amount cooldown_api matches ..0 run return run data remove storage hpww:cooldown_api $(path).until
scoreboard players operation #cd.until cooldown_api = #cd.now cooldown_api
$execute store result storage hpww:cooldown_api $(path).until int 1 run scoreboard players operation #cd.until cooldown_api += #cd.amount cooldown_api
