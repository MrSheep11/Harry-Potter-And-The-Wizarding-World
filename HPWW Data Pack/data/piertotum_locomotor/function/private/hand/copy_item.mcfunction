scoreboard players operation @s pi.hand.kind = #held pi.camera.work
execute if score #held pi.camera.work matches 0 run return 0
item replace entity @s container.0 from entity @a[tag=piertotum.camera_runner,limit=1] weapon.mainhand
execute if score #held pi.camera.work matches 2 run return run data modify entity @s item.components."minecraft:item_model" set value "hpww_items:field_guide"
execute if score #held pi.camera.work matches 3 run return run data modify entity @s item.components."minecraft:item_model" set value "hpww:exit_wheel_button"
# Map wands_invisible:<wood>_wand to the normal model only on this display.
data modify storage piertotum_locomotor:camera model.namespace set string entity @s item.components."minecraft:item_model" 0 16
execute unless data storage piertotum_locomotor:camera model{namespace:"wands_invisible:"} run return 0
data modify storage piertotum_locomotor:camera model.path set string entity @s item.components."minecraft:item_model" 16
function piertotum_locomotor:private/hand/wand with storage piertotum_locomotor:camera model
