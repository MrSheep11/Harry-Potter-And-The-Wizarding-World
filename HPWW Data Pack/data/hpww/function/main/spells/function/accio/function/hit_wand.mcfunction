execute unless function hpww:main/spells/function/accio/function/start_flight run return fail
execute if entity @s[type=minecraft:item_display] run data merge entity @s {teleport_duration:1,transformation:{translation:[0f,0f,0f],scale:[0.75f,0.75f,0.75f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @a[tag=hpww.spells.accio.caster,tag=hpww.spell_chat.accio_pending,limit=1] at @s run tellraw @a[distance=0..25] [{"text":"<"},{"selector":"@s"},{text:">"},{text:" Accio ", bold:false, italic:true, color:"#a187c8",},{text:"wand!", italic:true, color:gray}]
tag @a[tag=hpww.spells.accio.caster,limit=1] remove hpww.spell_chat.accio_pending
return 1
