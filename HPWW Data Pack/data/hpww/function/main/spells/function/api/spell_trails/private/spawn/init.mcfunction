data modify entity @s data set from storage hpww:trail_spawn input
tag @s add hpww.trail
tag @s add spell_trail
execute if data storage hpww:trail_spawn input{dynamic_light:1} run tag @s add hpww.trail.dynamic_light
$tag @s add trail_color_$(color)
rotate @s ~ ~
$scoreboard players set @s spell_trail_life_ticks $(life)
$scoreboard players set @s spell_trail_speed $(speed)
scoreboard players operation @s spell_trail_speed > #hpww.trail.zero spell_trail_motion
scoreboard players operation @s spell_trail_speed < #hpww.trail.max_speed spell_trail_motion
execute if entity @s[tag=hpww.trail.dynamic_light] run function hpww:main/spells/function/api/spell_trails/private/light/spawn
