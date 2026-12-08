$execute store result score #cd.legacy_duration cooldown_api run data get storage hpww:cooldown_api legacy.entry.$(source)
execute if score #cd.legacy_duration cooldown_api matches ..0 run return 0
scoreboard players operation #cd.legacy_duration cooldown_api < #max_ticks cooldown_api
scoreboard players operation #cd.until cooldown_api = #cd.now cooldown_api
$execute store result storage hpww:cooldown_api work.entry.$(target).until int 1 run scoreboard players operation #cd.until cooldown_api += #cd.legacy_duration cooldown_api
