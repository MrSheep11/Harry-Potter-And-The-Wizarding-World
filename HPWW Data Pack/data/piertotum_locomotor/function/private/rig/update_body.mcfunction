scoreboard players set #body_found pi.camera.work 0
execute unless score @s pi.camera.id matches 1.. run return run function piertotum_locomotor:private/rig/disable
execute unless items entity @s saddle minecraft:test_instance_block[minecraft:custom_data~{piertotum_camera_guard:1b}] run return run function piertotum_locomotor:private/rig/disable
execute unless items entity @s saddle minecraft:test_instance_block[minecraft:custom_data~{piertotum_camera_guard:1b,stable_camera:2b}] run function piertotum_locomotor:private/body/equip_guard
execute store result score #owner pi.camera.id store result storage piertotum_locomotor:camera current.id int 1 run scoreboard players get @s pi.camera.id
function piertotum_locomotor:private/movement/read_input
function piertotum_locomotor:private/rig/rot_head
execute store result score #held pi.camera.work run function piertotum_locomotor:private/hand/classify
tag @s add piertotum.camera_runner
execute as @e[type=minecraft:mannequin,tag=piertotum.body,distance=..12] if score @s pi.camera.id = #owner pi.camera.id at @s run function piertotum_locomotor:private/body/tick
tag @s remove piertotum.camera_runner
execute unless score #body_found pi.camera.work matches 1 run function piertotum_locomotor:private/rig/disable
