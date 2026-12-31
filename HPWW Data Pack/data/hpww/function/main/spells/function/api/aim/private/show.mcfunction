execute unless entity @s[tag=hpww.aim.outline] run posteffect add @s hpww:aim
tag @s add hpww.aim.outline
# Save this player's selection before the temporary candidate tags are cleared.
data modify entity @e[type=minecraft:marker,tag=hpww.aim.current,distance=..0.01,limit=1] data.aim_target set from entity @e[tag=hpww.aim.chosen,distance=..7.001,limit=1] UUID
# A short-lived opaque trail carries the target position only to this viewer.
execute as @e[tag=hpww.aim.chosen,distance=..7.001,limit=1] at @s run function hpww:main/spells/function/api/aim/private/send with entity @s
