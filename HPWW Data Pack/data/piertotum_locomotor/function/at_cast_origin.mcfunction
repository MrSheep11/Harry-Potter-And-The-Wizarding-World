# Run as and at the player; only the command position changes.
$execute unless score @s piertotum_locomotor.config.player_animations_enabled matches 1 run return run function $(function)
$execute unless score @s piertotum_locomotor.rig_active matches 1 run return run function $(function)
# An active rig without a body is being torn down. Never cast a second time from the seat.
execute unless score @s pi.camera.id matches 1.. run return fail
scoreboard players operation #caster pi.camera.id = @s pi.camera.id
tag @s add piertotum.cast_runner
$execute as @e[type=minecraft:mannequin,tag=piertotum.body,distance=..12] if score @s pi.camera.id = #caster pi.camera.id positioned as @s as @a[tag=piertotum.cast_runner,limit=1] rotated as @s anchored feet run return run function piertotum_locomotor:private/casting/cast {function:"$(function)"}
tag @s remove piertotum.cast_runner
return fail
