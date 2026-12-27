$scoreboard players set #trace_proxy pi.camera.id $(proxy_id)
execute as @e[type=minecraft:mannequin,tag=piertotum.body,distance=..4] if score @s pi.camera.id = #trace_proxy pi.camera.id run tag @s add hpww.trail.caster
