scoreboard players set @s pi.rig.strafe 0
execute if predicate piertotum_locomotor:movement/left run scoreboard players add @s pi.rig.strafe 1
execute if predicate piertotum_locomotor:movement/right run scoreboard players remove @s pi.rig.strafe 1
execute store success score #forward pi.rig.work if predicate piertotum_locomotor:movement/forward
execute store success score #recenter pi.rig.work if score #forward pi.rig.work matches 1 unless score @s pi.move.forward matches 1
scoreboard players operation @s pi.move.forward = #forward pi.rig.work
execute store success score @s pi.rig.ground if predicate piertotum_locomotor:movement/grounded
execute if score @s pi.rig.ground matches 0 if predicate piertotum_locomotor:movement/jump unless score @s piertotum_locomotor.movement.state matches 3 run scoreboard players set @s piertotum_locomotor.movement.jumped 1
execute store success score #mode pi.rig.work if predicate piertotum_locomotor:movement/directional_input
execute if score #mode pi.rig.work matches 1 if predicate piertotum_locomotor:movement/sprinting run scoreboard players set #mode pi.rig.work 2
execute if score #mode pi.rig.work matches 1.. if score @s pi.rig.ground matches 1 run function piertotum_locomotor:private/footsteps/tick
