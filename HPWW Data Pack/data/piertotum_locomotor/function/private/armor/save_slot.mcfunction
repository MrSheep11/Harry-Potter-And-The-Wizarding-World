$execute store success score #saved pi.camera.work run data modify storage piertotum_locomotor:armor players."$(player)".$(slot) set from storage piertotum_locomotor:armor snapshot.$(slot)
execute unless score #saved pi.camera.work matches 1 run return fail
tag @s add piertotum.armor_saved
$item replace entity @s armor.$(slot) with minecraft:air
$execute if items entity @s armor.$(slot) * run data remove storage piertotum_locomotor:armor players."$(player)".$(slot)
