scoreboard players operation @s pi.camera.id = aj.last_id aj.id
tag @s add piertotum.body
attribute @s minecraft:max_health base set 1024
data merge entity @s {Health:1024f,immovable:0b,NoGravity:0b,hide_description:1b}
effect give @s minecraft:invisibility infinite 0 true
