# The temporary parent tag is only present during this synchronous spawn.
data modify storage hpww:trail_spawn light.trail_uuid set from entity @s UUID
tag @s add hpww.trail.light_spawn
execute at @s summon minecraft:item_display run function hpww:main/spells/function/api/spell_trails/private/light/init with storage hpww:trail_spawn input
tag @s remove hpww.trail.light_spawn
