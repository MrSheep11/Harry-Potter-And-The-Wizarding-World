execute unless entity @s[type=minecraft:mannequin,tag=piertotum.body] run return fail
execute as @a[tag=piertotum.camera_runner,limit=1] unless score @s pi.camera.death matches 1.. run tp @s ~ ~ ~
tag @s remove piertotum.body
data merge entity @s {Silent:1b}
tp @s ~ -4096 ~
kill @s
