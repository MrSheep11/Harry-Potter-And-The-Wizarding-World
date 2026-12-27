scoreboard players set #body_found pi.rig.work 0
execute unless score @s pi.rig.id matches 1.. run return run function piertotum_locomotor:private/rig/disable
execute store result score #owner pi.rig.id store result storage piertotum_locomotor:rig current.id int 1 run scoreboard players get @s pi.rig.id
function piertotum_locomotor:private/movement/read_input
function piertotum_locomotor:private/rig/rot_head
execute store result score #held pi.rig.work run function piertotum_locomotor:private/hand/classify
tag @s add piertotum.rig_runner
execute at @s anchored feet as @e[type=minecraft:item_display,tag=piertotum.attached,distance=..12] if score @s aj.id = #owner pi.rig.id run function piertotum_locomotor:private/rig/tick_root with storage piertotum_locomotor:rig current
tag @s remove piertotum.rig_runner
execute unless score #body_found pi.rig.work matches 1 run function piertotum_locomotor:private/rig/disable
