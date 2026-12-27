# 0 idle, 1 walk, 2 sprint, 3 jump, 4 sneak. A real jump stays active until landing.
execute if score @s piertotum_locomotor.movement.jumped matches 1.. run return 3
execute if score @s piertotum_locomotor.movement.state matches 3 unless score @s pi.camera.ground matches 1 run return 3
execute unless score @s pi.camera.ground matches 1 run return 0
# execute if predicate hpww:detectshift run return 4
execute if score #mode pi.camera.work matches 0 run return 0
execute if score #mode pi.camera.work matches 2 run return 2
return 1
