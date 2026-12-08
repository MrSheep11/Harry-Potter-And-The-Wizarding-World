execute unless entity @s[type=minecraft:player] run return fail
$execute unless data storage hpww:gobal_spell_data "$(spell)".Keys run return fail
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
$data modify storage hpww:cooldown_api args set value {ticks:$(ticks)}
function hpww:main/spells/function/api/spell_cooldown/state/context
execute store result score #cd.amount cooldown_api run data get storage hpww:cooldown_api args.ticks
execute unless score #cd.amount cooldown_api matches 1.. run return fail
scoreboard players operation #cd.amount cooldown_api < #max_ticks cooldown_api
function hpww:main/spells/function/api/spell_cooldown/state/select_or_create with storage hpww:cooldown_api context
function hpww:main/spells/function/api/spell_cooldown/state/remaining
# The flash does not extend the gameplay cooldown. Its visual fill starts at frame 1.
scoreboard players operation #cd.left cooldown_api -= #cd.amount cooldown_api
execute store result storage hpww:cooldown_api work.entry.duration int 1 run scoreboard players operation #cd.left cooldown_api > #1 cooldown_api
data modify storage hpww:cooldown_api work.entry.selection set value {}
scoreboard players operation #cd.until cooldown_api = #cd.now cooldown_api
execute store result storage hpww:cooldown_api work.entry.selection.until int 1 run scoreboard players operation #cd.until cooldown_api += #cd.amount cooldown_api
function hpww:main/spells/function/api/spell_cooldown/state/commit with storage hpww:cooldown_api context
return run function hpww:main/spells/function/api/spell_cooldown/icons/show_immediately
