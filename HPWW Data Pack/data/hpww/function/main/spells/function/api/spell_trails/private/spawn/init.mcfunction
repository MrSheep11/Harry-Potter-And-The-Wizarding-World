data modify entity @s data set from storage hpww:trail_spawn input
tag @s add hpww.trail
tag @s add spell_trail
$tag @s add trail_color_$(color)
rotate @s ~ ~
$scoreboard players set @s spell_trail_life_ticks $(life)
$scoreboard players set @s spell_trail_speed $(speed)
scoreboard players operation @s spell_trail_speed > #hpww.trail.zero spell_trail_motion
scoreboard players operation @s spell_trail_speed < #hpww.trail.max_speed spell_trail_motion
