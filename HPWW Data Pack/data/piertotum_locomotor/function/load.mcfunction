


#Scoreboards
scoreboard objectives add piertotum_locomotor.config.player_animations_enabled dummy
execute as @a unless score @s piertotum_locomotor.config.player_animations_enabled matches 0..1 run scoreboard players set @s piertotum_locomotor.config.player_animations_enabled 1
scoreboard objectives add piertotum_locomotor.rig_active dummy

scoreboard objectives add piertotum_locomotor.math.track_rot.x dummy
scoreboard objectives add piertotum_locomotor.math.track_rot.y dummy
scoreboard objectives add piertotum_locomotor.math.body_yaw dummy
scoreboard players set #full_turn piertotum_locomotor.math.body_yaw 36000

