scoreboard players set #damage pi.camera.work 102400
scoreboard players operation #damage pi.camera.work -= #proxy_hp pi.camera.work
execute store result storage piertotum_locomotor:camera damage.amount double 0.01 run scoreboard players get #damage pi.camera.work
execute if score #proxy_hp pi.camera.work matches 1.. run data modify entity @s Health set value 1024f
execute as @a[tag=piertotum.camera_runner,limit=1] run function piertotum_locomotor:private/body/damage_player with storage piertotum_locomotor:camera damage
