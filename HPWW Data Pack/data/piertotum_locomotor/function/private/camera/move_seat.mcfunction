# As the vehicle, still positioned at the collision-checked camera target.
execute unless entity @s[type=minecraft:item_display,tag=piertotum.camera_seat] run return 0
execute unless score @s pi.camera.id = #owner pi.camera.id run return 0
execute if entity @s[distance=..0.001] run return 0

# /tp on a vehicle also teleports its passengers. Only move a server-side marker
# that way, then copy its exact coordinates to the interpolated display.
execute as @e[type=minecraft:marker,tag=piertotum.camera_probe,distance=..12] if score @s pi.camera.id = #owner pi.camera.id run tp @s ~ ~ ~
execute unless entity @e[type=minecraft:marker,tag=piertotum.camera_probe,distance=..0.0001,limit=1] summon minecraft:marker run function piertotum_locomotor:private/camera/init_probe
data modify entity @s Pos set from entity @n[type=minecraft:marker,tag=piertotum.camera_probe,distance=..0.0001] Pos
