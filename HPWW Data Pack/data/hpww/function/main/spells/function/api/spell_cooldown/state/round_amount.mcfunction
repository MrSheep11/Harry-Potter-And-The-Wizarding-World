# /data get floors; floor(-x) becomes ceil(x) after negating it.
execute store result score #cd.amount cooldown_api run data get storage hpww:cooldown_api args.amount -1
scoreboard players operation #cd.amount cooldown_api > #min_seconds cooldown_api
scoreboard players operation #cd.amount cooldown_api < #max_seconds cooldown_api
scoreboard players operation #cd.amount cooldown_api *= #-1 cooldown_api
scoreboard players operation #cd.amount cooldown_api *= #20 cooldown_api
