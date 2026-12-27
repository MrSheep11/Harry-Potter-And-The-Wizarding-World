scoreboard players operation #owner pi.camera.id = @s pi.camera.id
execute if function piertotum_locomotor:private/rig/has_owner run return 0
function piertotum_locomotor:private/camera/remove_seat
execute as @e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.root,distance=..12] if score @s aj.id = #owner pi.camera.id at @s run function piertotum_locomotor:private/rig/remove_root
execute store result storage piertotum_locomotor:camera current.id int 1 run scoreboard players get @s pi.camera.id
function piertotum_locomotor:private/hand/erase_cache with storage piertotum_locomotor:camera current
tag @s remove piertotum.body
kill @s
