scoreboard objectives add pi.hand.kind dummy
scoreboard objectives add pi.rig.id dummy
scoreboard objectives add pi.rig.work dummy
scoreboard objectives add pi.rig.ground dummy
scoreboard objectives add pi.move.forward dummy
scoreboard objectives add pi.move.step dummy
scoreboard objectives add pi.look.yaw dummy
scoreboard objectives add pi.look.pitch dummy
scoreboard objectives add pi.rig.strafe dummy
scoreboard objectives add pi.rig.last_strafe dummy
scoreboard objectives add pi.turn.left dummy
scoreboard objectives add pi.turn.delta dummy
# Reapply the independent head pose for active rigs after a reload.
scoreboard players reset @a[scores={piertotum_locomotor.rig_active=1}] pi.look.pitch
scoreboard players reset @a[scores={piertotum_locomotor.rig_active=1}] pi.turn.left
scoreboard objectives add pi.rig.death deathCount
scoreboard players set #unit pi.rig.work 1000
scoreboard players set #two pi.rig.work 2

# Retire loaded seats from the former shoulder camera.
kill @e[type=minecraft:item_display,tag=piertotum.camera_seat]
kill @e[type=minecraft:marker,tag=piertotum.camera_probe]
execute as @e[type=minecraft:mannequin,tag=piertotum.body] at @s run tp @s ~ -4096 ~
kill @e[type=minecraft:mannequin,tag=piertotum.body]
