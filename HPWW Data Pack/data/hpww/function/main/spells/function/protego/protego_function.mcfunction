tag @s add protego_owner_check

# Exclude the caster from all shield rebounds, including overlap separation.
scoreboard players set #shield_body pi.camera.id 0
execute if score @s pi.camera.id matches 1.. run scoreboard players operation #shield_body pi.camera.id = @s pi.camera.id
execute as @e[type=minecraft:mannequin,tag=piertotum.body,distance=..4] if score @s pi.camera.id = #shield_body pi.camera.id run tag @s add protego_owner_check
scoreboard players operation #shield hpww.protego.aj_id = @s hpww.protego.aj_id
execute as @e[type=minecraft:item_display,tag=aj.protego.root,distance=..6] if score @s aj.id = #shield hpww.protego.aj_id at @s as @e[distance=..1.8,tag=!protego_owner_check,tag=!piertotum.camera_player,tag=!hpww.trail,type=!minecraft:item_display] facing entity @s feet run function hpww:main/spells/function/protego/bounce

# Spell trails call block themselves when their swept path actually hits this player.
tag @s remove protego_owner_check
tag @e[type=minecraft:mannequin,tag=protego_owner_check,distance=..4] remove protego_owner_check

function hpww:main/spells/function/protego/block_tp_aj


