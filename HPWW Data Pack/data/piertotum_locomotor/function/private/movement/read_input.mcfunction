scoreboard players set #forward pi.camera.work 0
scoreboard players set #left pi.camera.work 0
execute if predicate piertotum_locomotor:camera/forward run scoreboard players add #forward pi.camera.work 1
execute if predicate piertotum_locomotor:camera/backward run scoreboard players remove #forward pi.camera.work 1
execute if predicate piertotum_locomotor:camera/left run scoreboard players add #left pi.camera.work 1
execute if predicate piertotum_locomotor:camera/right run scoreboard players remove #left pi.camera.work 1
scoreboard players operation @s pi.camera.strafe = #left pi.camera.work
execute store success score #jump pi.camera.work if predicate piertotum_locomotor:camera/jump
execute store success score #sneak pi.camera.work if predicate piertotum_locomotor:camera/sneak
scoreboard players set #recenter pi.camera.work 0
execute if score @s pi.move.tap matches 1.. run scoreboard players remove @s pi.move.tap 1
execute if score #forward pi.camera.work matches 1 unless score @s pi.move.forward matches 1 run function piertotum_locomotor:private/movement/forward_press
scoreboard players operation @s pi.move.forward = #forward pi.camera.work
execute if score #forward pi.camera.work matches 1 if predicate piertotum_locomotor:camera/sprint run scoreboard players set @s pi.move.sprint 1
execute unless score #forward pi.camera.work matches 1 run scoreboard players set @s pi.move.sprint 0
execute if score #sneak pi.camera.work matches 1 run scoreboard players set @s pi.move.sprint 0

# Reuse this mode for both physics and animation: 0 idle, 1 walk, 2 sprint, 3 sneak.
scoreboard players set #mode pi.camera.work 0
execute if score #forward pi.camera.work matches 0 if score #left pi.camera.work matches 0 run return 0
scoreboard players set #mode pi.camera.work 1
execute if score @s pi.move.sprint matches 1 run scoreboard players set #mode pi.camera.work 2
execute if score #sneak pi.camera.work matches 1 run scoreboard players set #mode pi.camera.work 3

scoreboard players operation #angle pi.camera.work = @s piertotum_locomotor.math.track_rot.x
scoreboard players add #angle pi.camera.work 50
scoreboard players operation #angle pi.camera.work /= #hundred pi.camera.work
execute if score #forward pi.camera.work matches -1 run scoreboard players add #angle pi.camera.work 180
execute if score #left pi.camera.work matches 1 if score #forward pi.camera.work matches 1 run scoreboard players remove #angle pi.camera.work 45
execute if score #left pi.camera.work matches -1 if score #forward pi.camera.work matches 1 run scoreboard players add #angle pi.camera.work 45
execute if score #left pi.camera.work matches 1 if score #forward pi.camera.work matches 0 run scoreboard players remove #angle pi.camera.work 90
execute if score #left pi.camera.work matches -1 if score #forward pi.camera.work matches 0 run scoreboard players add #angle pi.camera.work 90
execute if score #left pi.camera.work matches 1 if score #forward pi.camera.work matches -1 run scoreboard players add #angle pi.camera.work 45
execute if score #left pi.camera.work matches -1 if score #forward pi.camera.work matches -1 run scoreboard players remove #angle pi.camera.work 45
scoreboard players operation #angle pi.camera.work %= #circle pi.camera.work
execute store result storage piertotum_locomotor:camera vector.sin int 1 run scoreboard players get #angle pi.camera.work
scoreboard players add #angle pi.camera.work 90
scoreboard players operation #angle pi.camera.work %= #circle pi.camera.work
execute store result storage piertotum_locomotor:camera vector.cos int 1 run scoreboard players get #angle pi.camera.work
