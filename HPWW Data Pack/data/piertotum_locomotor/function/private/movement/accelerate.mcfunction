# Units: 100000 per block/tick, multiplied by the 1000-unit direction vector.
# Add the player's input to post-friction velocity. The mannequin handles drag, gravity and collision.
scoreboard players set #speed pi.camera.work 9800
execute if score #mode pi.camera.work matches 2 run scoreboard players set #speed pi.camera.work 12740
execute if score #mode pi.camera.work matches 3 run scoreboard players set #speed pi.camera.work 2940
execute if score #ground pi.camera.work matches 0 run scoreboard players operation #speed pi.camera.work /= #five pi.camera.work
execute if score #ground pi.camera.work matches 1 if block ~ ~-0.5 ~ #piertotum_locomotor:slippery run function piertotum_locomotor:private/movement/friction
execute if score #jump pi.camera.work matches 1 if score #ground pi.camera.work matches 1 if score #mode pi.camera.work matches 2 run scoreboard players add #speed pi.camera.work 20000
function piertotum_locomotor:private/movement/vector with storage piertotum_locomotor:camera vector

data modify storage piertotum_locomotor:camera motion set from entity @s Motion
execute store result score #old_x pi.camera.work run data get storage piertotum_locomotor:camera motion[0] 100000000
execute store result score #old_z pi.camera.work run data get storage piertotum_locomotor:camera motion[2] 100000000
scoreboard players operation #vx pi.camera.work += #old_x pi.camera.work
scoreboard players operation #vz pi.camera.work += #old_z pi.camera.work
execute store result storage piertotum_locomotor:camera motion[0] double 0.00000001 run scoreboard players get #vx pi.camera.work
execute store result storage piertotum_locomotor:camera motion[2] double 0.00000001 run scoreboard players get #vz pi.camera.work
data modify entity @s Motion set from storage piertotum_locomotor:camera motion
execute if score #ground pi.camera.work matches 0 run return 0
execute if score #jump pi.camera.work matches 1 run return 0
execute if score #mode pi.camera.work matches 3 run return 0
execute if score #old_x pi.camera.work matches -10000..10000 if score #old_z pi.camera.work matches -10000..10000 run return 0
function piertotum_locomotor:private/footsteps/tick
