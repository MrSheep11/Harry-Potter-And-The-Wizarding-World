# Hold peak for one tick, fade through Depulso's normal intensity, then despawn.
scoreboard players add @s spell_trail_life_ticks 1
execute if score @s spell_trail_life_ticks matches 2 run data modify entity @s transformation.scale set value [5.0f,0.4f,1.0f]
execute if score @s spell_trail_life_ticks matches 3 run data modify entity @s transformation.scale set value [5.0f,0.15f,1.0f]
execute if score @s spell_trail_life_ticks matches 4.. run kill @s
