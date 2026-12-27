# Run as the player at the intended rig position.
execute unless entity @s[type=minecraft:player] run return fail
execute unless score @s piertotum_locomotor.config.player_animations_enabled matches 1 run return fail
execute if score @s piertotum_locomotor.rig_active matches 1 run return fail
execute on vehicle run return fail
execute if items entity @s saddle * unless items entity @s saddle minecraft:test_instance_block[minecraft:custom_data~{piertotum_camera_guard:1b}] run return run tellraw @s {text:"The shoulder camera needs an empty saddle slot. The normal spell wheel is still available.",color:"yellow"}
execute if entity @s[tag=piertotum.armor_saved] run function piertotum_locomotor:private/armor/restore
execute if entity @s[tag=piertotum.armor_saved] run return fail
function hpww:main/spells/function/other/store_uuid

# Only tag the rig created in this call, even when other rigs overlap it.
scoreboard players operation #piertotum.previous aj.id = aj.last_id aj.id
# Player Display's encoded limb offsets must stay on the world Y axis.
execute rotated ~ 0 run function piertotum_locomotor:player_display/summon {args:{}}
execute unless score aj.last_id aj.id > #piertotum.previous aj.id run return fail
execute as @e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.entity,distance=..8] if score @s aj.id = aj.last_id aj.id run tag @s add piertotum.summoning

function hpww:main/spells/function/api/uuid_selector/api/link_entities {entity:"@e[type=minecraft:item_display,tag=piertotum.summoning,distance=..8]"}
item modify entity @e[type=minecraft:item_display,tag=piertotum.summoning,tag=piertotum_locomotor.player_display.bone,scores={hpww.api.UUID_Linked=1..},distance=..8] container.0 {type:"minecraft:fill_player_head",entity:"this"}
execute as @e[type=minecraft:item_display,tag=piertotum.summoning,tag=piertotum_locomotor.player_display.root,distance=..1] at @s summon minecraft:item_display run function piertotum_locomotor:private/hand/init
execute summon minecraft:mannequin run function piertotum_locomotor:private/body/init
scoreboard players operation @s pi.camera.id = aj.last_id aj.id
scoreboard players reset @s pi.camera.death
function piertotum_locomotor:private/rig/player_setup
tag @e[type=minecraft:item_display,tag=piertotum.summoning,distance=..8] remove piertotum.summoning
scoreboard players reset @s piertotum_locomotor.math.body_yaw
scoreboard players reset @s piertotum_locomotor.movement.state
scoreboard players reset @s piertotum_locomotor.movement.jumped
scoreboard players set @s pi.camera.last_strafe 0
scoreboard players set @s piertotum_locomotor.rig_active 1
