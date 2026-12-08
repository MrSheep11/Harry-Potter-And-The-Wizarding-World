function hpww:main/spellwheel/wheel/function/cache/refresh_if_dirty
function hpww:main/spells/function/api/spell_cooldown/state/context
scoreboard players operation #cd.page cooldown_api = @s SelectedSlot
execute store result storage hpww:cooldown_api context.page int 1 run scoreboard players add #cd.page cooldown_api 1
function hpww:main/spellwheel/wheel/function/display/page with storage hpww:cooldown_api context
