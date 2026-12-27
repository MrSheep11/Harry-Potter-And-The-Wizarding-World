scoreboard players operation #caster pi.camera.id = @s pi.camera.id
tag @s add piertotum.aim_runner
execute as @e[type=minecraft:marker,tag=hpww.trail,tag=!piertotum.aimed,distance=..0.1] at @s run function piertotum_locomotor:private/casting/align_trail
tag @s remove piertotum.aim_runner
