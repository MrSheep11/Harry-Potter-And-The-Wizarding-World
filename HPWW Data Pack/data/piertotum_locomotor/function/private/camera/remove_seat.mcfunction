execute as @e[type=minecraft:item_display,tag=piertotum.camera_seat,distance=..12] if score @s pi.camera.id = #owner pi.camera.id run kill @s
execute as @e[type=minecraft:marker,tag=piertotum.camera_probe,distance=..12] if score @s pi.camera.id = #owner pi.camera.id run kill @s
