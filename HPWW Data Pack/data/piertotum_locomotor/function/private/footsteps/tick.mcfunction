scoreboard players add @s pi.move.step 1
execute if score @s pi.move.step matches ..3 run return 0
execute unless score #mode pi.camera.work matches 2 if score @s pi.move.step matches ..5 run return 0
scoreboard players set @s pi.move.step 0
execute positioned ~ ~-0.05 ~ unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:water unless block ~ ~ ~ minecraft:lava run function piertotum_locomotor:private/footsteps/sample
