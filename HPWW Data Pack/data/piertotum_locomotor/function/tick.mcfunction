execute as @a[scores={piertotum_locomotor.rig_active=1}] at @s run function piertotum_locomotor:private/rig/tick_player

scoreboard players add #cleanup pi.camera.work 1
execute if score #cleanup pi.camera.work matches 20.. as @e[type=minecraft:mannequin,tag=piertotum.body] at @s run function piertotum_locomotor:private/rig/cleanup_orphans
execute if score #cleanup pi.camera.work matches 20.. as @a[tag=piertotum.armor_saved] unless score @s piertotum_locomotor.rig_active matches 1 at @s run function piertotum_locomotor:private/armor/restore
execute if score #cleanup pi.camera.work matches 20.. run scoreboard players set #cleanup pi.camera.work 0
