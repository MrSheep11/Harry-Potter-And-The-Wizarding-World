# Both timed holds are relative to the same online clock and can overlap.
# Compare offsets from the anchor so a signed clock wrap does not flip deadlines.
execute store result score #cd.anchor cooldown_api run data get storage hpww:cooldown_api work.entry.anchor
scoreboard players operation #cd.left cooldown_api -= #cd.anchor cooldown_api
execute if data storage hpww:cooldown_api work.global.constant run return run scoreboard players set #cd.wait cooldown_api -1
execute if data storage hpww:cooldown_api work.entry.pause.constant run return run scoreboard players set #cd.wait cooldown_api -1
scoreboard players operation #cd.elapsed cooldown_api = #cd.now cooldown_api
scoreboard players operation #cd.elapsed cooldown_api -= #cd.anchor cooldown_api
execute if score #cd.elapsed cooldown_api matches ..-1 run return run scoreboard players set #cd.left cooldown_api 0
execute if data storage hpww:cooldown_api work.global.until run function hpww:main/spells/function/api/spell_cooldown/state/hold_offset {path:"work.global.until"}
execute if data storage hpww:cooldown_api work.entry.pause.until run function hpww:main/spells/function/api/spell_cooldown/state/hold_offset {path:"work.entry.pause.until"}
scoreboard players operation #cd.elapsed cooldown_api -= #cd.wait cooldown_api
scoreboard players operation #cd.wait cooldown_api = #0 cooldown_api
scoreboard players operation #cd.wait cooldown_api -= #cd.elapsed cooldown_api
scoreboard players operation #cd.wait cooldown_api > #0 cooldown_api
scoreboard players operation #cd.elapsed cooldown_api > #0 cooldown_api
scoreboard players operation #cd.left cooldown_api -= #cd.elapsed cooldown_api
