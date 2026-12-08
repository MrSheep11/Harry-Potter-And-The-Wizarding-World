execute store result score #cd.global cooldown_api run data get storage hpww:cooldown_api args.global
function hpww:main/spells/function/api/spell_cooldown/state/context
execute if score #cd.global cooldown_api matches 1.. run return run function hpww:main/spells/function/api/spell_cooldown/pause/global with storage hpww:cooldown_api context
return run function hpww:main/spells/function/api/spell_cooldown/pause/spell with storage hpww:cooldown_api context
