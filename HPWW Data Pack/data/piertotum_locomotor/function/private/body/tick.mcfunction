execute store success score #ground pi.camera.work store success score @a[tag=piertotum.camera_runner,limit=1] pi.camera.ground if predicate piertotum_locomotor:movement/grounded
execute if score #jump pi.camera.work matches 1 if score #ground pi.camera.work matches 1 run function piertotum_locomotor:private/movement/jump
execute if score #mode pi.camera.work matches 1.. run function piertotum_locomotor:private/movement/accelerate

execute as @e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.root,distance=..12] if score @s aj.id = #owner pi.camera.id run function piertotum_locomotor:private/rig/tick_root with storage piertotum_locomotor:camera current
execute unless score #body_found pi.camera.work matches 1 run return 0
execute as @a[tag=piertotum.camera_runner,limit=1] run function piertotum_locomotor:private/camera/position_view
execute store result score #proxy_hp pi.camera.work run data get entity @s Health 100
execute if score #proxy_hp pi.camera.work matches ..102399 run function piertotum_locomotor:private/body/forward_damage
