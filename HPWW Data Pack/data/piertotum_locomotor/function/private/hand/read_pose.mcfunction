$execute store success score #hand_dirty pi.rig.work run data modify storage piertotum_locomotor:rig poses."$(id)".arm set from entity @s transformation
execute if score #hand_dirty pi.rig.work matches 0 run return 0
$data modify storage piertotum_locomotor:rig held.transform set from storage piertotum_locomotor:rig poses."$(id)".arm
data modify storage piertotum_locomotor:rig held.duration set from entity @s interpolation_duration
function piertotum_locomotor:private/hand/resolve_pose with storage piertotum_locomotor:rig held
