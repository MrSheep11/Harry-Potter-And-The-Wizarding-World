execute as @a if score @s piertotum_locomotor.config.player_animations_enabled matches 1 run scoreboard players set @s piertotum_locomotor.config.player_animations_enabled 0

execute as @a[scores={piertotum_locomotor.rig_active=1}] at @s run function piertotum_locomotor:private/rig/tick_player

scoreboard players add #cleanup pi.rig.work 1
execute if score #cleanup pi.rig.work matches 20.. as @e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.root,tag=piertotum.attached] at @s run function piertotum_locomotor:private/rig/cleanup_orphans
execute if score #cleanup pi.rig.work matches 20.. as @a[tag=piertotum.armor_saved] unless score @s piertotum_locomotor.rig_active matches 1 at @s run function piertotum_locomotor:private/armor/restore
execute if score #cleanup pi.rig.work matches 20.. run scoreboard players set #cleanup pi.rig.work 0
