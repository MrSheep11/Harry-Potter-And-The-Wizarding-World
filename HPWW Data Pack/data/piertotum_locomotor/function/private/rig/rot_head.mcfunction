execute store result score @s piertotum_locomotor.math.track_rot.x run data get entity @s Rotation[0] 100
execute store result score @s piertotum_locomotor.math.track_rot.y run data get entity @s Rotation[1] 100
function piertotum_locomotor:private/rig/rot_body

execute store result storage piertotum_locomotor:head_rotation yaw double 0.01 run scoreboard players get @s piertotum_locomotor.math.track_rot.x
execute store result storage piertotum_locomotor:head_rotation pitch_radians double 0.00017453292519943295 run scoreboard players get @s piertotum_locomotor.math.track_rot.y
function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entity {entity:"@e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.node.head]",function:"piertotum_locomotor:private/rig/apply_head_rotation with storage piertotum_locomotor:head_rotation"}

