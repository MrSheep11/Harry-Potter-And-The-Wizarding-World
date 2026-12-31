# Generated starter spell entrypoint.
function hpww:main/spells/function/api/spell_cooldown/begin_cast {spell:"accio"}
execute if score @s cooldown_api matches 1.. run return run function hpww:main/spells/function/accio/accio_cooldown_sfx

function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"accio",time:3}
function hpww:main/spells/function/api/spell_cooldown/icons/flash_selected {spell:"accio",ticks:20}

execute anchored eyes positioned ^ ^ ^1 run summon minecraft:item_display ~ ~ ~ {Tags:["hpww.accio.flash"],billboard:"center",brightness:{block:15,sky:15},view_range:1.0f,transformation:{translation:[0.0f,0.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[5.0f,0.8f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"chroma:marker","minecraft:custom_model_data":{colors:[[0.63,0.53,0.78]]}}}}

tag @s add hpww.spells.accio.caster

# Check if there's a block within 10 blocks in front of you
execute anchored eyes positioned ^ ^ ^ run function #bs.raycast:run {with:{entities:true,ignored_entities:"minecraft:marker",on_targeted_entity:"function hpww:main/spells/function/accio/function/hit",max_distance:37, ignored_blocks:"#bs.hitbox:can_pass_through"}}

tag @s remove hpww.spell_chat.accio_pending
tag @s remove hpww.spells.accio.caster

execute at @s run playsound minecraft:entity.wind_charge.wind_burst master @a[distance=0..25] ~ ~ ~ 1 1.1
