execute if entity @s[tag=hpww.trail.dynamic_light] run function hpww:main/spells/function/api/spell_trails/private/light/remove with entity @s data
tag @s add trail_entity_checker
function hpww:main/spells/function/api/spell_trails/private/trail_end_function with storage hpww:trail_storage out.trail_end_function
playsound minecraft:block.creaking_heart.step master @a[distance=..20] ~ ~ ~ 3
kill @s
