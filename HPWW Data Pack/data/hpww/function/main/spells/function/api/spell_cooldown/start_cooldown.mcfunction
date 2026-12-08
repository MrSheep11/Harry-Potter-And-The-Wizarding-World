execute unless entity @s[type=minecraft:player] run return fail
$execute unless data storage hpww:gobal_spell_data "$(spell)".Keys run return fail
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
$data modify storage hpww:cooldown_api args set value {amount:$(time)}
function hpww:main/spells/function/api/spell_cooldown/state/context
$data modify storage hpww:cooldown_api work.entry set value {spell:"$(spell)"}
function hpww:main/spells/function/api/spell_cooldown/state/round_amount
scoreboard players operation #cd.left cooldown_api = #cd.amount cooldown_api
scoreboard players operation #cd.left cooldown_api > #0 cooldown_api
execute if score #cd.left cooldown_api matches 0 run function hpww:main/spells/function/api/spell_cooldown/state/remove with storage hpww:cooldown_api context
execute if score #cd.left cooldown_api matches 0 run return run function hpww:main/spells/function/api/spell_cooldown/state/mark_display
execute store result storage hpww:cooldown_api work.entry.duration int 1 run scoreboard players get #cd.left cooldown_api
function hpww:main/spells/function/api/spell_cooldown/state/stamp
function hpww:main/spells/function/api/spell_cooldown/state/commit with storage hpww:cooldown_api context
function hpww:main/spells/function/api/spell_cooldown/state/mark_display
return 1
