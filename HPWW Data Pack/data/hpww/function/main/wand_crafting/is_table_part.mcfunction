execute store result score #part_x hpww.wand_crafting.ready run data get entity @s Pos[0]
execute unless score #part_x hpww.wand_crafting.ready = #table_x hpww.wand_crafting.ready run return 0
execute store result score #part_z hpww.wand_crafting.ready run data get entity @s Pos[2]
execute unless score #part_z hpww.wand_crafting.ready = #table_z hpww.wand_crafting.ready run return 0
execute store result score #part_y hpww.wand_crafting.ready run data get entity @s Pos[1]
execute if entity @s[type=minecraft:marker] run scoreboard players remove #part_y hpww.wand_crafting.ready 1
execute if score #part_y hpww.wand_crafting.ready = #table_y hpww.wand_crafting.ready run return 1
return 0
