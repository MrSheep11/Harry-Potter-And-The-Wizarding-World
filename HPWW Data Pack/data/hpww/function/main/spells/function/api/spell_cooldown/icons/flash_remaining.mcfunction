execute store result score #cd.flash cooldown_api run data get storage hpww:cooldown_api work.entry.selection.until
scoreboard players operation #cd.flash cooldown_api -= #cd.now cooldown_api
execute if score #cd.flash cooldown_api matches 1.. run scoreboard players operation #cd.redraw cooldown_api < #cd.flash cooldown_api
