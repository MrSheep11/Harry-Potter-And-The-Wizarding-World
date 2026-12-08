# The contact face also supplies a small world-axis offset away from the wall.
execute if score #hpww.trail.face spell_trail_motion matches 0 run tp @s ~ ~-0.004 ~
execute if score #hpww.trail.face spell_trail_motion matches 1 run tp @s ~ ~0.004 ~
execute if score #hpww.trail.face spell_trail_motion matches 2 run tp @s ~ ~ ~-0.004
execute if score #hpww.trail.face spell_trail_motion matches 3 run tp @s ~ ~ ~0.004
execute if score #hpww.trail.face spell_trail_motion matches 4 run tp @s ~-0.004 ~ ~
execute if score #hpww.trail.face spell_trail_motion matches 5 run tp @s ~0.004 ~ ~
execute if score #hpww.trail.face spell_trail_motion matches 0..1 run return run function hpww:main/spells/function/api/spell_trails/private/move/reflect_pitch

# X flips yaw. Z flips yaw and adds 180 degrees.
execute store result score #hpww.trail.angle spell_trail_motion run data get entity @s Rotation[0] -10000
execute if score #hpww.trail.face spell_trail_motion matches 2..3 run scoreboard players add #hpww.trail.angle spell_trail_motion 1800000
execute if score #hpww.trail.angle spell_trail_motion matches 1800001.. run scoreboard players remove #hpww.trail.angle spell_trail_motion 3600000
execute store result entity @s Rotation[0] float 0.0001 run scoreboard players get #hpww.trail.angle spell_trail_motion
