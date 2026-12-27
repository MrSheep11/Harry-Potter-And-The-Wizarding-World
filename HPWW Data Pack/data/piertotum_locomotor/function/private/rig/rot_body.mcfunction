execute unless score @s piertotum_locomotor.math.track_rot.x = @s piertotum_locomotor.math.track_rot.x run return fail
scoreboard players operation #target piertotum_locomotor.math.body_yaw = @s piertotum_locomotor.math.track_rot.x
execute if score @s pi.camera.strafe matches 1 run scoreboard players operation #target piertotum_locomotor.math.body_yaw += #strafe_left piertotum_locomotor.math.body_yaw
execute if score @s pi.camera.strafe matches -1 run scoreboard players operation #target piertotum_locomotor.math.body_yaw += #strafe_right piertotum_locomotor.math.body_yaw
# Blend the strafe offset, not the view. A new forward press still recenters immediately.
execute unless score @s pi.camera.last_strafe = @s pi.camera.strafe run function piertotum_locomotor:private/rig/start_strafe
execute if score #recenter pi.camera.work matches 1 if score @s pi.camera.strafe matches 0 run scoreboard players set @s pi.turn.left 0
execute unless score #recenter pi.camera.work matches 1 if score @s pi.camera.strafe matches 0 if score @s pi.camera.last_strafe matches 0 unless score @s pi.turn.left matches 1.. if score @s piertotum_locomotor.math.body_yaw = @s piertotum_locomotor.math.body_yaw run function piertotum_locomotor:private/rig/limit_body_yaw
execute if score @s pi.turn.left matches 1.. run function piertotum_locomotor:private/rig/blend_strafe
scoreboard players operation @s pi.camera.last_strafe = @s pi.camera.strafe

scoreboard players operation #target piertotum_locomotor.math.body_yaw %= #full_turn piertotum_locomotor.math.body_yaw
execute if score #target piertotum_locomotor.math.body_yaw matches 18000.. run scoreboard players remove #target piertotum_locomotor.math.body_yaw 36000
execute if score @s piertotum_locomotor.math.body_yaw = #target piertotum_locomotor.math.body_yaw run return 0
execute store result storage piertotum_locomotor:body_rotation yaw double 0.01 run scoreboard players get #target piertotum_locomotor.math.body_yaw
scoreboard players operation @s piertotum_locomotor.math.body_yaw = #target piertotum_locomotor.math.body_yaw
scoreboard players set #body_dirty pi.camera.work 1
