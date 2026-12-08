# Save the current remaining ticks as an unpaused deadline at this anchor.
execute store result storage hpww:cooldown_api work.entry.anchor int 1 run scoreboard players get #cd.now cooldown_api
scoreboard players operation #cd.end cooldown_api = #cd.now cooldown_api
execute store result storage hpww:cooldown_api work.entry.end int 1 run scoreboard players operation #cd.end cooldown_api += #cd.left cooldown_api
