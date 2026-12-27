execute unless data entity @s data.proxy_id run return 0
execute store result score #trail_owner pi.camera.work run data get entity @s data.proxy_id
execute unless score #trail_owner pi.camera.work = #caster pi.camera.id run return 0
tag @s add piertotum.aimed
tag @s add piertotum.aiming
execute as @e[type=minecraft:mannequin,tag=piertotum.body,distance=..3] if score @s pi.camera.id = #caster pi.camera.id run tag @s add piertotum.aim_ignore
execute as @a[tag=piertotum.aim_runner,limit=1] at @s anchored eyes positioned ^ ^ ^ anchored feet run function piertotum_locomotor:private/casting/crosshair
tag @e[type=minecraft:mannequin,tag=piertotum.aim_ignore,distance=..3] remove piertotum.aim_ignore
tag @s remove piertotum.aiming
