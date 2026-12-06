# The hitbox and display belong to the same block, including older off-center hitboxes.
function hpww:main/wand_crafting/remember_table_block
execute as @e[type=minecraft:item_display,tag=hpww.wand_crafting_table_block,distance=..2] at @s if function hpww:main/wand_crafting/is_table_part run function hpww:main/wand_crafting/break_wand_crafting_table
data remove entity @s attack
data remove entity @s interaction
