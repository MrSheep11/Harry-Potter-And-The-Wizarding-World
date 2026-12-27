execute unless score @s piertotum_locomotor.config.player_animations_enabled matches 1 run return run function piertotum_locomotor:private/rig/disable
execute if score @s pi.camera.death matches 1.. run return run function piertotum_locomotor:private/rig/disable
execute if score @s SpellWheelStatus matches 0 run return run function piertotum_locomotor:private/rig/disable

# Serialize the player's rotation once for input and both joints.
data modify storage piertotum_locomotor:camera look set from entity @s Rotation
execute store result score @s piertotum_locomotor.math.track_rot.x run data get storage piertotum_locomotor:camera look[0] 100
execute store result score @s piertotum_locomotor.math.track_rot.y run data get storage piertotum_locomotor:camera look[1] 100
function piertotum_locomotor:private/rig/update_body
execute unless score @s piertotum_locomotor.rig_active matches 1 run return 0
function piertotum_locomotor:private/movement/tick
