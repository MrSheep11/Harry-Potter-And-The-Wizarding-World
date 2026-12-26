function piertotum_locomotor:private/rig/player_setup

# Run as the player at the intended rig position.
execute unless entity @s[type=minecraft:player] run return fail
function hpww:main/spells/function/other/store_uuid

# Only tag the rig created in this call, even when other rigs overlap it.
scoreboard players operation #piertotum.previous aj.id = aj.last_id aj.id
# Player Display's encoded limb offsets must stay on the world Y axis.
execute rotated ~ 0 run function piertotum_locomotor:player_display/summon {args:{}}
execute unless score aj.last_id aj.id > #piertotum.previous aj.id run return fail
execute as @e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.entity,distance=..8] if score @s aj.id = aj.last_id aj.id run tag @s add piertotum.summoning

function hpww:main/spells/function/api/uuid_selector/api/link_entities {entity:"@e[type=minecraft:item_display,tag=piertotum.summoning,distance=..8]"}
item modify entity @e[type=minecraft:item_display,tag=piertotum.summoning,tag=piertotum_locomotor.player_display.bone,scores={hpww.api.UUID_Linked=1..},distance=..8] container.0 {type:"minecraft:fill_player_head",entity:"this"}
#$function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entity {entity:"@e[type=minecraft:item_display,tag=piertotum.summoning,tag=piertotum_locomotor.player_display.root,distance=..8]",function:"piertotum_locomotor:player_display/animations/$(animation)/play"}
tag @e[type=minecraft:item_display,tag=piertotum.summoning,distance=..8] remove piertotum.summoning
scoreboard players reset @s piertotum_locomotor.math.body_yaw
scoreboard players set @s piertotum_locomotor.rig_active 1

$say $(animation)
