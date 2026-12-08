function hpww:main/spells/function/api/spell_cooldown/state/context
function hpww:main/spells/function/api/spell_cooldown/state/clear_owner with storage hpww:cooldown_api context
scoreboard players set @s cooldown_api 0
scoreboard players set @s protego_spell_wheel_value 4
function hpww:main/spellwheel/wheel/function/cache/queue_refresh
