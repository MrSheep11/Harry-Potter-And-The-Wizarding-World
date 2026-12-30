execute unless entity @s[tag=hpww.accio.flying] run return fail
# A dropped wand is already a real item. A disarmed display becomes its original stack.
execute if entity @s[type=minecraft:item_display] run return run function hpww:main/spells/function/accio/function/return_display
execute if entity @s[type=!minecraft:player] if data entity @s Health run data modify entity @s Motion set value [0d,0d,0d]
tag @s remove hpww.accio.flying
scoreboard players reset @s hpww.accio.owner
scoreboard players reset @s hpww.accio.age
