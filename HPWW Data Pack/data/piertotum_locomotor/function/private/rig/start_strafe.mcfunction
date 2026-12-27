# Start at the current pose even if the previous turn was interrupted. Wrap the gap to [-180,180).
scoreboard players operation @s pi.turn.left = #strafe_ticks piertotum_locomotor.math.body_yaw
scoreboard players operation @s pi.turn.delta = @s piertotum_locomotor.math.track_rot.x
execute if score @s piertotum_locomotor.math.body_yaw = @s piertotum_locomotor.math.body_yaw run scoreboard players operation @s pi.turn.delta = @s piertotum_locomotor.math.body_yaw
scoreboard players operation @s pi.turn.delta -= #target piertotum_locomotor.math.body_yaw
scoreboard players operation @s pi.turn.delta %= #full_turn piertotum_locomotor.math.body_yaw
execute if score @s pi.turn.delta matches 18000.. run scoreboard players remove @s pi.turn.delta 36000
