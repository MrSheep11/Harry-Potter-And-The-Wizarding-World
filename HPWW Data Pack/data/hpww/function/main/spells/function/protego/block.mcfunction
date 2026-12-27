playsound minecraft:entity.breeze.death master @a[distance=0..10] ~ ~ ~ 3

scoreboard players set @s protego_activated 0
scoreboard players set @s protego_block_timer 17

effect give @s resistance 2 1 true
effect give @s instant_health 1 1 true

function hpww:main/spells/function/protego/block_particles


scoreboard players operation #shield hpww.protego.aj_id = @s hpww.protego.aj_id
execute as @e[type=minecraft:item_display,tag=aj.protego.root,distance=..6] if score @s aj.id = #shield hpww.protego.aj_id at @s run function aj:protego/animations/protego_block/play

function hpww:main/spells/function/api/level/add_xp {amount:10}
