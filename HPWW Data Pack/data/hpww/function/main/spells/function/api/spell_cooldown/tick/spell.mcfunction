$data modify storage hpww:cooldown_api legacy.spell set value "$(spell)"
$data modify storage hpww:cooldown_api legacy.entry set from storage pdb:main in.cooldowns."$(spell)"
$data modify storage hpww:cooldown_api work.entry set value {spell:"$(spell)",duration:0}
execute store result score #cd.left cooldown_api run data get storage hpww:cooldown_api legacy.entry.remaining
scoreboard players operation #cd.left cooldown_api > #0 cooldown_api
scoreboard players operation #cd.left cooldown_api < #max_ticks cooldown_api
function hpww:main/spells/function/api/spell_cooldown/state/stamp
execute store result score #cd.duration cooldown_api run data get storage hpww:cooldown_api legacy.entry.duration
execute if score #cd.duration cooldown_api matches ..0 run scoreboard players operation #cd.duration cooldown_api = #cd.left cooldown_api
execute store result storage hpww:cooldown_api work.entry.duration int 1 run scoreboard players operation #cd.duration cooldown_api < #max_ticks cooldown_api

execute if data storage hpww:cooldown_api legacy.entry{paused:1} run data modify storage hpww:cooldown_api work.entry.pause.constant set value 1b
execute if data storage hpww:cooldown_api legacy.entry.pause_timer run function hpww:main/spells/function/api/spell_cooldown/tick/import_until {source:"pause_timer",target:"pause"}
execute if data storage hpww:cooldown_api legacy.entry{selected:1} run function hpww:main/spells/function/api/spell_cooldown/tick/import_until {source:"selected_timer",target:"selection"}
execute if data storage hpww:cooldown_api legacy.entry{selected:1} unless data storage hpww:cooldown_api work.entry.selection.until run data modify storage hpww:cooldown_api work.entry.selection.constant set value 1b

execute if score #cd.left cooldown_api matches 0 unless data storage hpww:cooldown_api work.entry.pause unless data storage hpww:cooldown_api work.entry.selection run return 0
function hpww:main/spells/function/api/spell_cooldown/state/commit with storage hpww:cooldown_api legacy
