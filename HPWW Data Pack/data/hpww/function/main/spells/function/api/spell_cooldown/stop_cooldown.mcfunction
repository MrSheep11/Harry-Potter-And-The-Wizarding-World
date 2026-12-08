execute unless entity @s[type=minecraft:player] run return fail
$execute unless data storage hpww:gobal_spell_data "$(spell)".Keys run return fail
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
$data modify storage hpww:cooldown_api args set value {trigger:"$(trigger_function)"}
function hpww:main/spells/function/api/spell_cooldown/state/context
function hpww:main/spells/function/api/spell_cooldown/state/remove with storage hpww:cooldown_api context
function hpww:main/spells/function/api/spell_cooldown/state/mark_display
$execute unless data storage hpww:cooldown_api args{trigger:"none"} at @s run function $(trigger_function)
return 1
