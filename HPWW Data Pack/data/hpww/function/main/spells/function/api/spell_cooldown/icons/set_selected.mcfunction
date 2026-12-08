execute unless entity @s[type=minecraft:player] run return fail
$execute unless data storage hpww:gobal_spell_data "$(spell)".Keys run return fail
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
$data modify storage hpww:cooldown_api args set value {selected:$(selected)}
function hpww:main/spells/function/api/spell_cooldown/state/context
function hpww:main/spells/function/api/spell_cooldown/state/select_or_create with storage hpww:cooldown_api context
execute store result score #cd.selected cooldown_api run data get storage hpww:cooldown_api args.selected
execute if score #cd.selected cooldown_api matches 1.. run data modify storage hpww:cooldown_api work.entry.selection set value {constant:1b}
execute unless score #cd.selected cooldown_api matches 1.. run data remove storage hpww:cooldown_api work.entry.selection
function hpww:main/spells/function/api/spell_cooldown/state/commit with storage hpww:cooldown_api context
return run function hpww:main/spells/function/api/spell_cooldown/icons/show_immediately
