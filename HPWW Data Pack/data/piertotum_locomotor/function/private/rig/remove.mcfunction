execute unless score @s piertotum_locomotor.rig_active matches 1 run return 0
tag @s add piertotum.camera_runner
scoreboard players operation #owner pi.camera.id = @s pi.camera.id
execute if score @s pi.camera.id matches 1.. at @s run function piertotum_locomotor:private/camera/remove_seat
execute if score @s pi.camera.id matches 1.. as @e[type=minecraft:mannequin,tag=piertotum.body,distance=..12] if score @s pi.camera.id = #owner pi.camera.id at @s run function piertotum_locomotor:private/body/remove
tag @s remove piertotum.camera_runner
execute at @s run function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entities {entities:"@e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.root,distance=..12]",function:"piertotum_locomotor:private/rig/remove_root"}
execute if score @s pi.camera.id matches 1.. store result storage piertotum_locomotor:camera current.id int 1 run scoreboard players get @s pi.camera.id
execute if score @s pi.camera.id matches 1.. run function piertotum_locomotor:private/hand/erase_cache with storage piertotum_locomotor:camera current
scoreboard players set @s piertotum_locomotor.rig_active 0
scoreboard players reset @s piertotum_locomotor.movement.state
scoreboard players reset @s piertotum_locomotor.movement.jumped
scoreboard players reset @s pi.camera.strafe
scoreboard players reset @s pi.camera.last_strafe
scoreboard players reset @s pi.turn.left
scoreboard players reset @s pi.turn.delta
scoreboard players reset @s pi.move.forward
scoreboard players reset @s pi.move.sprint
scoreboard players reset @s pi.move.tap
scoreboard players reset @s pi.look.yaw
scoreboard players reset @s pi.look.pitch
scoreboard players reset @s pi.camera.id

execute unless score @s disillusionment_activated matches 1 run effect clear @s invisibility
tag @s remove piertotum.camera_player
execute if items entity @s saddle minecraft:test_instance_block[minecraft:custom_data~{piertotum_camera_guard:1b}] run item replace entity @s saddle with minecraft:air
execute if entity @s[tag=piertotum.armor_saved] at @s run function piertotum_locomotor:private/armor/restore
