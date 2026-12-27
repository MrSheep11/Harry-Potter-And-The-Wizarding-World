execute if entity @s[gamemode=creative] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute if items entity @s saddle minecraft:test_instance_block[minecraft:custom_data~{piertotum_camera_guard:1b}] run item replace entity @s saddle with minecraft:air
$damage @s $(amount) minecraft:generic_kill
execute unless score @s pi.camera.death matches 1.. unless items entity @s saddle * run function piertotum_locomotor:private/body/equip_guard
