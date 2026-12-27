# Run as the player at the intended rig position.
execute unless entity @s[type=minecraft:player] run return fail
execute unless score @s piertotum_locomotor.config.player_animations_enabled matches 1 run return fail
execute if score @s piertotum_locomotor.rig_active matches 1 run return fail
execute if entity @s[tag=piertotum.armor_saved] run function piertotum_locomotor:private/armor/restore
execute if entity @s[tag=piertotum.armor_saved] run return fail
function hpww:main/spells/function/other/store_uuid

# Only tag the rig created in this call, even when other rigs overlap it.
scoreboard players operation #piertotum.previous aj.id = aj.last_id aj.id
# Player Display's encoded limb offsets must stay on the world Y axis.
execute at @s anchored feet rotated ~ 0 positioned ^ ^ ^-0.3 run function piertotum_locomotor:player_display/summon {args:{}}
execute unless score aj.last_id aj.id > #piertotum.previous aj.id run return fail
execute as @e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.entity,distance=..8] if score @s aj.id = aj.last_id aj.id run tag @s add piertotum.summoning

function hpww:main/spells/function/api/uuid_selector/api/link_entities {entity:"@e[type=minecraft:item_display,tag=piertotum.summoning,distance=..8]"}
item modify entity @e[type=minecraft:item_display,tag=piertotum.summoning,tag=piertotum_locomotor.player_display.bone,scores={hpww.api.UUID_Linked=1..},distance=..8] container.0 {type:"minecraft:fill_player_head",entity:"this"}
execute as @e[type=minecraft:item_display,tag=piertotum.summoning,tag=piertotum_locomotor.player_display.root,distance=..1] at @s summon minecraft:item_display run function piertotum_locomotor:private/hand/init
# Reserve SPD channel 16 for this head only. The shader restores its original Y.
execute as @e[tag=piertotum.summoning,tag=piertotum_locomotor.player_display.node.head,distance=..8] run data merge entity @s {transformation:{translation:[0f,-16382.5625f,0f]},start_interpolation:-1,interpolation_duration:0}
tag @e[tag=piertotum.summoning,tag=piertotum_locomotor.player_display.node.head,distance=..8] add piertotum.free_head
tag @e[tag=piertotum.summoning,tag=piertotum_locomotor.player_display.root,distance=..8] add piertotum.attached
scoreboard players reset @s pi.look.pitch
scoreboard players reset @s pi.look.yaw
scoreboard players operation @s pi.rig.id = aj.last_id aj.id
scoreboard players reset @s pi.rig.death
function piertotum_locomotor:private/rig/player_setup
tag @e[type=minecraft:item_display,tag=piertotum.summoning,distance=..8] remove piertotum.summoning
scoreboard players reset @s piertotum_locomotor.math.body_yaw
scoreboard players reset @s piertotum_locomotor.movement.state
scoreboard players reset @s piertotum_locomotor.movement.jumped
scoreboard players set @s pi.rig.last_strafe 0
scoreboard players set @s piertotum_locomotor.rig_active 1
