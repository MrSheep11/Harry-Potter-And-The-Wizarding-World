# Load the clock and current global hold once per API call or visible page.
execute unless score @s hpww.cd.owner matches 1.. run function hpww:main/spells/function/api/spell_cooldown/state/init_owner
execute store result storage hpww:cooldown_api context.owner int 1 run scoreboard players get @s hpww.cd.owner
scoreboard players operation #cd.now cooldown_api = @s hpww.cd.clock
function hpww:main/spells/function/api/spell_cooldown/state/global_snapshot with storage hpww:cooldown_api context
