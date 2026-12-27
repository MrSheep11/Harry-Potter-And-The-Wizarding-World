# Compute both joints once, then apply them to the owner-matched root in tick_root.
scoreboard players set #body_dirty pi.camera.work 0
scoreboard players set #head_dirty pi.camera.work 0
execute unless score @s pi.look.yaw = @s piertotum_locomotor.math.track_rot.x run scoreboard players set #head_dirty pi.camera.work 1
scoreboard players operation #update_body pi.camera.work = #head_dirty pi.camera.work
execute unless score @s pi.camera.last_strafe = @s pi.camera.strafe run scoreboard players set #update_body pi.camera.work 1
execute if score #recenter pi.camera.work matches 1 run scoreboard players set #update_body pi.camera.work 1
execute if score @s pi.turn.left matches 1.. run scoreboard players set #update_body pi.camera.work 1
execute if score #update_body pi.camera.work matches 1 run function piertotum_locomotor:private/rig/rot_body

execute store success score #pitch_dirty pi.camera.work unless score @s pi.look.pitch = @s piertotum_locomotor.math.track_rot.y
execute if score #head_dirty pi.camera.work matches 0 if score #pitch_dirty pi.camera.work matches 0 run return 0
scoreboard players set #head_dirty pi.camera.work 1
scoreboard players operation @s pi.look.yaw = @s piertotum_locomotor.math.track_rot.x
scoreboard players operation @s pi.look.pitch = @s piertotum_locomotor.math.track_rot.y
execute store result storage piertotum_locomotor:head_rotation yaw double 0.01 run scoreboard players get @s piertotum_locomotor.math.track_rot.x
execute store result storage piertotum_locomotor:head_rotation pitch_radians double 0.00017453292519943295 run scoreboard players get @s piertotum_locomotor.math.track_rot.y
