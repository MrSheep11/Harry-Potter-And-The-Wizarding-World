execute unless score @s piertotum_locomotor.rig_active matches 1 run return 0
execute if score @s pi.rig.id matches 1.. run scoreboard players operation #owner pi.rig.id = @s pi.rig.id
execute if score @s pi.rig.id matches 1.. at @s as @e[type=minecraft:item_display,tag=piertotum.attached,distance=..12] if score @s aj.id = #owner pi.rig.id at @s run function piertotum_locomotor:private/rig/remove_root
execute if entity @s[tag=piertotum.camera_player] at @s run function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entities {entities:"@e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.root,distance=..12]",function:"piertotum_locomotor:private/rig/remove_root"}
execute if score @s pi.rig.id matches 1.. store result storage piertotum_locomotor:rig current.id int 1 run scoreboard players get @s pi.rig.id
execute if score @s pi.rig.id matches 1.. run function piertotum_locomotor:private/hand/erase_cache with storage piertotum_locomotor:rig current
scoreboard players set @s piertotum_locomotor.rig_active 0
scoreboard players reset @s piertotum_locomotor.movement.state
scoreboard players reset @s piertotum_locomotor.movement.jumped
scoreboard players reset @s pi.rig.strafe
scoreboard players reset @s pi.rig.last_strafe
scoreboard players reset @s pi.turn.left
scoreboard players reset @s pi.turn.delta
scoreboard players reset @s pi.move.forward
scoreboard players reset @s pi.look.yaw
scoreboard players reset @s pi.look.pitch
scoreboard players reset @s pi.rig.id

execute unless score @s disillusionment_activated matches 1 run effect clear @s invisibility
execute if entity @s[tag=piertotum.armor_saved] at @s run function piertotum_locomotor:private/armor/restore
execute if entity @s[tag=piertotum.camera_player] if items entity @s saddle minecraft:test_instance_block[minecraft:custom_data~{piertotum_camera_guard:1b}] run item replace entity @s saddle with minecraft:air
tag @s remove piertotum.camera_player
