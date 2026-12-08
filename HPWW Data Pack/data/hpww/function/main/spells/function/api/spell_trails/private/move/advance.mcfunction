$data modify storage hpww:trail_runtime motion set value {color_1:$(color_1),color_2:$(color_2)}
scoreboard players operation #hpww.trail.left spell_trail_motion = @s spell_trail_speed
scoreboard players set #hpww.trail.bounces spell_trail_motion 0
$execute unless entity @s[tag=hpww.trail.owner_armed] run return run function hpww:main/spells/function/api/spell_trails/private/move/launch_segment {owner:"$(owner)"}
function hpww:main/spells/function/api/spell_trails/private/move/segment
