$scoreboard players set #trace_proxy pi.camera.id $(proxy_id)
execute as @e[type=minecraft:mannequin,tag=piertotum.body,distance=..4] if score @s pi.camera.id = #trace_proxy pi.camera.id if function #bs.hitbox:is_in_entity run scoreboard players set #hpww.trail.owner_overlap spell_trail_motion 1
