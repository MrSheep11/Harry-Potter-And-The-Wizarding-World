execute unless score @s piertotum_locomotor.math.track_rot.x = @s piertotum_locomotor.math.track_rot.x run return fail
scoreboard players operation #target piertotum_locomotor.math.body_yaw = @s piertotum_locomotor.math.track_rot.x
execute if score @s piertotum_locomotor.math.body_yaw = @s piertotum_locomotor.math.body_yaw run function piertotum_locomotor:private/rig/limit_body_yaw
execute if score @s piertotum_locomotor.math.body_yaw = #target piertotum_locomotor.math.body_yaw run return 0

scoreboard players operation #target piertotum_locomotor.math.body_yaw %= #full_turn piertotum_locomotor.math.body_yaw
execute if score #target piertotum_locomotor.math.body_yaw matches 18000.. run scoreboard players remove #target piertotum_locomotor.math.body_yaw 36000
execute store result storage piertotum_locomotor:body_rotation yaw double 0.01 run scoreboard players get #target piertotum_locomotor.math.body_yaw
function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entity {entity:"@e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.root]",function:"piertotum_locomotor:private/rig/apply_body_rotation with storage piertotum_locomotor:body_rotation"}
execute if score @s hpww.api.UUID_Selector matches 1 run scoreboard players operation @s piertotum_locomotor.math.body_yaw = #target piertotum_locomotor.math.body_yaw
