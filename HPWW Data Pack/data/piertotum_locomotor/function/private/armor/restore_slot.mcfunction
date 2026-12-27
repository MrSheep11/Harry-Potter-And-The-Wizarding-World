# A blank display is an isolated, non-dropping item buffer for this transfer.
$data modify entity @s item set from storage piertotum_locomotor:armor players."$(player)".$(slot)
scoreboard players set #equipped pi.camera.work 0
$execute if items entity @s container.0 * unless items entity $(player) armor.$(slot) * store success score #equipped pi.camera.work run item replace entity $(player) armor.$(slot) from entity @s container.0
$execute if score #equipped pi.camera.work matches 1 if items entity $(player) armor.$(slot) * run data remove storage piertotum_locomotor:armor players."$(player)".$(slot)
kill @s
