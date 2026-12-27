execute if score @s pi.camera.id = #source_proxy pi.camera.id run return 0
scoreboard players operation #shield_proxy pi.camera.id = @s pi.camera.id
execute as @a[distance=..12,scores={protego_activated=1..,piertotum_locomotor.rig_active=1,piertotum_locomotor.config.player_animations_enabled=1}] if score @s pi.camera.id = #shield_proxy pi.camera.id run function hpww:main/spells/function/api/spell_trails/private/finish/block_with_proxy
