execute unless entity @s[type=item_display,tag=hpww.wand_crafting_table_block] run return 0
tag @s remove hpww.wand_crafting_table_block
execute if block ~ ~ ~ minecraft:barrier run setblock ~ ~ ~ minecraft:air

# Use block coordinates so an adjacent table's parts won't be removed.
function hpww:main/wand_crafting/remember_table_block
execute as @e[type=minecraft:interaction,tag=hpww.wand_crafting_table.block.interaction,distance=..2] if function hpww:main/wand_crafting/is_table_part run kill @s
execute positioned ~ ~1 ~ as @e[type=minecraft:marker,tag=wand_crafting_table_detector,distance=..2] if function hpww:main/wand_crafting/is_table_part run kill @s

kill @s
loot spawn ~ ~0.5 ~ loot hpww:wand_crafting_table
particle block{block_state:oak_planks} ~ ~.5 ~ .3 .3 .3 1 17 force @a
playsound minecraft:block.wood.break block @a[distance=..5]
