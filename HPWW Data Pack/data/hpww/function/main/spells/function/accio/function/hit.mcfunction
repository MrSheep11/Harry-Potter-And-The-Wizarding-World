

execute positioned ~ ~ ~ run summon minecraft:item_display ~ ~ ~ {Tags:["hpww.accio.flash"],billboard:"center",brightness:{block:15,sky:15},view_range:1.0f,transformation:{translation:[0.0f,0.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[5.0f,0.8f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"chroma:marker","minecraft:custom_model_data":{colors:[[0.63,0.53,0.78]]}}}}

# The interaction belongs to the landed Expelliarmus display. Ordinary dropped wands are item entities.
execute if entity @s[type=minecraft:interaction,tag=expelliarmus_wand_pickup] run return run function hpww:main/spells/function/accio/function/hit_disarmed_wand
execute if entity @s[type=minecraft:item] if data entity @s Item.components."minecraft:custom_data".wand_wood if data entity @s Item.components."minecraft:custom_data".wand_core run return run function hpww:main/spells/function/accio/function/hit_wand

# Skip decorative entities and mounts with riders. Ordinary items use the same pull as wands.
execute if entity @s[type=#hpww:excluded_targeting] run return fail
execute unless entity @s[type=minecraft:item] unless data entity @s Health run return fail
execute if data entity @s Passengers[0] run return fail
execute on vehicle run return fail
execute unless function hpww:main/spells/function/accio/function/start_flight run return fail

tag @s add hpww.spells.accio.pulled_entity
execute as @a[tag=hpww.spells.accio.caster,tag=hpww.spell_chat.accio_pending,limit=1] at @s run tellraw @a[distance=0..25] [{"text":"<"},{"selector":"@s"},{text:">"},{text:" Accio ", bold:false, italic:true, color:"#a187c8",}, {selector:"@e[tag=hpww.spells.accio.pulled_entity, distance=..40, limit=1]", italic:true, color:gray},{text:"!", italic:true, color:gray}]
tag @a[tag=hpww.spells.accio.caster,limit=1] remove hpww.spell_chat.accio_pending
tag @s remove hpww.spells.accio.pulled_entity
