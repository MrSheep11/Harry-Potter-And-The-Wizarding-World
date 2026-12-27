# Vanilla ejects riders on Shift. Follow directly until release instead of mounting every tick.
execute on vehicle unless entity @s[type=minecraft:item_display,tag=piertotum.camera_seat] run return 0
execute on vehicle unless score @s pi.camera.id = #owner pi.camera.id run return 0
execute on vehicle run function piertotum_locomotor:private/camera/remove_seat
execute unless entity @s[distance=..0.02] run tp @s ~ ~ ~
