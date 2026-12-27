$execute store result score #vx pi.camera.work run data get storage piertotum_locomotor:camera sine[$(sin)] -1
$execute store result score #vz pi.camera.work run data get storage piertotum_locomotor:camera sine[$(cos)]
scoreboard players operation #vx pi.camera.work *= #speed pi.camera.work
scoreboard players operation #vz pi.camera.work *= #speed pi.camera.work
