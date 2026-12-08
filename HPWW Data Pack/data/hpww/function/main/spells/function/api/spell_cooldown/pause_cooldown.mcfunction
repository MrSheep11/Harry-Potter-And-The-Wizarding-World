execute unless entity @s[type=minecraft:player] run return fail
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
$data modify storage hpww:cooldown_api args set value {amount:$(pause_mode),global:$(global)}
scoreboard players set #cd.mode cooldown_api 1
execute unless data storage hpww:cooldown_api args{amount:"constant"} run scoreboard players set #cd.mode cooldown_api 2
execute if score #cd.mode cooldown_api matches 2 run function hpww:main/spells/function/api/spell_cooldown/state/round_amount
return run function hpww:main/spells/function/api/spell_cooldown/pause/change
