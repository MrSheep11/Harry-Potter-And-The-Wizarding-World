# Protego catches incoming hits from other casters, not the player's own spell.
scoreboard players set #hpww.trail.shielded spell_trail_motion 0
$execute unless data entity @s data{owner:"$(target)"} as $(target) if score @s protego_activated matches 1.. run scoreboard players set #hpww.trail.shielded spell_trail_motion 1
$execute if score #hpww.trail.shielded spell_trail_motion matches 1 as $(target) at @s run function hpww:main/spells/function/protego/block
scoreboard players set #source_proxy pi.camera.id 0
execute if data entity @s data.proxy_id store result score #source_proxy pi.camera.id run data get entity @s data.proxy_id
$execute if score #hpww.trail.shielded spell_trail_motion matches 0 as $(target) if entity @s[type=minecraft:mannequin,tag=piertotum.body] at @s run function hpww:main/spells/function/api/spell_trails/private/finish/check_proxy_shield
execute if score #hpww.trail.shielded spell_trail_motion matches 1 if entity @s[tag=hpww.trail.dynamic_light] run function hpww:main/spells/function/api/spell_trails/private/light/remove with entity @s data
execute if score #hpww.trail.shielded spell_trail_motion matches 1 run return run kill @s
data modify storage hpww:trail_storage out set from entity @s data
$data modify storage hpww:trail_storage out.hit_entity set value "$(target)"
return run function hpww:main/spells/function/api/spell_trails/private/finish/callback
