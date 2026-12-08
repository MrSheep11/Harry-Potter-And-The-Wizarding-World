$execute if data storage pdb:main in.cooldowns{global_paused:1} run data modify storage hpww:cooldown_state players.p$(owner).pause.constant set value 1b
execute store result score #cd.legacy_duration cooldown_api run data get storage pdb:main in.cooldowns.global_pause_timer
execute if score #cd.legacy_duration cooldown_api matches ..0 run return 0
scoreboard players operation #cd.legacy_duration cooldown_api < #max_ticks cooldown_api
scoreboard players operation #cd.until cooldown_api = #cd.now cooldown_api
$execute store result storage hpww:cooldown_state players.p$(owner).pause.until int 1 run scoreboard players operation #cd.until cooldown_api += #cd.legacy_duration cooldown_api
