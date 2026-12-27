function hpww:main/spells/function/api/spell_cooldown/begin_cast {spell:"protego"}
execute if score @s cooldown_api matches 1.. run return run function hpww:main/spells/function/protego/protego_sfx

function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"protego",time:2}
scoreboard players set @s protego_activated 35

tellraw @a[distance=0..15] [{"text":"<"},{"selector":"@s"},{text:">"},{text:" Protego!", bold:false, italic:true, color:aqua}]


scoreboard players operation #previous_shield hpww.protego.aj_id = aj.last_id aj.id
execute positioned ~ ~0.1 ~ rotated 0 0 run function aj:protego/summon {args:{animation:'protego_active'}}
execute unless score aj.last_id aj.id > #previous_shield hpww.protego.aj_id run return fail
scoreboard players operation @s hpww.protego.aj_id = aj.last_id aj.id
execute as @e[type=item_display,tag=aj.protego.root,distance=..1] if score @s aj.id = aj.last_id aj.id at @s run function aj:protego/animations/protego_active/play
playsound minecraft:entity.breeze.charge master @a ~ ~ ~ 3

