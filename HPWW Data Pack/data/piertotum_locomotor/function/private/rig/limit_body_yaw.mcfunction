# Use the shortest turn across the +/-180 degree boundary.
scoreboard players operation #delta piertotum_locomotor.math.body_yaw = #target piertotum_locomotor.math.body_yaw
scoreboard players operation #delta piertotum_locomotor.math.body_yaw -= @s piertotum_locomotor.math.body_yaw
scoreboard players operation #delta piertotum_locomotor.math.body_yaw %= #full_turn piertotum_locomotor.math.body_yaw
execute if score #delta piertotum_locomotor.math.body_yaw matches 18000.. run scoreboard players remove #delta piertotum_locomotor.math.body_yaw 36000

execute if score #delta piertotum_locomotor.math.body_yaw matches -5000..5000 run return run scoreboard players operation #target piertotum_locomotor.math.body_yaw = @s piertotum_locomotor.math.body_yaw
execute if score #delta piertotum_locomotor.math.body_yaw matches 5001.. run scoreboard players remove #target piertotum_locomotor.math.body_yaw 5000
execute if score #delta piertotum_locomotor.math.body_yaw matches ..-5001 run scoreboard players add #target piertotum_locomotor.math.body_yaw 5000
