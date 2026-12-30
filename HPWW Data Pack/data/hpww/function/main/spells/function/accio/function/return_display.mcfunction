# Only the active flight can convert this disarmed wand back into an item.
execute unless entity @s[type=minecraft:item_display,tag=expelliarmus_disarmed_wand,tag=hpww.accio.flying] run return fail
data remove storage hpww:accio return_stack
data modify storage hpww:accio return_stack set from entity @s item
execute unless data storage hpww:accio return_stack.id run return fail

# Claim the display before summoning. Later movement steps in this tick must skip it.
tag @s remove hpww.accio.flying
scoreboard players set #restored hpww.accio.age 0
execute store result score #restored hpww.accio.age run function hpww:main/spells/function/accio/function/restore_wand with storage hpww:accio
data remove storage hpww:accio return_stack

# Preserve the original display and stack if the summon fails.
execute unless score #restored hpww.accio.age matches 1.. run return run tag @s add hpww.accio.flying
tag @s remove expelliarmus_wand_landed
data remove entity @s item
kill @s
