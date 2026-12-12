execute unless score @s spell_trail_life_ticks matches 1.. run return run function hpww:main/spells/function/api/spell_trails/private/finish/expire
scoreboard players remove @s spell_trail_life_ticks 1
scoreboard players set #hpww.trail.outcome spell_trail_motion 0
function hpww:main/spells/function/api/spell_trails/private/move/advance with entity @s data
execute if entity @s[tag=hpww.trail.dynamic_light] at @s run function hpww:main/spells/function/api/spell_trails/private/light/update with entity @s data
execute if score #hpww.trail.outcome spell_trail_motion matches 1 at @s run return run function hpww:main/spells/function/api/spell_trails/private/finish/entity with storage hpww:trail_runtime contact
execute if score #hpww.trail.outcome spell_trail_motion matches 2 at @s run return run function hpww:main/spells/function/api/spell_trails/private/finish/expire
execute if score @s spell_trail_life_ticks matches 0 at @s run return run function hpww:main/spells/function/api/spell_trails/private/finish/expire
