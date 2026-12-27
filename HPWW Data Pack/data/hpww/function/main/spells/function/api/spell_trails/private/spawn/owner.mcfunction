function mcfentitymap:internal/uuid/get_uuid
data modify storage hpww:trail_spawn input.owner set from storage uuid:out plain
execute if entity @s[type=minecraft:player] run data modify storage hpww:trail_spawn input.caster_uuid set from entity @s UUID
execute if score @s piertotum_locomotor.rig_active matches 1 if score @s piertotum_locomotor.config.player_animations_enabled matches 1 if score @s pi.camera.id matches 1.. store result storage hpww:trail_spawn input.proxy_id int 1 run scoreboard players get @s pi.camera.id
