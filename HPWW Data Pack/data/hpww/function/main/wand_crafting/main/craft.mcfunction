# Recheck both inputs at this table before spawning the output.
$execute unless entity @n[type=item,distance=..0.5,nbt={Item:{id:"$(wood_item)",count:1}}] run return fail
$execute unless entity @n[type=item,distance=..0.5,nbt={Item:{id:"$(core_item)",count:1,components:{"minecraft:custom_data":{wand_core:"$(core_type)"}}}}] run return fail

$execute store result score @s hpww.wand_crafting.ready run loot spawn ~ ~0.1 ~ loot hpww:wands/$(wood_type)/$(core_type)
execute unless score @s hpww.wand_crafting.ready matches 1.. run return fail
$kill @n[type=item,distance=..0.5,nbt={Item:{id:"$(wood_item)",count:1}}]
$kill @n[type=item,distance=..0.5,nbt={Item:{id:"$(core_item)",count:1,components:{"minecraft:custom_data":{wand_core:"$(core_type)"}}}}]
scoreboard players set @s hpww.wand_crafting.ready 0

$function hpww:main/wand_crafting/main/crafting_vfx_$(core_type)
