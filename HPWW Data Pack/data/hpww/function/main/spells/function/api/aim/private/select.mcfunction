# @s is the owner. This function runs synchronously at the probe position.
tag @s add hpww.aim.viewer
execute as @e[distance=..7,type=!minecraft:item,type=!minecraft:marker,type=!minecraft:interaction,tag=!hpww.aim.viewer] run function hpww:main/spells/function/api/aim/private/consider
# Within five blocks, use player distance. Otherwise use probe distance.
execute at @s run tag @e[tag=hpww.aim.candidate,distance=..5,sort=nearest,limit=1] add hpww.aim.chosen
execute unless entity @e[tag=hpww.aim.chosen,distance=..7.001] run tag @e[tag=hpww.aim.candidate,distance=..7,sort=nearest,limit=1] add hpww.aim.chosen
execute if entity @e[tag=hpww.aim.chosen,distance=..7.001] run function hpww:main/spells/function/api/aim/private/show
execute unless entity @e[tag=hpww.aim.chosen,distance=..7.001] if entity @s[tag=hpww.aim.outline] run function hpww:main/spells/function/api/aim/private/clear
tag @e[tag=hpww.aim.chosen,distance=..7.001] remove hpww.aim.chosen
tag @e[tag=hpww.aim.candidate,distance=..7.001] remove hpww.aim.candidate
tag @s remove hpww.aim.viewer
