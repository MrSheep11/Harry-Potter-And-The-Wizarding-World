# The arm uses Player Display's -1024 Y encoding; held items use normal coordinates.
execute store result score #px pi.camera.work run data get storage piertotum_locomotor:camera held.transform.translation[0] 1000
scoreboard players operation #px pi.camera.work += #ox pi.camera.work
execute store result storage piertotum_locomotor:camera held.transform.translation[0] float 0.001 run scoreboard players get #px pi.camera.work
execute store result score #py pi.camera.work run data get storage piertotum_locomotor:camera held.transform.translation[1] 1000
scoreboard players add #py pi.camera.work 1024000
scoreboard players operation #py pi.camera.work += #oy pi.camera.work
execute store result storage piertotum_locomotor:camera held.transform.translation[1] float 0.001 run scoreboard players get #py pi.camera.work
execute store result score #pz pi.camera.work run data get storage piertotum_locomotor:camera held.transform.translation[2] 1000
scoreboard players operation #pz pi.camera.work += #oz pi.camera.work
execute store result storage piertotum_locomotor:camera held.transform.translation[2] float 0.001 run scoreboard players get #pz pi.camera.work
