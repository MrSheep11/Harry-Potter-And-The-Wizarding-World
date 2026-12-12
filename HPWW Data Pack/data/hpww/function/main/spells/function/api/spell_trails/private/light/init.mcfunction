# Chroma interprets the marker's X scale as radius and Y scale as intensity.
$data merge entity @s {Tags:["hpww.trail.light"],billboard:"center",brightness:{block:15,sky:15},view_range:1.0f,teleport_duration:1,transformation:{scale:[5.0f,0.4f,1.0f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"chroma:marker","minecraft:custom_model_data":{colors:[$(color_1)]}}}}
data modify entity @s item.components."minecraft:custom_data".hpww_trail_uuid set from storage hpww:trail_spawn light.trail_uuid
function mcfentitymap:internal/uuid/get_uuid
data modify entity @e[type=minecraft:marker,tag=hpww.trail.light_spawn,limit=1] data.light_uuid set from storage uuid:out plain
