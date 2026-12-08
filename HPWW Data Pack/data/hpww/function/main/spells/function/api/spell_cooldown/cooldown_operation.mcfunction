execute unless entity @s[type=minecraft:player] run return fail
$execute unless data storage hpww:gobal_spell_data "$(spell)".Keys run return fail
$data modify storage hpww:cooldown_api args set value {operation:"$(operation)",amount:$(value)}
execute unless data storage hpww:cooldown_api args{operation:"addition"} unless data storage hpww:cooldown_api args{operation:"subtraction"} run return fail
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
function hpww:main/spells/function/api/spell_cooldown/state/context
function hpww:main/spells/function/api/spell_cooldown/state/select_or_create with storage hpww:cooldown_api context
function hpww:main/spells/function/api/spell_cooldown/state/remaining
scoreboard players operation #cd.left cooldown_api > #0 cooldown_api
execute store result score #cd.duration cooldown_api run data get storage hpww:cooldown_api work.entry.duration
execute if score #cd.left cooldown_api matches 0 run scoreboard players set #cd.duration cooldown_api 0
function hpww:main/spells/function/api/spell_cooldown/state/round_amount
execute if data storage hpww:cooldown_api args{operation:"subtraction"} run scoreboard players operation #cd.amount cooldown_api *= #-1 cooldown_api
scoreboard players operation #cd.left cooldown_api += #cd.amount cooldown_api
scoreboard players operation #cd.left cooldown_api > #0 cooldown_api
scoreboard players operation #cd.left cooldown_api < #max_ticks cooldown_api
execute if score #cd.duration cooldown_api matches ..0 store result storage hpww:cooldown_api work.entry.duration int 1 run scoreboard players get #cd.left cooldown_api
data remove storage hpww:cooldown_api work.entry.selection
function hpww:main/spells/function/api/spell_cooldown/state/stamp
function hpww:main/spells/function/api/spell_cooldown/state/commit with storage hpww:cooldown_api context
function hpww:main/spells/function/api/spell_cooldown/state/mark_display
return 1
