execute unless entity @s[type=minecraft:player] run return fail
execute unless score @s piertotum_locomotor.config.player_animations_enabled matches 1 run return fail
$execute unless data storage piertotum_locomotor:animation_definitions clips."$(animation)" run return fail
$data modify storage piertotum_locomotor:animation_runtime requested_clip set from storage piertotum_locomotor:animation_definitions clips."$(animation)"
scoreboard players set #played piertotum_locomotor.movement.state 0
function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entity {entity:"@e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.root,distance=..12]",function:"piertotum_locomotor:private/animation/apply_requested"}
execute if score #played piertotum_locomotor.movement.state matches 1 run return 1
return fail
