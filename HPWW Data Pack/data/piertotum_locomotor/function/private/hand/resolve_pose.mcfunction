# The same arm transform recurs across loop frames and players. Keep tween duration per rig.
$execute if data storage piertotum_locomotor:hand frames.'$(transform)' run return run data modify storage piertotum_locomotor:rig held.transform set from storage piertotum_locomotor:hand frames.'$(transform)'
execute if score #poses pi.rig.work matches 128.. run function piertotum_locomotor:private/hand/reset_frames
function piertotum_locomotor:private/hand/grip
$data modify storage piertotum_locomotor:hand frames.'$(transform)' set from storage piertotum_locomotor:rig held.transform
scoreboard players add #poses pi.rig.work 1
