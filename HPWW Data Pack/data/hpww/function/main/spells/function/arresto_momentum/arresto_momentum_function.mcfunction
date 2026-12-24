# Generated starter spell entrypoint.
function hpww:main/spells/function/api/spell_cooldown/begin_cast {spell:"arresto_momentum"}
execute if score @s cooldown_api matches 1.. at @s run return run function hpww:main/spells/function/arresto_momentum/arresto_momentum_cooldown_sfx

function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"arresto_momentum",time:3}
function hpww:main/spells/function/api/spell_cooldown/icons/flash_selected {spell:"arresto_momentum",ticks:20}

#function hpww:main/spells/function/api/spell_trails/api/spell_trail_start {end_function_namespace:"hpww",end_function:"main/spells/function/arresto_momentum/arresto_momentum_spell_start",color_1:[0.663,0.49,0.153],color_2:[0.869,0.658,0.247],speed:2400,life_ticks:20,color:"arresto_momentum",dynamic_light:false}

execute at @s run playsound minecraft:entity.breeze.shoot master @a[distance=0..25] ~ ~ ~ 1 1.1

tellraw @a[distance=0..25] [{"text":"<"},{"selector":"@s"},{text:">"},{text:" Arresto Momentum!", bold:false, italic:true, color:"#ffed87"}]

execute at @s as @a[distance=0..5] run function hpww:main/spells/function/arresto_momentum/function/setup_score

execute at @s run particle cloud ~ ~ ~ 0.3 0 0.3 1 17 force @a
playsound minecraft:entity.happy_ghast.riding master @a[distance=0..15] ~ ~ ~ 10 1
