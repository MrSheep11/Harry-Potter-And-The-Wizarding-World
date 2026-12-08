execute unless entity @s[type=minecraft:player] run return fail
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
$data modify storage hpww:cooldown_api args set value {global:$(global)}
scoreboard players set #cd.mode cooldown_api 0
return run function hpww:main/spells/function/api/spell_cooldown/pause/change
