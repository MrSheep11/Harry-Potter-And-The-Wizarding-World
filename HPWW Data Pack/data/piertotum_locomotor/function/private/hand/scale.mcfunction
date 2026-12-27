execute store result score #grip_scale pi.camera.work run data get storage piertotum_locomotor:camera held.transform.scale[0] 1000
scoreboard players operation #ox pi.camera.work *= #grip_scale pi.camera.work
scoreboard players operation #ox pi.camera.work /= #unit pi.camera.work
execute store result score #grip_scale pi.camera.work run data get storage piertotum_locomotor:camera held.transform.scale[1] 1000
scoreboard players operation #oy pi.camera.work *= #grip_scale pi.camera.work
scoreboard players operation #oy pi.camera.work /= #unit pi.camera.work
execute store result score #grip_scale pi.camera.work run data get storage piertotum_locomotor:camera held.transform.scale[2] 1000
scoreboard players operation #oz pi.camera.work *= #grip_scale pi.camera.work
scoreboard players operation #oz pi.camera.work /= #unit pi.camera.work
