# Weight the original gap by smoothstep(time remaining) in thousandths.
scoreboard players remove @s pi.turn.left 1
execute if score @s pi.turn.left matches 0 run return 0
scoreboard players operation #t pi.camera.work = @s pi.turn.left
scoreboard players operation #t pi.camera.work *= #unit pi.camera.work
scoreboard players operation #t pi.camera.work /= #strafe_ticks piertotum_locomotor.math.body_yaw
scoreboard players set #weight pi.camera.work 3000
scoreboard players operation #weight pi.camera.work -= #t pi.camera.work
scoreboard players operation #weight pi.camera.work -= #t pi.camera.work
scoreboard players operation #weight pi.camera.work *= #t pi.camera.work
scoreboard players operation #weight pi.camera.work /= #unit pi.camera.work
scoreboard players operation #weight pi.camera.work *= #t pi.camera.work
scoreboard players operation #weight pi.camera.work /= #unit pi.camera.work
scoreboard players operation #weight pi.camera.work *= @s pi.turn.delta
scoreboard players operation #weight pi.camera.work /= #unit pi.camera.work
scoreboard players operation #target piertotum_locomotor.math.body_yaw += #weight pi.camera.work
