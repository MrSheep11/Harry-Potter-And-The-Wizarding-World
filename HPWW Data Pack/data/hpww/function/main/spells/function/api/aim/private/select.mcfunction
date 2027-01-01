# @s is the owner. This function runs synchronously at the probe position.
tag @s add hpww.aim.viewer
execute as @e[distance=..7,type=!minecraft:item,type=!minecraft:marker,type=!minecraft:interaction,tag=!hpww.aim.viewer] run function hpww:main/spells/function/api/aim/private/consider
# Add nearby players outside the probe, then rank all eligible players from the caster.
execute at @s as @e[type=minecraft:player,tag=!hpww.aim.viewer,tag=!hpww.aim.candidate,distance=..5] run function hpww:main/spells/function/api/aim/private/consider
execute at @s run tag @e[type=minecraft:player,tag=hpww.aim.candidate,distance=0..,sort=nearest,limit=1] add hpww.aim.chosen

# With no player target, keep the existing near-caster and near-probe rules for entities.
execute unless entity @e[tag=hpww.aim.chosen,distance=0..] at @s run tag @e[tag=hpww.aim.candidate,distance=..5,sort=nearest,limit=1] add hpww.aim.chosen
execute unless entity @e[tag=hpww.aim.chosen,distance=0..] run tag @e[tag=hpww.aim.candidate,distance=..7,sort=nearest,limit=1] add hpww.aim.chosen
execute if entity @e[tag=hpww.aim.chosen,distance=0..] run function hpww:main/spells/function/api/aim/private/show
execute unless entity @e[tag=hpww.aim.chosen,distance=0..] if entity @s[tag=hpww.aim.outline] run function hpww:main/spells/function/api/aim/private/clear
tag @e[tag=hpww.aim.chosen,distance=0..] remove hpww.aim.chosen
tag @e[tag=hpww.aim.candidate,distance=0..] remove hpww.aim.candidate
tag @s remove hpww.aim.viewer
