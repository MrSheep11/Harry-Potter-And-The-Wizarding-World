$execute store result score #cd.offset cooldown_api run data get storage hpww:cooldown_api $(path)
scoreboard players operation #cd.offset cooldown_api -= #cd.anchor cooldown_api
scoreboard players operation #cd.wait cooldown_api > #cd.offset cooldown_api
