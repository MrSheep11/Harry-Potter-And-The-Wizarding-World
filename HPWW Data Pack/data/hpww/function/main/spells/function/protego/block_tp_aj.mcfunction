execute unless score @s hpww.protego.aj_id matches 1.. run return 0
scoreboard players operation #shield hpww.protego.aj_id = @s hpww.protego.aj_id
execute as @e[type=minecraft:item_display,tag=aj.protego.root,distance=..6] if score @s aj.id = #shield hpww.protego.aj_id run tp @s ~ ~0.01 ~ ~ 0
