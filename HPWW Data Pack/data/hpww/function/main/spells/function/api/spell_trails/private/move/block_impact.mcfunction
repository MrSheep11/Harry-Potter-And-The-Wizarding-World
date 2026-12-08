# An origin already enclosed in a solid shape cannot be reflected safely.
execute if score #hpww.trail.entry spell_trail_motion matches ..-1 run return run scoreboard players set #hpww.trail.outcome spell_trail_motion 2
scoreboard players operation #hpww.trail.left spell_trail_motion -= #hpww.trail.entry spell_trail_motion
scoreboard players remove #hpww.trail.left spell_trail_motion 4
scoreboard players remove #hpww.trail.entry spell_trail_motion 2
execute if score #hpww.trail.entry spell_trail_motion matches 1.. run function hpww:main/spells/function/api/spell_trails/private/move/to_entry
execute at @s run function hpww:main/spells/function/api/spell_trails/private/move/reflect
execute unless entity @s[tag=hpww.trail.owner_armed] run function hpww:main/spells/function/api/spell_trails/private/move/arm_after_bounce with entity @s data
scoreboard players add #hpww.trail.bounces spell_trail_motion 1
execute if score #hpww.trail.left spell_trail_motion matches 1.. if score #hpww.trail.bounces spell_trail_motion matches ..3 at @s run function hpww:main/spells/function/api/spell_trails/private/move/segment
