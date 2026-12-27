tag @s add piertotum.camera_seat
scoreboard players operation @s pi.camera.id = #owner pi.camera.id
data merge entity @s {teleport_duration:1,NoGravity:1b}
execute unless score @a[tag=piertotum.camera_runner,limit=1] pi.camera.id = @s pi.camera.id run return run kill @s
execute store success score #mounted pi.camera.work run ride @a[tag=piertotum.camera_runner,limit=1] mount @s
execute unless score #mounted pi.camera.work matches 1 run kill @s
