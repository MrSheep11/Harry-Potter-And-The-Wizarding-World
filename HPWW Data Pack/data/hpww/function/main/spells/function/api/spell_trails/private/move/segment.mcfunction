# Sweep this tick's entire remaining movement before committing any translation.
scoreboard players set #hpww.trail.contact spell_trail_motion 0
execute store result storage hpww:trail_runtime trace.length double 0.001 run scoreboard players get #hpww.trail.left spell_trail_motion
function hpww:main/spells/function/api/spell_trails/private/collision/trace with storage hpww:trail_runtime trace
execute if score #hpww.trail.contact spell_trail_motion matches 1 run return run function hpww:main/spells/function/api/spell_trails/private/move/entity_impact
execute if score #hpww.trail.contact spell_trail_motion matches 2 run return run function hpww:main/spells/function/api/spell_trails/private/move/block_impact
execute if score #hpww.trail.contact spell_trail_motion matches 3 run return run scoreboard players set #hpww.trail.outcome spell_trail_motion 2
execute if score #hpww.trail.left spell_trail_motion matches 1.. run function hpww:main/spells/function/api/spell_trails/private/move/travel with storage hpww:trail_runtime trace
execute if score #hpww.trail.left spell_trail_motion matches 0 if entity @a[distance=..64,limit=1] run function hpww:main/spells/function/api/spell_trails/private/visuals/segment {length:0}
