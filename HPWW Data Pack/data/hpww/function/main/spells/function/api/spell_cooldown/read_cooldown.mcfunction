execute unless entity @s[type=minecraft:player] run return fail
scoreboard players set @s cooldown_api 0
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
function hpww:main/spells/function/api/spell_cooldown/state/context
execute store result score #cd.found cooldown_api run function hpww:main/spells/function/api/spell_cooldown/state/select with storage hpww:cooldown_api context
execute unless score #cd.found cooldown_api matches 1 run return 0
function hpww:main/spells/function/api/spell_cooldown/state/remaining
execute if score #cd.left cooldown_api matches ..0 run return 0
scoreboard players operation @s cooldown_api = #cd.left cooldown_api
scoreboard players add @s cooldown_api 19
return run scoreboard players operation @s cooldown_api /= #20 cooldown_api
